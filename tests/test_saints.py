"""Adapter Santi: dati sintetici, nessuna rete o PDF personale."""

import unittest
from pathlib import Path
from unittest.mock import patch

from spec_helper import plan, saints, verify
from spec_helper.pages import parse_page


def page(number, *lines):
    return parse_page(number, "\n".join([*lines, str(number)]))


def mass(number, date, name):
    return page(number, date, name, "PRIMA LETTURA", "Testo di prova.",
                "Parola di Dio.", "SALMO RESPONSORIALE", "Salmo di prova.",
                "CANTO AL VANGELO", "VANGELO", "Testo di prova.", "Parola del Signore.")


class SaintsTests(unittest.TestCase):
    def test_mixed_names_do_not_merge_two_dates(self):
        first = mass(1, "2 GENNAIO", "SANTI BASILIO e GREGORIO")
        second = mass(2, "3 gennaio", "SANTISSIMO NOME DI GESÙ")
        extracts, notices = saints.proprio([first, second])
        self.assertEqual([e.code for e in extracts], ["02", "03"])
        self.assertIn("BASILIO_e_GREGORIO", extracts[0].description)
        self.assertEqual([len(e.pages) for e in extracts], [1, 1])
        self.assertFalse(notices)

    def test_referral_only_page_is_not_extracted(self):
        referral = page(1, "20 GENNAIO", "SAN FABIANO", "Dal Comune dei martiri:",
                        "20 GENNAIO", "SAN SEBASTIANO", "Dal Comune dei martiri:")
        extracts, notices = saints.proprio([referral])
        self.assertEqual(extracts, [])
        self.assertEqual(len(notices), 1)

    def test_suffixes_and_movable_celebration(self):
        extracts, _ = saints.proprio([
            mass(1, "24 GIUGNO", "NATIVITÀ DI SAN GIOVANNI BATTISTA"),
            mass(2, "24 GIUGNO", "NATIVITÀ DI SAN GIOVANNI BATTISTA"),
            mass(3, "SABATO DOPO LA SOLENNITÀ DEL S. CUORE DI GESÙ", "CUORE IMMACOLATO DI MARIA"),
        ])
        self.assertEqual([e.code for e in extracts], ["24a", "24b", "CI"])

    def test_shared_page_on_november_second_is_kept_whole(self):
        extracts, _ = saints.proprio([
            mass(1, "2 NOVEMBRE", "COMMEMORAZIONE DEI DEFUNTI"),
            page(2, "COMMEMORAZIONE DEI DEFUNTI", "Fine del primo schema.",
                 "Parola del Signore.", "2. PRIMA LETTURA", "Testo secondo schema.", "Parola di Dio."),
        ])
        self.assertEqual(len(extracts), 1)
        self.assertEqual(extracts[0].code, "02")
        self.assertEqual(len(extracts[0].pages), 2)

    def common(self):
        return [
            page(1, "PRIMA LETTURA", "Fuori del tempo pasquale", "1. PER I MISSIONARI",
                 "PRIMA LETTURA", "Testo.", "Parola di Dio.", "SALMO RESPONSORIALE", "Salmo."),
            page(2, "PRIMA LETTURA", "Nel tempo pasquale", "1. PRIMA LETTURA",
                 "Testo.", "Parola di Dio.", "SALMO RESPONSORIALE", "Salmo."),
            page(3, "SECONDA LETTURA", "1. SECONDA LETTURA", "Testo.", "Parola di Dio."),
            page(4, "VANGELO", "1. CANTO AL VANGELO", "Alleluia.",
                 "VANGELO", "Testo.", "Parola del Signore."),
        ]

    def test_common_families_and_exact_filenames(self):
        items = saints.comuni(self.common())
        self.assertEqual([f"{e.code}-{e.description}" for e in items],
                         ["PLFTP-01", "PLNTP-01", "SEC-01", "VAN-01"])
        self.assertIn("extract 4 VAN 01", plan.render_extracts(items))
        for item in items:
            self.assertEqual(verify.check_pages(item.pages, item.code, 1)[0], [])

    def test_missing_reading_number_is_rejected(self):
        pages = self.common()
        pages[0] = page(1, "PRIMA LETTURA", "Fuori del tempo pasquale", "2. PRIMA LETTURA")
        with self.assertRaisesRegex(ValueError, "atteso 1"):
            saints.comuni(pages)

    def test_common_verification_catches_truncation_and_missing_psalm(self):
        gospel = page(1, "VANGELO", "1. CANTO AL VANGELO", "VANGELO", "Testo non concluso.")
        self.assertTrue(any("non concluso" in f.message for f in verify.check_pages([gospel], "VAN", 1)[0]))
        reading = page(1, "1. PRIMA LETTURA", "Testo.", "Parola di Dio.")
        self.assertTrue(any("salmo" in f.message for f in verify.check_pages([reading], "PLFTP", 1)[0]))
        self.assertTrue(verify.check_pages([reading], "PLFTP", 2)[0])

    def test_common_profile_does_not_weaken_generic_mass_checks(self):
        self.assertTrue(any("nessun VANGELO" in f.message
                            for f in verify.check_pages([self.common()[0]])[0]))

    def test_prefix_and_noprefix_verification(self):
        for name in ("SANTI-COM-MAR-VAN-01.pdf", "VAN-01.pdf"):
            with self.subTest(name=name), patch.object(verify, "read_pdf", return_value=[self.common()[-1]]):
                self.assertEqual(verify.verify_pdf(Path(name))[0], [])

    def test_diacritical_marks_do_not_truncate_names(self):
        p = page(1, "20 SETTEMBRE", "v", "SANTI ANDREA", "v", "KIM TAEGON, sacerdote",
                 "e PAOLO CHONG HASANG e COMPAGNI", "martiri")
        self.assertEqual(saints.title(p), "SANTI ANDREA KIM TAEGON e PAOLO CHONG HASANG e COMPAGNI")


if __name__ == "__main__":
    unittest.main()
