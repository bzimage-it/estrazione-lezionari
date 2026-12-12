"""Contratto dei percorsi degli estrattori, senza rete o PDF personali."""

import os
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path


PROJECT = Path(__file__).resolve().parent.parent


class ExtractPathsTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name) / "project"
        self.root.mkdir()
        for name in ("run.sh", "run_all.sh"):
            shutil.copyfile(PROJECT / name, self.root / name)
        self.bin = self.root / "bin"
        self.bin.mkdir()
        self.pdftk = self.bin / "pdftk"
        self.pdftk.write_text(
            '#!/bin/bash\n'
            'printf "%s\\n" "$@" > "${!#}"\n'
        )
        self.pdftk.chmod(0o755)
        self.env = dict(os.environ, PATH=f"{self.bin}:{os.environ['PATH']}")
        self.env.pop("EXTRACT_SPECROOT", None)
        self.env.pop("EXTRACT_OUTROOT", None)
        self.make_spec(self.root / "spec", "DEFAULT")
        self.make_spec(self.root / "alternate", "ALT")

    def make_spec(self, root, level):
        leaf = root / "leaf"
        leaf.mkdir(parents=True)
        (root / "exec.sh").write_text(":\n")
        (leaf / "exec.sh").write_text(
            'source "$1/exec.sh" "$(dirname "$1")"\n'
            f'THISLEVEL=1\nLEVEL1={level}\nN=1\nDELTA=0\n'
            'MASTER_PDF_MD5=fixture\nextract 1-2 4 01 Prova\n'
        )
        (leaf / "final").touch()

    def run_script(self, name, *args, **variables):
        return subprocess.run(
            ["bash", str(self.root / name), *map(str, args)],
            cwd=self.temp.name, env=dict(self.env, **variables),
            capture_output=True, text=True,
        )

    def assert_success(self, result):
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)

    def test_defaults_from_another_working_directory(self):
        self.assert_success(self.run_script("run_all.sh"))
        self.assertTrue((self.root / "output/DEFAULT/DEFAULT-01-Prova.pdf").is_file())
        self.assertFalse((self.root / "output/ALT").exists())

    def test_custom_relative_roots_and_both_names(self):
        self.assert_success(self.run_script(
            "run_all.sh", "BOTH", EXTRACT_SPECROOT="alternate/",
            EXTRACT_OUTROOT="custom output/",
        ))
        directory = self.root / "custom output/ALT"
        self.assertEqual(
            {p.name for p in directory.iterdir()},
            {"ALT-01-Prova.pdf", "01-Prova.pdf"},
        )
        args = (directory / "ALT-01-Prova.pdf").read_text().splitlines()
        self.assertEqual(args[:5], ["fixture.pdf", "cat", "1-2", "4", "output"])
        self.assertFalse((self.root / "output").exists())

    def test_empty_variables_use_defaults(self):
        self.assert_success(self.run_script(
            "run_all.sh", EXTRACT_SPECROOT="", EXTRACT_OUTROOT="",
        ))
        self.assertTrue((self.root / "output/DEFAULT/DEFAULT-01-Prova.pdf").is_file())

    def test_exegesis_always_uses_prefix_in_project_root(self):
        for mode in ("PREFIX", "NOPREFIX", "BOTH"):
            with self.subTest(mode=mode):
                self.assert_success(self.run_script(
                    "run.sh", "leaf", mode, EXTRACT_SPECROOT="alternate",
                    EXTRACT_OUTROOT=str(Path(self.temp.name) / mode),
                ))
                files = list((self.root / "eseg").rglob("*.wa"))
                self.assertEqual(files, [self.root / "eseg/ALT/ALT-01-Prova.wa"])
                self.assertEqual(files[0].read_bytes(), b"")

    def test_missing_exegesis_created_for_existing_pdf_and_preserved(self):
        pdf = self.root / "output/DEFAULT/DEFAULT-01-Prova.pdf"
        pdf.parent.mkdir(parents=True)
        pdf.write_bytes(b"PDF esistente")
        self.pdftk.write_text("#!/bin/bash\nexit 7\n")
        self.assert_success(self.run_script("run.sh", "spec/leaf", "PREFIX"))
        text = self.root / "eseg/DEFAULT/DEFAULT-01-Prova.wa"
        self.assertEqual(text.read_bytes(), b"")
        text.write_text("*Testo esegetico*\n")
        os.utime(text, ns=(1000000000, 2000000000))
        before = text.stat()
        self.assert_success(self.run_script("run.sh", "spec/leaf", "PREFIX"))
        self.assertEqual(text.read_text(), "*Testo esegetico*\n")
        self.assertEqual(text.stat().st_mtime_ns, before.st_mtime_ns)
        self.assertEqual(pdf.read_bytes(), b"PDF esistente")

    def test_exegesis_preserves_multilevel_hierarchy(self):
        leaf = self.root / "spec/leaf/exec.sh"
        leaf.write_text(leaf.read_text().replace(
            "THISLEVEL=1\nLEVEL1=DEFAULT",
            "THISLEVEL=3\nLEVEL1=DF\nLEVEL2=A\nLEVEL3=TO",
        ))
        self.assert_success(self.run_script("run.sh", "spec/leaf", "BOTH"))
        self.assertEqual(
            list((self.root / "eseg").rglob("*.wa")),
            [self.root / "eseg/DF/A/TO/DF-A-TO-01-Prova.wa"],
        )

    def test_run_accepts_branch_relative_to_configured_root(self):
        self.assert_success(self.run_script(
            "run.sh", "leaf", "NOPREFIX", EXTRACT_SPECROOT="alternate",
        ))
        self.assertTrue((self.root / "output/ALT/01-Prova.pdf").is_file())

    def test_explicit_path_takes_precedence_over_configured_root(self):
        self.assert_success(self.run_script(
            "run.sh", "spec/leaf", "PREFIX", EXTRACT_SPECROOT="alternate",
        ))
        self.assertTrue((self.root / "output/DEFAULT/DEFAULT-01-Prova.pdf").is_file())
        self.assertFalse((self.root / "output/ALT").exists())

    def test_absolute_roots(self):
        destination = Path(self.temp.name) / "absolute output"
        self.assert_success(self.run_script(
            "run_all.sh", "NOPREFIX",
            EXTRACT_SPECROOT=str(self.root / "alternate"),
            EXTRACT_OUTROOT=str(destination) + "/",
        ))
        self.assertTrue((destination / "ALT/01-Prova.pdf").is_file())

    def test_missing_input_directory_fails_without_output(self):
        result = self.run_script("run_all.sh", EXTRACT_SPECROOT="missing")
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("not a directory", result.stderr)
        self.assertFalse((self.root / "output").exists())

    def test_batch_reports_extraction_failure(self):
        self.pdftk.write_text("#!/bin/bash\nexit 7\n")
        result = self.run_script("run_all.sh", EXTRACT_SPECROOT="alternate")
        self.assertNotEqual(result.returncode, 0)
        self.assertEqual(list((self.root / "output").rglob("*.pdf*")), [])
        self.assertFalse((self.root / "eseg").exists())


if __name__ == "__main__":
    unittest.main()
