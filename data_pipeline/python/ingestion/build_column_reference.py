"""
Read the name of every MainCode (form column) from NHS England's illustrative TAC forms.

Purpose: the TAC files hold a column code and an amount, such as A09CY01P and 1,250. The code
says which column of the form the amount sits in, but not what that column means. On the blank
forms NHS England prints each code directly above its heading, so the names can be read from the
source rather than typed.

The names are kept by year, worksheet, ledger and code, not by code alone. NHS England reuses
codes: A29CY01 in ledger 2 of the losses form was a value in £000 in 2021/22 and a number of
cases from 2022/23. One name for each code would mislabel some amounts.

Usage:  python data_pipeline/python/ingestion/build_column_reference.py
Input:  data/raw/tac_illustrative_<year>.xlsx, one file for each year
Output: data_pipeline/sql/schema/create_column_names.sql (committed; never edit it by hand)
"""

import logging
import re
from pathlib import Path

import openpyxl

logging.basicConfig(level=logging.INFO, format="%(asctime)s  %(levelname)-8s %(message)s")
log = logging.getLogger(__name__)

REPO_ROOT = Path(__file__).resolve().parents[3]
RAW_DIR = REPO_ROOT / "data" / "raw"
SQL_OUT = REPO_ROOT / "data_pipeline" / "sql" / "schema" / "create_column_names.sql"

# Only current year columns are named, because fct_tac holds current year amounts only.
CURRENT_YEAR_CODE = re.compile(r"^A\d{2}[A-Z]?CY\d{2}[A-Z]?$")

# The rows under a code hold its heading, a date and a unit. Dates add nothing to a name,
# because the year is already a column of the table.
DATE_ROW = re.compile(r"^(\d{4}/\d{2}|\d{4}-\d{2}-\d{2}.*|\d{1,2} [A-Z][a-z]{2} \d{4}|Accounts)$")
# 'Select' marks a drop-down for a number of schemes. '0' is a formatted £000 heading.
UNITS = {"£000": "£000", "+/- £000": "£000", "+ £000": "£000", "- £000": "£000", "0": "£000",
         "No.": "No.", "Select": "No.", "Years": "Years"}
HEADING_DEPTH = 5  # no form has more than four rows between the code and the first line

FROM_FORM, NO_HEADING, CORRECTED = "Form", "No heading on form", "Corrected"

# Columns that appear in the published amounts but are misprinted on, or missing from, that
# year's form. Each one is evidenced by the same form or by the form of another year.
# (year, worksheet, ledger, code): (note title, column name, unit)
CORRECTIONS = {
    # The form prints a date where the two codes should be; the headings beneath are intact.
    ("2021/22", "TAC28 Disclosures", 3, "A28CY02"): ("Note 38.1 Related party transactions", "Revenue", "£000"),
    ("2021/22", "TAC28 Disclosures", 3, "A28CY03"): ("Note 38.1 Related party transactions", "Expenditure", "£000"),
    # The form prints a date where this heading should be; the prior year column says Payables.
    ("2021/22", "TAC28 Disclosures", 4, "A28CY03"): ("Note 38.2 Related party balances", "Payables", "£000"),
    # The form prints A17CY02 twice, once for drugs and once for consumables.
    ("2022/23", "TAC17 Inventories", 1, "A17CY03"): ("Note 19 Inventory movements - 2022/23", "Consumables", "£000"),
    # Not on the form. Every amount equals the staff numbers total in A09CY01.
    ("2025/26", "TAC09 Staff", 4, "A09CY01A"): (
        "Note 5.3 Average number of employees (WTE basis)", "Total (repeats A09CY01, do not add)", "No."),
    # Dropped from the 2025/26 form but still published, always as zero. Named from 2024/25.
    ("2025/26", "TAC22 Provisions", 2, "A22CY09A"): (
        "Note 30.2 Movements in provisions for liabilities and charges - 2025/26",
        "Removal of trust dilapidation provision on consolidation of charitable fund", "£000"),
}


def clean(value) -> str:
    return re.sub(r"\s+", " ", str(value)).strip()


def read_heading(rows: list[tuple], code_row: int, col: int) -> tuple[str, str]:
    """Return (name, unit) from the cells beneath a column code."""
    parts = []
    for row in rows[code_row + 1: code_row + 1 + HEADING_DEPTH]:
        if col >= len(row) or row[col] is None:
            continue
        text = clean(row[col])
        if text in UNITS:
            return " ".join(parts).rstrip("*"), UNITS[text]
        if not DATE_ROW.match(text):
            parts.append(text)
    # Without a unit row the heading cannot be trusted, so stop rather than guess.
    raise ValueError(f"No unit found under row {code_row + 1}, column {col + 1}")


def read_form(path: Path, year: str) -> dict[tuple, tuple]:
    """Return {(year, worksheet, ledger, code): (note title, column name, unit, source)}."""
    workbook = openpyxl.load_workbook(path, data_only=True)
    columns = {}
    for sheet in workbook:
        worksheet = sheet.title.replace("&amp;", "&")
        rows = list(sheet.iter_rows(values_only=True))
        ledger = None
        for i, row in enumerate(rows):
            labels = [clean(c) if c is not None else "" for c in row]
            if "Table ID" in labels:
                after = labels[labels.index("Table ID") + 1:]
                ledger = int(next(c for c in after if c))
            if "Maincode" not in labels:
                continue
            title = next((c for c in labels if c and not CURRENT_YEAR_CODE.match(c)), "")
            for col, code in enumerate(labels):
                if not CURRENT_YEAR_CODE.match(code):
                    continue
                key = (year, worksheet, ledger, code)
                if key in columns:
                    log.warning("  %s is printed twice; the first heading is kept", key)
                    continue
                name, unit = read_heading(rows, i, col)
                source = FROM_FORM
                if not name:
                    # A single column headed only by a date and a unit needs no name on the form.
                    name, source = ("Number" if unit == "No." else "Amount"), NO_HEADING
                columns[key] = (title, name, unit, source)
    return columns


def build_reference() -> dict[tuple, tuple]:
    reference = {}
    forms = sorted(RAW_DIR.glob("tac_illustrative_*.xlsx"))
    if not forms:
        raise FileNotFoundError(f"No illustrative forms found in {RAW_DIR}")
    for path in forms:
        start, end = path.stem.rsplit("_", 2)[1:]
        columns = read_form(path, f"{start}/{end}")
        log.info("%s: %d columns", path.name, len(columns))
        reference.update(columns)
    reference.update({key: (*value, CORRECTED) for key, value in CORRECTIONS.items()})
    return reference


def sql_text(value: str) -> str:
    return "'" + value.replace("\\", "\\\\").replace("'", "''") + "'"


SQL_HEADER = """\
-- =============================================================================
-- create_column_names.sql
-- The name of every column code (MainCode) on the TAC forms.
--
-- dim_subcode names the line of a form, like an account code. This table names the
-- column, such as Total, Permanent and Other for staff costs, or Land, Buildings and
-- Plant for property. An amount needs both, as a cell in Excel needs a row and a column.
--
--   note_title   the note printed above the column
--   column_name  the heading of the column
--   unit         £000, No. or Years. TAC09 holds staff costs and staff numbers under
--                the same codes, so check the unit before adding anything.
--   name_source  Form                the heading as NHS England prints it
--                No heading on form  a single column with no heading, named Amount or Number
--                Corrected           misprinted on or missing from the form. The reason for
--                                    each one is in build_column_reference.py
--
-- There is one row for each year, worksheet, ledger and code, because NHS England reuses
-- codes. Always join on all four columns, never on main_code alone.
--
-- Written by data_pipeline/python/ingestion/build_column_reference.py. Do not edit by hand.
-- Safe to run again: the table is rebuilt and holds no financial data.
--   mysql -u root -p < data_pipeline/sql/schema/create_column_names.sql
-- =============================================================================

SET NAMES utf8mb4;

DROP TABLE IF EXISTS nhs_silver.dim_maincode;
CREATE TABLE nhs_silver.dim_maincode (
    financial_year  CHAR(7)      COLLATE utf8mb4_unicode_ci NOT NULL,
    worksheet_name  VARCHAR(50)  COLLATE utf8mb4_unicode_ci NOT NULL,
    table_id        SMALLINT     NOT NULL,
    main_code       VARCHAR(20)  COLLATE utf8mb4_unicode_ci NOT NULL,
    note_title      VARCHAR(250) COLLATE utf8mb4_unicode_ci NOT NULL,
    column_name     VARCHAR(120) COLLATE utf8mb4_unicode_ci NOT NULL,
    unit            VARCHAR(10)  COLLATE utf8mb4_unicode_ci NOT NULL,
    name_source     VARCHAR(20)  COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (financial_year, worksheet_name, table_id, main_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
"""


def write_sql(reference: dict[tuple, tuple]) -> None:
    lines = [SQL_HEADER]
    for year in sorted({key[0] for key in reference}):
        rows = [
            f"({sql_text(y)}, {sql_text(sheet)}, {ledger}, {sql_text(code)}, "
            + ", ".join(sql_text(v) for v in reference[(y, sheet, ledger, code)]) + ")"
            for y, sheet, ledger, code in sorted(k for k in reference if k[0] == year)
        ]
        lines += [
            f"-- {year}",
            "INSERT INTO nhs_silver.dim_maincode",
            "    (financial_year, worksheet_name, table_id, main_code, note_title, column_name, unit, name_source)",
            "VALUES",
            ",\n".join(rows) + ";\n",
        ]
    SQL_OUT.write_text("\n".join(lines), encoding="utf-8")
    log.info("Wrote %d column names to %s", len(reference), SQL_OUT.relative_to(REPO_ROOT))


if __name__ == "__main__":
    write_sql(build_reference())
