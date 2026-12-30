import sys
import tempfile
import unittest
from pathlib import Path

import openpyxl

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "ingestion"))
import build_column_reference as columns  # noqa: E402


class ReadFormTests(unittest.TestCase):
    """The names must come from the cell under each code, for the right ledger and unit."""

    def read(self, rows):
        workbook = openpyxl.Workbook()
        sheet = workbook.active
        sheet.title = "TAC09 Staff"
        for row in rows:
            sheet.append(row)
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "form.xlsx"
            workbook.save(path)
            return columns.read_form(path, "2025/26")

    def test_same_code_keeps_a_separate_name_and_unit_in_each_ledger(self):
        found = self.read([
            [None, None, "Table ID", 2],
            ["Note 5.2 Employee expenses", "A09CY01", "A09PY01", "Maincode"],
            [None, "Total", "Total"],
            [None, "2025/26", "2024/25"],
            [None, "£000", "£000", "Subcode"],
            [None, None, "Table ID", 3],
            ["Note 5.3 Average number of employees", "A09CY01", "A09PY01", "Maincode"],
            [None, "Total", "Total"],
            [None, "2025/26", "2024/25"],
            [None, "No.", "No.", "Subcode"],
        ])
        # The prior year column is left out, because the ledger holds current year amounts only.
        self.assertEqual(found, {
            ("2025/26", "TAC09 Staff", 2, "A09CY01"): ("Note 5.2 Employee expenses", "Total", "£000", "Form"),
            ("2025/26", "TAC09 Staff", 3, "A09CY01"): ("Note 5.3 Average number of employees", "Total", "No.", "Form"),
        })

    def test_column_without_a_heading_is_named_and_marked(self):
        found = self.read([
            [None, "Table ID", 5],
            ["Note 5.4 Early retirements", "A09CY15", "Maincode"],
            [None, "2025/26"],
            [None, "No.", "Subcode"],
        ])
        self.assertEqual(found[("2025/26", "TAC09 Staff", 5, "A09CY15")],
                         ("Note 5.4 Early retirements", "Number", "No.", "No heading on form"))

    def test_missing_unit_stops_the_build(self):
        with self.assertRaises(ValueError):
            self.read([[None, "Table ID", 2], ["Note", "A09CY01", "Maincode"], [None, "Total"]])


if __name__ == "__main__":
    unittest.main()
