-- =============================================================================
-- 04_statement_of_cash_flows.sql
-- Statement: Statement of Cash Flows (TAC05 SoCF)
--
-- How the operating result turns into cash, what was spent on assets, and how the
-- gap was funded. It ends with cash at 31 March.
--
-- Source: nhs_gold.v_financial_statements, which holds every line of the four main
-- statements in print order. Amounts are £000s in the data; columns ending _m are
-- £ million. Signs follow the accounts: costs, liabilities and payments are negative.
-- No query names a year or a trust: this year is the latest year in the data.
--
-- Each "-- name:" block becomes one section of the matching notebook
-- (analytics/python/reporting/build_notebooks.py). The file also runs top to bottom in any MySQL client:
--     mysql -u root -p nhs_gold < analytics/sql/financial_statements/04_statement_of_cash_flows.sql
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
-- The cash flow statement for all trusts, this year against last year, line by line.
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
WHERE s.statement = 'Cash Flows'
GROUP BY s.line_no, s.section, s.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY s.line_no;


-- name: five_year_summary
-- Cash from running services, cash spent on assets and cash from funding, for every
-- year. The three add up to the movement in cash.
-- Technique: conditional aggregation on the account code. Each year is a row, so
-- a new year adds itself.
SELECT
    financial_year,
    COUNT(DISTINCT org_code) AS trusts,
    ROUND(SUM(CASE WHEN sub_code = 'SCF0180' THEN amount_000s END) / 1000, 1) AS operating_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCF0240' THEN amount_000s END) / 1000, 1) AS investing_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCF0315' THEN amount_000s END) / 1000, 1) AS financing_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCF0245' THEN amount_000s END) / 1000, 1) AS of_which_capital_received_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCF0320' THEN amount_000s END) / 1000, 1) AS change_in_cash_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCF0355' THEN amount_000s END) / 1000, 1) AS closing_cash_m
FROM v_financial_statements
WHERE statement = 'Cash Flows'
GROUP BY financial_year
ORDER BY financial_year;


-- name: statement_by_sector
-- The latest cash flow statement split by type of trust.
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
WHERE statement = 'Cash Flows'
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
WHERE s.statement = 'Cash Flows'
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
    WHERE statement = 'Cash Flows'
      AND rolls_up_to IS NOT NULL
    GROUP BY rolls_up_to, org_code, financial_year
),
printed AS (
    SELECT line_no, line_name, sub_code, org_code, financial_year, SUM(amount_000s) AS printed_000s
    FROM v_financial_statements
    WHERE statement = 'Cash Flows'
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
-- The opening operating result and the closing cash must match the other
-- statements. A cash difference is a bank overdraft, which this statement takes off.
-- Technique: one CTE brings the matching lines side by side for each trust and
-- year, then UNION ALL reports one row per check.
WITH trust_year AS (
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN statement = 'Cash Flows' AND sub_code = 'SCF0100A' THEN amount_000s ELSE 0 END) AS a1,
        SUM(CASE WHEN statement = 'Comprehensive Income' AND sub_code = 'SCI0140A' THEN amount_000s ELSE 0 END) AS b1,
        SUM(CASE WHEN statement = 'Cash Flows' AND sub_code = 'SCF0355' THEN amount_000s ELSE 0 END) AS a2,
        SUM(CASE WHEN statement = 'Financial Position' AND sub_code = 'BAL1240' THEN amount_000s ELSE 0 END) AS b2
    FROM v_financial_statements
    WHERE sub_code IN ('BAL1240', 'SCF0100A', 'SCF0355', 'SCI0140A')
    GROUP BY org_code, financial_year
)
SELECT 'Operating result = Comprehensive Income' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(a1 - b1) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(a1 - b1)), 1) AS largest_difference_000s
FROM trust_year
UNION ALL
SELECT 'Closing cash = Financial Position' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(a2 - b2) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(a2 - b2)), 1) AS largest_difference_000s
FROM trust_year;
