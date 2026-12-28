import importlib.util
from pathlib import Path
import unittest

import pandas as pd


MODULE_PATH = Path(__file__).parents[1] / "python" / "ingestion" / "source_integrity.py"
SPEC = importlib.util.spec_from_file_location("source_integrity", MODULE_PATH)
source_integrity = importlib.util.module_from_spec(SPEC)
assert SPEC.loader is not None
SPEC.loader.exec_module(source_integrity)


class ProviderNameTests(unittest.TestCase):
    def test_punctuation_case_and_ampersand_normalise_consistently(self):
        self.assertEqual(
            source_integrity.provider_name_key("Guy's & St Thomas’ NHS Foundation Trust"),
            source_integrity.provider_name_key("GUY’S AND ST THOMAS' NHS FOUNDATION TRUST"),
        )

    def test_reviewed_organisation_aliases_resolve(self):
        self.assertEqual(
            source_integrity.provider_name_key(
                "West Hertfordshire Teaching Hospitals NHS Trust"
            ),
            source_integrity.provider_name_key("West Hertfordshire Hospitals NHS Trust"),
        )
        self.assertEqual(
            source_integrity.provider_name_key(
                "South Warwickshire University NHS Foundation Trust"
            ),
            source_integrity.provider_name_key("South Warwickshire NHS Foundation Trust"),
        )

    def test_2025_26_renamed_trusts_resolve_to_their_listed_name(self):
        renamed = {
            "Sheffield Health Partnership University NHS Foundation Trust":
                "Sheffield Health and Social Care NHS Foundation Trust",
            "Wrightington, Wigan and Leigh Teaching Hospitals NHS Foundation Trust":
                "Wrightington, Wigan and Leigh NHS Foundation Trust",
            "East and North Hertfordshire Teaching NHS Trust":
                "East And North Hertfordshire NHS Trust",
            "Kent and Medway Mental Health NHS Trust":
                "Kent and Medway NHS and Social Care Partnership Trust",
        }
        for new_name, listed_name in renamed.items():
            with self.subTest(new_name):
                self.assertEqual(
                    source_integrity.provider_name_key(new_name),
                    source_integrity.provider_name_key(listed_name),
                )


class SourceValidationTests(unittest.TestCase):
    @staticmethod
    def provider_frame(*names):
        return pd.DataFrame({
            "organisation_name": names,
            "org_code": [f"R{i:02d}" for i in range(len(names))],
            "provider_name_key": [source_integrity.provider_name_key(name) for name in names],
        })

    @staticmethod
    def data_frame(name="Example NHS Trust"):
        return pd.DataFrame({
            "organisation_name": [name],
            "provider_name_key": [source_integrity.provider_name_key(name)],
            "worksheet_name": ["TAC05 SoCF"],
            "table_id": [1],
            "main_code": ["A05CY01"],
            "row_num": [10],
            "sub_code": ["SCF0180"],
            "total": pd.Series([0], dtype="Int64"),
            "year_type": ["CY"],
        })

    def test_zero_is_a_fact_candidate_not_missing(self):
        data = self.data_frame()
        providers = self.provider_frame("Example NHS Trust")
        counts = source_integrity.source_validation_counts(data, providers)
        self.assertEqual(counts["fact_candidate_rows"], 1)
        self.assertEqual(counts["unmatched_provider_rows"], 0)

    def test_blank_total_is_preserved_but_not_promoted(self):
        data = self.data_frame()
        data.loc[0, "total"] = pd.NA
        providers = self.provider_frame("Example NHS Trust")
        counts = source_integrity.source_validation_counts(data, providers)
        self.assertEqual(counts["source_rows"], 1)
        self.assertEqual(counts["fact_candidate_rows"], 0)

    def test_unmatched_provider_rows_are_counted(self):
        data = self.data_frame("Unmapped NHS Trust")
        providers = self.provider_frame("Example NHS Trust")
        counts = source_integrity.source_validation_counts(data, providers)
        self.assertEqual(counts["unmatched_provider_rows"], 1)

    def test_full_source_duplicate_is_counted(self):
        data = pd.concat([self.data_frame(), self.data_frame()], ignore_index=True)
        providers = self.provider_frame("Example NHS Trust")
        counts = source_integrity.source_validation_counts(data, providers)
        self.assertEqual(counts["duplicate_rows"], 2)
        self.assertEqual(counts["duplicate_fact_key_rows"], 2)

    def test_repeated_provider_key_is_only_ambiguous_for_multiple_codes(self):
        data = self.data_frame()
        providers = self.provider_frame("Example NHS Trust", "Example NHS Trust")
        counts = source_integrity.source_validation_counts(data, providers)
        self.assertEqual(counts["ambiguous_provider_keys"], 1)

        providers.loc[1, "org_code"] = providers.loc[0, "org_code"]
        counts = source_integrity.source_validation_counts(data, providers)
        self.assertEqual(counts["ambiguous_provider_keys"], 0)
        self.assertEqual(counts["duplicate_provider_rows"], 2)


if __name__ == "__main__":
    unittest.main()


# load_tac_data imports source_integrity as a top-level module, so its folder must be on sys.path.
import sys
import tempfile

sys.path.insert(0, str(MODULE_PATH.parent))
LOADER_SPEC = importlib.util.spec_from_file_location(
    "load_tac_data", MODULE_PATH.parent / "load_tac_data.py"
)
load_tac_data = importlib.util.module_from_spec(LOADER_SPEC)
assert LOADER_SPEC.loader is not None
LOADER_SPEC.loader.exec_module(load_tac_data)


class SourceFileNameTests(unittest.TestCase):
    def test_both_naming_styles_are_found_and_illustrative_is_skipped(self):
        names = [
            "tac_nhs_trusts_2021_22.xlsx",
            "TAC_NHS_foundation_trusts_2022-23.xlsx",
            "tac_illustrative_2023_24.xlsx",
            "notes.xlsx",
        ]
        with tempfile.TemporaryDirectory() as tmp:
            for name in names:
                (Path(tmp) / name).touch()
            found = [p.name for p in load_tac_data.find_tac_files(Path(tmp))]
        self.assertEqual(
            found,
            ["TAC_NHS_foundation_trusts_2022-23.xlsx", "tac_nhs_trusts_2021_22.xlsx"],
        )

    def test_year_reads_with_underscore_or_hyphen(self):
        self.assertEqual(
            load_tac_data.filename_to_financial_year("tac_nhs_trusts_2021_22.xlsx"), "2021/22"
        )
        self.assertEqual(
            load_tac_data.filename_to_financial_year("TAC_NHS_trusts_2023-24.xlsx"), "2023/24"
        )

    def test_trust_type_from_either_style(self):
        self.assertEqual(
            load_tac_data.filename_to_trust_type("tac_nhs_foundation_trusts_2021_22.xlsx"),
            "FOUNDATION_TRUST",
        )
        self.assertEqual(
            load_tac_data.filename_to_trust_type("TAC_NHS_trusts_2023-24.xlsx"), "NHS_TRUST"
        )
