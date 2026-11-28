"""Albero assistito: assisted/spec e assisted/output rigenerati dal PDF, confrontati con spec/ e output/.

assisted/decisioni.json (versionato) è l'unica fonte delle scelte non deducibili
dal PDF: cumulativi, rinomine, celebrazioni saltate o unite, intervalli. Tutto
il resto di assisted/ è rigenerato a ogni esecuzione: non modificarlo a mano.

Alberi prodotti:
  assisted/spec     exec.sh proposti (livelli superiori copiati da spec/)
  assisted/output   estratti prodotti da run.sh con assisted/spec
  assisted/attuale  estratti prodotti da run.sh con l'attuale spec/ (per
                    distinguere un output/ obsoleto da una specifica errata)
  assisted/rapporto.json
"""

import hashlib
import json
import shutil
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass, field
from pathlib import Path
from typing import Callable

from . import chain, generate, naming, plan, verify
from .pages import Page, parse_pages, pdf_texts, read_pdf

DECISION_KEYS = {"nota", "sezione", "stampate", "fisiche", "short", "correggi", "salta", "unisci", "cumulativo"}
GENERATED = ("spec", "output", "attuale")


class DecisionError(ValueError):
    pass


@dataclass
class Leaf:
    rel: str                     # relativo a spec/, es. DOMENICALE_E_FESTIVO/ANNO_B/TEMPO_DI_NATALE
    state: str                   # esistente | vuota | nuova
    extracts: list[dict] = field(default_factory=list)
    warnings: list[str] = field(default_factory=list)
    log: list[str] = field(default_factory=list)
    error: str | None = None
    output_dir: str | None = None

    def as_dict(self) -> dict:
        return {
            "cartella": self.rel, "stato": self.state, "output": self.output_dir,
            "estratti": self.extracts, "avvisi": self.warnings, "errore": self.error,
        }


# ------------------------------------------------------------------ decisioni

def _range(value, key: str) -> tuple[int, int]:
    try:
        first, _, last = str(value).partition("-")
        return int(first), int(last or first)
    except ValueError as exc:
        raise DecisionError(f"{key}: usare «A-B»") from exc


def load_decisions(path: Path) -> tuple[dict[str, generate.Options], list[str]]:
    """Restituisce le opzioni per cartella e le cartelle escluse."""
    from .cli import parse_assignment   # stesso formato delle opzioni da riga di comando

    if not path.is_file():
        return {}, []
    data = json.loads(path.read_text(encoding="utf-8"))
    options: dict[str, generate.Options] = {}
    for rel, entry in (data.get("cartelle") or {}).items():
        unknown = set(entry) - DECISION_KEYS
        if unknown:
            raise DecisionError(f"{rel}: chiavi non riconosciute {sorted(unknown)}")
        script: dict[int, list[str]] = {}
        try:
            for item in entry.get("cumulativo", []):
                phys, code, description = parse_assignment(item)
                script.setdefault(phys, []).extend(["+", code, description])
            for phys in entry.get("unisci", []):
                script.setdefault(int(phys), []).append("u")
            for item in entry.get("correggi", []):
                phys, code, description = parse_assignment(item)
                if code:
                    script.setdefault(phys, []).append(f"c {code}")
                if description:
                    script.setdefault(phys, []).append(f"d {description}")
            for phys in entry.get("salta", []):
                script.setdefault(int(phys), []).append("s")
        except Exception as exc:
            raise DecisionError(f"{rel}: {exc}") from exc
        options[rel.strip("/")] = generate.Options(
            sezione=entry.get("sezione"),
            stampate=_range(entry["stampate"], "stampate") if "stampate" in entry else None,
            fisiche=_range(entry["fisiche"], "fisiche") if "fisiche" in entry else None,
            short=entry.get("short"),
            script=script,
        )
    return options, [rel.strip("/") for rel in data.get("cartelle_escluse", [])]


# ------------------------------------------------------------------ foglie

def lectionary_roots(spec_root: Path) -> list[Path]:
    """Cartelle il cui exec.sh fissa MASTER_PDF_MD5 (un lezionario ciascuna)."""
    roots = []
    for exec_sh in sorted(spec_root.rglob("exec.sh")):
        if chain.MD5_RE.search(exec_sh.read_text(encoding="utf-8")):
            roots.append(exec_sh.parent)
    return roots


def discover_leaves(project: Path, pages_for: Callable[[Path], list[Page]]) -> list[Leaf]:
    spec_root = project / "spec"
    leaves: dict[str, Leaf] = {}
    for marker in sorted(spec_root.rglob("final")):
        leaves[marker.parent.relative_to(spec_root).as_posix()] = Leaf(
            marker.parent.relative_to(spec_root).as_posix(), "esistente")
    for directory in sorted(p for p in spec_root.rglob("*") if p.is_dir()):
        if not any(child.is_dir() for child in directory.iterdir()) and not (directory / "exec.sh").exists():
            rel = directory.relative_to(spec_root).as_posix()
            leaves.setdefault(rel, Leaf(rel, "vuota"))
    # Sezioni del PDF ancora senza cartella: anteprima della copertura completa.
    for root in lectionary_roots(spec_root):
        md5 = chain.MD5_RE.search((root / "exec.sh").read_text(encoding="utf-8"))[1]
        pdf = project / f"{md5}.pdf"
        if not pdf.is_file():
            continue
        children = [child for child in root.iterdir() if child.is_dir()]
        for section in plan.section_pages(pages_for(pdf)):
            title = plan.section_name(section)
            name = naming.sanitize(title).upper()
            if name not in naming.SEASON_SHORT:
                continue
            wanted = naming.tokens(title)
            if any(naming.tokens(child.name.replace("_", " ")) == wanted for child in children):
                continue
            rel = (root / name).relative_to(spec_root).as_posix()
            leaves.setdefault(rel, Leaf(rel, "nuova"))
    return sorted(leaves.values(), key=lambda leaf: leaf.rel)


def output_dir(project: Path, target: Path, short: str) -> str:
    """Percorso in output/ di una foglia: gli SHORT della catena, es. DF/A/TO."""
    spec_root = project / "spec"
    parts = []
    directory = spec_root
    for name in target.relative_to(spec_root).parts[:-1]:
        directory = directory / name
        exec_sh = directory / "exec.sh"
        match = chain.SHORT_RE.search(exec_sh.read_text(encoding="utf-8")) if exec_sh.is_file() else None
        if match:
            parts.append(match[1])
    return "/".join(parts + [short])


# ------------------------------------------------------------------ costruzione

def clean(path: Path, assisted_root: Path) -> None:
    if path.parent != assisted_root or path.name not in GENERATED:
        raise RuntimeError(f"rifiuto di cancellare {path}")
    if path.exists():
        shutil.rmtree(path)
    path.mkdir(parents=True)


def build_spec(
    project: Path,
    assisted_root: Path,
    leaves: list[Leaf],
    decisions: dict[str, generate.Options],
    use_model: bool,
    edit: Callable[..., list[plan.Extract]],
    pages_for: Callable[[Path], list[Page]],
) -> None:
    spec_root = project / "spec"
    target_root = assisted_root / "spec"
    clean(target_root, assisted_root)
    # Livelli superiori: copiati così come sono (URL, MD5, OLM).
    for exec_sh in sorted(spec_root.rglob("exec.sh")):
        if (exec_sh.parent / "final").exists():
            continue
        destination = target_root / exec_sh.relative_to(spec_root)
        destination.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(exec_sh, destination)
    for leaf in leaves:
        target = spec_root / leaf.rel
        base = decisions.get(leaf.rel, generate.Options())
        options = generate.Options(**{**base.__dict__})
        if use_model:
            options.model_files = [target / "exec.sh", *naming.sibling_models(target)]
        try:
            made = generate.generate(project, target, options, edit, pages_for=pages_for, out=leaf.log.append)
        except generate.GenerationError as exc:
            leaf.error = str(exc)
            continue
        leaf.extracts = [item.as_dict() for item in made.extracts]
        leaf.warnings = made.warnings
        leaf.output_dir = output_dir(project, target, made.short)
        destination = target_root / leaf.rel
        destination.mkdir(parents=True, exist_ok=True)
        (destination / "exec.sh").write_text(made.text, encoding="utf-8")
        (destination / "final").touch()


def masters_present(project: Path) -> bool:
    for root in lectionary_roots(project / "spec"):
        md5 = chain.MD5_RE.search((root / "exec.sh").read_text(encoding="utf-8"))[1]
        if not (project / f"{md5}.pdf").is_file():
            return False
    return True


def _digest(*texts: str) -> str:
    """Impronta dei comandi, senza commenti né righe vuote (la nota contiene la data)."""
    commands = ["\n".join(line.strip() for line in text.splitlines()
                          if line.strip() and not line.strip().startswith("#")) for text in texts]
    return hashlib.sha256("\0".join(commands).encode()).hexdigest()


def upper_digest(project: Path, tree: Path) -> str:
    """Impronta di run.sh e degli exec.sh non foglia dell'albero."""
    parts = [(project / "run.sh").read_text(encoding="utf-8")]
    for exec_sh in sorted(tree.rglob("exec.sh")):
        if not (exec_sh.parent / "final").exists():
            parts += [exec_sh.relative_to(tree).as_posix(), exec_sh.read_text(encoding="utf-8")]
    return _digest(*parts)


def extract(
    project: Path,
    tree: Path,
    leaves: dict[str, str],
    outroot: Path,
    jobs: int = 1,
    from_scratch: bool = False,
) -> tuple[dict[str, int], list[str]]:
    """run.sh PREFIX per le foglie (rel -> cartella di output), riusando gli estratti invariati.

    La cache (outroot/.firme.json) registra l'impronta dell'exec.sh di ogni foglia;
    se cambiano run.sh o i livelli superiori si riparte da zero. Le foglie in
    parallelo scrivono in cartelle diverse; i file comuni dei livelli superiori
    (es. OLM) sono scritti da run.sh su temporanei con il PID e poi rinominati.
    Restituisce i codici di uscita e le foglie riusate.
    """
    cache_file = outroot / ".firme.json"
    upper = upper_digest(project, tree)
    cache = {}
    if not from_scratch and cache_file.is_file():
        try:
            cache = json.loads(cache_file.read_text(encoding="utf-8"))
        except ValueError:
            cache = {}
    if cache.get("superiori") != upper:
        clean(outroot, outroot.parent)
        cache = {"superiori": upper, "foglie": {}}
    previous = cache["foglie"]
    for rel in set(previous) - set(leaves):          # foglie non più presenti
        shutil.rmtree(outroot / previous[rel]["output"], ignore_errors=True)
        del previous[rel]

    to_run, reused = [], []
    for rel, out_dir in leaves.items():
        digest = _digest((tree / rel / "exec.sh").read_text(encoding="utf-8"))
        entry = previous.get(rel)
        if entry and entry["firma"] == digest and entry["output"] == out_dir and (outroot / out_dir).is_dir():
            reused.append(rel)
            continue
        shutil.rmtree(outroot / out_dir, ignore_errors=True)
        previous.pop(rel, None)
        to_run.append((rel, out_dir, digest))

    def run(item):
        rel, _, _ = item
        return verify.run_extraction(project, tree / rel, outroot)

    if jobs <= 1 or not masters_present(project):
        results = [run(item) for item in to_run]
    else:
        with ThreadPoolExecutor(max_workers=jobs) as pool:
            results = list(pool.map(run, to_run))
    codes = {}
    for (rel, out_dir, digest), code in zip(to_run, results):
        codes[rel] = code
        if code == 0:
            previous[rel] = {"firma": digest, "output": out_dir}
    cache_file.write_text(json.dumps(cache, indent=1) + "\n", encoding="utf-8")
    return codes, reused


# ------------------------------------------------------------------ confronto

@dataclass(frozen=True)
class Signature:
    digest: str
    pages: int
    printed: str
    figures: int


def signature(pdf: Path) -> Signature:
    texts = pdf_texts(pdf)
    pages = parse_pages(texts)
    digest = hashlib.sha256("\f".join(" ".join(t.split()) for t in texts).encode()).hexdigest()
    return Signature(
        digest, len(texts),
        plan.compress([p.printed for p in pages if p.printed is not None]),
        sum(1 for p in pages if p.printed is None),
    )


def pdf_set(root: Path, dirs: set[str] | None) -> dict[str, Path]:
    if not root.is_dir():
        return {}
    result = {}
    for pdf in root.rglob("*.pdf"):
        rel = pdf.relative_to(root).as_posix()
        if dirs is None or rel.rpartition("/")[0] in dirs:
            result[rel] = pdf
    return result


def describe(sig: Signature) -> str:
    text = f"{sig.pages} pag., stampate {sig.printed or '-'}"
    return text + (f", {sig.figures} non numerate" if sig.figures else "")


def compare(left: Path, right: Path, dirs: set[str] | None,
            cache: dict[Path, Signature]) -> list[dict]:
    """Confronto per contenuto testuale pagina per pagina, non per byte."""
    def sig(path: Path) -> Signature:
        if path not in cache:
            cache[path] = signature(path)
        return cache[path]

    lefts, rights = pdf_set(left, dirs), pdf_set(right, dirs)
    records = []
    only_left = sorted(set(lefts) - set(rights))
    only_right = sorted(set(rights) - set(lefts))
    right_by_digest: dict[str, list[str]] = {}
    for name in only_right:
        right_by_digest.setdefault(sig(rights[name]).digest, []).append(name)
    renamed_right = set()
    for name in sorted(set(lefts) & set(rights)):
        a, b = sig(lefts[name]), sig(rights[name])
        if a.digest == b.digest:
            records.append({"file": name, "stato": "uguale"})
        else:
            records.append({"file": name, "stato": "diverso", "sinistra": describe(a), "destra": describe(b)})
    for name in only_left:
        a = sig(lefts[name])
        twins = [n for n in right_by_digest.get(a.digest, []) if n not in renamed_right]
        if twins:
            renamed_right.add(twins[0])
            records.append({"file": name, "stato": "rinominato", "destra_nome": twins[0]})
        else:
            records.append({"file": name, "stato": "solo_sinistra", "sinistra": describe(a)})
    for name in only_right:
        if name not in renamed_right:
            records.append({"file": name, "stato": "solo_destra", "destra": describe(sig(rights[name]))})
    return sorted(records, key=lambda r: r["file"])


def check_tree(root: Path, dirs: set[str] | None) -> list[dict]:
    records = []
    for name, pdf in sorted(pdf_set(root, dirs).items()):
        pages = read_pdf(pdf)
        findings, _ = verify.check_pages(pages)
        if findings:
            level = verify.ERROR if any(f.level == verify.ERROR for f in findings) else verify.WARNING
            records.append({"file": name, "stato": level,
                            "problemi": [f"{f.level}: {f.message}" for f in findings]})
    return records
