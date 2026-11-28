"""Riga di comando: analizza, proponi, verifica, confronta."""

import argparse
import contextlib
import hashlib
import json
import os
import subprocess
import sys
from pathlib import Path
from typing import Callable

from . import assisted, chain, generate, naming, plan, verify
from .pages import Page, read_pdf

PROJECT = Path(__file__).resolve().parent.parent

HELP_KEYS = (
    "  [Invio] accetta   c [codice]   d [descrizione]   s salta\n"
    "  u unisci con la successiva   + aggiungi anche un cumulativo con la successiva\n"
    "  q annulla senza scrivere"
)


class Abort(Exception):
    pass


def page_range(text: str) -> tuple[int, int]:
    first, sep, last = text.partition("-")
    try:
        start, end = int(first), int(last if sep else first)
    except ValueError as exc:
        raise argparse.ArgumentTypeError("usare A-B, per esempio 11-80") from exc
    if start < 1 or end < start:
        raise argparse.ArgumentTypeError("intervallo non valido")
    return start, end


def md5sum(path: Path) -> str:
    digest = hashlib.md5()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1 << 20), b""):
            digest.update(block)
    return digest.hexdigest()


def select_range(pages: list[Page], args, default_section: str | None) -> tuple[int, int, str]:
    if args.fisiche:
        start, end = args.fisiche
        return start, min(end, len(pages)), f"fisiche {start}-{end}"
    if args.stampate:
        start, end = plan.printed_to_physical(pages, *args.stampate)
        return start, end, f"stampate {args.stampate[0]}-{args.stampate[1]}"
    name = args.sezione or default_section
    if not name:
        raise ValueError("indicare --sezione, --stampate o --fisiche")
    start, end = plan.find_section(pages, name)
    return start, end, f"sezione «{name}»"


# ---------------------------------------------------------------- analizza

def cmd_analizza(args) -> int:
    pages = read_pdf(args.pdf)
    try:
        start, end, what = select_range(pages, args, None)
    except ValueError:
        start, end, what = 1, len(pages), "intero PDF"
    selected = plan.pages_in(pages, start, end)
    print(f"{args.pdf}: {len(pages)} pagine fisiche; {what} = fisiche {start}-{end}")
    print(f"{'fis':>4} {'stamp':>5} {'delta':>5}  {'tipo':<8} contenuto")
    for page in selected:
        printed = "-" if page.printed is None else page.printed
        delta = "" if page.delta is None else page.delta
        mark = ">>" if page.is_start else "  "
        print(f"{page.phys:>4} {printed:>5} {delta:>5}  {page.kind:<8}{mark} {page.describe()[:70]}")
    print("\nSezioni del PDF:")
    for page in plan.section_pages(pages):
        print(f"  fisica {page.phys:>4}: {plan.section_name(page)}")
    problems = plan.anomalies(selected)
    if problems:
        print("\nSfasature non spiegate da pagine non numerate:")
        for problem in problems:
            print("  " + problem)
    return 0


# ---------------------------------------------------------------- proponi

def edit_loop(
    celebrations: list[plan.Celebration],
    short: str,
    model: list[naming.ModelEntry],
    interactive: bool,
    ask: Callable[[str], str] = input,
    out: Callable[[str], None] = print,
    script: dict[int, list[str]] | None = None,
) -> list[plan.Extract]:
    """Conferma/correzione delle proposte.

    script associa alla pagina fisica d'inizio di una celebrazione una lista di
    risposte già pronte (stessi comandi dell'uso interattivo): serve all'uso
    non interattivo, per esempio da parte di un agente.
    """
    extracts: list[plan.Extract] = []
    used: set[str] = set()
    items = list(celebrations)
    index = 0
    script = {key: list(value) for key, value in (script or {}).items()}

    def next_answer(prompt: str) -> str:
        queue = script.get(items[index].first.phys)
        if queue:
            answer = queue.pop(0)
            out(f"{prompt}{answer}")
            return answer
        if interactive:
            return ask(prompt)
        return ""

    def proposal_for(celebration: plan.Celebration, subtitle: bool = True) -> naming.Proposal:
        return naming.propose(
            celebration.title, celebration.subtitle if subtitle else None,
            short, model, used, len(extracts) + 1,
        )

    def read_value(arg: str, prompt: str, check: Callable[[str], bool]) -> str | None:
        value = arg.strip() or next_answer(prompt).strip()
        if not check(value):
            out("  valore non valido: usare solo lettere, cifre (e '_' nella descrizione)")
            return None
        return value

    while index < len(items):
        celebration = items[index]
        proposal = proposal_for(celebration)
        code, description = proposal.code, proposal.description
        content = celebration.content
        while True:
            out("")
            out(f"[{index + 1}/{len(items)}] {celebration.label}")
            out(f"  stampate {plan.compress([p.printed for p in content])} · "
                f"fisiche {plan.compress([p.phys for p in content])}"
                + (f" · omesse fisiche {plan.compress([p.phys for p in celebration.omitted])}"
                   if celebration.omitted else ""))
            out(f"  proposta: {code} {description}   ({proposal.origin})")
            if interactive and not script.get(celebration.first.phys):
                out(HELP_KEYS)
            answer = next_answer("> ").strip()
            command, _, arg = answer.partition(" ")
            if command == "":
                extracts.append(plan.Extract(
                    code, description, content, celebration.label, celebration.omitted, proposal.origin,
                ))
                used.add(code)
                break
            if command == "c":
                code = read_value(arg, "codice: ", naming.valid_code) or code
                proposal = naming.Proposal(code, description, "manuale")
            elif command == "d":
                description = read_value(arg, "descrizione: ", naming.valid_description) or description
                proposal = naming.Proposal(code, description, "manuale")
            elif command == "s":
                out("  saltata")
                break
            elif command == "u":
                if index + 1 >= len(items):
                    out("  non c'è una celebrazione successiva")
                    continue
                following = items.pop(index + 1)
                celebration = plan.Celebration(celebration.pages + following.pages)
                items[index] = celebration
                content = celebration.content
                proposal = proposal_for(celebration, subtitle=False)
                code, description = proposal.code, proposal.description
            elif command == "+":
                if index + 1 >= len(items):
                    out("  non c'è una celebrazione successiva")
                    continue
                combined = plan.Celebration(celebration.pages + items[index + 1].pages)
                cumulative = proposal_for(combined, subtitle=False)
                out(f"  cumulativo proposto: {cumulative.code} {cumulative.description} ({cumulative.origin})")
                c_code = read_value("", f"codice [{cumulative.code}]: ", lambda v: v == "" or naming.valid_code(v))
                c_desc = read_value("", f"descrizione [{cumulative.description}]: ",
                                    lambda v: v == "" or naming.valid_description(v))
                c_code = c_code or cumulative.code
                c_desc = c_desc or cumulative.description
                extracts.append(plan.Extract(
                    c_code, c_desc, combined.content, combined.title + " (cumulativo)", combined.omitted,
                    "cumulativo",
                ))
                used.add(c_code)
                out(f"  aggiunto {c_code} {c_desc}")
            elif command == "q":
                raise Abort()
            else:
                out("  comando non riconosciuto")
        index += 1
    return extracts


def parse_assignment(text: str) -> tuple[int, str, str]:
    """'270=02:II' -> (270, '02', 'II'); codice o descrizione possono mancare."""
    key, sep, value = text.partition("=")
    code, _, description = value.partition(":")
    if not sep or not key.strip().isdigit():
        raise argparse.ArgumentTypeError("usare FISICA=CODICE:DESCRIZIONE, es. 270=02:II")
    if code and not naming.valid_code(code):
        raise argparse.ArgumentTypeError(f"codice non valido: {code}")
    if description and not naming.valid_description(description):
        raise argparse.ArgumentTypeError(f"descrizione non valida: {description}")
    return int(key), code, description


def build_script(args) -> dict[int, list[str]]:
    """Traduce le opzioni non interattive nei comandi del ciclo di conferma."""
    script: dict[int, list[str]] = {}
    for phys, code, description in args.cumulativo or []:
        script.setdefault(phys, []).extend(["+", code, description])
    for phys in args.unisci or []:
        script.setdefault(phys, []).append("u")
    for phys, code, description in args.correggi or []:
        if code:
            script.setdefault(phys, []).append(f"c {code}")
        if description:
            script.setdefault(phys, []).append(f"d {description}")
    for phys in args.salta or []:
        script.setdefault(phys, []).append("s")
    return script


def cmd_proponi(args) -> int:
    if not args.json:
        return _proponi(args, {})
    result: dict = {}
    with contextlib.redirect_stdout(sys.stderr):
        code = _proponi(args, result)
    result["esito"] = code
    print(json.dumps(result, ensure_ascii=False, indent=2))
    return code


def _proponi(args, result: dict) -> int:
    def fail(message: str, code: int = 2) -> int:
        result["errore"] = message
        print(f"ERRORE: {message}")
        return code

    target = args.cartella.resolve()
    if args.pdf:
        try:
            context = chain.inspect(PROJECT, target)
        except ValueError as exc:
            return fail(str(exc))
        if context.md5 and not args.ignora_md5:
            actual = md5sum(args.pdf)
            if actual != context.md5:
                return fail(f"{args.pdf} ha MD5 {actual}, ma gli exec.sh superiori vincolano {context.md5}: "
                            "le pagine non corrisponderebbero a quelle usate da run.sh (--ignora-md5 per forzare)")

    options = generate.Options(
        sezione=args.sezione, stampate=args.stampate, fisiche=args.fisiche, short=args.short,
        model_files=[args.modello.resolve() / "exec.sh"] if args.modello else naming.sibling_models(target),
        script=build_script(args), pdf=args.pdf,
    )
    interactive = sys.stdin.isatty() and not args.si and not args.json

    def edit(celebrations, short, model, script):
        return edit_loop(celebrations, short, model, interactive, script=script)

    try:
        made = generate.generate(PROJECT, target, options, edit, pages_for=read_pdf)
    except generate.GenerationError as exc:
        return fail(str(exc), exc.code)
    except (Abort, EOFError, KeyboardInterrupt):
        print("\nannullato: nessun file scritto")
        return 1

    context = made.context
    result.update({
        "cartella": context.relative,
        "pdf": made.pdf.name,
        "short": made.short,
        "thislevel": context.level,
        "intervallo": {"descrizione": made.range_text, "fisiche": f"{made.first}-{made.last}"},
        "non_assegnate": plan.compress([p.phys for p in made.unassigned]),
        "avvertenze_non_estratte": [
            {"fisiche": plan.compress([p.phys for p in n.pages]), "titolo": n.label} for n in made.notices
        ],
        "modello": generate._relative(made.model, PROJECT) if made.model else None,
        "estratti": [item.as_dict() for item in made.extracts],
        "modello_non_usato": [f"{e.code} {e.description}" for e in made.leftovers],
        "avvisi": made.warnings,
        "exec_sh": made.text,
    })
    text = made.text

    if args.stdout:
        if not args.json:
            print("\n" + text)
        return 0
    exec_sh = target / "exec.sh"
    if exec_sh.exists() and not args.sovrascrivi:
        if not args.json:
            print("\n" + text)
        return fail(f"{exec_sh.relative_to(PROJECT)} esiste già; "
                    "usare --sovrascrivi (copia di sicurezza in exec.sh~) o --stdout", 1)
    target.mkdir(parents=True, exist_ok=True)
    if exec_sh.exists():
        exec_sh.replace(target / "exec.sh~")
    exec_sh.write_text(text, encoding="utf-8")
    result["scritto"] = exec_sh.relative_to(PROJECT).as_posix()
    print(f"\nscritto {result['scritto']}")
    marker = target / "final"
    if not args.senza_final and not marker.exists():
        marker.touch()
        print(f"creato il marcatore {marker.relative_to(PROJECT)} (foglia per run_all.sh)")
    check = subprocess.run(["bash", "-n", str(exec_sh)], capture_output=True, text=True)
    if check.returncode != 0:
        return fail(f"bash -n: {check.stderr.strip()}", 1)
    print(f"Prossimo passo: python3 genera_spec.py verifica {context.relative}")
    return 0


# ---------------------------------------------------------------- verifica

def cmd_verifica(args) -> int:
    if not args.file and not args.cartella:
        print("ERRORE: indicare una cartella di spec/ oppure --file")
        return 2
    records: list[dict] = []
    with contextlib.redirect_stdout(sys.stderr) if args.json else contextlib.nullcontext():
        if args.file:
            code = verify.report(args.file, records=records)
        else:
            code = 0
            for directory in args.cartella:
                print(f"=== {directory}")
                code = max(code, verify.verify_spec(PROJECT, directory, args.conserva, records))
    if args.json:
        print(json.dumps({"esito": code, "estratti": records}, ensure_ascii=False, indent=2))
    return code


# ---------------------------------------------------------------- confronta

COMPARISON_TITLES = {
    "output_vs_attuale": "output/ rispetto a quanto produce oggi spec/ (estratti obsoleti o in più)",
    "attuale_vs_assistito": "spec/ attuale rispetto ad assisted/ (sinistra = attuale, destra = assistito)",
    "output_vs_assistito": "output/ rispetto ad assisted/ (sinistra = output, destra = assistito)",
}


def normalize_leaf(text: str) -> str:
    path = Path(text)
    if path.is_absolute():
        path = path.resolve().relative_to(PROJECT)
    rel = path.as_posix().strip("/")
    for prefix in ("assisted/spec/", "spec/"):
        if rel.startswith(prefix):
            rel = rel[len(prefix):]
    return rel


def cmd_confronta(args) -> int:
    report: dict = {}
    with contextlib.redirect_stdout(sys.stderr) if args.json else contextlib.nullcontext():
        code = _confronta(args, report)
    report["esito"] = code
    assisted_root = PROJECT / "assisted"
    if assisted_root.is_dir():
        (assisted_root / "rapporto.json").write_text(
            json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    if args.json:
        print(json.dumps(report, ensure_ascii=False, indent=2))
    return code


def _confronta(args, report: dict) -> int:
    assisted_root = PROJECT / "assisted"
    assisted_root.mkdir(exist_ok=True)
    decisions_path = args.decisioni or assisted_root / "decisioni.json"
    try:
        decisions, excluded = assisted.load_decisions(decisions_path)
    except (assisted.DecisionError, ValueError) as exc:
        report["errore"] = f"{decisions_path}: {exc}"
        print(f"ERRORE: {report['errore']}")
        return 2
    pages_for = generate.PdfCache()
    leaves = [leaf for leaf in assisted.discover_leaves(PROJECT, pages_for) if leaf.rel not in excluded]
    if args.solo:
        wanted = {normalize_leaf(item) for item in args.solo}
        unknown = wanted - {leaf.rel for leaf in leaves}
        if unknown:
            report["errore"] = f"cartelle sconosciute: {sorted(unknown)}"
            print(f"ERRORE: {report['errore']}")
            return 2
        leaves = [leaf for leaf in leaves if leaf.rel in wanted]
    unknown_decisions = set(decisions) - {leaf.rel for leaf in leaves}
    if unknown_decisions and not args.solo:
        print(f"ATTENZIONE: decisioni per cartelle non trovate: {sorted(unknown_decisions)}")

    def edit(celebrations, short, model, script):
        return edit_loop(celebrations, short, model, False, out=lambda *_: None, script=script)

    mode = "senza modello" if args.senza_modello else "con modello (codici e descrizioni da spec/)"
    print(f"Genero assisted/spec, {mode}, da {decisions_path.relative_to(PROJECT) if decisions_path.is_relative_to(PROJECT) else decisions_path}")
    assisted.build_spec(PROJECT, assisted_root, leaves, decisions, not args.senza_modello, edit, pages_for)
    report["modalita"] = mode
    report["cartelle"] = [leaf.as_dict() for leaf in leaves]
    failed = False
    for leaf in leaves:
        state = "ERRORE" if leaf.error else f"{len(leaf.extracts):>3} estratti"
        print(f"  {leaf.state:<9} {state:<12} {leaf.rel}")
        if leaf.error:
            failed = True
            print(f"            {leaf.error}")
        for warning in leaf.warnings:
            print(f"            ATTENZIONE: {warning}")
    if args.senza_estrazione:
        return 1 if failed else 0

    built = [leaf for leaf in leaves if not leaf.error]
    preview_dirs = {leaf.output_dir for leaf in built if leaf.state != "esistente"}
    dirs = {leaf.output_dir for leaf in built} if args.solo else None

    print("Estraggo con run.sh in assisted/output ...")
    codes, reused = assisted.extract(
        PROJECT, assisted_root / "spec", {leaf.rel: leaf.output_dir for leaf in built},
        assisted_root / "output", args.paralleli, args.da_capo)
    report["run_sh"] = {"assisted/output": codes}
    report["riusate"] = {"assisted/output": reused}
    if reused:
        print(f"   {len(reused)} foglie invariate riusate, {len(codes)} estratte")
    if not args.senza_attuale:
        print("Estraggo con run.sh l'attuale spec/ in assisted/attuale ...")
        current = {}
        for leaf in leaves:
            if leaf.state == "esistente":
                target = PROJECT / "spec" / leaf.rel
                current[leaf.rel] = assisted.output_dir(PROJECT, target, chain.existing_short(target) or "")
        codes_now, reused_now = assisted.extract(
            PROJECT, PROJECT / "spec", current, assisted_root / "attuale", args.paralleli, args.da_capo)
        report["run_sh"]["assisted/attuale"] = codes_now
        report["riusate"]["assisted/attuale"] = reused_now
        if reused_now:
            print(f"   {len(reused_now)} foglie invariate riusate, {len(codes_now)} estratte")
    for tree, tree_codes in report["run_sh"].items():
        for name, rc in tree_codes.items():
            if rc != 0:
                failed = True
                print(f"ERRORE: run.sh {tree}/{name} terminato con codice {rc}")

    cache: dict = {}
    comparisons = {}
    if args.senza_attuale:
        comparisons["output_vs_assistito"] = assisted.compare(
            PROJECT / "output", assisted_root / "output", dirs, cache)
    else:
        comparisons["output_vs_attuale"] = assisted.compare(
            PROJECT / "output", assisted_root / "attuale", dirs, cache)
        comparisons["attuale_vs_assistito"] = assisted.compare(
            assisted_root / "attuale", assisted_root / "output", dirs, cache)
    differences = False
    for key, records in comparisons.items():
        for record in records:
            if record["file"].rpartition("/")[0] in preview_dirs:
                record["anteprima"] = True
        counts: dict[str, int] = {}
        for record in records:
            counts[record["stato"]] = counts.get(record["stato"], 0) + 1
        print(f"\n== {COMPARISON_TITLES[key]}")
        print("   " + ", ".join(f"{k}: {v}" for k, v in sorted(counts.items())))
        previews = [r for r in records if r.get("anteprima") and r["stato"] == "solo_destra"]
        if previews:
            print(f"   anteprima di cartelle non ancora in spec/: {len(previews)} estratti")
        for record in records:
            if record["stato"] == "uguale" or (record.get("anteprima") and record["stato"] == "solo_destra"):
                continue
            differences = True
            detail = {
                "diverso": lambda r: f"{r['sinistra']}  →  {r['destra']}",
                "rinominato": lambda r: f"→ {r['destra_nome']}",
                "solo_sinistra": lambda r: r["sinistra"],
                "solo_destra": lambda r: r["destra"],
            }[record["stato"]](record)
            print(f"   {record['stato']:<13} {record['file']}  {detail}")
    report["confronti"] = comparisons

    # Solo le cartelle delle foglie: i livelli superiori estraggono anche altro (OLM).
    checks = assisted.check_tree(assisted_root / "output", {leaf.output_dir for leaf in built})
    report["verifica_assistito"] = checks
    print(f"\n== verifica degli estratti di assisted/output: {len(checks)} con avvisi o errori")
    for record in checks:
        print(f"   {record['stato']:<7} {record['file']}")
        for problem in record["problemi"]:
            print(f"           {problem}")
    print(f"\nRapporto completo: assisted/rapporto.json")
    return 1 if failed or differences or checks else 0


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="genera_spec.py",
        description="Assistente per scrivere gli exec.sh di spec/ a partire dal PDF del lezionario.",
    )
    sub = parser.add_subparsers(dest="comando", required=True)

    def add_range(p):
        group = p.add_mutually_exclusive_group()
        group.add_argument("--sezione", help="titolo della sezione nel PDF, es. «TEMPO DI NATALE»")
        group.add_argument("--stampate", type=page_range, metavar="A-B", help="pagine stampate nel lezionario")
        group.add_argument("--fisiche", type=page_range, metavar="A-B", help="pagine fisiche del PDF")

    analyze = sub.add_parser("analizza", help="tabella pagina fisica/stampata/DELTA/tipo")
    analyze.add_argument("pdf", type=Path)
    add_range(analyze)
    analyze.set_defaults(func=cmd_analizza)

    propose = sub.add_parser("proponi", help="propone e scrive l'exec.sh di una cartella di spec/")
    propose.add_argument("cartella", type=Path, help="es. spec/DOMENICALE_E_FESTIVO/ANNO_B/TEMPO_DI_NATALE")
    propose.add_argument("--pdf", type=Path, help="default: <MD5>.pdf indicato dagli exec.sh superiori")
    add_range(propose)
    propose.add_argument("--modello", type=Path, help="cartella di spec/ da cui prendere codici e descrizioni")
    propose.add_argument("--short", help="valore di SHORT, se non deducibile dal nome della cartella")
    propose.add_argument("--si", action="store_true", help="accetta tutte le proposte senza domande")
    propose.add_argument("--stdout", action="store_true", help="stampa senza scrivere file")
    propose.add_argument("--sovrascrivi", action="store_true", help="sostituisce un exec.sh esistente")
    propose.add_argument("--senza-final", action="store_true", help="non creare il marcatore final")
    propose.add_argument("--ignora-md5", action="store_true", help="accetta un --pdf con MD5 diverso")
    agent = propose.add_argument_group(
        "uso non interattivo",
        "FISICA è la pagina fisica d'inizio della celebrazione, come riportata dalla proposta",
    )
    agent.add_argument("--correggi", type=parse_assignment, action="append", metavar="FISICA=COD:DESCR",
                       help="cambia codice e/o descrizione (una parte può essere vuota)")
    agent.add_argument("--salta", type=int, action="append", metavar="FISICA", help="non estrarre")
    agent.add_argument("--unisci", type=int, action="append", metavar="FISICA",
                       help="unisce con la celebrazione successiva in un solo estratto")
    agent.add_argument("--cumulativo", type=parse_assignment, action="append", metavar="FISICA=COD:DESCR",
                       help="aggiunge un estratto con questa e la successiva, mantenendo i singoli")
    agent.add_argument("--json", action="store_true",
                       help="risultato in JSON su stdout, messaggi su stderr; implica nessuna domanda")
    propose.set_defaults(func=cmd_proponi)

    check = sub.add_parser("verifica", help="esegue run.sh in una cartella temporanea e controlla i PDF")
    check.add_argument("cartella", type=Path, nargs="*")
    check.add_argument("--file", type=Path, nargs="+", help="controlla PDF già estratti invece di eseguire run.sh")
    check.add_argument("--conserva", type=Path, help="scrive gli estratti qui invece che in una cartella temporanea")
    check.add_argument("--json", action="store_true", help="risultato in JSON su stdout, messaggi su stderr")
    check.set_defaults(func=cmd_verifica)

    compare = sub.add_parser(
        "confronta",
        help="rigenera assisted/spec e assisted/output dal PDF e li confronta con spec/ e output/",
    )
    compare.add_argument("--decisioni", type=Path, help="default: assisted/decisioni.json")
    compare.add_argument("--senza-modello", action="store_true",
                         help="non prendere codici e descrizioni da spec/: misura anche i nomi proposti")
    compare.add_argument("--solo", nargs="+", metavar="CARTELLA", help="limita a queste foglie di spec/")
    compare.add_argument("--senza-attuale", action="store_true",
                         help="non rigenerare l'attuale spec/: confronta output/ direttamente con assisted/")
    compare.add_argument("--senza-estrazione", action="store_true", help="genera solo assisted/spec")
    compare.add_argument("--da-capo", action="store_true",
                         help="ignora la cache e rigenera tutti gli estratti di assisted/")
    compare.add_argument("--paralleli", type=int, default=os.cpu_count() or 1, metavar="N",
                         help="esecuzioni di run.sh in parallelo (default: numero di CPU)")
    compare.add_argument("--json", action="store_true", help="rapporto JSON su stdout, messaggi su stderr")
    compare.set_defaults(func=cmd_confronta)
    return parser


def main(argv: list[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    return args.func(args)
