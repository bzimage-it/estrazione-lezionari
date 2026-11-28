"""Proposta di codice e descrizione per ogni estratto.

I nomi sono un'interfaccia pubblica (link già distribuiti, ricerca dei PDF in
wa_messages/lectionary.py), quindi la fonte preferita è la stessa cartella di
un altro anno (modello); poi le regole di lectionary.py; infine il titolo.
"""

import re
import unicodedata
from dataclasses import dataclass
from pathlib import Path

ROMAN = (
    "I II III IV V VI VII VIII IX X XI XII XIII XIV XV XVI XVII XVIII XIX XX "
    "XXI XXII XXIII XXIV XXV XXVI XXVII XXVIII XXIX XXX XXXI XXXII XXXIII XXXIV"
).split()

STOPWORDS = {
    "DI", "DEL", "DELLO", "DELLA", "DELLE", "DEI", "DEGLI", "IL", "LO", "LA", "LE",
    "GLI", "E", "ALLA", "NELLA", "NEL", "DA", "DAL", "A", "AL", "L", "D", "O",
}
MONTHS = {
    "GENNAIO", "FEBBRAIO", "MARZO", "APRILE", "MAGGIO", "GIUGNO", "LUGLIO",
    "AGOSTO", "SETTEMBRE", "OTTOBRE", "NOVEMBRE", "DICEMBRE",
}
# Larghezza del codice delle domeniche numerate, come in lectionary.py.
NUMBER_WIDTH = {"AVV": 2, "TO": 2, "TQ": 1, "TP": 1}

SEASON_SHORT = {
    "TEMPO_DI_AVVENTO": "AVV",
    "TEMPO_DI_NATALE": "NAT",
    "TEMPO_DI_QUARESIMA": "TQ",
    "TRIDUO_PASQUALE": "TRI",
    "TEMPO_DI_PASQUA": "TP",
    "TEMPO_ORDINARIO": "TO",
    "SOLENNITA_DEL_SIGNORE_NEL_TEMPO_ORDINARIO": "SDSTO",
    "DAL_PROPRIO_DEI_SANTI": "DPDS",
    "DA_PROPRIO_DEI_SANTI": "DPDS",
}


def fold(text: str) -> str:
    text = unicodedata.normalize("NFKD", text)
    return "".join(char for char in text if not unicodedata.combining(char))


def normalized(text: str) -> str:
    return re.sub(r"[^A-Z0-9]+", " ", fold(text).upper()).strip()


def tokens(text: str) -> set[str]:
    result = set()
    for word in normalized(text).split():
        if word in STOPWORDS:
            continue
        result.add(word[:3] if word in MONTHS else word)
    return result


def sanitize(text: str) -> str:
    """Testo -> descrizione per il nome file: ASCII, parole separate da '_'."""
    return re.sub(r"[^A-Za-z0-9]+", "_", fold(text)).strip("_")


def valid_code(code: str) -> bool:
    return bool(re.fullmatch(r"[A-Za-z0-9]+", code))


def valid_description(description: str) -> bool:
    return bool(re.fullmatch(r"[A-Za-z0-9_]+", description))


@dataclass(frozen=True)
class ModelEntry:
    code: str
    description: str


def parse_model(text: str) -> list[ModelEntry]:
    entries = []
    for line in text.splitlines():
        words = line.split()
        if len(words) >= 4 and words[0] == "extract":
            entries.append(ModelEntry(words[-2], words[-1]))
    return entries


def sibling_models(target: Path) -> list[Path]:
    """Stessa cartella negli altri anni: DF/ANNO_X/<tempo>."""
    year_dir = target.parent
    if not year_dir.name.startswith("ANNO_"):
        return []
    result = []
    for other in sorted(year_dir.parent.glob("ANNO_*")):
        if other == year_dir:
            continue
        names = {target.name}
        if SEASON_SHORT.get(target.name):
            names |= {k for k, v in SEASON_SHORT.items() if v == SEASON_SHORT[target.name]}
        for name in sorted(names):
            candidate = other / name / "exec.sh"
            if candidate.is_file():
                result.append(candidate)
    return result


def _score(entry: ModelEntry, wanted: set[str]) -> tuple[float, float]:
    found = tokens(entry.description.replace("_", " "))
    if not found:
        return 0.0, 0.0
    common = found & wanted
    return len(common) / len(found), len(common) / len(found | wanted)


def roman_number(title: str) -> int | None:
    match = re.match(r"([IVX]+) (?:E ULTIMA )?DOMENICA\b", normalized(title))
    if match and match[1] in ROMAN:
        return ROMAN.index(match[1]) + 1
    return None


def lectionary_codes(title: str, subtitle: str | None, short: str) -> tuple[str, ...]:
    """Codici che genera_wa.py cercherà per questo titolo (vuoto se non gestito)."""
    try:
        from wa_messages.lectionary import celebration_key
        from wa_messages.models import MessageError
    except ImportError:
        return ()
    try:
        season, codes = celebration_key(" ".join(filter(None, (title, subtitle))))
    except MessageError:
        return ()
    return codes if season == short else ()


@dataclass(frozen=True)
class Proposal:
    code: str
    description: str
    origin: str


def propose(
    title: str,
    subtitle: str | None,
    short: str,
    model: list[ModelEntry],
    used_codes: set[str],
    position: int,
) -> Proposal:
    wanted = tokens(" ".join(filter(None, (title, subtitle))))
    candidates = [e for e in model if e.code not in used_codes]
    # Descrizioni del modello quasi interamente contenute nel titolo; fra queste
    # la più simile nel complesso (così il cumulativo «0624» non batte «0624a»).
    scored = [(_score(e, wanted), e) for e in candidates]
    scored = [(score, e) for score, e in scored if score[0] >= 0.6 and score[1] >= 0.2]
    if scored:
        best = max(scored, key=lambda item: (item[0][1], item[0][0]))[1]
        return Proposal(best.code, best.description, "modello")

    number = roman_number(title)
    if number is not None and "DOPO" not in normalized(title).split():
        code = str(number).zfill(NUMBER_WIDTH.get(short, 2))
        if code not in used_codes:
            return Proposal(code, ROMAN[number - 1], "domenica numerata")

    description = sanitize(" ".join(filter(None, (title, subtitle))))
    for code in lectionary_codes(title, subtitle, short):
        if code not in used_codes:
            return Proposal(code, description, "lectionary.py")

    code = f"{position:02d}"
    while code in used_codes:
        position += 1
        code = f"{position:02d}"
    return Proposal(code, description, "progressivo")
