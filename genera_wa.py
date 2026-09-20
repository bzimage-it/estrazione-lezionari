#!/usr/bin/env python3
"""Punto di ingresso del generatore; vedere README.md."""

import sys

try:
    from wa_messages.cli import main
except ModuleNotFoundError as exc:
    if exc.name != "bs4":
        raise
    sys.exit("Dipendenza mancante: installare requirements.txt (python3 -m pip install -r requirements.txt)")

if __name__ == "__main__":
    sys.exit(main())
