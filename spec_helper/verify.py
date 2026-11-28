"""Controllo degli estratti prodotti da run.sh.

Per ogni PDF verifica: tutte le pagine numerate (niente figure o bianche non
numerate), numerazione stampata consecutiva, inizio di una celebrazione sulla
prima pagina, presenza delle letture fino al Vangelo e chiusura con
«Parola del Signore».
"""

import os
import re
import subprocess
import tempfile
from dataclasses import dataclass
from pathlib import Path

from .pages import BLANK, CONTENT, END_OF_GOSPEL, FIGURE, Page, columns, read_pdf

ERROR = "ERRORE"
WARNING = "AVVISO"


@dataclass(frozen=True)
class Finding:
    level: str
    message: str


def check_pages(pages: list[Page], profile: str | None = None,
                number: int | None = None) -> tuple[list[Finding], tuple[str, ...]]:
    findings: list[Finding] = []
    labels: list[str] = []
    if not pages:
        return [Finding(ERROR, "PDF vuoto")], ()
    for page in pages:
        if page.kind == FIGURE:
            findings.append(Finding(ERROR, f"pagina {page.phys}: non numerata e senza testo (figura?)"))
        elif page.printed is None:
            findings.append(Finding(ERROR, f"pagina {page.phys}: senza numero stampato ({page.kind.lower()})"))
        elif page.kind == BLANK:
            findings.append(Finding(WARNING, f"pagina {page.phys} (stampata {page.printed}): bianca"))
        elif page.kind != CONTENT:
            findings.append(Finding(WARNING, f"pagina {page.phys} (stampata {page.printed}): {page.kind.lower()}"))
        labels.extend(page.labels)
    numbered = [page for page in pages if page.printed is not None]
    for before, after in zip(numbered, numbered[1:]):
        if after.printed <= before.printed:
            findings.append(Finding(ERROR, f"numerazione non crescente: {before.printed} → {after.printed}"))
        elif after.printed != before.printed + 1:
            findings.append(Finding(
                WARNING,
                f"salto nella numerazione stampata {before.printed} → {after.printed} "
                "(pagine bianche omesse o pagine mancanti?)",
            ))
    first = pages[0]
    from . import saints
    if profile in saints.FAMILIES:
        expected = ("CANTO AL VANGELO" if profile == "VAN" else
                    "SECONDA LETTURA" if profile == "SEC" else "PRIMA LETTURA")
        starts = [saints.reading_start(page) for page in pages if saints.reading_start(page)]
        if not starts or saints.reading_start(first) != (number, expected):
            findings.append(Finding(ERROR, "inizio o numero della lettura non corrispondente al nome del file"))
        if len(starts) != 1:
            findings.append(Finding(ERROR, "l'estratto deve contenere una sola lettura numerata"))
        if profile == "VAN":
            # Il canto numerato è già verificato da reading_start; il parser
            # generico delle etichette non rimuove il numero dai canti.
            if "VANGELO" not in labels:
                findings.append(Finding(ERROR, "Vangelo o canto associato mancante"))
            if not gospel_completed(pages):
                findings.append(Finding(ERROR, "Vangelo non concluso da «Parola del Signore»"))
        else:
            if expected not in labels or not any("Parola di Dio" in line for p in pages for line in p.body):
                findings.append(Finding(ERROR, "lettura mancante o non conclusa da «Parola di Dio»"))
            if profile.startswith("PL") and "SALMO RESPONSORIALE" not in labels:
                findings.append(Finding(ERROR, "salmo associato alla prima lettura mancante"))
            if "VANGELO" in labels:
                findings.append(Finding(ERROR, "Vangelo incluso in un estratto di lettura"))
        return findings, tuple(labels)
    is_start = saints.proprio_start if profile == "proprio" else lambda p: p.is_start
    if not is_start(first):
        findings.append(Finding(ERROR, f"la prima pagina non è l'inizio di una celebrazione: «{first.describe()[:60]}»"))
    starts = [page for page in pages if is_start(page)]
    if len(starts) > 1:
        titles = "; ".join(f"p.{p.phys} {p.describe()}" for p in starts[1:])
        findings.append(Finding(WARNING, f"contiene l'inizio di altre celebrazioni (cumulativo?): {titles}"))
    if "VANGELO" not in labels:
        findings.append(Finding(ERROR, "nessun VANGELO trovato"))
    if not any(label.endswith("LETTURA") for label in labels):
        findings.append(Finding(WARNING, "nessuna LETTURA trovata"))
    if "VANGELO" in labels and not gospel_completed(pages):
        findings.append(Finding(WARNING, "nessun «Parola del Signore» dopo l'ultimo VANGELO (estratto troncato?)"))
    return findings, tuple(labels)


def gospel_completed(pages: list[Page]) -> bool:
    """Dopo l'ultima etichetta VANGELO compare «Parola del Signore» (rubriche successive ammesse)."""
    last_gospel = last_end = -1
    position = 0
    for page in pages:
        for line in page.body:
            position += 1
            cols = columns(line)
            if cols and cols[0] == "VANGELO":
                last_gospel = position
            if END_OF_GOSPEL.search(line):
                last_end = position
    return last_end > last_gospel


def summarize_labels(labels: tuple[str, ...]) -> str:
    compact: list[str] = []
    for label in labels:
        if not compact or compact[-1] != label:
            compact.append(label)
    return ", ".join(compact)


def verify_pdf(pdf: Path) -> tuple[list[Finding], tuple[str, ...], list[Page]]:
    pages = read_pdf(pdf)
    match = re.fullmatch(r"(?:SANTI-COM-[A-Z]+-)?(PLFTP|PLNTP|SEC|VAN)-(\d+)", pdf.stem)
    profile, number = (match[1], int(match[2])) if match else (None, None)
    if not match and (pdf.stem.startswith("SANTI-PRO-") or
                      ("SANTI" in pdf.parts and "PRO" in pdf.parts)):
        profile = "proprio"
    findings, labels = check_pages(pages, profile, number)
    return findings, labels, pages


def run_extraction(project: Path, spec_dir: Path, outroot: Path) -> int:
    """Esegue il vero run.sh in modalità PREFIX scrivendo in outroot."""
    env = dict(os.environ, EXTRACT_OUTROOT=str(outroot))
    relative = spec_dir.resolve().relative_to(project.resolve()).as_posix()
    result = subprocess.run(
        ["bash", str(project / "run.sh"), relative, "PREFIX"],
        cwd=project, env=env, capture_output=True, text=True,
    )
    if result.returncode != 0:
        print(result.stdout[-3000:])
        print(result.stderr[-3000:])
    return result.returncode


def verify_spec(project: Path, spec_dir: Path, keep: Path | None = None,
                records: list[dict] | None = None) -> int:
    """run.sh su una cartella temporanea, poi controllo di ogni PDF. Restituisce il codice di uscita."""
    with tempfile.TemporaryDirectory(prefix="verifica-spec-") as temp:
        outroot = keep.resolve() if keep else Path(temp)
        code = run_extraction(project, spec_dir, outroot)
        if code != 0:
            message = f"run.sh è terminato con codice {code} (dettagli su stderr)"
            print(f"ERRORE: {message}")
            if records is not None:
                records.append({"cartella": str(spec_dir), "stato": ERROR, "problemi": [
                    {"livello": ERROR, "messaggio": message}]})
            return 1
        # Solo gli estratti della cartella richiesta: i livelli superiori
        # possono estrarre altro (es. OLM nell'anno A).
        level = len(spec_dir.resolve().relative_to(project.resolve() / "spec").parts)
        pdfs = sorted(p for p in outroot.rglob("*.pdf") if len(p.relative_to(outroot).parts) == level + 1)
        if not pdfs:
            print("ERRORE: run.sh non ha prodotto alcun PDF")
            if records is not None:
                records.append({"cartella": str(spec_dir), "stato": ERROR, "problemi": [
                    {"livello": ERROR, "messaggio": "run.sh non ha prodotto alcun PDF"}]})
            return 1
        return report(pdfs, outroot, records)


def report(pdfs: list[Path], base: Path | None = None, records: list[dict] | None = None) -> int:
    worst = 0
    for pdf in pdfs:
        findings, labels, pages = verify_pdf(pdf)
        name = pdf.relative_to(base).as_posix() if base else str(pdf)
        printed = [p.printed for p in pages if p.printed is not None]
        span = f"stampate {printed[0]}-{printed[-1]}" if printed else "nessuna pagina numerata"
        errors = [f for f in findings if f.level == ERROR]
        status = "ERRORE" if errors else ("AVVISO" if findings else "OK")
        worst = max(worst, 1 if errors or findings else 0)
        print(f"{status:<7} {name}  ({len(pages)} pagine, {span})")
        if pages and pages[0].is_start:
            print(f"        {pages[0].describe()}")
        print(f"        {summarize_labels(labels) or 'nessuna etichetta di lettura'}")
        for finding in findings:
            print(f"        {finding.level}: {finding.message}")
        if records is not None:
            records.append({
                "file": name,
                "stato": status,
                "pagine": len(pages),
                "stampate": f"{printed[0]}-{printed[-1]}" if printed else None,
                "titolo": pages[0].describe() if pages and pages[0].is_start else None,
                "etichette": summarize_labels(labels),
                "problemi": [{"livello": f.level, "messaggio": f.message} for f in findings],
            })
    return worst
