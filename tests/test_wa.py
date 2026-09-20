"""Test offline: HTML rappresentativo con testi inventati, PDF temporanei, HTTP simulato."""

import io
import tempfile
import unittest
from contextlib import redirect_stderr, redirect_stdout
from datetime import date
from email.message import Message
from pathlib import Path
from unittest.mock import MagicMock, patch
from urllib.error import HTTPError, URLError

from wa_messages.cei import parse_celebration, parse_celebrations
from wa_messages.cli import main, next_days, next_sundays
from wa_messages.fetch import fetch_celebration, fetch_celebrations, verify_public_pdf
from wa_messages.lectionary import PdfReference, celebration_key, cycle_for, find_pdf
from wa_messages.message import render_message
from wa_messages.models import Celebration, MessageError

FIXTURE = Path(__file__).parent / "fixtures" / "cei_sample.html"
SOURCE = "https://www.chiesacattolica.it/liturgia-del-giorno/?data-liturgia=20260531"
DAY = date(2026, 5, 31)


class CeiTests(unittest.TestCase):
    def setUp(self):
        self.html = FIXTURE.read_text(encoding="utf-8")

    def parse(self, html=None):
        return parse_celebration(self.html if html is None else html, DAY, SOURCE)

    def multiple_html(self):
        extra = """
  <h3 class="cci_content_single_title">SECONDA LITURGIA - ANNO A</h3>
  <div class="cci-colore-liturgico">Colore Liturgico rosso</div>
  <div class="cci-liturgia-giorno-dettagli-content">
    <h2 class="cci-liturgia-giorno-section-title">Colletta</h2>
    <div class="cci-liturgia-giorno-section-content"><p>Colletta della seconda liturgia.</p></div>
  </div>
"""
        before, end = self.html.rsplit("</div>\n</body>", 1)
        return before + extra + "</div>\n</body>" + end

    def test_uses_selected_liturgy_not_global_header_or_other_prayers(self):
        result = self.parse()
        self.assertEqual(result.day, DAY)
        self.assertEqual(result.color, "bianco")
        self.assertEqual(len(result.collects), 2)
        self.assertEqual(result.collect, "Seconda preghiera di prova.")
        self.assertNotIn("Credo", result.collect)
        self.assertNotIn("Altra preghiera", result.collect)
        self.assertNotIn("Prima preghiera", result.collect)
        self.assertEqual(result.source_url, SOURCE)

    def test_oppure_without_colon_and_without_rubric_markup(self):
        for separator in ("Oppure", "Oppure:", "Oppure (Anno A):"):
            with self.subTest(separator=separator):
                html = self.html.replace(
                    '<span class="red-address-book cci-liturgia-giorno-testo-rosso">Oppure:</span>', separator
                )
                self.assertIn("Seconda preghiera", self.parse(html).collect)

    def test_single_collect_is_kept(self):
        html = self.html.replace("Oppure:", "").replace("Seconda preghiera&nbsp;<br/>di <span>prova</span>.", "")
        self.assertEqual(self.parse(html).collects, ("Prima preghiera di prova.",))

    def test_three_collects_still_selects_second(self):
        html = self.html.replace("Seconda preghiera", "Terza preghiera").replace(
            "Oppure:</span>", "Oppure:</span>Seconda preghiera. Oppure:"
        )
        result = self.parse(html)
        self.assertEqual(len(result.collects), 3)
        self.assertEqual(result.collect, "Seconda preghiera.")

    def test_unsafe_or_changed_markup_does_not_generate_partial_data(self):
        for old, new in (
            ('id="cci_documenti_main_content"', 'id="changed"'),
            ("31 Maggio 2026", "24 Maggio 2026"),
            ("31 Maggio 2026", "31 Febbraio 2026"),
            ("cci_content_single_title cci_content_single_title_new", "changed"),
        ):
            with self.subTest(old=old), self.assertRaises(MessageError):
                self.parse(self.html.replace(old, new))

    def test_missing_collect_or_unknown_color_is_a_recoverable_issue(self):
        no_collect = self.parse(self.html.replace("Colletta</h2>", "Nuova sezione</h2>"))
        self.assertIsNone(no_collect.collect)
        self.assertIn("COLLETTA NON TROVATA", no_collect.issues)
        unknown_color = self.parse(self.html.replace(">bianco<", ">sconosciuto<"))
        self.assertIsNone(unknown_color.color)
        self.assertIn("COLORE LITURGICO NON RICONOSCIUTO: sconosciuto", unknown_color.issues)

    def test_multiple_celebrations_are_not_silently_mixed(self):
        with self.assertRaisesRegex(MessageError, r"#1 SANTISSIMA TRINITÀ.*#2 SECONDA LITURGIA.*--choose 2026-05-31=N"):
            self.parse(self.multiple_html())

    def test_choice_selects_only_requested_liturgy_block(self):
        result = parse_celebration(self.multiple_html(), DAY, SOURCE, choice=2)
        self.assertEqual(result.title, "SECONDA LITURGIA - ANNO A")
        self.assertEqual(result.color, "rosso")
        self.assertEqual(result.collects, ("Colletta della seconda liturgia.",))
        self.assertNotIn("Prima preghiera", result.collect)

    def test_choice_one_is_allowed_and_out_of_range_lists_available_liturgies(self):
        result = parse_celebration(self.multiple_html(), DAY, SOURCE, choice=1)
        self.assertEqual(result.title, "SANTISSIMA TRINITÀ - SOLENNITÀ - ANNO A")
        with self.assertRaisesRegex(MessageError, r"scelta #3 non valida.*#1.*#2"):
            parse_celebration(self.multiple_html(), DAY, SOURCE, choice=3)

    def test_parse_celebrations_returns_every_separate_block(self):
        results = parse_celebrations(self.multiple_html(), DAY, SOURCE)
        self.assertEqual([item.title for item in results], [
            "SANTISSIMA TRINITÀ - SOLENNITÀ - ANNO A",
            "SECONDA LITURGIA - ANNO A",
        ])
        self.assertEqual(results[1].collect, "Colletta della seconda liturgia.")

    def test_unavailable_content_has_specific_error(self):
        with self.assertRaisesRegex(MessageError, "non ancora disponibile"):
            self.parse('<div id="cci_documenti_main_content"><h3>Nessun Contenuto Trovato</h3></div>')


class FetchTests(unittest.TestCase):
    def response(self, final_url=SOURCE):
        response = MagicMock()
        response.__enter__.return_value = response
        response.geturl.return_value = final_url
        response.read.return_value = FIXTURE.read_bytes()
        response.headers = Message()
        response.headers["Content-Type"] = "text/html; charset=utf-8"
        return response

    def test_reads_final_cei_page_from_uniform_redirect_url(self):
        with patch("wa_messages.fetch.urlopen", return_value=self.response()) as opener:
            result = fetch_celebration(DAY)
        self.assertEqual(opener.call_args.args[0].full_url, "https://www.bzimage.it/cei/2026-05-31")
        self.assertEqual(result.source_url, SOURCE)
        self.assertEqual(result.color, "bianco")

    def test_fetch_celebrations_uses_one_request_and_returns_all_blocks(self):
        parser_test = CeiTests()
        parser_test.setUp()
        html = parser_test.multiple_html()
        response = self.response()
        response.read.return_value = html.encode()
        with patch("wa_messages.fetch.urlopen", return_value=response) as opener:
            results = fetch_celebrations(DAY)
        self.assertEqual(opener.call_count, 1)
        self.assertEqual(len(results), 2)

    def test_redirect_not_followed_or_wrong_host_fails(self):
        for url in ("https://www.bzimage.it/cei/2026-05-31", "https://example.org/"):
            with self.subTest(url=url), patch("wa_messages.fetch.urlopen", return_value=self.response(url)):
                with self.assertRaisesRegex(MessageError, "redirect inatteso"):
                    fetch_celebration(DAY)

    def test_network_error_is_reported(self):
        with patch("wa_messages.fetch.urlopen", side_effect=URLError("offline")):
            with self.assertRaisesRegex(MessageError, "impossibile leggere"):
                fetch_celebration(DAY)

    def test_public_pdf_is_checked_with_head(self):
        response = self.response("https://www.bzimage.it/lect/DF/A/TO/file.pdf")
        response.status = 200
        with patch("wa_messages.fetch.urlopen", return_value=response) as opener:
            verify_public_pdf("https://www.bzimage.it/lect/DF/A/TO/file.pdf")
        request = opener.call_args.args[0]
        self.assertEqual(request.get_method(), "HEAD")

    def test_public_pdf_head_falls_back_to_ranged_get(self):
        error = HTTPError("https://example.test/file.pdf", 405, "Method Not Allowed", {}, None)
        response = self.response("https://example.test/file.pdf")
        response.status = 206
        response.read.return_value = b"%"
        with patch("wa_messages.fetch.urlopen", side_effect=[error, response]) as opener:
            verify_public_pdf("https://example.test/file.pdf")
        request = opener.call_args_list[1].args[0]
        self.assertEqual(request.get_method(), "GET")
        self.assertEqual(request.get_header("Range"), "bytes=0-0")
        response.read.assert_called_once_with(1)

    def test_missing_public_pdf_is_reported_without_get_fallback(self):
        error = HTTPError("https://example.test/missing.pdf", 404, "Not Found", {}, None)
        with patch("wa_messages.fetch.urlopen", side_effect=error) as opener:
            with self.assertRaisesRegex(MessageError, "HTTP 404"):
                verify_public_pdf("https://example.test/missing.pdf")
        self.assertEqual(opener.call_count, 1)


class LectionaryTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.celebration = Celebration(date(2026, 6, 14), "XI DOMENICA DEL TEMPO ORDINARIO - ANNO A", "verde", ("Preghiera.",), SOURCE)

    def pdf(self, relative):
        path = self.root / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(b"%PDF-1.4\n% Segnaposto per test del percorso.\n")
        return path

    def test_prefix_and_noprefix_and_both(self):
        unprefixed = "DF/A/TO/11-XI.pdf"
        prefixed = "DF/A/TO/DF-A-TO-11-XI.pdf"
        self.pdf(unprefixed)
        self.assertEqual(find_pdf(self.celebration, self.root).relative_path.as_posix(), unprefixed)
        self.pdf(prefixed)
        result = find_pdf(self.celebration, self.root)
        self.assertEqual(result.relative_path.as_posix(), prefixed)
        self.assertEqual(result.label, "DF,A,TO,11")
        self.assertEqual(result.url, "https://www.bzimage.it/lect/" + prefixed)
        (self.root / unprefixed).unlink()
        self.assertEqual(find_pdf(self.celebration, self.root), result)

    def test_missing_file_does_not_fall_back_to_other_cycle_or_number(self):
        self.pdf("DF/C/TO/DF-C-TO-11-XI.pdf")
        self.pdf("DF/A/TO/DF-A-TO-12-XII.pdf")
        with self.assertRaisesRegex(MessageError, "PDF mancante"):
            find_pdf(self.celebration, self.root)

    def test_ambiguous_code_fails(self):
        self.pdf("DF/A/TO/DF-A-TO-11-XI.pdf")
        self.pdf("DF/A/TO/11-altro.pdf")
        with self.assertRaisesRegex(MessageError, "più PDF"):
            find_pdf(self.celebration, self.root)

    def test_url_escapes_filename(self):
        self.pdf("DF/A/TO/11-XI prova #à.pdf")
        self.assertTrue(find_pdf(self.celebration, self.root).url.endswith("11-XI%20prova%20%23%C3%A0.pdf"))

    def test_named_feasts_and_sundays_are_identified_from_cei_title(self):
        cases = {
            "ASCENSIONE DEL SIGNORE – MESSA DEL GIORNO - ANNO A": ("TP", ("6A",)),
            "DOMENICA DI PENTECOSTE – MESSA DEL GIORNO – ANNO A": ("TP", ("9",)),
            "SANTISSIMA TRINITÀ - SOLENNITÀ - ANNO A": ("SDSTO", ("1",)),
            "SANTISSIMO CORPO E SANGUE DI CRISTO - SOLENNITÀ - ANNO A": ("SDSTO", ("2",)),
            "NOSTRO SIGNORE GESÙ CRISTO RE DELL’UNIVERSO - ANNO C": ("TO", ("34",)),
            "DOMENICA DELLE PALME: PASSIONE DEL SIGNORE - ANNO A": ("TQ", ("6",)),
            "DOMENICA DI PASQUA «RESURREZIONE DEL SIGNORE» - MESSA DEL GIORNO": ("TP", ("1",)),
            "II DOMENICA DI PASQUA O DELLA DIVINA MISERICORDIA - ANNO A": ("TP", ("2",)),
            "III DOMENICA DI AVVENTO – GAUDETE – ANNO C": ("AVV", ("03",)),
            "IV DOMENICA DI QUARESIMA – LAETARE – ANNO A": ("TQ", ("4",)),
            "XXXII DOMENICA DEL TEMPO ORDINARIO - ANNO C": ("TO", ("32",)),
            "II DOMENICA DOPO NATALE": ("NAT", ("04",)),
            "BATTESIMO DEL SIGNORE – FESTA - ANNO A": ("NAT", ("06",)),
            "TUTTI I SANTI – SOLENNITÀ": ("DPDS", ("1101",)),
            "DEDICAZIONE DELLA BASILICA LATERANENSE – FESTA": ("DPDS", ("1109",)),
        }
        for title, expected in cases.items():
            with self.subTest(title=title):
                self.assertEqual(celebration_key(title), expected)

    def test_vigil_ferial_or_unknown_not_mapped_to_day_mass(self):
        for title in ("PENTECOSTE - VIGILIA", "DOMENICA DI PASQUA - VEGLIA", "LUNEDÌ DOPO PENTECOSTE", "DEDICAZIONE DELLA CHIESA LOCALE", "IIX DOMENICA DI PASQUA"):
            with self.subTest(title=title), self.assertRaises(MessageError):
                celebration_key(title)

    def test_day_mass_preferred_to_combined_feast_pdf(self):
        feast = Celebration(date(2025, 6, 29), "SANTI PIETRO E PAOLO APOSTOLI", "rosso", ("Preghiera.",), SOURCE)
        self.pdf("DF/C/DPDS/0629a-Vigilia.pdf")
        with self.assertRaises(MessageError):
            find_pdf(feast, self.root)
        self.pdf("DF/C/DPDS/0629-Completo.pdf")
        self.assertEqual(find_pdf(feast, self.root).code, "0629")
        self.pdf("DF/C/DPDS/0629b-Giorno.pdf")
        self.assertEqual(find_pdf(feast, self.root).code, "0629b")

    def test_cycle_changes_at_advent_not_january(self):
        for day, cycle in (("2025-11-29", "C"), ("2025-11-30", "A"), ("2026-01-04", "A"), ("2026-11-28", "A"), ("2026-11-29", "B"), ("2027-11-28", "C")):
            with self.subTest(day=day):
                self.assertEqual(cycle_for(date.fromisoformat(day), "Titolo senza anno"), cycle)

    def test_cei_explicit_cycle_is_authoritative(self):
        self.assertEqual(cycle_for(DAY, "Titolo - ANNO C"), "C")


class CliTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.pdfs = self.root / "pdf"
        directory = self.pdfs / "DF/A/SDSTO"
        directory.mkdir(parents=True)
        (directory / "DF-A-SDSTO-1-Solennita_della_SS_Trinita.pdf").touch()
        self.messages = self.root / "messages"
        self.celebration = parse_celebration(FIXTURE.read_text(), DAY, SOURCE)
        self.public_pdf = patch("wa_messages.cli.verify_public_pdf").start()
        self.addCleanup(patch.stopall)

    def run_cli(self, dates):
        return self.run_cli_capture(dates)[0]

    def run_cli_capture(self, dates):
        stdout = io.StringIO()
        stderr = io.StringIO()
        with redirect_stdout(stdout), redirect_stderr(stderr):
            result = main(dates + ["--pdf-root", str(self.pdfs), "--output", str(self.messages)])
        return result, stdout.getvalue(), stderr.getvalue()

    def test_message_and_footer_and_repeated_dates(self):
        with patch("wa_messages.cli.fetch_celebrations", return_value=(self.celebration,)) as fetch:
            result = self.run_cli(["--date", "2026-05-31", "--date", "2026-05-31"])
        self.assertEqual(result, 0)
        fetch.assert_called_once_with(DAY, None)
        self.public_pdf.assert_called_once_with("https://www.bzimage.it/lect/DF/A/SDSTO/DF-A-SDSTO-1-Solennita_della_SS_Trinita.pdf")
        text = (self.messages / "WA-2026-05-31.txt").read_text()
        self.assertTrue(text.startswith("⬜⬜⬜📜📯 📯📜⬜⬜⬜\n🗓️ 31/05/2026"))
        self.assertIn("➕  *SANTISSIMA TRINITÀ - SOLENNITÀ - ANNO A*", text)
        self.assertIn("🟢Lezionario [DF,A,SDSTO,1]", text)
        self.assertIn("🙏 _Seconda preghiera di prova._", text)
        self.assertNotIn("Prima preghiera", text)
        collect_line = next(line for line in text.splitlines() if line.startswith("🙏 "))
        self.assertEqual(collect_line.count("_"), 2)
        self.assertTrue(text.endswith("ℹ️Maggiori info:\nhttps://www.bzimage.it/4W\n"))

    def test_later_error_keeps_successful_message_and_reports_both(self):
        self.messages.mkdir()
        existing = self.messages / "WA-2026-05-31.txt"
        existing.write_text("Preesistente")
        second = Celebration(date(2026, 6, 14), "XI DOMENICA DEL TEMPO ORDINARIO - ANNO A", "verde", ("Preghiera.",), SOURCE)
        with patch("wa_messages.cli.fetch_celebrations", side_effect=[(self.celebration,), (second,)]):
            result, stdout, stderr = self.run_cli_capture(["--date", "2026-05-31", "2026-06-14"])
        self.assertEqual(result, 1)
        self.assertIn("SANTISSIMA TRINITÀ", existing.read_text())
        draft = self.messages / "WA-2026-06-14.txt"
        self.assertTrue(draft.exists())
        self.assertIn("⚠️ MESSAGGIO DA COMPLETARE ⚠️", draft.read_text())
        self.assertIn("Generati senza errori: 1", stderr)
        self.assertIn("OK 2026-05-31", stderr)
        self.assertIn("Bozze da completare: 1", stderr)
        self.assertIn("BOZZA 2026-06-14", stderr)
        self.assertIn("Non generati: 0", stderr)
        self.assertIn("WA-2026-05-31.txt", stdout)
        self.assertIn("WA-2026-06-14.txt", stdout)

    def test_middle_error_does_not_stop_later_date(self):
        error = MessageError("titolo ambiguo")
        with patch("wa_messages.cli.fetch_celebrations", side_effect=[(self.celebration,), error, (self.celebration,)]) as fetch:
            result, _, stderr = self.run_cli_capture(["--date", "2026-05-31", "2026-06-07", "2026-06-14"])
        self.assertEqual(result, 1)
        self.assertEqual(fetch.call_count, 3)
        self.assertTrue((self.messages / "WA-2026-05-31.txt").exists())
        self.assertFalse((self.messages / "WA-2026-06-07.txt").exists())
        self.assertTrue((self.messages / "WA-2026-06-14.txt").exists())
        self.assertIn("Generati senza errori: 2", stderr)
        self.assertIn("ERRORE 2026-06-07: titolo ambiguo", stderr)

    def test_source_error_writes_nothing(self):
        with patch("wa_messages.cli.fetch_celebrations", side_effect=MessageError("Sito non disponibile")):
            self.assertEqual(self.run_cli(["--date", "2026-05-31"]), 1)
        self.assertFalse(self.messages.exists())

    def test_missing_public_pdf_writes_a_draft_with_inline_warning(self):
        self.public_pdf.side_effect = MessageError("PDF pubblico non disponibile")
        with patch("wa_messages.cli.fetch_celebrations", return_value=(self.celebration,)):
            result, _, stderr = self.run_cli_capture(["--date", "2026-05-31"])
        self.assertEqual(result, 1)
        text = (self.messages / "WA-2026-05-31.txt").read_text()
        self.assertTrue(text.startswith("⚠️ MESSAGGIO DA COMPLETARE ⚠️"))
        self.assertIn("⚠️ PDF pubblico non disponibile ⚠️", text)
        self.assertIn("BOZZA 2026-05-31", stderr)

    def test_missing_local_pdf_writes_a_draft_with_inline_warning(self):
        next(self.pdfs.rglob("*.pdf")).unlink()
        with patch("wa_messages.cli.fetch_celebrations", return_value=(self.celebration,)):
            result, _, stderr = self.run_cli_capture(["--date", "2026-05-31"])
        self.assertEqual(result, 1)
        text = (self.messages / "WA-2026-05-31.txt").read_text()
        self.assertIn("⚠️ MESSAGGIO DA COMPLETARE ⚠️", text)
        self.assertIn("PDF mancante", text)
        self.assertIn("BOZZA 2026-05-31", stderr)

    def test_missing_color_and_collect_are_marked_at_their_positions(self):
        incomplete = Celebration(
            DAY, "SANTISSIMA TRINITÀ - SOLENNITÀ - ANNO A", None, (), SOURCE,
            ("COLORE LITURGICO NON TROVATO", "COLLETTA NON TROVATA"),
        )
        with patch("wa_messages.cli.fetch_celebrations", return_value=(incomplete,)):
            result = self.run_cli(["--date", "2026-05-31"])
        self.assertEqual(result, 1)
        text = (self.messages / "WA-2026-05-31.txt").read_text()
        self.assertIn("⚠️ COLORE LITURGICO NON TROVATO ⚠️", text)
        self.assertIn("🙏 ⚠️ COLLETTA NON TROVATA ⚠️", text)

    def test_invalid_arguments_exit_two(self):
        for args in (["--date", "2026-02-30"], ["--date", "20260531"], ["--next-sundays", "0"], ["--next-sundays", "-1"], ["--next-days", "0"], ["--base-date", "2026-02-30", "--next-sundays", "1"], ["--base-date", "invalid", "--next-sundays", "1"], ["--date", "2026-05-31", "--base-date", "2026-05-01"], ["--date", "2026-05-31", "--next-sundays", "2"], ["--date", "2026-05-31", "--choose", "bad"], ["--date", "2026-05-31", "--choose", "2026-05-31=0"], ["--date", "2026-05-31", "--choose", "2026-06-01=1"], ["--date", "2026-05-31", "--choose", "2026-05-31=1", "2026-05-31=2"], []):
            with self.subTest(args=args), self.assertRaises(SystemExit) as error:
                self.run_cli(args)
            self.assertEqual(error.exception.code, 2)

    def test_next_sundays_excludes_today_and_crosses_year(self):
        self.assertEqual(next_sundays(date(2026, 9, 20), 2), [date(2026, 9, 27), date(2026, 10, 4)])
        self.assertEqual(next_sundays(date(2026, 9, 19), 1), [date(2026, 9, 20)])
        self.assertEqual(next_sundays(date(2026, 12, 31), 2), [date(2027, 1, 3), date(2027, 1, 10)])

    def test_next_days_excludes_base_date(self):
        self.assertEqual(next_days(date(2026, 9, 20), 3), [
            date(2026, 9, 21), date(2026, 9, 22), date(2026, 9, 23)
        ])

    def test_next_sundays_cli_uses_rome_and_requested_count(self):
        with patch("wa_messages.cli.datetime") as clock, patch("wa_messages.cli.fetch_celebrations", return_value=(self.celebration,)) as fetch:
            clock.now.return_value.date.return_value = date(2026, 5, 23)
            self.assertEqual(self.run_cli(["--next-sundays", "2"]), 0)
        self.assertEqual(str(clock.now.call_args.args[0]), "Europe/Rome")
        self.assertEqual([call.args[0] for call in fetch.call_args_list], [date(2026, 5, 24), date(2026, 5, 31)])

    def test_base_date_replaces_today_for_next_sundays(self):
        with patch("wa_messages.cli.datetime") as clock, patch("wa_messages.cli.fetch_celebrations", return_value=(self.celebration,)) as fetch:
            self.assertEqual(self.run_cli(["--next-sundays", "2", "--base-date", "2026-09-20"]), 0)
        clock.now.assert_not_called()
        self.assertEqual([call.args[0] for call in fetch.call_args_list], [date(2026, 9, 27), date(2026, 10, 4)])

    def test_base_date_with_next_sunday_uses_one_date(self):
        with patch("wa_messages.cli.datetime") as clock, patch("wa_messages.cli.fetch_celebrations", return_value=(self.celebration,)) as fetch:
            clock.now.return_value.date.return_value = date(2026, 9, 20)
            self.assertEqual(self.run_cli(["--next-sundays", "1", "--base-date", "next-sunday"]), 0)
        fetch.assert_called_once_with(date(2026, 9, 27), None)

    def test_next_days_uses_explicit_base_date(self):
        with patch("wa_messages.cli.fetch_celebrations", return_value=(self.celebration,)) as fetch:
            self.assertEqual(self.run_cli(["--next-days", "2", "--base-date", "2026-09-20"]), 0)
        self.assertEqual([call.args[0] for call in fetch.call_args_list], [
            date(2026, 9, 21), date(2026, 9, 22)
        ])

    def test_choose_is_forwarded_only_for_selected_date(self):
        with patch("wa_messages.cli.fetch_celebrations", return_value=(self.celebration,)) as fetch:
            self.assertEqual(self.run_cli(["--date", "2026-05-31", "--choose", "2026-05-31=2"]), 0)
        fetch.assert_called_once_with(DAY, 2)

    def test_multiple_liturgies_generate_numbered_files_and_independent_results(self):
        vigil = Celebration(DAY, "PENTECOSTE - VIGILIA", "rosso", ("Preghiera.",), SOURCE)
        stale = self.messages / "WA-2026-05-31.txt"
        self.messages.mkdir()
        stale.write_text("file precedente")
        with patch("wa_messages.cli.fetch_celebrations", return_value=(vigil, self.celebration)):
            result, stdout, stderr = self.run_cli_capture(["--date", "2026-05-31"])
        self.assertEqual(result, 1)
        first = self.messages / "WA-2026-05-31_1.txt"
        second = self.messages / "WA-2026-05-31_2.txt"
        self.assertTrue(first.exists())
        self.assertTrue(second.exists())
        self.assertEqual(stale.read_text(), "file precedente")
        self.assertIn("⚠️ MESSAGGIO DA COMPLETARE ⚠️", first.read_text())
        self.assertNotIn("MESSAGGIO DA COMPLETARE", second.read_text())
        self.assertIn("BOZZA 2026-05-31#1", stderr)
        self.assertIn("OK 2026-05-31#2", stderr)
        self.assertIn("file precedente non rimosso", stderr)
        self.assertIn(str(first), stdout)
        self.assertIn(str(second), stdout)

    def test_sequence_reminder_only_for_easter_and_pentecost(self):
        for season, code, expected in (("TP", "1", True), ("TP", "9", True), ("TP", "2", False), ("SDSTO", "2", False)):
            with self.subTest(season=season, code=code):
                text = render_message(self.celebration, PdfReference(Path("fake.pdf"), "A", season, code))
                self.assertEqual("SEQUENZA" in text, expected)

    def test_title_and_multiline_collect_keep_whatsapp_formatting_continuous(self):
        celebration = Celebration(
            DAY,
            "Titolo\n  della celebrazione - ANNO A",
            "bianco",
            ("Prima riga.\nSeconda   riga.",),
            SOURCE,
        )
        text = render_message(celebration, PdfReference(Path("fake.pdf"), "A", "TO", "11"))
        self.assertIn("➕  *Titolo della celebrazione - ANNO A*", text)
        self.assertIn("🙏 _Prima riga. Seconda riga._", text)


if __name__ == "__main__":
    unittest.main()
