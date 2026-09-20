"""Formato WhatsApp: nessuna dipendenza dall'HTML della fonte."""

import re

from .lectionary import PdfReference, cycle_for
from .models import Celebration

SQUARES = {"bianco": "⬜", "rosso": "🟥", "verde": "🟩", "viola": "🟪", "rosa": "🩷", "nero": "⬛"}


def warning(text: str) -> str:
    return f"⚠️ {text} ⚠️"


def render_message(
    celebration: Celebration,
    pdf: PdfReference | None,
    pdf_issue: str | None = None,
    public_issue: str | None = None,
) -> str:
    day = celebration.day.isoformat()
    square = SQUARES.get(celebration.color, "⚠️")
    title = celebration.title
    if not re.search(r"\bANNO\s+[ABC]\b", title, re.IGNORECASE):
        title += f" - ANNO {pdf.cycle if pdf else cycle_for(celebration.day, title)}"
    # I delimitatori WhatsApp devono racchiudere un unico paragrafo continuo.
    title = re.sub(r"\s+", " ", title).strip()
    collect = re.sub(r"\s+", " ", celebration.collect).strip() if celebration.collect else None
    issues = list(celebration.issues)
    if pdf_issue:
        issues.append(pdf_issue)
    if public_issue:
        issues.append(public_issue)
    lines = []
    if issues:
        lines.extend(["⚠️ MESSAGGIO DA COMPLETARE ⚠️", ""])
    lines.extend([
        f"{square * 3}📜📯 📯📜{square * 3}",
        f"🗓️ {celebration.day:%d/%m/%Y}",
        f"➕  *{title}*",
        (f"Colore Liturgico: {celebration.color}{square}"
         if celebration.color else warning(next((item for item in issues if item.startswith("COLORE ")), "COLORE LITURGICO NON TROVATO"))),
        "",
        "⚪ Dal sito CEI :",
        f"https://www.bzimage.it/cei/{day}",
        "🟠Dal sito Vangelodelgiorno :",
        f"http://www.bzimage.it/vdg/{day}",
        "🔴Dal sito LaChiesa :",
        f"http://www.bzimage.it/lc/{day}",
    ])
    if pdf:
        lines.extend([f"🟢Lezionario [{pdf.label}]", pdf.url])
        if public_issue:
            lines.append(warning(public_issue))
    else:
        lines.extend(["🟢Lezionario", warning(pdf_issue or "PDF NON DETERMINATO")])
    lines.append("")
    if pdf and pdf.season == "TP" and pdf.code in {"1", "9"}:
        feast = "PASQUA" if pdf.code == "1" else "PENTECOSTE"
        lines.extend([
            f"👉⚠️ SI RICORDA LA PROCLAMAZIONE DELLA SEQUENZA DI {feast} "
            "FRA LA SECONDA LETTURA E L'ACCLAMAZIONE AL VANGELO",
            "",
        ])
    if collect:
        lines.append(f"🙏 _{collect}_")
    else:
        lines.append(f"🙏 {warning('COLLETTA NON TROVATA')}")
    lines.extend(["", "ℹ️Maggiori info:", "https://www.bzimage.it/4W", ""])
    return "\n".join(lines)
