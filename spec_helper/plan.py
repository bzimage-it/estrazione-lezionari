"""Dalle pagine alle chiamate extract, con gestione esplicita di DELTA.

Convenzione di run.sh: ogni numero di una specifica viene sommato a DELTA per
ottenere la pagina fisica. Si imposta DELTA = fisica - stampata sulla prima
pagina di ogni estratto e lo si riscrive solo quando cambia. Se dentro un
estratto ci sono figure non numerate, gli intervalli successivi restano nello
stesso DELTA (quindi non coincidono più con i numeri stampati): un commento
riporta sempre le pagine stampate e fisiche effettive.
"""

from dataclasses import dataclass, field

from .pages import CONTENT, FIGURE, SECTION, Page
from .naming import tokens


@dataclass
class Celebration:
    pages: list[Page]                      # tutte le pagine fisiche dell'intervallo

    @property
    def first(self) -> Page:
        return self.pages[0]

    @property
    def title(self) -> str:
        return self.first.title

    @property
    def subtitle(self) -> str | None:
        return self.first.subtitle

    @property
    def content(self) -> list[Page]:
        return [page for page in self.pages if page.kind == CONTENT]

    @property
    def omitted(self) -> list[Page]:
        return [page for page in self.pages if page.kind != CONTENT]

    @property
    def label(self) -> str:
        return self.title + (f" — {self.subtitle}" if self.subtitle else "")


@dataclass
class Extract:
    code: str
    description: str
    pages: list[Page]                      # solo pagine da estrarre, in ordine
    label: str = ""
    omitted: list[Page] = field(default_factory=list)
    origin: str = ""                       # da dove viene la proposta di nome

    def as_dict(self) -> dict:
        return {
            "fisica_inizio": self.pages[0].phys if self.pages else None,
            "titolo": self.label,
            "codice": self.code,
            "descrizione": self.description,
            "origine": self.origin,
            "stampate": compress([p.printed for p in self.pages]),
            "fisiche": compress([p.phys for p in self.pages]),
            "omesse": compress([p.phys for p in self.omitted]),
        }


def compress(numbers: list[int]) -> str:
    """[11, 12, 15, 16, 17] -> '11-12 15-17'."""
    parts = []
    start = previous = None
    for number in numbers:
        if previous is not None and number == previous + 1:
            previous = number
            continue
        if start is not None:
            parts.append(str(start) if start == previous else f"{start}-{previous}")
        start = previous = number
    if start is not None:
        parts.append(str(start) if start == previous else f"{start}-{previous}")
    return " ".join(parts)


def section_pages(pages: list[Page]) -> list[Page]:
    return [page for page in pages if page.kind == SECTION]


def section_name(page: Page) -> str:
    return " ".join(" ".join(page.body).split())


def find_section(pages: list[Page], name: str) -> tuple[int, int]:
    """Intervallo fisico (estremi inclusi) fra la pagina di sezione e la successiva."""
    wanted = tokens(name.replace("_", " "))
    sections = section_pages(pages)
    best = None
    for index, page in enumerate(sections):
        found = tokens(section_name(page))
        if not found or not wanted:
            continue
        score = len(found & wanted) / len(found | wanted)
        if best is None or score > best[0]:
            best = (score, index)
    if best is None or best[0] < 0.6:
        names = ", ".join(f"{section_name(p)} (fisica {p.phys})" for p in sections)
        raise ValueError(f"sezione «{name}» non trovata; sezioni del PDF: {names}")
    index = best[1]
    start = sections[index].phys + 1
    end = sections[index + 1].phys - 1 if index + 1 < len(sections) else pages[-1].phys
    return start, end


def segment(pages: list[Page]) -> tuple[list[Celebration], list[Page]]:
    """Divide l'intervallo in celebrazioni; restituisce anche le pagine iniziali non assegnate."""
    celebrations: list[Celebration] = []
    unassigned: list[Page] = []
    for page in pages:
        if page.is_start:
            celebrations.append(Celebration([page]))
        elif celebrations:
            celebrations[-1].pages.append(page)
        else:
            unassigned.append(page)
    return celebrations, unassigned


def split_notices(celebrations: list[Celebration]) -> tuple[list[Celebration], list[Celebration]]:
    """Separa le pagine di avvertenze (titolo maiuscolo ma nessuna lettura)."""
    kept, notices = [], []
    for celebration in celebrations:
        if any(page.labels for page in celebration.content):
            kept.append(celebration)
        else:
            notices.append(celebration)
    return kept, notices


def anomalies(pages: list[Page]) -> list[str]:
    """Sfasature fra numeri nel piede non spiegate da pagine fisiche non numerate.

    Le pagine numerate solo dall'intestazione tipografica (bianche, sezioni)
    contano come pagine numerate, ma il loro numero non viene confrontato:
    in alcuni PDF quell'intestazione è sbagliata.
    """
    problems = []
    previous = None
    figures = 0
    for page in pages:
        problems.extend(f"fisica {page.phys}: {w}" for w in page.warnings)
        if page.kind == FIGURE:
            figures += 1
            continue
        if not page.footer:
            continue
        if previous is not None:
            expected = previous.printed + (page.phys - previous.phys) - figures
            if page.printed != expected:
                problems.append(
                    f"fisica {page.phys}: stampata {page.printed}, attesa {expected} "
                    f"(dopo la fisica {previous.phys} = stampata {previous.printed}); "
                    "verificare sul PDF"
                )
        previous = page
        figures = 0
    return problems


def render_extracts(extracts: list[Extract]) -> str:
    lines: list[str] = []
    delta = None
    for item in extracts:
        if not item.pages:
            continue
        first = item.pages[0]
        lines.append("")
        lines.append(f"# {item.label or item.description}")
        printed = compress([page.printed for page in item.pages])
        physical = compress([page.phys for page in item.pages])
        note = f"# stampate {printed}; fisiche {physical}"
        if item.omitted:
            skipped = compress([page.phys for page in item.omitted])
            kinds = sorted({page.kind.lower() for page in item.omitted})
            note += f"; omesse fisiche {skipped} ({'/'.join(kinds)})"
        lines.append(note)
        if first.delta != delta:
            delta = first.delta
            lines.append(f"DELTA=$(({first.phys}-{first.printed}))")
        spec = compress([page.phys - delta for page in item.pages])
        lines.append(f"extract {spec} {item.code} {item.description}")
    return "\n".join(lines) + "\n"


def pages_in(pages: list[Page], start: int, end: int) -> list[Page]:
    return [page for page in pages if start <= page.phys <= end]


def printed_to_physical(pages: list[Page], first: int, last: int) -> tuple[int, int]:
    numbered = [page for page in pages if page.printed is not None]
    try:
        start = min(p.phys for p in numbered if p.printed == first)
        end = max(p.phys for p in numbered if p.printed == last)
    except ValueError as exc:
        raise ValueError(f"pagine stampate {first}-{last} non trovate nel PDF") from exc
    # Comprende le pagine non numerate subito dopo l'ultima numerata.
    while end < len(pages) and pages[end].printed is None and pages[end].kind == FIGURE:
        end += 1
    return start, end
