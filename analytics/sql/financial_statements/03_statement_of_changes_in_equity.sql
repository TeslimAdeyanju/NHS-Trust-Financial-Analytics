-- =============================================================================
-- 03_statement_of_changes_in_equity.sql
-- Statement: Statement of Changes in Equity (TAC04 SOCIE)
--
-- Why taxpayers' equity moved between 1 April and 31 March. The rows are the reasons,
-- such as the deficit for the year or new government funding. The columns are the
-- reserves they went to.
--
-- Source: nhs_gold.v_financial_statements, which holds every line of the four main
-- statements in print order. Amounts are £000s in the data; columns ending _m are
-- £ million. Signs follow the accounts: costs, liabilities and payments are negative.
-- No query names a year or a trust: this year is the latest year in the data.
--
-- Each "-- name:" block becomes one section of the matching notebook
-- (analytics/python/reporting/build_notebooks.py). The file also runs top to bottom in any MySQL client:
--     mysql -u root -p nhs_gold < analytics/sql/financial_statements/03_statement_of_changes_in_equity.sql
-- =============================================================================

USE nhs_gold;


-- name: reporting_years
-- Which two years the statement compares, and how many trusts are in each. Trusts merge and
-- some are missing because their audits were late, so part of any change between years comes from the trusts
-- covered and not from their finances.
-- Technique: a CTE that reads the latest and previous year from the data, so
-- nothing has to be edited when a new year is loaded.
WITH years AS (
    SELECT MAX(financial_year) AS this_year,
           (SELECT MAX(financial_year) FROM nhs_silver.fct_tac
            WHERE financial_year < (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)) AS last_year
    FROM nhs_silver.fct_tac
)
SELECT
    IF(s.financial_year = y.this_year, 'this_year', 'last_year') AS column_name,
    s.financial_year,
    COUNT(DISTINCT s.org_code)                                   AS trusts
FROM v_financial_statements s
JOIN years y ON s.financial_year IN (y.this_year, y.last_year)
WHERE s.statement = 'Comprehensive Income'
  AND s.sub_code = 'SCI0100A'
GROUP BY s.financial_year, y.this_year
ORDER BY s.financial_year DESC;


-- name: full_statement
-- Opening equity, every movement and closing equity for all trusts, this year
-- against last year.
-- Lines that are zero in both years are left out.
-- Technique: conditional aggregation turns two years of rows into two columns.
-- The print order comes from line_no, so no line has to be typed into the query.
WITH years AS (
    SELECT MAX(financial_year) AS this_year,
           (SELECT MAX(financial_year) FROM nhs_silver.fct_tac
            WHERE financial_year < (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)) AS last_year
    FROM nhs_silver.fct_tac
)
SELECT
    s.section,
    s.line_name,
    ROUND(SUM(CASE WHEN s.financial_year = y.this_year THEN s.amount_000s ELSE 0 END) / 1000, 1) AS this_year_m,
    ROUND(SUM(CASE WHEN s.financial_year = y.last_year THEN s.amount_000s ELSE 0 END) / 1000, 1) AS last_year_m,
    ROUND(SUM(CASE WHEN s.financial_year = y.this_year THEN s.amount_000s
                   ELSE -s.amount_000s END) / 1000, 1)                                           AS change_m
FROM v_financial_statements s
JOIN years y ON s.financial_year IN (y.this_year, y.last_year)
WHERE s.statement = 'Changes in Equity'
GROUP BY s.line_no, s.section, s.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY s.line_no;


-- name: movements_by_reserve
-- The latest year as it is printed in the accounts, with the reserves as columns.
-- Four small reserves are added together as other reserves.
-- Technique: pivot on the reserve. Transfers between reserves add to zero across
-- the row, because they move money without changing the total.
SELECT
    section,
    line_name,
    ROUND(SUM(CASE WHEN reserve = 'Public dividend capital'        THEN amount_000s ELSE 0 END) / 1000, 1) AS public_dividend_capital_m,
    ROUND(SUM(CASE WHEN reserve = 'Revaluation reserve'            THEN amount_000s ELSE 0 END) / 1000, 1) AS revaluation_reserve_m,
    ROUND(SUM(CASE WHEN reserve = 'Income and expenditure reserve' THEN amount_000s ELSE 0 END) / 1000, 1) AS income_expenditure_reserve_m,
    ROUND(SUM(CASE WHEN reserve = 'Charitable funds'               THEN amount_000s ELSE 0 END) / 1000, 1) AS charitable_funds_m,
    ROUND(SUM(CASE WHEN reserve IN ('Other reserves', 'Merger reserve', 'Financial assets reserve',
                                    'Non-controlling interest') THEN amount_000s ELSE 0 END) / 1000, 1) AS other_reserves_m,
    ROUND(SUM(amount_000s) / 1000, 1) AS total_m
FROM v_financial_statements
WHERE statement = 'Changes in Equity'
  AND financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
GROUP BY line_no, section, line_name
HAVING MAX(ABS(amount_000s)) > 0
ORDER BY line_no;


-- name: five_year_summary
-- What moved equity in each year. The deficit reduces it and new public dividend
-- capital adds to it. Opening equity can differ from last year's closing equity
-- because different trusts are in the data.
-- Technique: conditional aggregation on the account code. Each year is a row, so
-- a new year adds itself.
SELECT
    financial_year,
    COUNT(DISTINCT org_code) AS trusts,
    ROUND(SUM(CASE WHEN sub_code = 'SCE0010' THEN amount_000s END) / 1000, 1) AS opening_equity_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCE0050' THEN amount_000s END) / 1000, 1) AS result_for_year_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCE0090' THEN amount_000s END) / 1000, 1) AS impairments_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCE0100' THEN amount_000s END) / 1000, 1) AS ppe_revaluations_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCE0200' THEN amount_000s END) / 1000, 1) AS capital_received_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCE0210' THEN amount_000s END) / 1000, 1) AS capital_repaid_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCE0270' THEN amount_000s END) / 1000, 1) AS closing_equity_m
FROM v_financial_statements
WHERE statement = 'Changes in Equity'
GROUP BY financial_year
ORDER BY financial_year;


-- name: choose_trust
-- Pick one trust, to see the statement as it appears in a single set of accounts.
-- Technique: a session variable as the parameter. If it is not set, COALESCE falls
-- back to the trust with the largest income. CONVERT ... COLLATE gives the variable
-- the same collation as the tables.
SET @org_code = CONVERT(COALESCE(
    @org_code,
    (SELECT org_code
     FROM v_financial_statements
     WHERE statement = 'Comprehensive Income'
       AND sub_code IN ('SCI0100A', 'SCI0110A')
       AND financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
     GROUP BY org_code
     ORDER BY SUM(amount_000s) DESC
     LIMIT 1)
) USING utf8mb4) COLLATE utf8mb4_unicode_ci;
SELECT org_code, organisation_name, sector, region, trust_type
FROM nhs_silver.dim_trust
WHERE org_code = @org_code;


-- name: one_trust_statement
-- The same statement for the chosen trust. A trust missing from last year's data shows
-- zeros in that column.
-- Technique: the full statement query with one extra filter.
WITH years AS (
    SELECT MAX(financial_year) AS this_year,
           (SELECT MAX(financial_year) FROM nhs_silver.fct_tac
            WHERE financial_year < (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)) AS last_year
    FROM nhs_silver.fct_tac
)
SELECT
    s.section,
    s.line_name,
    ROUND(SUM(CASE WHEN s.financial_year = y.this_year THEN s.amount_000s ELSE 0 END) / 1000, 1) AS this_year_m,
    ROUND(SUM(CASE WHEN s.financial_year = y.last_year THEN s.amount_000s ELSE 0 END) / 1000, 1) AS last_year_m
FROM v_financial_statements s
JOIN years y ON s.financial_year IN (y.this_year, y.last_year)
WHERE s.statement = 'Changes in Equity'
  AND s.org_code = @org_code
GROUP BY s.line_no, s.section, s.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY s.line_no;


-- name: check_the_totals
-- Re-add every total from its own lines, for every trust and year. The differences should be zero.
-- Technique: a self-join on rolls_up_to, which says which total each line feeds.
WITH lines_added AS (
    SELECT rolls_up_to AS sub_code, org_code, financial_year, SUM(amount_000s) AS added_000s
    FROM v_financial_statements
    WHERE statement = 'Changes in Equity'
      AND rolls_up_to IS NOT NULL
    GROUP BY rolls_up_to, org_code, financial_year
),
printed AS (
    SELECT line_no, line_name, sub_code, org_code, financial_year, SUM(amount_000s) AS printed_000s
    FROM v_financial_statements
    WHERE statement = 'Changes in Equity'
      AND is_total = 1
    GROUP BY line_no, line_name, sub_code, org_code, financial_year
)
SELECT
    p.line_name                                               AS total,
    COUNT(*)                                                  AS trust_years_checked,
    ROUND(MAX(ABS(p.printed_000s - a.added_000s)), 1)         AS largest_difference_000s,
    SUM(ABS(p.printed_000s - a.added_000s) > 1)               AS trust_years_that_differ
FROM printed p
JOIN lines_added a USING (sub_code, org_code, financial_year)
GROUP BY p.line_no, p.line_name
ORDER BY p.line_no;


-- name: check_against_other_statements
-- The movements must match the income statement, the balance sheet and the cash
-- flow statement.
-- Technique: one CTE brings the matching lines side by side for each trust and
-- year, then UNION ALL reports one row per check.
WITH trust_year AS (
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN statement = 'Changes in Equity' AND sub_code = 'SCE0050' THEN amount_000s ELSE 0 END) AS a1,
        SUM(CASE WHEN statement = 'Comprehensive Income' AND sub_code = 'SCI0240' THEN amount_000s ELSE 0 END) AS b1,
        SUM(CASE WHEN statement = 'Changes in Equity' AND sub_code = 'SCE0270' THEN amount_000s ELSE 0 END) AS a2,
        SUM(CASE WHEN statement = 'Financial Position' AND sub_code = 'BAL1500' THEN amount_000s ELSE 0 END) AS b2,
        SUM(CASE WHEN statement = 'Changes in Equity' AND sub_code = 'SCE0200' THEN amount_000s ELSE 0 END) AS a3,
        SUM(CASE WHEN statement = 'Cash Flows' AND sub_code = 'SCF0245' THEN amount_000s ELSE 0 END) AS b3
    FROM v_financial_statements
    WHERE sub_code IN ('BAL1500', 'SCE0050', 'SCE0200', 'SCE0270', 'SCF0245', 'SCI0240')
    GROUP BY org_code, financial_year
)
SELECT 'Result for the year = Comprehensive Income' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(a1 - b1) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(a1 - b1)), 1) AS largest_difference_000s
FROM trust_year
UNION ALL
SELECT 'Closing equity = Financial Position' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(a2 - b2) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(a2 - b2)), 1) AS largest_difference_000s
FROM trust_year
UNION ALL
SELECT 'Capital received = Cash Flows' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(a3 - b3) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(a3 - b3)), 1) AS largest_difference_000s
FROM trust_year;
