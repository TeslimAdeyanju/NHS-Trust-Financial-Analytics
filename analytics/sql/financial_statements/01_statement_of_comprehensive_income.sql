-- =============================================================================
-- 01_statement_of_comprehensive_income.sql
-- Statement: Statement of Comprehensive Income (TAC02 SoCI)
--
-- The income statement: income, less operating costs, less finance costs, gives the
-- surplus or deficit for the year. Changes in asset values that bypass the result
-- follow underneath, down to total comprehensive income.
--
-- Source: nhs_gold.v_financial_statements, which holds every line of the four main
-- statements in print order. Amounts are £000s in the data; columns ending _m are
-- £ million. Signs follow the accounts: costs, liabilities and payments are negative.
-- No query names a year or a trust: this year is the latest year in the data.
--
-- Each "-- name:" block becomes one section of the matching notebook
-- (analytics/python/reporting/build_notebooks.py). The file also runs top to bottom in any MySQL client:
--     mysql -u root -p nhs_gold < analytics/sql/financial_statements/01_statement_of_comprehensive_income.sql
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
-- The income statement for all trusts, this year against last year, line by line.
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
WHERE s.statement = 'Comprehensive Income'
GROUP BY s.line_no, s.section, s.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY s.line_no;


-- name: five_year_summary
-- The main results for every year: the operating result, the result for the year
-- and total comprehensive income.
-- Technique: conditional aggregation on the account code. Each year is a row, so
-- a new year adds itself.
SELECT
    financial_year,
    COUNT(DISTINCT org_code) AS trusts,
    ROUND(SUM(CASE WHEN sub_code = 'SCI0100A' THEN amount_000s END) / 1000, 1) AS patient_care_income_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCI0110A' THEN amount_000s END) / 1000, 1) AS other_income_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCI0125A' THEN amount_000s END) / 1000, 1) AS operating_expenses_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCI0140A' THEN amount_000s END) / 1000, 1) AS operating_result_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCI0180'  THEN amount_000s END) / 1000, 1) AS net_finance_costs_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCI0240'  THEN amount_000s END) / 1000, 1) AS result_for_year_m,
    ROUND(SUM(CASE WHEN sub_code = 'SOC0190'  THEN amount_000s END) / 1000, 1) AS total_comprehensive_income_m
FROM v_financial_statements
WHERE statement = 'Comprehensive Income'
GROUP BY financial_year
ORDER BY financial_year;


-- name: official_measure
-- NHS England judges the sector on the surplus or deficit before impairments and
-- transfers. This starts from the result for the year and takes both out. Trusts
-- in deficit are counted without charitable funds, as in the official count.
-- Technique: work out each trust first in a CTE, then add up. A deficit count is
-- wrong if it is taken after the amounts have been totalled.
WITH trust_year AS (
    SELECT
        financial_year,
        org_code,
        SUM(CASE WHEN sub_code = 'SCI0240' THEN total_000s ELSE 0 END)  AS result_for_year,
        SUM(CASE WHEN sub_code = 'SCI0210' THEN total_000s ELSE 0 END)  AS transfers,
        -- net impairments charged to the operating result, held as a positive cost
        SUM(CASE WHEN sub_code = 'IMP0045' AND main_code = 'A12CY01'
                 THEN total_000s ELSE 0 END)                            AS impairments,
        -- charitable funds column of the Statement of Changes in Equity
        SUM(CASE WHEN sub_code IN ('SCE0050', 'SCE0255') AND main_code = 'A04CY02'
                 THEN total_000s ELSE 0 END)                            AS charitable_funds
    FROM nhs_silver.fct_tac
    WHERE sub_code IN ('SCI0240', 'SCI0210', 'IMP0045', 'SCE0050', 'SCE0255')
    GROUP BY financial_year, org_code
)
SELECT
    financial_year,
    COUNT(*)                                                                     AS trusts,
    ROUND(SUM(result_for_year) / 1000, 1)                                        AS result_for_year_m,
    ROUND(SUM(impairments) / 1000, 1)                                            AS add_back_impairments_m,
    ROUND(-SUM(transfers) / 1000, 1)                                             AS take_out_transfers_m,
    ROUND(SUM(result_for_year + impairments - transfers) / 1000, 1)              AS before_impairments_and_transfers_m,
    SUM(result_for_year + impairments - transfers - charitable_funds < 0)        AS trusts_in_deficit
FROM trust_year
GROUP BY financial_year
ORDER BY financial_year;


-- name: statement_by_sector
-- The latest year split by type of trust, to show where the deficit sits.
-- Technique: the same pivot with sectors as the columns, and a total that adds
-- all of them.
SELECT
    section,
    line_name,
    ROUND(SUM(CASE WHEN sector = 'Acute'         THEN amount_000s ELSE 0 END) / 1000, 1) AS acute_m,
    ROUND(SUM(CASE WHEN sector = 'Mental Health' THEN amount_000s ELSE 0 END) / 1000, 1) AS mental_health_m,
    ROUND(SUM(CASE WHEN sector = 'Community'     THEN amount_000s ELSE 0 END) / 1000, 1) AS community_m,
    ROUND(SUM(CASE WHEN sector = 'Ambulance'     THEN amount_000s ELSE 0 END) / 1000, 1) AS ambulance_m,
    ROUND(SUM(CASE WHEN sector = 'Specialist'    THEN amount_000s ELSE 0 END) / 1000, 1) AS specialist_m,
    ROUND(SUM(amount_000s) / 1000, 1) AS all_sectors_m
FROM v_financial_statements
WHERE statement = 'Comprehensive Income'
  AND financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
GROUP BY line_no, section, line_name
HAVING all_sectors_m <> 0
ORDER BY line_no;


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
WHERE s.statement = 'Comprehensive Income'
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
    WHERE statement = 'Comprehensive Income'
      AND rolls_up_to IS NOT NULL
    GROUP BY rolls_up_to, org_code, financial_year
),
printed AS (
    SELECT line_no, line_name, sub_code, org_code, financial_year, SUM(amount_000s) AS printed_000s
    FROM v_financial_statements
    WHERE statement = 'Comprehensive Income'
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
-- The result for the year and total comprehensive income must match the other statements.
-- Technique: one CTE brings the matching lines side by side for each trust and
-- year, then UNION ALL reports one row per check.
WITH trust_year AS (
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN statement = 'Comprehensive Income' AND sub_code = 'SCI0240' THEN amount_000s ELSE 0 END) AS a1,
        SUM(CASE WHEN statement = 'Changes in Equity' AND sub_code = 'SCE0050' THEN amount_000s ELSE 0 END) AS b1,
        SUM(CASE WHEN statement = 'Comprehensive Income' AND sub_code = 'SCI0140A' THEN amount_000s ELSE 0 END) AS a2,
        SUM(CASE WHEN statement = 'Cash Flows' AND sub_code = 'SCF0100A' THEN amount_000s ELSE 0 END) AS b2
    FROM v_financial_statements
    WHERE sub_code IN ('SCE0050', 'SCF0100A', 'SCI0140A', 'SCI0240')
    GROUP BY org_code, financial_year
)
SELECT 'Result for the year = Changes in Equity' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(a1 - b1) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(a1 - b1)), 1) AS largest_difference_000s
FROM trust_year
UNION ALL
SELECT 'Operating result = Cash Flows' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(a2 - b2) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(a2 - b2)), 1) AS largest_difference_000s
FROM trust_year;
