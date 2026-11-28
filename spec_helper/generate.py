"""Nucleo condiviso da «proponi» e «confronta»: dalla cartella di spec/ al testo di exec.sh."""

from dataclasses import dataclass, field
from datetime import date
from pathlib import Path
from typing import Callable

from . import chain, naming, plan
from .pages import Page, read_pdf


class GenerationError(Exception):
    def __init__(self, message: str, code: int = 2):
        super().__init__(message)
        self.code = code


@dataclass
class Options:
    sezione: str | None = None
    stampate: tuple[int, int] | None = None
    fisiche: tuple[int, int] | None = None
    short: str | None = None
    model_files: list[Path] = field(default_factory=list)   # il primo esistente vince
    script: dict[int, list[str]] = field(default_factory=dict)
    pdf: Path | None = None


@dataclass
class Generated:
    context: chain.SpecContext
    pdf: Path
    short: str
    range_text: str
    first: int
    last: int
    extracts: list[plan.Extract]
    unassigned: list[Page]
    notices: list[plan.Celebration]
    warnings: list[str]
    model: Path | None
    leftovers: list[naming.ModelEntry]
    text: str


class PdfCache:
    def __init__(self):
        self._pages: dict[Path, list[Page]] = {}

    def __call__(self, pdf: Path) -> list[Page]:
        key = pdf.resolve()
        if key not in self._pages:
            self._pages[key] = read_pdf(key)
        return self._pages[key]


def select_range(pages: list[Page], options: Options, default_section: str | None) -> tuple[int, int, str]:
    if options.fisiche:
        start, end = options.fisiche
        return start, min(end, len(pages)), f"fisiche {start}-{end}"
    if options.stampate:
        start, end = plan.printed_to_physical(pages, *options.stampate)
        return start, end, f"stampate {options.stampate[0]}-{options.stampate[1]}"
    name = options.sezione or default_section
    if not name:
        raise ValueError("indicare --sezione, --stampate o --fisiche")
    start, end = plan.find_section(pages, name)
    return start, end, f"sezione «{name}»"


def generate(
    project: Path,
    target: Path,
    options: Options,
    edit: Callable[..., list[plan.Extract]],
    pages_for: Callable[[Path], list[Page]] = read_pdf,
    out: Callable[[str], None] = print,
) -> Generated:
    """target è il percorso della cartella in spec/ (anche non ancora esistente).

    edit è il ciclo di conferma (cli.edit_loop o equivalente non interattivo).
    """
    warnings: list[str] = []

    def warn(message: str) -> None:
        warnings.append(message)
        out(f"ATTENZIONE: {message}")

    try:
        context = chain.inspect(project, target)
    except ValueError as exc:
        raise GenerationError(str(exc)) from exc
    for problem in context.problems:
        warn(problem)

    pdf = options.pdf or context.master_pdf
    if pdf is None or not pdf.is_file():
        raise GenerationError(f"PDF del lezionario non trovato ({pdf}); usare --pdf o eseguire prima "
                              "run.sh su un livello superiore per scaricarlo")
    # Il volume dei Santi contiene anche letture singole e titoli misti:
    # non applicare a queste foglie le euristiche delle Messe DF/Feriali.
    from . import saints
    if context.md5 == saints.MD5:
        try:
            return saints.generate(context, pdf, pages_for(pdf), options)
        except ValueError as exc:
            raise GenerationError(str(exc)) from exc
    short = options.short or chain.existing_short(target) or naming.SEASON_SHORT.get(target.name)
    if not short:
        raise GenerationError("impossibile dedurre SHORT dal nome della cartella: indicare --short")

    pages = pages_for(pdf)
    try:
        first, last, range_text = select_range(pages, options, target.name)
    except ValueError as exc:
        raise GenerationError(str(exc)) from exc
    selected = plan.pages_in(pages, first, last)
    celebrations, unassigned = plan.segment(selected)
    celebrations, notices = plan.split_notices(celebrations)
    out(f"PDF {pdf.name}; {range_text} = fisiche {first}-{last}; {len(celebrations)} celebrazioni trovate")
    if unassigned:
        out(f"Pagine prima della prima celebrazione, non assegnate: fisiche "
            f"{plan.compress([p.phys for p in unassigned])}")
    for notice in notices:
        out(f"Pagine senza letture, non estratte (avvertenze?): fisiche "
            f"{plan.compress([p.phys for p in notice.pages])} «{notice.label}»")
    for problem in plan.anomalies(selected):
        warn(problem)
    if not celebrations:
        raise GenerationError("nessuna celebrazione riconosciuta; controllare con il comando analizza")

    starts = {c.first.phys for c in celebrations}
    unknown = sorted(set(options.script) - starts)
    if unknown:
        raise GenerationError(f"pagine fisiche {unknown} non sono l'inizio di una celebrazione; "
                              f"inizi riconosciuti: {sorted(starts)}")

    model: list[naming.ModelEntry] = []
    model_path = None
    for model_file in options.model_files:
        if model_file.is_file():
            model = naming.parse_model(model_file.read_text(encoding="utf-8"))
            model_path = model_file
            out(f"Modello per codici e descrizioni: {_relative(model_file, project)} ({len(model)} estratti)")
            break

    extracts = edit(celebrations, short, model, script=options.script)

    used = {item.code for item in extracts}
    leftovers = [entry for entry in model if entry.code not in used]
    if leftovers:
        out("Estratti del modello senza corrispondente (cumulativi o celebrazioni non riconosciute):")
        for entry in leftovers:
            out(f"  {entry.code} {entry.description}")
    seen: dict[str, str] = {}
    for item in extracts:
        if item.code in seen and seen[item.code] != item.description:
            warn(f"codice {item.code} usato per descrizioni diverse: genera_wa.py lo segnalerà come ambiguo")
        seen[item.code] = item.description

    note = (f"Generato con genera_spec.py il {date.today().isoformat()} da {pdf.name}, "
            f"{range_text}. Verificare con: python3 genera_spec.py verifica {context.relative}")
    text = chain.render_header(short, context.level, note) + plan.render_extracts(extracts)
    return Generated(context, pdf, short, range_text, first, last, extracts, unassigned, notices,
                     warnings, model_path, leftovers, text)


def _relative(path: Path, project: Path) -> str:
    try:
        return path.resolve().relative_to(project.resolve()).as_posix()
    except ValueError:
        return str(path)
