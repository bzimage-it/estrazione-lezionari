"""Trasporto HTTP, distinto dal parser HTML e dai collegamenti nel messaggio."""

from datetime import date
from http.client import HTTPException
from urllib.error import HTTPError, URLError
from urllib.parse import urlsplit
from urllib.request import Request, urlopen

from .cei import parse_celebration, parse_celebrations
from .models import Celebration, MessageError

MAX_PAGE_BYTES = 4 * 1024 * 1024
USER_AGENT = "LezionariWhatsApp/1.0"


def _fetch_cei_html(day: date) -> tuple[str, str]:
    url = f"https://www.bzimage.it/cei/{day.isoformat()}"
    request = Request(url, headers={"User-Agent": USER_AGENT})
    try:
        # urlopen segue i redirect: si legge la risposta del sito CEI finale.
        with urlopen(request, timeout=30) as response:
            final_url = response.geturl()
            if urlsplit(final_url).hostname not in {"www.chiesacattolica.it", "chiesacattolica.it"}:
                raise MessageError(f"CEI {day}: redirect inatteso verso {final_url}")
            data = response.read(MAX_PAGE_BYTES + 1)
            if len(data) > MAX_PAGE_BYTES:
                raise MessageError(f"CEI {day}: pagina troppo grande ({final_url})")
            charset = response.headers.get_content_charset() or "utf-8"
            html = data.decode(charset)
    except (OSError, URLError, HTTPException, UnicodeError, LookupError) as exc:
        raise MessageError(f"CEI {day}: impossibile leggere {url}: {exc}") from exc
    return html, final_url


def fetch_celebration(day: date, choice: int | None = None) -> Celebration:
    html, final_url = _fetch_cei_html(day)
    return parse_celebration(html, day, final_url, choice)


def fetch_celebrations(day: date, choice: int | None = None) -> tuple[Celebration, ...]:
    html, final_url = _fetch_cei_html(day)
    return parse_celebrations(html, day, final_url, choice)


def verify_public_pdf(url: str) -> None:
    """Verifica che l'URL pubblico del PDF risponda, senza scaricarlo per intero."""
    head = Request(url, method="HEAD", headers={"User-Agent": USER_AGENT})
    try:
        with urlopen(head, timeout=30) as response:
            if not 200 <= response.status < 300:
                raise MessageError(f"PDF pubblico non disponibile ({response.status}): {url}")
            return
    except HTTPError as exc:
        # Alcuni server o proxy non consentono HEAD anche se il file è leggibile.
        if exc.code not in {400, 403, 405, 501}:
            raise MessageError(f"PDF pubblico non disponibile (HTTP {exc.code}): {url}") from exc
    except (OSError, URLError, HTTPException) as exc:
        raise MessageError(f"Impossibile verificare il PDF pubblico {url}: {exc}") from exc

    get = Request(url, headers={"User-Agent": USER_AGENT, "Range": "bytes=0-0"})
    try:
        with urlopen(get, timeout=30) as response:
            if not 200 <= response.status < 300:
                raise MessageError(f"PDF pubblico non disponibile ({response.status}): {url}")
            if not response.read(1):
                raise MessageError(f"PDF pubblico vuoto: {url}")
    except HTTPError as exc:
        raise MessageError(f"PDF pubblico non disponibile (HTTP {exc.code}): {url}") from exc
    except (OSError, URLError, HTTPException) as exc:
        raise MessageError(f"Impossibile verificare il PDF pubblico {url}: {exc}") from exc
