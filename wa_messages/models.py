"""Contratto tra fonte liturgica, catalogo dei PDF e messaggio."""

from dataclasses import dataclass
from datetime import date


class MessageError(Exception):
    """Errore spiegabile all'utente, senza traceback."""


@dataclass(frozen=True)
class Celebration:
    day: date
    title: str
    color: str | None
    collects: tuple[str, ...]
    source_url: str
    issues: tuple[str, ...] = ()

    @property
    def collect(self) -> str | None:
        # Anche se le alternative sono più di due, scegliere la seconda.
        if not self.collects:
            return None
        return self.collects[1] if len(self.collects) > 1 else self.collects[0]
