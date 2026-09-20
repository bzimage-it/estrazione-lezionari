"""Associazione celebrazione -> identificatore -> PDF già presente in output.

Non legge né esegue spec/ o run.sh. Le convenzioni sono quelle di extract:
DF/<ciclo>/<tempo>/[DF-<ciclo>-<tempo>-]<codice>-<descrizione>.pdf.
Non usa somiglianze vaghe fra titoli e nomi dei file.
"""

import re
import unicodedata
from dataclasses import dataclass
from datetime import date, timedelta
from pathlib import Path
from urllib.parse import quote

from .models import Celebration, MessageError


def normalized(text: str) -> str:
    text = unicodedata.normalize("NFKD", text)
    text = "".join(char for char in text if not unicodedata.combining(char))
    return re.sub(r"[^A-Z0-9]+", " ", text.upper()).strip()


def cycle_for(day: date, title: str) -> str:
    explicit = re.search(r"\bANNO ([ABC])\b", normalized(title))
    if explicit:
        return explicit[1]
    # Prima domenica di Avvento: domenica compresa fra 27/11 e 03/12.
    start = date(day.year, 11, 27)
    advent = start + timedelta(days=(6 - start.weekday()) % 7)
    liturgical_year = day.year + (day >= advent)
    return "CAB"[liturgical_year % 3]


ROMAN = (
    "I II III IV V VI VII VIII IX X XI XII XIII XIV XV XVI XVII XVIII XIX XX "
    "XXI XXII XXIII XXIV XXV XXVI XXVII XXVIII XXIX XXX XXXI XXXII XXXIII XXXIV"
).split()


def celebration_key(title: str) -> tuple[str, tuple[str, ...]]:
    """Codici in ordine di preferenza; le Messe del giorno precedono i PDF cumulativi."""
    text = normalized(title)
    if re.search(r"\b(VIGILIA|VEGLIA|NOTTE|AURORA)\b", text):
        raise MessageError(f"È richiesta la Messa del giorno, ma CEI indica: {title}")

    if re.match(r"(?:LUNEDI|MARTEDI|MERCOLEDI|GIOVEDI|VENERDI|SABATO)\b", text):
        raise MessageError(f"Celebrazione feriale non supportata dal generatore domenicale: {title}")

    named = (
        ("ASCENSIONE DEL SIGNORE", "TP", ("6A",)),
        ("PENTECOSTE", "TP", ("9",)),
        ("TRINITA", "SDSTO", ("1",)),
        ("CORPO E SANGUE DI CRISTO", "SDSTO", ("2",)),
        ("SACRATISSIMO CUORE DI GESU", "SDSTO", ("3",)),
        ("RE DELL UNIVERSO", "TO", ("34",)),
        ("DOMENICA DELLE PALME", "TQ", ("6",)),
        ("SANTA FAMIGLIA", "NAT", ("02",)),
        ("MADRE DI DIO", "NAT", ("03",)),
        ("EPIFANIA DEL SIGNORE", "NAT", ("05",)),
        ("BATTESIMO DEL SIGNORE", "NAT", ("06",)),
        ("PRESENTAZIONE DEL SIGNORE", "DPDS", ("0202",)),
        ("NATIVITA DI SAN GIOVANNI BATTISTA", "DPDS", ("0624b", "0624")),
        ("PIETRO E PAOLO", "DPDS", ("0629b", "0629")),
        ("TRASFIGURAZIONE DEL SIGNORE", "DPDS", ("0806",)),
        ("ASSUNZIONE", "DPDS", ("0815b", "0815")),
        ("ESALTAZIONE DELLA SANTA CROCE", "DPDS", ("0914",)),
        ("TUTTI I SANTI", "DPDS", ("1101",)),
        ("COMMEMORAZIONE DI TUTTI I FEDELI DEFUNTI", "DPDS", ("1102",)),
        ("DEDICAZIONE DELLA BASILICA LATERANENSE", "DPDS", ("1109",)),
        ("IMMACOLATA CONCEZIONE", "DPDS", ("1208",)),
    )
    for phrase, season, codes in named:
        if phrase in text:
            return season, codes

    numbered = re.match(r"([IVX]+|\d+) DOMENICA\b", text)
    if numbered:
        number_text = numbered[1]
        if number_text.isdigit():
            number = int(number_text)
        elif number_text in ROMAN:
            number = ROMAN.index(number_text) + 1
        else:
            raise MessageError(f"Numero di domenica non riconosciuto: {title}")
        if re.search(r"DOPO (?:IL )?NATALE", text) and number == 2:
            return "NAT", ("04",)
        for phrase, season, lower, upper, width in (
            ("TEMPO ORDINARIO", "TO", 2, 34, 2),
            ("AVVENTO", "AVV", 1, 4, 2),
            ("QUARESIMA", "TQ", 1, 5, 1),
            ("PASQUA", "TP", 1, 7, 1),
        ):
            if phrase in text and lower <= number <= upper:
                return season, (str(number).zfill(width),)
    if text.startswith("DOMENICA DI PASQUA"):
        return "TP", ("1",)
    if text.startswith("NATALE DEL SIGNORE"):
        return "NAT", ("01d",)
    raise MessageError(f"Celebrazione non associata a un estratto: {title}")


@dataclass(frozen=True)
class PdfReference:
    relative_path: Path
    cycle: str
    season: str
    code: str

    @property
    def label(self) -> str:
        return f"DF,{self.cycle},{self.season},{self.code}"

    @property
    def url(self) -> str:
        return "https://www.bzimage.it/lect/" + quote(self.relative_path.as_posix(), safe="/")


def find_pdf(celebration: Celebration, output_root: Path) -> PdfReference:
    cycle = cycle_for(celebration.day, celebration.title)
    season, codes = celebration_key(celebration.title)
    relative_dir = Path("DF") / cycle / season
    directory = output_root / relative_dir
    prefix = f"DF-{cycle}-{season}-"
    for code in codes:
        # La coppia PREFIX/NOPREFIX dello stesso estratto conta come una sola scelta.
        candidates: dict[str, list[Path]] = {}
        for path in sorted(directory.glob("*.pdf")):
            if not path.is_file():
                continue
            stem = path.stem.removeprefix(prefix)
            if stem.startswith(code + "-"):
                candidates.setdefault(stem, []).append(path)
        if len(candidates) > 1:
            names = ", ".join(p.name for paths in candidates.values() for p in paths)
            raise MessageError(f"{celebration.day}: più PDF per {relative_dir}/{code}: {names}")
        if candidates:
            paths = next(iter(candidates.values()))
            path = next((p for p in paths if p.name.startswith(prefix)), paths[0])
            return PdfReference(relative_dir / path.name, cycle, season, code)
    raise MessageError(
        f"{celebration.day}: PDF mancante per «{celebration.title}». "
        f"Cercato in {directory}, codice/i {', '.join(codes)} "
        "(nomi PREFIX o NOPREFIX). Generare o copiare l'estratto prima di riprovare"
    )
