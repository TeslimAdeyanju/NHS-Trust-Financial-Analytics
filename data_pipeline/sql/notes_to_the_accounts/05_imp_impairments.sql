-- =============================================================================
-- 05_imp_impairments.sql
-- Note: Impairments (TAC12 Impairment)
--
-- Falls in the value of buildings and equipment. An impairment uses no cash, but it is
-- charged to the operating result once any earlier gain on the asset is used up. It is the
-- largest single reason the reported deficit looks worse than NHS England's own measure.
--
-- Source: nhs_gold.v_notes_to_the_accounts, which holds every line of these notes in
-- print order. Amounts are £000s in the data; columns ending _m are £ million. Costs
-- and impairments are positive here, as they are in the notes. In gains and losses, a loss is
-- negative.
-- No query names a year or a trust: this year is the latest year in the data.
--
-- Each "-- name:" block becomes one section of the matching notebook
-- (data_pipeline/python/reporting/build_notebooks.py). The file also runs top to bottom in any MySQL client:
--     mysql -u root -p nhs_gold < data_pipeline/sql/notes_to_the_accounts/05_imp_impairments.sql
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
WHERE n.note = 'Impairments'
GROUP BY n.financial_year, y.this_year
ORDER BY n.financial_year DESC;


-- name: full_note
-- Why assets lost value and where the loss was charged. A loss is first set against any
-- earlier gain on the same asset, in the revaluation reserve. Only the rest is charged to the
-- operating result. A permanent loss, such as fire damage, is always charged there. Each trust
-- chooses the cause it reports. Lines that are zero in both years are left out.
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
WHERE n.note = 'Impairments'
GROUP BY n.line_no, n.section, n.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY n.line_no;


-- name: five_year_summary
-- The causes of impairment for every year, and the split between the operating result and the
-- reserve.
-- Technique: conditional aggregation on the account code. Each year is a row, so a new year
-- adds itself.
SELECT
    financial_year,
    ROUND(SUM(CASE WHEN sub_code = 'IMP0040' THEN amount ELSE 0 END) / 1000, 1) AS market_price_m,
    ROUND(SUM(CASE WHEN sub_code = 'IMP0020' THEN amount ELSE 0 END) / 1000, 1) AS construction_abandoned_m,
    ROUND(SUM(CASE WHEN section = 'Charged to the operating result' AND is_total = 0 AND sub_code NOT IN ('IMP0040', 'IMP0020') THEN amount ELSE 0 END) / 1000, 1) AS other_causes_m,
    ROUND(SUM(CASE WHEN sub_code = 'IMP0045' THEN amount ELSE 0 END) / 1000, 1) AS charged_to_result_m,
    ROUND(SUM(CASE WHEN sub_code = 'IMP0050' THEN amount ELSE 0 END) / 1000, 1) AS charged_to_reserve_m,
    ROUND(SUM(CASE WHEN sub_code = 'IMP0055' THEN amount ELSE 0 END) / 1000, 1) AS total_m
FROM v_notes_to_the_accounts
WHERE note = 'Impairments'
GROUP BY financial_year
ORDER BY financial_year;


-- name: losses_and_reversals
-- New losses and the earlier losses that were reversed because values recovered, for the part
-- charged to the operating result. The note above shows only the net figure.
-- Technique: this ledger keeps new losses and reversals in different columns of the form, so
-- the pivot is on main_code and not on the account code.
SELECT
    financial_year,
    ROUND(SUM(CASE WHEN main_code = 'A12CY02' THEN total_000s ELSE 0 END) / 1000, 1) AS new_losses_m,
    ROUND(SUM(CASE WHEN main_code = 'A12CY03' THEN total_000s ELSE 0 END) / 1000, 1) AS reversals_m,
    ROUND(SUM(CASE WHEN main_code = 'A12CY01' THEN total_000s ELSE 0 END) / 1000, 1) AS net_m,
    ROUND(-100 * SUM(CASE WHEN main_code = 'A12CY03' THEN total_000s ELSE 0 END)
               / SUM(CASE WHEN main_code = 'A12CY02' THEN total_000s END), 1)        AS reversed_pct
FROM nhs_silver.fct_tac
WHERE sub_code = 'IMP0045'
GROUP BY financial_year
ORDER BY financial_year;


-- name: effect_on_the_deficit
-- The result for the year with and without impairments, and the number of trusts in deficit
-- each way. NHS England's own measure also leaves out transfers between bodies, so its figures
-- differ slightly.
-- Technique: one row for each trust and year in a CTE, so that trusts can be counted on both
-- bases.
WITH trust_year AS (
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code = 'SCI0240' THEN total_000s ELSE 0 END) / 1000 AS result_m,
        SUM(CASE WHEN sub_code = 'IMP0045' THEN total_000s ELSE 0 END) / 1000 AS impairment_m
    FROM nhs_silver.fct_tac
    WHERE sub_code IN ('SCI0240', 'IMP0045')
      AND main_code IN ('A02CY01', 'A12CY01')
    GROUP BY org_code, financial_year
)
SELECT
    financial_year,
    COUNT(*)                                                  AS trusts,
    ROUND(SUM(result_m), 1)                                   AS result_for_the_year_m,
    ROUND(SUM(impairment_m), 1)                               AS impairments_m,
    ROUND(SUM(result_m + impairment_m), 1)                    AS result_before_impairments_m,
    SUM(result_m < 0)                                         AS trusts_in_deficit,
    SUM(result_m + impairment_m < 0)                          AS in_deficit_before_impairments,
    SUM(result_m < 0 AND result_m + impairment_m >= 0)        AS deficit_only_from_impairments
FROM trust_year
GROUP BY financial_year
ORDER BY financial_year;


-- name: impairments_by_type_of_trust
-- Impairments charged to the operating result in the latest year, by type of trust, compared
-- with the value of property, plant and equipment.
-- Technique: each type of trust is one row. The percentages divide summed amounts, and a
-- window function gives the share of the national total.
SELECT
    t.sector,
    COUNT(DISTINCT f.org_code)                                                                 AS trusts,
    ROUND(SUM(CASE WHEN f.sub_code = 'IMP0045' THEN f.total_000s ELSE 0 END) / 1000, 1)        AS impairments_m,
    ROUND(100 * SUM(CASE WHEN f.sub_code = 'IMP0045' THEN f.total_000s ELSE 0 END)
        / SUM(SUM(CASE WHEN f.sub_code = 'IMP0045' THEN f.total_000s ELSE 0 END)) OVER (), 1)  AS share_of_total_pct,
    ROUND(SUM(CASE WHEN f.sub_code = 'BAL1110' THEN f.total_000s ELSE 0 END) / 1000, 1)        AS property_and_equipment_m,
    ROUND(100 * SUM(CASE WHEN f.sub_code = 'IMP0045' THEN f.total_000s ELSE 0 END)
        / SUM(CASE WHEN f.sub_code = 'BAL1110' THEN f.total_000s END), 1)                      AS share_of_property_pct
FROM nhs_silver.fct_tac f
JOIN nhs_silver.dim_trust t USING (org_code)
WHERE f.financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
  AND f.sub_code IN ('IMP0045', 'BAL1110')
  AND f.main_code IN ('A12CY01', 'A03CY01')
GROUP BY t.sector
ORDER BY impairments_m DESC;


-- name: largest_impairments
-- The ten largest charges in the latest year, and what each trust's result would have been
-- without them.
-- Technique: ORDER BY with LIMIT keeps the ten largest, and a running total from a window
-- function shows how much of the national figure the ten explain.
WITH trust_year AS (
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code = 'SCI0240' THEN total_000s ELSE 0 END) / 1000 AS result_m,
        SUM(CASE WHEN sub_code = 'IMP0045' THEN total_000s ELSE 0 END) / 1000 AS impairment_m
    FROM nhs_silver.fct_tac
    WHERE sub_code IN ('SCI0240', 'IMP0045')
      AND main_code IN ('A02CY01', 'A12CY01')
    GROUP BY org_code, financial_year
)
SELECT
    t.organisation_name,
    t.sector,
    ROUND(y.impairment_m, 1)                                                AS impairment_m,
    ROUND(100 * SUM(y.impairment_m) OVER (ORDER BY y.impairment_m DESC)
              / SUM(y.impairment_m) OVER (), 1)                             AS running_share_pct,
    ROUND(y.result_m, 1)                                                    AS result_for_the_year_m,
    ROUND(y.result_m + y.impairment_m, 1)                                   AS result_before_impairments_m
FROM trust_year y
JOIN nhs_silver.dim_trust t USING (org_code)
WHERE y.financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
ORDER BY y.impairment_m DESC
LIMIT 10;


-- name: choose_trust
-- Pick one trust, to see the notes as they appear in a single set of accounts.
-- Technique: a session variable as the parameter. If it is not set, COALESCE falls back to the
-- trust with the largest impairment charge. CONVERT ... COLLATE gives the variable the same
-- collation as the tables.
SET @org_code = CONVERT(COALESCE(
    @org_code,
    (SELECT org_code
     FROM v_notes_to_the_accounts
     WHERE sub_code = 'IMP0045'
       AND financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
     ORDER BY amount DESC
     LIMIT 1)
) USING utf8mb4) COLLATE utf8mb4_unicode_ci;
SELECT org_code, organisation_name, sector, region, trust_type
FROM nhs_silver.dim_trust
WHERE org_code = @org_code;


-- name: one_trust_note
-- The impairment note for the chosen trust. A trust missing from last year's data shows zeros
-- in that column.
-- Technique: the full note query with one extra filter.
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
    ROUND(SUM(CASE WHEN n.financial_year = y.last_year THEN n.amount ELSE 0 END) / 1000, 1) AS last_year_m
FROM v_notes_to_the_accounts n
JOIN years y ON n.financial_year IN (y.this_year, y.last_year)
WHERE n.note = 'Impairments'
  AND n.org_code = @org_code
GROUP BY n.note, n.line_no, n.section, n.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY FIELD(n.note, 'Impairments'), n.line_no;


-- name: one_trust_history
-- Impairments and results of the chosen trust in every year. A large charge in one year is
-- often a single valuation, not a trend.
-- Technique: the same CTE as above, filtered to one trust.
WITH trust_year AS (
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code = 'SCI0240' THEN total_000s ELSE 0 END) / 1000 AS result_m,
        SUM(CASE WHEN sub_code = 'IMP0045' THEN total_000s ELSE 0 END) / 1000 AS impairment_m
    FROM nhs_silver.fct_tac
    WHERE sub_code IN ('SCI0240', 'IMP0045')
      AND main_code IN ('A02CY01', 'A12CY01')
    GROUP BY org_code, financial_year
)
SELECT
    financial_year,
    ROUND(impairment_m, 1)            AS impairment_m,
    ROUND(result_m, 1)                AS result_for_the_year_m,
    ROUND(result_m + impairment_m, 1) AS result_before_impairments_m
FROM trust_year
WHERE org_code = @org_code
ORDER BY financial_year;


-- name: check_the_totals
-- Re-add every total from its own lines, for every trust and year. The differences should be
-- zero.
-- Technique: a self-join on rolls_up_to, which says which total each line feeds.
WITH lines_added AS (
    SELECT rolls_up_to AS sub_code, org_code, financial_year, SUM(amount) AS added
    FROM v_notes_to_the_accounts
    WHERE note IN ('Impairments')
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
ORDER BY FIELD(p.note, 'Impairments'), p.line_no;


-- name: check_against_other_statements
-- The charge to the operating result must agree with the expenditure note, and the charge to
-- the reserve with other comprehensive income, where it is negative.
-- Technique: one CTE brings the matching lines side by side for each trust and year, then
-- UNION ALL reports one row per check.
WITH trust_year AS (
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code IN ('IMP0045') THEN total_000s ELSE 0 END) AS to_result,
        SUM(CASE WHEN sub_code IN ('EXP0260') THEN total_000s ELSE 0 END) AS expenditure_note,
        SUM(CASE WHEN sub_code IN ('IMP0050') THEN total_000s ELSE 0 END) AS to_reserve,
        SUM(CASE WHEN sub_code IN ('SOC0100') THEN total_000s ELSE 0 END) AS comprehensive_income
    FROM nhs_silver.fct_tac
    WHERE sub_code IN ('IMP0045', 'EXP0260', 'IMP0050', 'SOC0100')
      AND main_code IN ('A12CY01', 'A08CY01', 'A02CY01')
    GROUP BY org_code, financial_year
)
SELECT 'Charged to the result = operating expenditure note' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(to_result - expenditure_note) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(to_result - expenditure_note)), 1) AS largest_difference_000s
FROM trust_year
UNION ALL
SELECT 'Charged to the reserve = other comprehensive income' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(to_reserve + comprehensive_income) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(to_reserve + comprehensive_income)), 1) AS largest_difference_000s
FROM trust_year;
