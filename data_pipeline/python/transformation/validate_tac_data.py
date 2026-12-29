"""
validate_tac_data.py
--------------------
Post-load business rule validation for NHS TAC data across nhs_silver (conformed dims/fact)
and nhs_gold (analytical views).

Runs after load_tac_data.py has populated fct_tac and dim_trust.
Checks are classified as CRITICAL (pipeline should halt) or WARNING (log and continue).

Results are written to data/processed/validation_report.csv.

Usage:
    python data_pipeline/python/transformation/validate_tac_data.py
"""

import logging
import os
import sys
from dataclasses import dataclass, field
from datetime import UTC, datetime
from pathlib import Path

import pandas as pd
from sqlalchemy import create_engine, text
from sqlalchemy.engine import URL

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s  %(levelname)-8s  %(message)s",
    datefmt="%H:%M:%S",
)
log = logging.getLogger(__name__)

# ── Config ──────────────────────────────────────────────────────────────────

DB_USER     = os.getenv("DB_USER", "root")
DB_PASSWORD = os.getenv("DB_PASSWORD")
DB_HOST     = os.getenv("DB_HOST", "127.0.0.1")
DB_PORT     = int(os.getenv("DB_PORT", "3306"))
SILVER_DB   = "nhs_silver"   # row-level checks connect here; view-level checks qualify nhs_gold.*

REPORT_PATH = Path("data/processed/validation_report.csv")

# Expected values derived from the published NHS TAC data
EXPECTED = {
    "fact_row_min":           3_500_000,   # five years, roughly 0.66M to 0.80M rows each
    "trust_count_min":        200,          # at least 200 active trusts
    # Bands for the latest year. Review them when a new year is loaded.
    "income_total_bn":        (140, 152),   # sector total income
    "deficit_trusts":         (70, 140),    # trusts with a negative operating result
    "avg_ebitda":             (2.0, 7.0),   # average EBITDA margin %
    "avg_pay_pct_acute":      (60, 75),     # pay as % of income, acute sector
}

FINANCIAL_YEARS = ["2021/22", "2022/23", "2023/24", "2024/25", "2025/26"]
LATEST_YEAR = FINANCIAL_YEARS[-1]


# ── Result collector ─────────────────────────────────────────────────────────

@dataclass
class ValidationResult:
    check_name: str
    severity: str           # CRITICAL | WARNING | INFO
    passed: bool
    detail: str
    run_ts: str = field(default_factory=lambda: datetime.now(UTC).isoformat())


results: list[ValidationResult] = []


def record(check_name: str, severity: str, passed: bool, detail: str) -> None:
    r = ValidationResult(check_name, severity, passed, detail)
    results.append(r)
    symbol = "PASS" if passed else severity
    log.info("  [%s] %s — %s", symbol, check_name, detail)


# ── Checks ───────────────────────────────────────────────────────────────────

def check_row_counts(conn) -> None:
    """Validate fact table and dimension sizes."""
    fact_count = conn.execute(text("SELECT COUNT(*) FROM fct_tac")).scalar()
    record(
        "fct_tac row count",
        "CRITICAL",
        fact_count >= EXPECTED["fact_row_min"],
        f"{fact_count:,} rows (expected ≥ {EXPECTED['fact_row_min']:,})",
    )

    trust_count = conn.execute(text("SELECT COUNT(*) FROM dim_trust")).scalar()
    record(
        "dim_trust row count",
        "CRITICAL",
        trust_count >= EXPECTED["trust_count_min"],
        f"{trust_count} trusts (expected ≥ {EXPECTED['trust_count_min']})",
    )


def check_year_coverage(conn) -> None:
    """Every expected financial year must be present in the fact table."""
    years_present = {
        row[0]
        for row in conn.execute(text("SELECT DISTINCT financial_year FROM fct_tac"))
    }
    for year in FINANCIAL_YEARS:
        record(
            f"year coverage: {year}",
            "CRITICAL",
            year in years_present,
            f"{'found' if year in years_present else 'MISSING'} in fct_tac",
        )


def check_no_null_org_codes(conn) -> None:
    """No fct_tac rows should have a missing or malformed org_code."""
    null_count = conn.execute(
        text("SELECT COUNT(*) FROM fct_tac WHERE org_code IS NULL OR TRIM(org_code) = ''")
    ).scalar()
    record(
        "no null org_codes in fct_tac",
        "CRITICAL",
        null_count == 0,
        f"{null_count} rows with null/empty org_code",
    )


def check_no_duplicate_keys(conn) -> None:
    """Unique constraint (org_code, financial_year, main_code, sub_code) must hold."""
    dupe_count = conn.execute(text("""
        SELECT COUNT(*) FROM (
            SELECT org_code, financial_year, main_code, sub_code
            FROM fct_tac
            GROUP BY org_code, financial_year, main_code, sub_code
            HAVING COUNT(*) > 1
        ) dupes
    """)).scalar()
    record(
        "no duplicate fact keys",
        "CRITICAL",
        dupe_count == 0,
        f"{dupe_count} duplicate (org_code, year, main_code, sub_code) combinations",
    )


def check_income_totals(conn) -> None:
    """Sector total income for the latest year should be within expected range."""
    row = conn.execute(text("""
        SELECT SUM(total_income_000s) / 1e6
        FROM nhs_gold.v_income_expenditure
        WHERE financial_year = :fy
    """), {"fy": LATEST_YEAR}).fetchone()
    total_bn = float(row[0]) if row[0] else 0
    lo, hi = EXPECTED["income_total_bn"]
    record(
        f"total income {LATEST_YEAR} in expected range",
        "WARNING",
        lo <= total_bn <= hi,
        f"£{total_bn:.1f}bn (expected £{lo}–{hi}bn)",
    )


def check_deficit_count(conn) -> None:
    """Number of deficit trusts in the latest year should be in the expected band."""
    count = conn.execute(text("""
        SELECT SUM(is_deficit)
        FROM nhs_gold.v_trust_annual_scorecard
        WHERE financial_year = :fy
    """), {"fy": LATEST_YEAR}).scalar() or 0
    lo, hi = EXPECTED["deficit_trusts"]
    record(
        f"deficit trust count {LATEST_YEAR}",
        "WARNING",
        lo <= int(count) <= hi,
        f"{count} deficit trusts (expected {lo}–{hi})",
    )


def check_ebitda_margin(conn) -> None:
    """Average EBITDA margin in the latest year should be in the expected band."""
    row = conn.execute(text("""
        SELECT ROUND(AVG(ebitda_margin_pct), 1)
        FROM nhs_gold.v_kpis
        WHERE financial_year = :fy
          AND total_income_000s > 0
    """), {"fy": LATEST_YEAR}).fetchone()
    avg = float(row[0]) if row[0] else 0
    lo, hi = EXPECTED["avg_ebitda"]
    record(
        f"avg EBITDA margin {LATEST_YEAR}",
        "WARNING",
        lo <= avg <= hi,
        f"{avg}% (expected {lo}–{hi}%)",
    )


def check_pay_pct_acute(conn) -> None:
    """Average pay % of income for acute trusts should be within NHS benchmark range."""
    row = conn.execute(text("""
        SELECT ROUND(AVG(pay_pct_income), 1)
        FROM nhs_gold.v_kpis
        WHERE financial_year = :fy
          AND sector = 'Acute'
          AND total_income_000s > 0
    """), {"fy": LATEST_YEAR}).fetchone()
    avg = float(row[0]) if row[0] else 0
    lo, hi = EXPECTED["avg_pay_pct_acute"]
    record(
        f"avg pay % acute trusts {LATEST_YEAR}",
        "WARNING",
        lo <= avg <= hi,
        f"{avg}% (NHS benchmark {lo}–{hi}%)",
    )


def check_income_expenditure_balance(conn) -> None:
    """For each trust-year, operating_surplus should equal total_income - total_expenditure."""
    mismatched = conn.execute(text("""
        SELECT COUNT(*)
        FROM nhs_gold.v_income_expenditure
        WHERE ABS(
            (total_income_000s - total_expenditure_000s) - operating_surplus_000s
        ) > 1000   -- allow £1m rounding tolerance
          AND operating_surplus_000s IS NOT NULL
    """)).scalar() or 0
    record(
        "income - expenditure = operating surplus",
        "WARNING",
        mismatched == 0,
        f"{mismatched} trust-years where I&E doesn't balance (tolerance £1m)",
    )


def check_wte_plausibility(conn) -> None:
    """Total WTE should be positive and within a plausible range per trust."""
    implausible = conn.execute(text("""
        SELECT COUNT(*)
        FROM nhs_gold.v_workforce
        WHERE total_wte IS NOT NULL
          AND (total_wte <= 0 OR total_wte > 50000)
    """)).scalar() or 0
    record(
        "WTE values plausible (0 < WTE ≤ 50,000)",
        "WARNING",
        implausible == 0,
        f"{implausible} trust-years with implausible WTE",
    )


def check_workforce_mapping(conn) -> None:
    """Prove v_workforce reads the right TAC09 lines, not just plausible numbers.

    A range check cannot spot a wrong SubCode: nursing WTE alone looks like a plausible
    total. These two checks tie the view back to independent figures instead.
    """
    # 1. The published staff groups must add up to the total WTE the view uses.
    mismatched = conn.execute(text("""
        SELECT COUNT(*) FROM (
            SELECT f.org_code, f.financial_year, SUM(f.total_000s) AS group_wte
            FROM fct_tac f
            WHERE f.worksheet_name = 'TAC09 Staff' AND f.main_code = 'A09CY01'
              AND f.sub_code IN ('STA0370','STA0380','STA0390','STA0400','STA0410',
                                 'STA0420','STA0430','STA0440','STA0450','STA0480')
            GROUP BY f.org_code, f.financial_year
        ) g
        JOIN nhs_gold.v_workforce w
          ON w.org_code = g.org_code AND w.financial_year = g.financial_year
        WHERE w.total_wte IS NULL OR ABS(g.group_wte - w.total_wte) > 1
    """)).scalar() or 0
    record(
        "staff groups sum to total WTE",
        "CRITICAL",
        mismatched == 0,
        f"{mismatched} trust-years where staff groups differ from total WTE by more than 1",
    )

    # 2. The TAC09 pay bill must be close to staff costs in the TAC08 expenditure note.
    #    They differ a little (research, education and redundancy staff sit on other TAC08
    #    lines), so the sector ratio is tested, not each trust.
    rows = conn.execute(text("""
        SELECT w.financial_year, SUM(w.total_staff_cost_000s) / SUM(e.staff_cost_000s)
        FROM nhs_gold.v_workforce w
        JOIN nhs_gold.v_expenditure_breakdown e
          ON e.org_code = w.org_code AND e.financial_year = w.financial_year
        GROUP BY w.financial_year ORDER BY w.financial_year
    """)).fetchall()
    ratios = {year: float(ratio or 0) for year, ratio in rows}
    record(
        "TAC09 staff cost agrees to TAC08 staff cost",
        "CRITICAL",
        bool(ratios) and all(0.95 <= v <= 1.05 for v in ratios.values()),
        "; ".join(f"{y} ratio {v:.3f}" for y, v in ratios.items()) + " (expected 0.95 to 1.05)",
    )


def check_orphan_fact_rows(conn) -> None:
    """Every org_code in fct_tac must have a matching row in dim_trust."""
    orphans = conn.execute(text("""
        SELECT COUNT(DISTINCT f.org_code)
        FROM fct_tac f
        LEFT JOIN dim_trust t ON f.org_code = t.org_code
        WHERE t.org_code IS NULL
    """)).scalar() or 0
    record(
        "no orphan org_codes in fct_tac",
        "CRITICAL",
        orphans == 0,
        f"{orphans} org_codes in fct_tac not in dim_trust",
    )


def check_account_labels(conn) -> None:
    """Every account code in the fact table needs a label, or it vanishes from any joined query.

    A code with no dim_subcode row is like a ledger account missing from the chart of accounts:
    the total is right, but the lines listed under it no longer add up to it.
    """
    unlabelled = conn.execute(text("""
        SELECT COUNT(*) FROM (
            SELECT DISTINCT f.sub_code
            FROM fct_tac f
            LEFT JOIN dim_subcode d ON d.sub_code = f.sub_code
            WHERE d.sub_code IS NULL
        ) missing
    """)).scalar() or 0
    record(
        "every account code has a label",
        "CRITICAL",
        unlabelled == 0,
        f"{unlabelled} SubCodes in fct_tac have no row in dim_subcode",
    )


def check_column_names(conn) -> None:
    """Every form column in the fact table needs a name for its own year and ledger.

    NHS England changes the columns from year to year, so a new year fails here until
    build_column_reference.py has been run on that year's form.
    """
    unnamed = conn.execute(text("""
        SELECT COUNT(*) FROM (
            SELECT DISTINCT financial_year, worksheet_name, table_id, main_code FROM fct_tac
        ) f
        LEFT JOIN dim_maincode m USING (financial_year, worksheet_name, table_id, main_code)
        WHERE m.main_code IS NULL
    """)).scalar() or 0
    record(
        "every column code has a name",
        "CRITICAL",
        unnamed == 0,
        f"{unnamed} columns in fct_tac have no row in dim_maincode",
    )


def check_note_lines_cast_to_totals(conn) -> None:
    """Cast the notes: the lines marked is_subtotal = 0 must add up to the total each trust reported."""
    # (note, SubCodes to add, reported total). Patient income is listed twice on TAC06,
    # by nature (INC0...) and by source (INC1...), so each list is cast on its own.
    casts = [
        ("operating expenses", "TAC08 Op Exp", "%", "EXP0390"),
        ("patient income by nature", "TAC06 Op Inc 1", "INC0%", "INC0350"),
        ("patient income by source", "TAC06 Op Inc 1", "INC1%", "INC1220"),
        ("other operating income", "TAC07 Op Inc 2", "%", "INC1360"),
    ]
    tolerance_000s = 1
    for label, worksheet, pattern, total_code in casts:
        row = conn.execute(text("""
            SELECT COUNT(*) AS trust_years,
                   SUM(reported IS NULL OR ABS(lines_total - reported) > :tolerance) AS exceptions
            FROM (
                SELECT f.org_code, f.financial_year,
                       SUM(CASE WHEN d.is_subtotal = 0 AND f.sub_code LIKE :pattern
                                THEN f.total_000s ELSE 0 END)                       AS lines_total,
                       MAX(CASE WHEN f.sub_code = :total_code THEN f.total_000s END) AS reported
                FROM fct_tac f
                JOIN dim_subcode d ON d.sub_code = f.sub_code
                WHERE f.worksheet_name = :worksheet
                GROUP BY f.org_code, f.financial_year
            ) cast_check
        """), {"tolerance": tolerance_000s, "pattern": pattern,
               "total_code": total_code, "worksheet": worksheet}).mappings().one()
        exceptions = int(row["exceptions"] or 0)
        record(
            f"{label}: lines add up to {total_code}",
            "CRITICAL",
            row["trust_years"] > 0 and exceptions == 0,
            f"{exceptions} of {row['trust_years']} trust-years differ by more than £{tolerance_000s}k",
        )


def check_statement_reconciliation(conn) -> None:
    """Check statement coverage and residuals without treating missing values as zero."""
    coverage = conn.execute(text("""
        SELECT
            COUNT(*) AS trust_years,
            SUM(has_soci = 0) AS missing_soci,
            SUM(has_sofp = 0) AS missing_sofp,
            SUM(has_socf = 0) AS missing_socf
        FROM nhs_gold.v_statement_reconciliation
    """)).mappings().one()
    missing = int(coverage["missing_soci"] or 0) + int(coverage["missing_sofp"] or 0) + int(coverage["missing_socf"] or 0)
    record(
        "three-statement coverage",
        "CRITICAL",
        missing == 0,
        f"{coverage['trust_years']} trust-years; missing SoCI={coverage['missing_soci'] or 0}, "
        f"SoFP={coverage['missing_sofp'] or 0}, SoCF={coverage['missing_socf'] or 0}",
    )

    residual_checks = [
        ("SoCI operating reconciliation", "soci_operating_residual_000s"),
        ("SoFP equity reconciliation", "sofp_equity_residual_000s"),
        ("SoCF cash-movement reconciliation", "socf_cash_movement_residual_000s"),
        ("SoFP-to-SoCF closing-cash reconciliation", "cash_cross_statement_residual_000s"),
    ]
    tolerance_000s = 1
    for label, column in residual_checks:
        row = conn.execute(text(f"""
            SELECT
                SUM({column} IS NULL) AS missing_values,
                SUM(ABS({column}) > :tolerance) AS exceptions,
                MAX(ABS({column})) AS max_abs
            FROM nhs_gold.v_statement_reconciliation
        """), {"tolerance": tolerance_000s}).mappings().one()
        missing_values = int(row["missing_values"] or 0)
        exceptions = int(row["exceptions"] or 0)
        max_abs = float(row["max_abs"] or 0)
        record(
            label,
            "WARNING",
            missing_values == 0 and exceptions == 0,
            f"{exceptions} residuals exceed £{tolerance_000s}k; "
            f"{missing_values} missing; maximum absolute residual £{max_abs:.5f}k",
        )


# ── Runner ───────────────────────────────────────────────────────────────────

def run_all_checks(conn) -> None:
    checks = [
        check_row_counts,
        check_year_coverage,
        check_no_null_org_codes,
        check_no_duplicate_keys,
        check_orphan_fact_rows,
        check_account_labels,
        check_column_names,
        check_note_lines_cast_to_totals,
        check_income_totals,
        check_deficit_count,
        check_ebitda_margin,
        check_pay_pct_acute,
        check_income_expenditure_balance,
        check_wte_plausibility,
        check_workforce_mapping,
        check_statement_reconciliation,
    ]
    for check_fn in checks:
        try:
            check_fn(conn)
        except Exception as exc:
            record(check_fn.__name__, "CRITICAL", False, f"Exception: {exc}")


def write_report() -> None:
    REPORT_PATH.parent.mkdir(parents=True, exist_ok=True)
    df = pd.DataFrame([vars(r) for r in results])
    df.to_csv(REPORT_PATH, index=False)
    log.info("Validation report written to %s", REPORT_PATH)


def main() -> None:
    if not DB_PASSWORD:
        raise RuntimeError("DB_PASSWORD environment variable is required for MySQL access")
    url = URL.create(
        drivername="mysql+pymysql", username=DB_USER, password=DB_PASSWORD,
        host=DB_HOST, port=DB_PORT, database=SILVER_DB,
        query={"charset": "utf8mb4"},
    )
    engine = create_engine(url, echo=False)

    log.info("=" * 60)
    log.info("NHS TAC DATA VALIDATION")
    log.info("=" * 60)

    with engine.connect() as conn:
        run_all_checks(conn)

    write_report()

    passed   = sum(1 for r in results if r.passed)
    failed   = sum(1 for r in results if not r.passed)
    critical = sum(1 for r in results if not r.passed and r.severity == "CRITICAL")

    log.info("=" * 60)
    log.info("RESULTS: %d passed | %d failed (%d critical)", passed, failed, critical)
    log.info("=" * 60)

    if critical > 0:
        log.error("Critical validation failures detected — review validation_report.csv")
        sys.exit(1)


if __name__ == "__main__":
    main()
