"""CLI manuale: validare l'intero gruppo prima di scrivere i messaggi."""

import argparse
import os
import sys
import tempfile
from datetime import date, datetime, timedelta
from pathlib import Path
from zoneinfo import ZoneInfo

from .fetch import fetch_celebrations, verify_public_pdf
from .lectionary import find_pdf
from .message import render_message
from .models import MessageError

PROJECT_ROOT = Path(__file__).resolve().parent.parent


def iso_date(value: str) -> date:
    try:
        parsed = date.fromisoformat(value)
        if parsed.isoformat() != value:
            raise ValueError
        return parsed
    except ValueError as exc:
        raise argparse.ArgumentTypeError("usare una data valida nel formato AAAA-MM-GG") from exc


def positive_int(value: str) -> int:
    try:
        number = int(value)
        if number < 1:
            raise ValueError
        return number
    except ValueError as exc:
        raise argparse.ArgumentTypeError("indicare un intero maggiore di zero") from exc


def liturgy_choice(value: str) -> tuple[date, int]:
    try:
        day_text, number_text = value.split("=", 1)
        day = iso_date(day_text)
        number = positive_int(number_text)
        return day, number
    except (ValueError, argparse.ArgumentTypeError) as exc:
        raise argparse.ArgumentTypeError("usare il formato AAAA-MM-GG=N, con N maggiore di zero") from exc


def next_sundays(today: date, count: int) -> list[date]:
    # 'Successive': se la base è domenica, cominciare fra sette giorni.
    offset = (6 - today.weekday()) % 7 or 7
    return [today + timedelta(days=offset + 7 * index) for index in range(count)]


def next_days(today: date, count: int) -> list[date]:
    return [today + timedelta(days=index) for index in range(1, count + 1)]


def next_sunday(today: date) -> date:
    return today + timedelta(days=(6 - today.weekday()) % 7 or 7)


def base_date(value: str) -> tuple[date, bool]:
    if value == "today":
        return datetime.now(ZoneInfo("Europe/Rome")).date(), False
    if value == "next-sunday":
        return next_sunday(datetime.now(ZoneInfo("Europe/Rome")).date()), True
    return iso_date(value), False


def write_message(path: Path, text: str) -> None:
    temp_path = None
    try:
        with tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", dir=path.parent, delete=False) as file:
            temp_path = Path(file.name)
            file.write(text)
        os.replace(temp_path, path)
    finally:
        if temp_path is not None:
            temp_path.unlink(missing_ok=True)


def print_summary(
    generated: list[tuple[str, Path]],
    drafts: list[tuple[str, Path, tuple[str, ...]]],
    failures: list[tuple[str, str]],
) -> None:
    print("\nRiepilogo:", file=sys.stderr)
    print(f"  Generati senza errori: {len(generated)}", file=sys.stderr)
    for identifier, path in generated:
        print(f"    OK {identifier}: {path}", file=sys.stderr)
    print(f"  Bozze da completare: {len(drafts)}", file=sys.stderr)
    for identifier, path, reasons in drafts:
        print(f"    BOZZA {identifier}: {path}", file=sys.stderr)
        for reason in reasons:
            print(f"      - {reason}", file=sys.stderr)
    print(f"  Non generati: {len(failures)}", file=sys.stderr)
    for identifier, reason in failures:
        print(f"    ERRORE {identifier}: {reason}", file=sys.stderr)


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Genera messaggi WhatsApp dalla liturgia CEI e dai PDF locali.")
    dates = parser.add_mutually_exclusive_group(required=True)
    dates.add_argument("--date", nargs="+", action="extend", type=iso_date, metavar="AAAA-MM-GG",
                       help="una o più date; l'opzione può essere ripetuta")
    dates.add_argument("--next-sundays", type=positive_int, metavar="X",
                       help="le prossime X domeniche, esclusa la data di partenza")
    dates.add_argument("--next-days", type=positive_int, metavar="N",
                       help="i prossimi N giorni, esclusa la data di partenza")
    parser.add_argument("--base-date", type=str, metavar="AAAA-MM-GG|today|next-sunday",
                        default="today",
                        help="data base; valori speciali: today (default), next-sunday")
    parser.add_argument("--choose", nargs="+", action="extend", type=liturgy_choice,
                        metavar="AAAA-MM-GG=N", default=[],
                        help="sceglie la liturgia N nelle date CEI con più liturgie")
    parser.add_argument("--output", type=Path, default=PROJECT_ROOT / "wa-msg", metavar="DIR",
                        help="directory dei messaggi (default: wa-msg nella directory del progetto)")
    parser.add_argument("--pdf-root", type=Path, default=PROJECT_ROOT / "output", metavar="DIR",
                        help="directory dei PDF già generati (default: output nel progetto)")
    args = parser.parse_args(argv)
    if args.base_date != "today" and args.date is not None:
        parser.error("--base-date può essere usata solo con --next-sundays o --next-days")
    if args.date is not None and args.next_days is not None:
        parser.error("--date e --next-days non possono essere usate insieme")
    try:
        if args.date is not None:
            days = args.date
        else:
            start, include_start = base_date(args.base_date)
            if args.next_days is not None:
                days = next_days(start, args.next_days)
            else:
                if include_start:
                    days = [start + timedelta(days=7 * index) for index in range(args.next_sundays)]
                else:
                    days = next_sundays(start, args.next_sundays or 1)
        days = list(dict.fromkeys(days))
        choices = {}
        for day, number in args.choose:
            if day in choices:
                parser.error(f"--choose ripete la data {day}")
            choices[day] = number
        unused_choices = [day for day in choices if day not in days]
        if unused_choices:
            parser.error(
                "--choose indica date non elaborate: "
                + ", ".join(str(day) for day in unused_choices)
            )
        messages = []
        failures = []
        notes = []
        for day in days:
            try:
                print(f"{day}: lettura della liturgia CEI…", file=sys.stderr)
                celebrations = fetch_celebrations(day, choices.get(day))
            except (MessageError, OSError, OverflowError) as exc:
                failures.append((str(day), str(exc)))
                print(f"Errore per {day}: {exc}", file=sys.stderr)
                continue

            automatically_numbered = day not in choices and len(celebrations) > 1
            if automatically_numbered:
                stale = args.output / f"WA-{day.isoformat()}.txt"
                if stale.exists():
                    note = f"file precedente non rimosso: {stale}"
                    notes.append(note)
                    print(f"  NOTA: {note}", file=sys.stderr)

            for number, celebration in enumerate(celebrations, 1):
                suffix = f"_{number}" if automatically_numbered else ""
                identifier = f"{day}#{number}" if automatically_numbered else str(day)
                path = args.output / f"WA-{day.isoformat()}{suffix}.txt"
                reasons = list(celebration.issues)
                pdf = None
                pdf_issue = None
                public_issue = None
                try:
                    pdf = find_pdf(celebration, args.pdf_root)
                except (MessageError, OSError, OverflowError) as exc:
                    pdf_issue = str(exc)
                    reasons.append(pdf_issue)
                if pdf is not None:
                    print(f"  verifica PDF pubblico: {pdf.url}", file=sys.stderr)
                    try:
                        verify_public_pdf(pdf.url)
                    except (MessageError, OSError, OverflowError) as exc:
                        public_issue = str(exc)
                        reasons.append(public_issue)
                message = render_message(celebration, pdf, pdf_issue, public_issue)
                messages.append((identifier, path, message, tuple(dict.fromkeys(reasons))))
                pdf_description = pdf.relative_path if pdf else "da completare"
                print(f"  {identifier}: {celebration.source_url}\n  PDF: {pdf_description}", file=sys.stderr)

        generated = []
        drafts = []
        if messages:
            try:
                args.output.mkdir(parents=True, exist_ok=True)
            except OSError as exc:
                failures.extend(
                    (identifier, f"impossibile preparare {args.output}: {exc}")
                    for identifier, _, _, _ in messages
                )
                messages = []
        for identifier, path, message, reasons in messages:
            try:
                write_message(path, message)
            except OSError as exc:
                failures.append((identifier, f"impossibile scrivere {path}: {exc}"))
                continue
            if reasons:
                drafts.append((identifier, path, reasons))
            else:
                generated.append((identifier, path))
            print(path)
        print_summary(generated, drafts, failures)
        if notes:
            print("  Note:", file=sys.stderr)
            for note in notes:
                print(f"    {note}", file=sys.stderr)
        return 1 if drafts or failures else 0
    except argparse.ArgumentTypeError as exc:
        parser.error(str(exc))
    except (MessageError, OSError, OverflowError) as exc:
        print(f"Errore: {exc}", file=sys.stderr)
        return 1
