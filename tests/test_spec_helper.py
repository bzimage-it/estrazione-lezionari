"""Test offline di genera_spec.py: testi di pagina sintetici, nessun PDF reale."""

import io
import json
import tempfile
import unittest
from contextlib import redirect_stderr, redirect_stdout
from pathlib import Path
from unittest.mock import patch

from spec_helper import chain, cli, naming, plan, verify
from spec_helper.pages import BLANK, CONTENT, FIGURE, SECTION, parse_page, parse_pages


def text(printed=None, *lines, header=None):
    """Pagina come la estrae pdftotext -layout dai PDF CEI."""
    out = []
    if header is not None:
        out.append(f"Lezionar io B 9-30   10-10-2007   8:53   Pagina {header}")
    out.extend("              " + line for line in lines)
    if printed is not None:
        out.append(" " * 50 + str(printed))
    return "\n".join(out)


def start(printed, title, subtitle=None):
    lines = [*title.split("\n")]
    if subtitle:
        lines.append(" " * 40 + subtitle)
    lines += ["PRIMA LETTURA", "Dal libro del profeta Isaìa", "Parola di Dio."]
    return text(printed, *lines, header=printed)


def middle(printed, gospel=False):
    if gospel:
        return text(printed, "I DOMENICA", "VANGELO", "Dal Vangelo secondo Marco", "Parola del Signore.",
                    header=printed)
    return text(printed, "TEMPO DI AVVENTO – ANNO B", "SALMO RESPONSORIALE", "Dal Salmo 79", header=printed)


def advent_b():
    """Struttura reale dell'Avvento anno B (fisiche 11-25) con testi inventati."""
    return [
        *[text(n, "PREMESSA", "testo", header=n) for n in range(1, 9)],   # fisiche 1-8
        "",                                                              # 9: figura
        "",                                                              # 10: bianca non numerata
        text(None, "TEMPO", "DI AVVENTO", header=9),                     # 11: sezione
        text(None, header=10),                                           # 12: bianca numerata
        start(11, "I DOMENICA\nDI AVVENTO"),                             # 13
        middle(12),                                                      # 14
        "", "",                                                          # 15-16: figura + bianca
        middle(13), middle(14), middle(15, gospel=True),                 # 17-19
        start(16, "II DOMENICA\nDI AVVENTO"),                            # 20
        *[middle(n) for n in range(17, 21)], middle(21, gospel=True),    # 21-25
        text(None, "TEMPO", "DI NATALE", header=22),                     # 26: sezione
    ]


class PageTests(unittest.TestCase):
    def test_kinds_and_numbers(self):
        self.assertEqual(parse_page(1, "").kind, FIGURE)
        blank = parse_page(2, text(None, header=10))
        self.assertEqual((blank.kind, blank.printed), (BLANK, 10))
        section = parse_page(3, text(None, "TEMPO", "DI AVVENTO", header=9))
        self.assertEqual(section.kind, SECTION)
        page = parse_page(13, start(11, "I DOMENICA\nDI AVVENTO"))
        self.assertEqual((page.kind, page.printed, page.delta), (CONTENT, 11, 2))
        self.assertTrue(page.is_start)
        self.assertEqual(page.title, "I DOMENICA DI AVVENTO")
        self.assertEqual(page.labels, ("PRIMA LETTURA",))

    def test_running_head_is_not_a_start(self):
        self.assertFalse(parse_page(14, middle(12)).is_start)

    def test_subtitle(self):
        page = parse_page(46, start(38, "NATALE\nDEL SIGNORE", "Alla Messa della notte"))
        self.assertEqual(page.subtitle, "Alla Messa della notte")

    def test_header_footer_mismatch_is_reported(self):
        page = parse_page(5, text(12, "testo", header=13))
        self.assertEqual(page.printed, 12)
        self.assertTrue(page.warnings)


class PlanTests(unittest.TestCase):
    def setUp(self):
        self.pages = parse_pages(advent_b())

    def test_section_range_and_segments(self):
        first, last = plan.find_section(self.pages, "TEMPO_DI_AVVENTO")
        self.assertEqual((first, last), (12, 25))
        celebrations, unassigned = plan.segment(plan.pages_in(self.pages, first, last))
        self.assertEqual([p.phys for p in unassigned], [12])
        self.assertEqual([c.first.phys for c in celebrations], [13, 20])
        self.assertEqual([p.phys for p in celebrations[0].content], [13, 14, 17, 18, 19])
        self.assertEqual([p.phys for p in celebrations[0].omitted], [15, 16])

    def test_render_matches_hand_written_spec(self):
        celebrations, _ = plan.segment(plan.pages_in(self.pages, 12, 25))
        extracts = [
            plan.Extract("01", "I", celebrations[0].content, "I", celebrations[0].omitted),
            plan.Extract("02", "II", celebrations[1].content, "II"),
        ]
        rendered = plan.render_extracts(extracts)
        self.assertIn("DELTA=$((13-11))\nextract 11-12 15-17 01 I", rendered)
        self.assertIn("DELTA=$((20-16))\nextract 16-21 02 II", rendered)
        self.assertIn("omesse fisiche 15-16 (figura)", rendered)

    def test_delta_not_repeated_when_unchanged(self):
        pages = parse_pages([start(1, "I DOMENICA\nDI X"), start(2, "II DOMENICA\nDI X")])
        extracts = [plan.Extract(str(i), "X", [p]) for i, p in enumerate(pages)]
        self.assertEqual(plan.render_extracts(extracts).count("DELTA="), 1)

    def test_compress(self):
        self.assertEqual(plan.compress([11, 12, 15, 16, 17, 20]), "11-12 15-17 20")

    def test_anomalies(self):
        self.assertEqual(plan.anomalies(self.pages), [])
        broken = parse_pages([middle(10), middle(11), middle(15)])
        self.assertEqual(len(plan.anomalies(broken)), 1)
        # Intestazione sbagliata su una bianca: ignorata (accade nel PDF anno A).
        header_only = parse_pages([middle(10), text(None, header=99), middle(12)])
        self.assertEqual(plan.anomalies(header_only), [])

    def test_notice_without_readings_is_not_extracted(self):
        pages = parse_pages([
            start(1, "I DOMENICA\nDI X"),
            text(2, "FERIE DOPO L’EPIFANIA", "DAL 7 AL 12 GENNAIO", "Le letture dal 7 al 12 ..."),
            start(3, "FERIE DOPO L’EPIFANIA\n7 GENNAIO"),
        ])
        celebrations, _ = plan.segment(pages)
        kept, notices = plan.split_notices(celebrations)
        self.assertEqual([c.first.phys for c in kept], [1, 3])
        self.assertEqual([c.first.phys for c in notices], [2])

    def test_unknown_section(self):
        with self.assertRaises(ValueError):
            plan.find_section(self.pages, "TEMPO_DI_QUARESIMA")


class NamingTests(unittest.TestCase):
    MODEL = naming.parse_model("""
extract 485-490 0202 2_FEB_PRESENTAZIONE_DEL_SIGNORE
extract 496-500 0624 24_GIU_NATIVITA_DI_SAN_GIOVANNI_BATTISTA
extract 491-495 0624a 24_GIU_NATIVITA_DI_SAN_GIOVANNI_BATTISTA_Alla_messa_vespertina_nella_vigilia
extract 496-500 0624b 24_GIU_NATIVITA_DI_SAN_GIOVANNI_BATTISTA_Alla_messa_del_giorno
# extract 1-2 99 COMMENTATO
""")

    def test_parse_model_ignores_comments(self):
        self.assertEqual([e.code for e in self.MODEL], ["0202", "0624", "0624a", "0624b"])

    def test_model_match_with_subtitle(self):
        title = "24 GIUGNO NATIVITÀ DI SAN GIOVANNI BATTISTA"
        vigil = naming.propose(title, "Alla Messa vespertina nella vigilia", "DPDS", self.MODEL, set(), 1)
        day = naming.propose(title, "Alla Messa del giorno", "DPDS", self.MODEL, {"0624a"}, 2)
        self.assertEqual((vigil.code, vigil.origin), ("0624a", "modello"))
        self.assertEqual(day.code, "0624b")

    def test_numbered_sunday_without_model(self):
        proposal = naming.propose("XI DOMENICA DEL TEMPO ORDINARIO", None, "TO", [], set(), 9)
        self.assertEqual((proposal.code, proposal.description), ("11", "XI"))
        proposal = naming.propose("III DOMENICA DI PASQUA", None, "TP", [], set(), 1)
        self.assertEqual(proposal.code, "3")

    def test_numbered_sunday_with_model(self):
        model = naming.parse_model("extract 1 01 I\nextract 2 02 II\nextract 3 03 III")
        proposal = naming.propose("II DOMENICA DI AVVENTO", None, "AVV", model, {"01"}, 2)
        self.assertEqual((proposal.code, proposal.description, proposal.origin), ("02", "II", "modello"))

    def test_lectionary_codes_and_fallback(self):
        proposal = naming.propose("SOLENNITÀ DELLA SS. TRINITÀ", None, "SDSTO", [], set(), 1)
        self.assertEqual((proposal.code, proposal.origin), ("1", "lectionary.py"))
        proposal = naming.propose("NATALE DEL SIGNORE", "Alla Messa della notte", "NAT", [], set(), 2)
        self.assertEqual((proposal.code, proposal.description), ("02", "NATALE_DEL_SIGNORE_Alla_Messa_della_notte"))

    def test_sanitize(self):
        self.assertEqual(naming.sanitize("SOLENNITÀ DEL SS. CORPO – «X» dell’aurora"),
                         "SOLENNITA_DEL_SS_CORPO_X_dell_aurora")


def make_project(root: Path, parent_source=True):
    spec = root / "spec"
    year = spec / "DOMENICALE_E_FESTIVO" / "ANNO_B"
    year.mkdir(parents=True)
    (spec / "exec.sh").write_text("echo LEVEL0\n")
    (spec / "DOMENICALE_E_FESTIVO" / "exec.sh").write_text(
        "source $1/exec.sh $(dirname $1)\nTHISLEVEL=1\nSHORT=DF\nLEVEL1=$SHORT\n")
    first = "source $1/exec.sh $(dirname $1)\n" if parent_source else ""
    (year / "exec.sh").write_text(
        first + "SHORT=B\nTHISLEVEL=2\nLEVEL2=$SHORT\nMASTER_PDF_MD5=" + "0" * 32 + "\n")
    (root / ("0" * 32 + ".pdf")).write_bytes(b"%PDF finto")
    return year / "TEMPO_DI_AVVENTO"


class ChainTests(unittest.TestCase):
    def test_level_md5_and_broken_chain(self):
        with tempfile.TemporaryDirectory() as temp:
            target = make_project(Path(temp))
            context = chain.inspect(Path(temp), target)
            self.assertEqual((context.level, context.md5, context.problems), (3, "0" * 32, []))
        with tempfile.TemporaryDirectory() as temp:
            target = make_project(Path(temp), parent_source=False)
            context = chain.inspect(Path(temp), target)
            self.assertTrue(any("source" in p for p in context.problems))

    def test_target_outside_spec(self):
        with tempfile.TemporaryDirectory() as temp:
            make_project(Path(temp))
            with self.assertRaises(ValueError):
                chain.inspect(Path(temp), Path(temp) / "output")


class EditLoopTests(unittest.TestCase):
    def celebrations(self):
        pages = parse_pages([
            start(1, "24 GIUGNO\nNATIVITÀ DI SAN GIOVANNI BATTISTA", "Alla Messa vespertina"),
            middle(2, gospel=True),
            start(3, "24 GIUGNO\nNATIVITÀ DI SAN GIOVANNI BATTISTA", "Alla Messa del giorno"),
            middle(4, gospel=True),
            start(5, "1 NOVEMBRE\nTUTTI I SANTI"),
            middle(6, gospel=True),
        ])
        return plan.segment(pages)[0]

    def run_loop(self, script):
        return cli.edit_loop(self.celebrations(), "DPDS", NamingTests.MODEL, False,
                             out=lambda *_: None, script=script)

    def test_default_accepts_proposals(self):
        extracts = self.run_loop({})
        self.assertEqual([e.code for e in extracts], ["0624a", "0624b", "1101"])

    def test_scripted_corrections(self):
        extracts = self.run_loop({
            1: ["+", "0624", ""],
            5: ["c 1101", "d 1_NOV_Tutti_i_Santi"],
        })
        self.assertEqual([(e.code, e.description) for e in extracts], [
            ("0624", "24_GIU_NATIVITA_DI_SAN_GIOVANNI_BATTISTA"),
            ("0624a", "24_GIU_NATIVITA_DI_SAN_GIOVANNI_BATTISTA_Alla_messa_vespertina_nella_vigilia"),
            ("0624b", "24_GIU_NATIVITA_DI_SAN_GIOVANNI_BATTISTA_Alla_messa_del_giorno"),
            ("1101", "1_NOV_Tutti_i_Santi"),
        ])
        self.assertEqual([p.phys for p in extracts[0].pages], [1, 2, 3, 4])

    def test_merge_and_skip(self):
        extracts = self.run_loop({1: ["u"], 5: ["s"]})
        self.assertEqual(len(extracts), 1)
        self.assertEqual([p.phys for p in extracts[0].pages], [1, 2, 3, 4])


class VerifyTests(unittest.TestCase):
    def test_good_extract(self):
        pages = parse_pages([start(11, "I DOMENICA\nDI AVVENTO"), middle(12), middle(13, gospel=True)])
        findings, labels = verify.check_pages(pages)
        self.assertEqual(findings, [])
        self.assertIn("VANGELO", labels)

    def test_figure_wrong_start_and_truncation(self):
        pages = parse_pages(["", middle(12), text(13, "I DOMENICA", "VANGELO", "In quel tempo")])
        messages = [f.message for f in verify.check_pages(pages)[0]]
        self.assertTrue(any("figura" in m for m in messages))
        self.assertTrue(any("prima pagina" in m for m in messages))
        self.assertTrue(any("troncato" in m for m in messages))

    def test_rubric_after_gospel_is_fine(self):
        last = text(13, "VANGELO", "Parola del Signore.", "Per la Messa votiva si utilizzano ...")
        pages = parse_pages([start(11, "I DOMENICA\nDI X"), middle(12), last])
        self.assertEqual(verify.check_pages(pages)[0], [])

    def test_gap_in_printed_numbers(self):
        pages = parse_pages([start(11, "I DOMENICA\nDI X"), middle(14, gospel=True)])
        self.assertTrue(any("salto" in f.message for f in verify.check_pages(pages)[0]))


class CliTests(unittest.TestCase):
    def run_cli(self, temp, *extra):
        target = make_project(Path(temp))
        stdout, stderr = io.StringIO(), io.StringIO()
        with patch.object(cli, "PROJECT", Path(temp).resolve()), \
                patch.object(cli, "read_pdf", return_value=parse_pages(advent_b())), \
                redirect_stdout(stdout), redirect_stderr(stderr):
            code = cli.main(["proponi", str(target), *extra])
        return code, stdout.getvalue(), target

    def test_json_stdout(self):
        with tempfile.TemporaryDirectory() as temp:
            code, out, target = self.run_cli(temp, "--json", "--stdout", "--correggi", "20=:Seconda")
            self.assertEqual(code, 0)
            result = json.loads(out)
            self.assertEqual([(e["codice"], e["descrizione"]) for e in result["estratti"]],
                             [("01", "I"), ("02", "Seconda")])
            self.assertEqual(result["estratti"][0]["omesse"], "15-16")
            self.assertIn("extract 11-12 15-17 01 I", result["exec_sh"])
            self.assertFalse((target / "exec.sh").exists())

    def test_writes_exec_and_final_but_never_overwrites(self):
        with tempfile.TemporaryDirectory() as temp:
            code, _, target = self.run_cli(temp, "--si")
            self.assertEqual(code, 0)
            written = (target / "exec.sh").read_text()
            self.assertTrue(written.startswith("# the firt line"))
            self.assertIn("THISLEVEL=3\nLEVEL3=$SHORT", written)
            self.assertTrue((target / "final").exists())
            (target / "exec.sh").write_text("manuale\n")
            code, _, _ = self.run_cli_again(temp, target, "--si")
            self.assertEqual(code, 1)
            self.assertEqual((target / "exec.sh").read_text(), "manuale\n")

    def run_cli_again(self, temp, target, *extra):
        stdout = io.StringIO()
        with patch.object(cli, "PROJECT", Path(temp).resolve()), \
                patch.object(cli, "read_pdf", return_value=parse_pages(advent_b())), \
                redirect_stdout(stdout), redirect_stderr(io.StringIO()):
            code = cli.main(["proponi", str(target), *extra])
        return code, stdout.getvalue(), target

    def test_unknown_start_page_is_rejected(self):
        with tempfile.TemporaryDirectory() as temp:
            code, out, _ = self.run_cli(temp, "--json", "--stdout", "--salta", "14")
            self.assertEqual(code, 2)
            self.assertIn("non sono l'inizio", json.loads(out)["errore"])


if __name__ == "__main__":
    unittest.main()


class AssistedTests(unittest.TestCase):
    """assisted/: decisioni, foglie, costruzione dell'albero, confronto."""

    def setUp(self):
        from spec_helper import assisted
        self.assisted = assisted
        self.temp = tempfile.TemporaryDirectory()
        self.root = Path(self.temp.name).resolve()
        target = make_project(self.root)
        target.mkdir()
        (target / "final").touch()
        (target / "exec.sh").write_text("source $1/exec.sh $(dirname $1)\nSHORT=AVV\nTHISLEVEL=3\n"
                                        "LEVEL3=$SHORT\nN=1\nDELTA=0\nextract 1 01 I\nextract 2 02 II\n")
        (target.parent / "TEMPO_DI_PASQUA").mkdir()          # foglia vuota
        self.pages = parse_pages(advent_b())

    def tearDown(self):
        self.temp.cleanup()

    def pages_for(self, _pdf):
        return self.pages

    def test_load_decisions(self):
        path = self.root / "decisioni.json"
        path.write_text(json.dumps({"cartelle_escluse": ["X/Y"], "cartelle": {
            "DF/A/DPDS": {"cumulativo": ["521=0624:NOME"], "correggi": ["526=0624b:"], "salta": [9],
                          "stampate": "10-20"}}}))
        options, excluded = self.assisted.load_decisions(path)
        self.assertEqual(excluded, ["X/Y"])
        self.assertEqual(options["DF/A/DPDS"].script, {521: ["+", "0624", "NOME"], 526: ["c 0624b"], 9: ["s"]})
        self.assertEqual(options["DF/A/DPDS"].stampate, (10, 20))
        path.write_text(json.dumps({"cartelle": {"X": {"sconosciuta": 1}}}))
        with self.assertRaises(self.assisted.DecisionError):
            self.assisted.load_decisions(path)

    def test_discover_leaves(self):
        leaves = {leaf.rel: leaf.state for leaf in self.assisted.discover_leaves(self.root, self.pages_for)}
        self.assertEqual(leaves["DOMENICALE_E_FESTIVO/ANNO_B/TEMPO_DI_AVVENTO"], "esistente")
        self.assertEqual(leaves["DOMENICALE_E_FESTIVO/ANNO_B/TEMPO_DI_PASQUA"], "vuota")
        # Sezione «TEMPO DI NATALE» presente nel PDF ma senza cartella.
        self.assertEqual(leaves["DOMENICALE_E_FESTIVO/ANNO_B/TEMPO_DI_NATALE"], "nuova")

    def test_build_spec_with_model_and_upper_levels_copied(self):
        leaves = [l for l in self.assisted.discover_leaves(self.root, self.pages_for)
                  if l.rel.endswith("TEMPO_DI_AVVENTO")]

        def edit(celebrations, short, model, script):
            return cli.edit_loop(celebrations, short, model, False, out=lambda *_: None, script=script)

        decisions = {"DOMENICALE_E_FESTIVO/ANNO_B/TEMPO_DI_AVVENTO": cli.generate.Options(script={20: ["d Seconda"]})}
        assisted_root = self.root / "assisted"
        assisted_root.mkdir()
        self.assisted.build_spec(self.root, assisted_root, leaves, decisions, True, edit, self.pages_for)
        leaf = leaves[0]
        self.assertIsNone(leaf.error)
        self.assertEqual(leaf.output_dir, "DF/B/AVV")
        self.assertEqual([(e["codice"], e["descrizione"]) for e in leaf.extracts], [("01", "I"), ("02", "Seconda")])
        built = assisted_root / "spec"
        self.assertTrue((built / "DOMENICALE_E_FESTIVO" / "ANNO_B" / "exec.sh").is_file())
        self.assertTrue((built / leaf.rel / "final").is_file())
        self.assertIn("extract 11-12 15-17 01 I", (built / leaf.rel / "exec.sh").read_text())
        # spec/ non viene toccata.
        self.assertIn("extract 1 01 I", (self.root / "spec" / leaf.rel / "exec.sh").read_text())

    def test_clean_refuses_paths_outside_assisted(self):
        with self.assertRaises(RuntimeError):
            self.assisted.clean(self.root / "spec", self.root / "assisted")

    def test_compare(self):
        left, right = self.root / "L", self.root / "R"
        files = {
            left / "DF/A/same.pdf": "a", right / "DF/A/same.pdf": "a",
            left / "DF/A/diff.pdf": "b", right / "DF/A/diff.pdf": "c",
            left / "DF/A/old-name.pdf": "d", right / "DF/A/new-name.pdf": "d",
            left / "DF/A/gone.pdf": "e", right / "DF/B/new.pdf": "f",
        }
        for path, content in files.items():
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(content)
        fake = lambda path: self.assisted.Signature(path.read_text(), 1, "1", 0)
        with patch.object(self.assisted, "signature", side_effect=fake):
            records = {r["file"]: r for r in self.assisted.compare(left, right, None, {})}
            only_a = self.assisted.compare(left, right, {"DF/A"}, {})
        self.assertEqual(records["DF/A/same.pdf"]["stato"], "uguale")
        self.assertEqual(records["DF/A/diff.pdf"]["stato"], "diverso")
        self.assertEqual(records["DF/A/old-name.pdf"]["destra_nome"], "DF/A/new-name.pdf")
        self.assertEqual(records["DF/A/gone.pdf"]["stato"], "solo_sinistra")
        self.assertEqual(records["DF/B/new.pdf"]["stato"], "solo_destra")
        self.assertNotIn("DF/B/new.pdf", {r["file"] for r in only_a})


class ExtractionCacheTests(unittest.TestCase):
    def test_reuse_and_invalidation(self):
        from spec_helper import assisted
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            (root / "run.sh").write_text("#!/bin/bash\n")
            tree = root / "assisted" / "spec"
            leaf = tree / "DF" / "AVV"
            leaf.mkdir(parents=True)
            (tree / "DF" / "exec.sh").write_text("SHORT=DF\n")
            (leaf / "exec.sh").write_text("# nota del 1 gennaio\nextract 1 01 I\n")
            (leaf / "final").touch()
            outroot = root / "assisted" / "output"
            calls = []

            def fake_run(project, spec_dir, out):
                calls.append(spec_dir.name)
                (out / "DF" / "AVV").mkdir(parents=True, exist_ok=True)
                (out / "DF" / "AVV" / "DF-AVV-01-I.pdf").write_text("x")
                return 0

            with patch.object(assisted.verify, "run_extraction", side_effect=fake_run):
                run = lambda: assisted.extract(root, tree, {"DF/AVV": "DF/AVV"}, outroot)
                self.assertEqual(run(), ({"DF/AVV": 0}, []))
                self.assertEqual(run(), ({}, ["DF/AVV"]))                  # invariata
                (leaf / "exec.sh").write_text("# nota del 2 gennaio\nextract 1 01 I\n")
                self.assertEqual(run(), ({}, ["DF/AVV"]))                  # cambia solo un commento
                (leaf / "exec.sh").write_text("extract 1-2 01 I\n")
                self.assertEqual(run(), ({"DF/AVV": 0}, []))               # cambia la foglia
                (tree / "DF" / "exec.sh").write_text("SHORT=DF\nDELTA=1\n")
                (outroot / "DF" / "residuo.pdf").write_text("x")
                self.assertEqual(run(), ({"DF/AVV": 0}, []))               # cambia un livello superiore
                self.assertFalse((outroot / "DF" / "residuo.pdf").exists())
                self.assertEqual(len(calls), 3)
