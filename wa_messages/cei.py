"""Adapter HTML CEI: nessuna rete, ricerca di PDF o formattazione WhatsApp.

Se cambia il sito, aggiornare questo modulo e i suoi test. parse_celebration
restituisce soltanto dati normalizzati oppure solleva MessageError; non deve
mai inventare un dato mancante o leggere colore/data dall'intestazione globale.
"""

import re
import unicodedata
from datetime import date

from bs4 import BeautifulSoup

from .models import Celebration, MessageError

MONTHS = {
    name: number
    for number, name in enumerate(
        "gennaio febbraio marzo aprile maggio giugno luglio agosto settembre "
        "ottobre novembre dicembre".split(), 1
    )
}
COLORS = {"bianco", "rosso", "verde", "viola", "rosa", "nero"}


def clean_text(text: str) -> str:
    text = unicodedata.normalize("NFC", text)
    text = re.sub(r"\s+", " ", text).strip()
    return re.sub(r"\s+([,.;:!?])", r"\1", text)


def parse_celebration(
    html: str, requested_day: date, source_url: str, choice: int | None = None
) -> Celebration:
    """Legge la Messa selezionata nella pagina finale CEI e verifica la data.

    Le rubriche rosse vengono escluse dalla colletta, preservando i separatori
    'Oppure' anche senza i due punti. Il resto del documento è ignorato.
    """
    def fail(reason: str) -> None:
        raise MessageError(
            f"CEI {requested_day}: {reason}. Fonte: {source_url}. "
            "Se la pagina è disponibile, verificare il parser wa_messages/cei.py"
        )

    soup = BeautifulSoup(html, "html.parser")
    main = soup.select_one("#cci_documenti_main_content")
    if main is None:
        fail("contenitore della liturgia non riconosciuto")
    if "nessun contenuto trovato" in main.get_text(" ", strip=True).lower():
        fail("liturgia non ancora disponibile")

    dates = main.select(".cci-data-estesa-liturgia")
    if len(dates) != 1:
        fail("data della celebrazione assente o ambigua")
    date_match = re.search(
        r"\b(\d{1,2})\s+([a-z]+)\s+(\d{4})\b",
        clean_text(dates[0].get_text(" ", strip=True)).lower(),
    )
    if not date_match or date_match[2] not in MONTHS:
        fail("formato della data non riconosciuto")
    try:
        actual_day = date(int(date_match[3]), MONTHS[date_match[2]], int(date_match[1]))
    except ValueError:
        fail("data della pagina non valida")
    if actual_day != requested_day:
        fail(f"la pagina contiene la data {actual_day}, diversa da quella richiesta")

    titles = main.select(".cci_content_single_title")
    if not titles:
        fail("titolo della celebrazione assente")
    available = [clean_text(item.get_text(" ", strip=True)) for item in titles]
    choices_text = "; ".join(f"#{number} {title}" for number, title in enumerate(available, 1))
    if choice is None and len(titles) > 1:
        fail(
            f"sono presenti {len(titles)} liturgie: {choices_text}. "
            f"Sceglierne una con --choose {requested_day}=N"
        )
    selected = choice or 1
    if selected < 1 or selected > len(titles):
        fail(f"scelta #{selected} non valida; liturgie disponibili: {choices_text}")

    selected_title = titles[selected - 1]
    title = available[selected - 1]
    if not title:
        fail("titolo vuoto")

    # Nelle pagine multiple ogni titolo apre un blocco. Individuare colore e
    # sezioni tra il titolo scelto e quello successivo evita di mescolare Messe.
    elements = list(main.find_all(True))
    start = next(index for index, element in enumerate(elements) if element is selected_title)
    if selected < len(titles):
        next_title = titles[selected]
        end = next(index for index, element in enumerate(elements) if element is next_title)
    else:
        end = len(elements)
    selected_elements = elements[start + 1:end]

    def has_class(element, class_name: str) -> bool:
        return class_name in (element.get("class") or [])

    issues = []
    colors = [element for element in selected_elements if has_class(element, "cci-colore-liturgico")]
    if len(colors) > 1:
        fail("più colori liturgici nello stesso blocco")
    if not colors:
        color = None
        issues.append("COLORE LITURGICO NON TROVATO")
    else:
        parsed_color = clean_text(colors[0].get_text(" ", strip=True)).lower()
        parsed_color = re.sub(r"^colore\s+liturgico\s*:?\s*", "", parsed_color)
        if parsed_color not in COLORS:
            color = None
            issues.append(f"COLORE LITURGICO NON RICONOSCIUTO: {parsed_color}")
        else:
            color = parsed_color

    collects = []
    blocks = [element for element in selected_elements if has_class(element, "cci-liturgia-giorno-dettagli-content")]
    for block in blocks:
        heading = block.select_one(".cci-liturgia-giorno-section-title")
        if heading is None or clean_text(heading.get_text()).lower() != "colletta":
            continue
        content = block.select_one(".cci-liturgia-giorno-section-content")
        if content is None:
            issues.append("CONTENUTO DELLA COLLETTA NON TROVATO")
            continue
        for rubric in list(content.select(".cci-liturgia-giorno-testo-rosso, .red-address-book")):
            # Una rubrica esterna può contenere un'altra rubrica già rimossa.
            if rubric.parent is None:
                continue
            label = clean_text(rubric.get_text(" ", strip=True))
            if re.match(r"^Oppure\b", label, re.IGNORECASE):
                rubric.replace_with(" Oppure: ")
            else:
                rubric.decompose()
        text = clean_text(content.get_text(" ", strip=True))
        alternatives = re.split(r"\bOppure\b\s*(?:\([^)]*\)\s*)?:?", text, flags=re.IGNORECASE)
        for alternative in alternatives:
            prayer = clean_text(alternative)
            if not prayer:
                issues.append("COLLETTA ALTERNATIVA VUOTA")
                continue
            collects.append(prayer)
    if not collects:
        issues.append("COLLETTA NON TROVATA")

    return Celebration(requested_day, title, color, tuple(collects), source_url, tuple(dict.fromkeys(issues)))


def parse_celebrations(
    html: str, requested_day: date, source_url: str, choice: int | None = None
) -> tuple[Celebration, ...]:
    """Restituisce la scelta richiesta oppure tutti i blocchi CEI della data."""
    if choice is not None:
        return (parse_celebration(html, requested_day, source_url, choice),)
    soup = BeautifulSoup(html, "html.parser")
    main = soup.select_one("#cci_documenti_main_content")
    if main is None:
        # Riutilizza l'errore dettagliato e stabile del parser principale.
        parse_celebration(html, requested_day, source_url)
    count = len(main.select(".cci_content_single_title"))
    if count <= 1:
        return (parse_celebration(html, requested_day, source_url),)
    return tuple(
        parse_celebration(html, requested_day, source_url, number)
        for number in range(1, count + 1)
    )
