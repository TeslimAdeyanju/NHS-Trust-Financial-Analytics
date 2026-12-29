-- =============================================================================
-- 04_fin_finance_costs_and_gains.sql
-- Note: Finance Income, Finance Costs and Other Gains (TAC11 Finance & Other)
--
-- Everything between the operating result and the result for the year: interest earned on
-- cash, the cost of private finance schemes, loans and leases, and gains or losses on
-- assets that were sold or revalued.
--
-- Source: nhs_gold.v_notes_to_the_accounts, which holds every line of these notes in
-- print order. Amounts are £000s in the data; columns ending _m are £ million. Costs
-- and impairments are positive here, as they are in the notes. In gains and losses, a loss is
-- negative.
-- No query names a year or a trust: this year is the latest year in the data.
--
-- Each "-- name:" block becomes one section of the matching notebook
-- (data_pipeline/python/reporting/build_notebooks.py). The file also runs top to bottom in any MySQL client:
--     mysql -u root -p nhs_gold < data_pipeline/sql/notes_to_the_accounts/04_fin_finance_costs_and_gains.sql
-- =============================================================================

USE nhs_gold;


-- name: reporting_years
-- Which two years the notes compare, and how many trusts are in each. Trusts merge and some
-- are missing because their audits were late, so part of any change between years comes from
-- the trusts covered.
-- Technique: a CTE that reads the latest and previous year from the data, so nothing has to be
-- edited when a new year is loaded.
WITH years AS (
    SELECT MAX(financial_year) AS this_year,
           (SELECT MAX(financial_year) FROM nhs_silver.fct_tac
            WHERE financial_year < (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)) AS last_year
    FROM nhs_silver.fct_tac
)
SELECT
    IF(n.financial_year = y.this_year, 'this_year', 'last_year') AS column_name,
    n.financial_year,
    COUNT(DISTINCT n.org_code)                                   AS trusts
FROM v_notes_to_the_accounts n
JOIN years y ON n.financial_year IN (y.this_year, y.last_year)
WHERE n.note = 'Finance Costs'
GROUP BY n.financial_year, y.this_year
ORDER BY n.financial_year DESC;


-- name: from_operating_result_to_final_result
-- The steps from the operating result to the result for the year, for every year. The public
-- dividend capital (PDC) dividend is what trusts pay the government for the capital it has put
-- in.
-- Technique: conditional aggregation on the lines of the Statement of Comprehensive Income.
-- The columns add across to the last one.
SELECT
    financial_year,
    ROUND(SUM(CASE WHEN sub_code = 'SCI0140A' THEN total_000s ELSE 0 END) / 1000, 1) AS operating_result_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCI0150' THEN total_000s ELSE 0 END) / 1000, 1) AS finance_income_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCI0160' THEN total_000s ELSE 0 END) / 1000, 1) AS finance_costs_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCI0170' THEN total_000s ELSE 0 END) / 1000, 1) AS pdc_dividend_m,
    ROUND(SUM(CASE WHEN sub_code IN ('SCI0190A', 'SCI0200', 'SCI0230', 'SCI0240B') THEN total_000s ELSE 0 END) / 1000, 1) AS gains_and_other_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCI0210' THEN total_000s ELSE 0 END) / 1000, 1) AS transfers_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCI0240' THEN total_000s ELSE 0 END) / 1000, 1) AS result_for_the_year_m
FROM nhs_silver.fct_tac
WHERE main_code = 'A02CY01'
  AND sub_code IN ('SCI0140A', 'SCI0150', 'SCI0160', 'SCI0170', 'SCI0190A', 'SCI0200', 'SCI0210', 'SCI0230',
                   'SCI0240', 'SCI0240B')
GROUP BY financial_year
ORDER BY financial_year;


-- name: finance_income
-- What trusts earned on their money. Nearly all of it is interest on bank accounts. Lines that
-- are zero in both years are left out.
-- Technique: conditional aggregation turns two years of rows into two columns. The headings
-- and print order come from the layout table.
WITH years AS (
    SELECT MAX(financial_year) AS this_year,
           (SELECT MAX(financial_year) FROM nhs_silver.fct_tac
            WHERE financial_year < (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)) AS last_year
    FROM nhs_silver.fct_tac
)
SELECT
    n.section,
    n.line_name,
    ROUND(SUM(CASE WHEN n.financial_year = y.this_year THEN n.amount ELSE 0 END) / 1000, 1) AS this_year_m,
    ROUND(SUM(CASE WHEN n.financial_year = y.last_year THEN n.amount ELSE 0 END) / 1000, 1) AS last_year_m,
    ROUND(SUM(CASE WHEN n.financial_year = y.this_year THEN n.amount
                   ELSE -n.amount END) / 1000, 1)                                          AS change_m
FROM v_notes_to_the_accounts n
JOIN years y ON n.financial_year IN (y.this_year, y.last_year)
WHERE n.note = 'Finance Income'
GROUP BY n.line_no, n.section, n.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY n.line_no;


-- name: finance_costs
-- What trusts paid, or came to owe, on their debts. When payments on a private finance scheme
-- rise with inflation, the whole future increase is added to the debt and charged at once,
-- although no cash is paid for it yet. Lines that are zero in both years are left out.
-- Technique: conditional aggregation turns two years of rows into two columns. The headings
-- and print order come from the layout table.
WITH years AS (
    SELECT MAX(financial_year) AS this_year,
           (SELECT MAX(financial_year) FROM nhs_silver.fct_tac
            WHERE financial_year < (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)) AS last_year
    FROM nhs_silver.fct_tac
)
SELECT
    n.section,
    n.line_name,
    ROUND(SUM(CASE WHEN n.financial_year = y.this_year THEN n.amount ELSE 0 END) / 1000, 1) AS this_year_m,
    ROUND(SUM(CASE WHEN n.financial_year = y.last_year THEN n.amount ELSE 0 END) / 1000, 1) AS last_year_m,
    ROUND(SUM(CASE WHEN n.financial_year = y.this_year THEN n.amount
                   ELSE -n.amount END) / 1000, 1)                                          AS change_m
FROM v_notes_to_the_accounts n
JOIN years y ON n.financial_year IN (y.this_year, y.last_year)
WHERE n.note = 'Finance Costs'
GROUP BY n.line_no, n.section, n.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY n.line_no;


-- name: other_gains_and_losses
-- Gains and losses on assets sold, scrapped or revalued. A loss is shown in brackets. Lines
-- that are zero in both years are left out.
-- Technique: conditional aggregation turns two years of rows into two columns. The headings
-- and print order come from the layout table.
WITH years AS (
    SELECT MAX(financial_year) AS this_year,
           (SELECT MAX(financial_year) FROM nhs_silver.fct_tac
            WHERE financial_year < (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)) AS last_year
    FROM nhs_silver.fct_tac
)
SELECT
    n.section,
    n.line_name,
    ROUND(SUM(CASE WHEN n.financial_year = y.this_year THEN n.amount ELSE 0 END) / 1000, 1) AS this_year_m,
    ROUND(SUM(CASE WHEN n.financial_year = y.last_year THEN n.amount ELSE 0 END) / 1000, 1) AS last_year_m,
    ROUND(SUM(CASE WHEN n.financial_year = y.this_year THEN n.amount
                   ELSE -n.amount END) / 1000, 1)                                          AS change_m
FROM v_notes_to_the_accounts n
JOIN years y ON n.financial_year IN (y.this_year, y.last_year)
WHERE n.note = 'Other Gains and Losses'
GROUP BY n.line_no, n.section, n.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY n.line_no;


-- name: discontinued_operations
-- Activities a trust has stopped or handed over. Very few trusts use this note. Lines that are
-- zero in both years are left out.
-- Technique: conditional aggregation turns two years of rows into two columns. The headings
-- and print order come from the layout table.
WITH years AS (
    SELECT MAX(financial_year) AS this_year,
           (SELECT MAX(financial_year) FROM nhs_silver.fct_tac
            WHERE financial_year < (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)) AS last_year
    FROM nhs_silver.fct_tac
)
SELECT
    n.section,
    n.line_name,
    ROUND(SUM(CASE WHEN n.financial_year = y.this_year THEN n.amount ELSE 0 END) / 1000, 1) AS this_year_m,
    ROUND(SUM(CASE WHEN n.financial_year = y.last_year THEN n.amount ELSE 0 END) / 1000, 1) AS last_year_m,
    ROUND(SUM(CASE WHEN n.financial_year = y.this_year THEN n.amount
                   ELSE -n.amount END) / 1000, 1)                                          AS change_m
FROM v_notes_to_the_accounts n
JOIN years y ON n.financial_year IN (y.this_year, y.last_year)
WHERE n.note = 'Discontinued Operations'
GROUP BY n.line_no, n.section, n.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY n.line_no;


-- name: five_year_summary
-- Finance income and the main kinds of finance cost for every year. Accounting for private
-- finance changed in 2023/24 under IFRS 16: contingent rent, which was charged as it was paid,
-- was replaced by a charge when the debt is increased by inflation.
-- Technique: conditional aggregation across two notes. Each year is a row, so a new year adds
-- itself.
SELECT
    financial_year,
    ROUND(SUM(CASE WHEN sub_code = 'FIN0070' THEN amount ELSE 0 END) / 1000, 1) AS finance_income_m,
    ROUND(SUM(CASE WHEN sub_code IN ('SCI1280', 'SCI1300') THEN amount ELSE 0 END) / 1000, 1) AS private_finance_interest_m,
    ROUND(SUM(CASE WHEN sub_code IN ('SCI1290', 'SCI1310') THEN amount ELSE 0 END) / 1000, 1) AS contingent_rent_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCI1295' THEN amount ELSE 0 END) / 1000, 1) AS debt_increased_by_inflation_m,
    ROUND(SUM(CASE WHEN section = 'Loans and leases' THEN amount ELSE 0 END) / 1000, 1) AS loans_and_leases_m,
    ROUND(SUM(CASE WHEN section = 'Other finance costs' THEN amount ELSE 0 END) / 1000, 1) AS other_m,
    ROUND(SUM(CASE WHEN sub_code = 'SCI1340' THEN amount ELSE 0 END) / 1000, 1) AS total_finance_costs_m
FROM v_notes_to_the_accounts
WHERE note IN ('Finance Income', 'Finance Costs')
GROUP BY financial_year
ORDER BY financial_year;


-- name: interest_earned_on_cash
-- Whether interest income moved because of the cash held or the rate earned on it. The rate is
-- an estimate: interest divided by the average of opening and closing cash. Trusts can hold
-- more during the year than at the year end, which makes the rate look too high, so use it for
-- direction only.
-- Technique: a CTE takes interest from the finance ledger and cash from the cash flow
-- statement, one row for each year.
WITH year_totals AS (
    SELECT
        financial_year,
        SUM(CASE WHEN sub_code = 'FIN0010' THEN total_000s END) / 1000 AS interest_m,
        SUM(CASE WHEN sub_code = 'SCF0325' THEN total_000s END) / 1000 AS opening_cash_m,
        SUM(CASE WHEN sub_code = 'SCF0355' THEN total_000s END) / 1000 AS closing_cash_m
    FROM nhs_silver.fct_tac
    WHERE sub_code IN ('FIN0010', 'SCF0325', 'SCF0355')
      AND main_code IN ('A11CY01', 'A05CY01')
    GROUP BY financial_year
)
SELECT
    financial_year,
    ROUND(interest_m, 1)                                              AS interest_m,
    ROUND((opening_cash_m + closing_cash_m) / 2, 1)                   AS average_cash_m,
    ROUND(100 * interest_m / ((opening_cash_m + closing_cash_m) / 2), 1) AS rate_earned_pct
FROM year_totals
ORDER BY financial_year;


-- name: private_finance_schemes
-- How many trusts have a private finance scheme, what the schemes cost in finance charges, and
-- their share of all finance costs. The service charge is separate and sits in operating
-- expenditure.
-- Technique: a CTE makes one row for each trust and year first, so trusts can be counted by
-- whether they have a cost.
WITH trust_year AS (
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN section = 'Private finance schemes' THEN amount ELSE 0 END) / 1000 AS private_finance_m,
        SUM(CASE WHEN is_total = 1 THEN amount ELSE 0 END) / 1000                        AS finance_costs_m
    FROM v_notes_to_the_accounts
    WHERE note = 'Finance Costs'
    GROUP BY org_code, financial_year
)
SELECT
    financial_year,
    COUNT(*)                                                                         AS trusts,
    SUM(private_finance_m <> 0)                                                      AS trusts_with_a_scheme,
    ROUND(SUM(private_finance_m), 1)                                                 AS private_finance_m,
    ROUND(100 * SUM(private_finance_m) / SUM(finance_costs_m), 1)                    AS share_of_finance_costs_pct,
    ROUND(SUM(private_finance_m) / SUM(private_finance_m <> 0), 1)                   AS average_per_scheme_trust_m
FROM trust_year
GROUP BY financial_year
ORDER BY financial_year;


-- name: largest_private_finance_costs
-- The ten trusts with the largest private finance charges in the latest year, and how much of
-- their income the charges take before any patient is treated.
-- Technique: a pivot by trust, joined to the trust list, then ordered and limited to ten.
SELECT
    t.organisation_name,
    t.sector,
    ROUND(SUM(CASE WHEN f.sub_code IN ('SCI1280', 'SCI1290', 'SCI1295', 'SCI1300', 'SCI1310') THEN f.total_000s ELSE 0 END) / 1000, 1)       AS private_finance_m,
    ROUND(SUM(CASE WHEN f.sub_code IN ('SCI0100A', 'SCI0110A') THEN f.total_000s ELSE 0 END) / 1000, 1) AS income_m,
    ROUND(100 * SUM(CASE WHEN f.sub_code IN ('SCI1280', 'SCI1290', 'SCI1295', 'SCI1300', 'SCI1310') THEN f.total_000s ELSE 0 END)
              / SUM(CASE WHEN f.sub_code IN ('SCI0100A', 'SCI0110A') THEN f.total_000s END), 1) AS share_of_income_pct,
    ROUND(SUM(CASE WHEN f.sub_code = 'SCI0240' THEN f.total_000s ELSE 0 END) / 1000, 1)       AS result_for_the_year_m
FROM nhs_silver.fct_tac f
JOIN nhs_silver.dim_trust t USING (org_code)
WHERE f.financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
  AND f.main_code IN ('A11CY01', 'A02CY01')
  AND f.sub_code IN ('SCI1280', 'SCI1290', 'SCI1295', 'SCI1300', 'SCI1310', 'SCI0100A', 'SCI0110A', 'SCI0240')
GROUP BY t.org_code, t.organisation_name, t.sector
ORDER BY private_finance_m DESC
LIMIT 10;


-- name: finance_costs_by_type_of_trust
-- The latest year split by type of trust.
-- Technique: the same pivot with types of trust as the columns, grouped by section so that
-- each heading is one row.
SELECT
    note,
    section,
    ROUND(SUM(CASE WHEN sector = 'Acute' THEN amount ELSE 0 END) / 1000, 1) AS acute_m,
    ROUND(SUM(CASE WHEN sector = 'Mental Health' THEN amount ELSE 0 END) / 1000, 1) AS mental_health_m,
    ROUND(SUM(CASE WHEN sector = 'Community' THEN amount ELSE 0 END) / 1000, 1) AS community_m,
    ROUND(SUM(CASE WHEN sector = 'Ambulance' THEN amount ELSE 0 END) / 1000, 1) AS ambulance_m,
    ROUND(SUM(CASE WHEN sector = 'Specialist' THEN amount ELSE 0 END) / 1000, 1) AS specialist_m,
    ROUND(SUM(amount) / 1000, 1) AS all_trusts_m
FROM v_notes_to_the_accounts
WHERE note IN ('Finance Income', 'Finance Costs')
  AND financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
  AND NOT (note = 'Finance Income' AND is_total = 1)      -- one heading only, so its total would repeat it
GROUP BY note, section
ORDER BY FIELD(note, 'Finance Income', 'Finance Costs'), MIN(line_no);


-- name: choose_trust
-- Pick one trust, to see the notes as they appear in a single set of accounts.
-- Technique: a session variable as the parameter. If it is not set, COALESCE falls back to the
-- trust with the largest finance costs. CONVERT ... COLLATE gives the variable the same
-- collation as the tables.
SET @org_code = CONVERT(COALESCE(
    @org_code,
    (SELECT org_code
     FROM v_notes_to_the_accounts
     WHERE sub_code = 'SCI1340'
       AND financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
     ORDER BY amount DESC
     LIMIT 1)
) USING utf8mb4) COLLATE utf8mb4_unicode_ci;
SELECT org_code, organisation_name, sector, region, trust_type
FROM nhs_silver.dim_trust
WHERE org_code = @org_code;


-- name: one_trust_note
-- The three notes for the chosen trust. A trust missing from last year's data shows zeros in
-- that column.
-- Technique: the full note query with one extra filter.
WITH years AS (
    SELECT MAX(financial_year) AS this_year,
           (SELECT MAX(financial_year) FROM nhs_silver.fct_tac
            WHERE financial_year < (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)) AS last_year
    FROM nhs_silver.fct_tac
)
SELECT
    n.note,
    n.section,
    n.line_name,
    ROUND(SUM(CASE WHEN n.financial_year = y.this_year THEN n.amount ELSE 0 END) / 1000, 1) AS this_year_m,
    ROUND(SUM(CASE WHEN n.financial_year = y.last_year THEN n.amount ELSE 0 END) / 1000, 1) AS last_year_m
FROM v_notes_to_the_accounts n
JOIN years y ON n.financial_year IN (y.this_year, y.last_year)
WHERE n.note IN ('Finance Income', 'Finance Costs', 'Other Gains and Losses')
  AND n.org_code = @org_code
GROUP BY n.note, n.line_no, n.section, n.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY FIELD(n.note, 'Finance Income', 'Finance Costs', 'Other Gains and Losses'), n.line_no;


-- name: check_the_totals
-- Re-add every total from its own lines, for every trust and year. The differences should be
-- zero.
-- Technique: a self-join on rolls_up_to, which says which total each line feeds.
WITH lines_added AS (
    SELECT rolls_up_to AS sub_code, org_code, financial_year, SUM(amount) AS added
    FROM v_notes_to_the_accounts
    WHERE note IN ('Finance Income', 'Finance Costs', 'Other Gains and Losses', 'Discontinued Operations')
      AND rolls_up_to IS NOT NULL
    GROUP BY rolls_up_to, org_code, financial_year
)
SELECT
    p.note,
    p.line_name                                     AS total,
    COUNT(*)                                        AS trust_years_checked,
    ROUND(MAX(ABS(p.amount - a.added)), 1)          AS largest_difference,
    SUM(ABS(p.amount - a.added) > 1)                AS trust_years_that_differ
FROM v_notes_to_the_accounts p
JOIN lines_added a USING (sub_code, org_code, financial_year)
WHERE p.is_total = 1
GROUP BY p.note, p.line_no, p.line_name
ORDER BY FIELD(p.note, 'Finance Income', 'Finance Costs', 'Other Gains and Losses', 'Discontinued Operations'), p.line_no;


-- name: check_against_income_statement
-- Each note must agree with its line on the Statement of Comprehensive Income, where finance
-- costs are negative.
-- Technique: one CTE brings the matching lines side by side for each trust and year, then
-- UNION ALL reports one row per check.
WITH trust_year AS (
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code IN ('FIN0070') THEN total_000s ELSE 0 END) AS income_note,
        SUM(CASE WHEN sub_code IN ('SCI0150') THEN total_000s ELSE 0 END) AS income_statement,
        SUM(CASE WHEN sub_code IN ('SCI1340') THEN total_000s ELSE 0 END) AS cost_note,
        SUM(CASE WHEN sub_code IN ('SCI0160') THEN total_000s ELSE 0 END) AS cost_statement,
        SUM(CASE WHEN sub_code IN ('SCI1205') THEN total_000s ELSE 0 END) AS gains_note,
        SUM(CASE WHEN sub_code IN ('SCI0190A') THEN total_000s ELSE 0 END) AS gains_statement,
        SUM(CASE WHEN sub_code IN ('FIN0190') THEN total_000s ELSE 0 END) AS stopped_note,
        SUM(CASE WHEN sub_code IN ('SCI0240B') THEN total_000s ELSE 0 END) AS stopped_statement
    FROM nhs_silver.fct_tac
    WHERE sub_code IN ('FIN0070', 'SCI0150', 'SCI1340', 'SCI0160', 'SCI1205', 'SCI0190A', 'FIN0190', 'SCI0240B')
      AND main_code IN ('A11CY01', 'A02CY01')
    GROUP BY org_code, financial_year
)
SELECT 'Finance income = Statement of Comprehensive Income' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(income_note - income_statement) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(income_note - income_statement)), 1) AS largest_difference_000s
FROM trust_year
UNION ALL
SELECT 'Finance costs = Statement of Comprehensive Income' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(cost_note + cost_statement) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(cost_note + cost_statement)), 1) AS largest_difference_000s
FROM trust_year
UNION ALL
SELECT 'Other gains and losses = Statement of Comprehensive Income' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(gains_note - gains_statement) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(gains_note - gains_statement)), 1) AS largest_difference_000s
FROM trust_year
UNION ALL
SELECT 'Discontinued operations = Statement of Comprehensive Income' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(stopped_note - stopped_statement) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(stopped_note - stopped_statement)), 1) AS largest_difference_000s
FROM trust_year;
