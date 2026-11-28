"""Lettura delle pagine del lezionario.

La numerazione stampata non coincide con quella fisica del PDF: prima delle
letture ci sono pagine introduttive e fra le celebrazioni compaiono figure
artistiche, di solito accompagnate da una pagina bianca, che non sono numerate
nel lezionario ma occupano pagine fisiche. Qui si ricava, per ogni pagina
fisica, il numero stampato (se esiste) e il tipo di pagina.

Fonti del numero stampato, in ordine: l'ultima riga della pagina (piede) e
l'intestazione tipografica «... Pagina N» che pdftotext estrae dai PDF CEI.
Una pagina senza alcun testo è una figura o una bianca non numerata.
"""

import re
import subprocess
from dataclasses import dataclass
from pathlib import Path

CONTENT = "TESTO"          # pagina numerata con testo: da estrarre
BLANK = "BIANCA"           # numerata ma senza testo: da omettere
FIGURE = "FIGURA"          # nessun testo né numero: figura o bianca non numerata
SECTION = "SEZIONE"        # titolo di sezione (es. TEMPO DI AVVENTO)
OTHER = "ALTRO"            # testo senza numero nel piede: da controllare a mano

HEADER_RE = re.compile(r"^\s*\S.*?\s+Pagina\s+(?P<num>\d+)\s*$")
COLUMN_SPLIT = re.compile(r"\s{3,}")
DOT_LEADER = re.compile(r"(?:\.\s?){4,}")

# Etichette delle parti della liturgia della Parola (prima colonna, maiuscolo).
READING_LABEL = re.compile(
    r"(?:\d+\.\s*)?(?:(?:PRIMA|SECONDA|TERZA|QUARTA|QUINTA|SESTA|SETTIMA)\s+)?LETTURA"
    r"|SALMO(?:\s+RESPONSORIALE)?|CANTICO|CANTO AL VANGELO|SEQUENZA|VANGELO|EPISTOLA"
)
# Altre righe maiuscole che non fanno parte del titolo della celebrazione.
OTHER_LABEL = re.compile(r"ACCLAMAZIONE.*|.*PROCESSIONE.*|OPPURE|ANTIFONA.*")

END_OF_GOSPEL = re.compile(r"Parola del Signore", re.IGNORECASE)


def is_upper(text: str) -> bool:
    letters = [char for char in text if char.isalpha()]
    return len(letters) >= 2 and all(char.isupper() for char in letters)


def columns(line: str) -> list[str]:
    return [part for part in COLUMN_SPLIT.split(line.strip()) if part]


@dataclass(frozen=True)
class Page:
    phys: int                      # posizione nel PDF, da 1
    printed: int | None            # numero stampato nel lezionario
    kind: str
    body: tuple[str, ...]          # righe senza intestazione tipografica e piede
    head: tuple[str, ...] = ()     # righe del titolo maiuscolo iniziale
    subtitle: str | None = None    # es. «Alla Messa della notte»
    warnings: tuple[str, ...] = ()
    footer: bool = False           # numero letto dal piede (più affidabile dell'intestazione)

    @property
    def delta(self) -> int | None:
        return None if self.printed is None else self.phys - self.printed

    @property
    def title(self) -> str:
        return " ".join(" ".join(self.head).split())

    @property
    def is_start(self) -> bool:
        """Prima pagina di una celebrazione: titolo maiuscolo di almeno due righe."""
        return self.kind == CONTENT and self.printed is not None and len(self.head) >= 2

    @property
    def labels(self) -> tuple[str, ...]:
        found = []
        for line in self.body:
            cols = columns(line)
            if cols and READING_LABEL.fullmatch(cols[0]):
                found.append(re.sub(r"^\d+\.\s*", "", cols[0]))
        return tuple(found)

    def describe(self) -> str:
        if self.is_start:
            return self.title + (f" — {self.subtitle}" if self.subtitle else "")
        for line in self.body:
            if line.strip():
                return " ".join(line.split())
        return ""


def _head(body: list[str]) -> tuple[str, ...]:
    head = []
    for line in body:
        if DOT_LEADER.search(line):        # indice
            return ()
        cols = columns(line)
        if not cols or READING_LABEL.fullmatch(cols[0]) or OTHER_LABEL.fullmatch(cols[0]):
            break
        if not is_upper(cols[0]):
            break
        head.append(" ".join(col for col in cols if is_upper(col)))
    return tuple(head)


def _subtitle(body: list[str]) -> str | None:
    for index, line in enumerate(body[:10]):
        for col in columns(line):
            if re.match(r"(?:Alla )?Messa\b|Veglia\b", col):
                text = col
                if index + 1 < len(body):
                    following = columns(body[index + 1])
                    if following and re.match(r"[a-z«]", following[-1]):
                        text += " " + following[-1]
                return text
    return None


def parse_page(phys: int, text: str) -> Page:
    lines = [line.rstrip() for line in text.splitlines() if line.strip()]
    if not lines:
        return Page(phys, None, FIGURE, ())
    header_num = None
    match = HEADER_RE.match(lines[0])
    if match:
        header_num = int(match["num"])
        lines = lines[1:]
    footer_num = None
    if lines and lines[-1].strip().isdigit():
        footer_num = int(lines[-1].strip())
        lines = lines[:-1]
    warnings = []
    if header_num is not None and footer_num is not None and header_num != footer_num:
        warnings.append(f"intestazione «Pagina {header_num}» diversa dal piede {footer_num}")
    printed = footer_num if footer_num is not None else header_num
    if not lines:
        kind = BLANK if printed is not None else FIGURE
        return Page(phys, printed, kind, (), warnings=tuple(warnings))
    if footer_num is None:
        if len(lines) <= 8 and all(is_upper(columns(line)[0]) for line in lines):
            kind = SECTION
        else:
            kind = OTHER
        return Page(phys, printed, kind, tuple(lines), warnings=tuple(warnings))
    return Page(
        phys, printed, CONTENT, tuple(lines),
        head=_head(lines), subtitle=_subtitle(lines), warnings=tuple(warnings), footer=True,
    )


def parse_pages(texts: list[str]) -> list[Page]:
    return [parse_page(index, text) for index, text in enumerate(texts, start=1)]


def pdf_texts(pdf: Path) -> list[str]:
    """Testo di ogni pagina fisica (pdftotext -layout, separatore form feed)."""
    try:
        result = subprocess.run(
            ["pdftotext", "-layout", str(pdf), "-"],
            check=True, capture_output=True, text=True,
        )
    except FileNotFoundError as exc:
        raise SystemExit("pdftotext non trovato: installare poppler-utils") from exc
    except subprocess.CalledProcessError as exc:
        raise SystemExit(f"pdftotext ha fallito su {pdf}: {exc.stderr.strip()}") from exc
    texts = result.stdout.split("\f")
    if texts and not texts[-1].strip():
        texts.pop()
    return texts


def read_pdf(pdf: Path) -> list[Page]:
    return parse_pages(pdf_texts(pdf))
