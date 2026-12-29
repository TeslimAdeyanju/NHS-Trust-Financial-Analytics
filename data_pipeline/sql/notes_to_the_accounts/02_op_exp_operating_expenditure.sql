-- =============================================================================
-- 02_op_exp_operating_expenditure.sql
-- Note: Operating Expenditure (TAC08 Op Exp)
--
-- The single operating expenses line on the income statement, opened up into everything
-- it contains. The NHS England form prints one long list. Here the lines are grouped under
-- seven headings, and the staff heading is the full pay bill, wherever the form records it.
--
-- Source: nhs_gold.v_notes_to_the_accounts, which holds every line of these notes in
-- print order. Amounts are £000s in the data; columns ending _m are £ million. Costs
-- are positive here, as they are in the notes.
-- No query names a year or a trust: this year is the latest year in the data.
--
-- Each "-- name:" block becomes one section of the matching notebook
-- (data_pipeline/python/reporting/build_notebooks.py). The file also runs top to bottom in any MySQL client:
--     mysql -u root -p nhs_gold < data_pipeline/sql/notes_to_the_accounts/02_op_exp_operating_expenditure.sql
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
WHERE n.note = 'Operating Expenditure'
GROUP BY n.financial_year, y.this_year
ORDER BY n.financial_year DESC;


-- name: full_note
-- Every cost line for all trusts, this year against last year. Lines that are zero in both
-- years are left out.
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
WHERE n.note = 'Operating Expenditure'
GROUP BY n.line_no, n.section, n.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY n.line_no;


-- name: five_year_summary
-- The seven cost headings for every year.
-- Technique: conditional aggregation on the section heading. Each year is a row, so a new year
-- adds itself.
SELECT
    financial_year,
    COUNT(DISTINCT org_code) AS trusts,
    ROUND(SUM(CASE WHEN section = 'Staff' THEN amount ELSE 0 END) / 1000, 1) AS staff_m,
    ROUND(SUM(CASE WHEN section = 'Drugs and supplies' THEN amount ELSE 0 END) / 1000, 1) AS drugs_and_supplies_m,
    ROUND(SUM(CASE WHEN section = 'Care bought from others' THEN amount ELSE 0 END) / 1000, 1) AS care_bought_m,
    ROUND(SUM(CASE WHEN section = 'Buildings' THEN amount ELSE 0 END) / 1000, 1) AS buildings_m,
    ROUND(SUM(CASE WHEN section = 'Depreciation and impairments' THEN amount ELSE 0 END) / 1000, 1) AS depreciation_and_impairments_m,
    ROUND(SUM(CASE WHEN section = 'Clinical negligence' THEN amount ELSE 0 END) / 1000, 1) AS clinical_negligence_m,
    ROUND(SUM(CASE WHEN section = 'Other running costs' THEN amount ELSE 0 END) / 1000, 1) AS other_running_costs_m,
    ROUND(SUM(CASE WHEN is_total = 1 THEN amount ELSE 0 END) / 1000, 1) AS total_m
FROM v_notes_to_the_accounts
WHERE note = 'Operating Expenditure'
GROUP BY financial_year
ORDER BY financial_year;


-- name: what_drove_the_increase
-- How much each heading added to costs since the first year in the data, and its share of the
-- whole increase.
-- Technique: a CTE pivots the first and latest year, then a window function divides each
-- increase by the total of all of them.
WITH years AS (
    SELECT MIN(financial_year) AS first_year, MAX(financial_year) AS this_year
    FROM nhs_silver.fct_tac
),
by_section AS (
    SELECT
        n.section,
        SUM(CASE WHEN n.financial_year = y.first_year THEN n.amount ELSE 0 END) / 1000 AS first_year_m,
        SUM(CASE WHEN n.financial_year = y.this_year  THEN n.amount ELSE 0 END) / 1000 AS this_year_m
    FROM v_notes_to_the_accounts n
    JOIN years y ON n.financial_year IN (y.first_year, y.this_year)
    WHERE n.note = 'Operating Expenditure'
      AND n.is_total = 0
    GROUP BY n.section
)
SELECT
    section,
    ROUND(first_year_m, 1)                                                              AS first_year_m,
    ROUND(this_year_m, 1)                                                               AS this_year_m,
    ROUND(this_year_m - first_year_m, 1)                                                AS increase_m,
    ROUND(100 * (this_year_m / first_year_m - 1), 1)                                    AS growth_pct,
    ROUND(100 * (this_year_m - first_year_m) / SUM(this_year_m - first_year_m) OVER (), 1) AS share_of_increase_pct
FROM by_section
ORDER BY increase_m DESC;


-- name: cost_mix_by_type_of_trust
-- What each type of trust spends its money on, as a share of its own total. It shows why
-- trusts should only be compared with others of the same type.
-- Technique: each section divided by the total line for the same type of trust.
SELECT
    section,
    ROUND(100 * SUM(CASE WHEN sector = 'Acute' THEN amount ELSE 0 END)
              / SUM(SUM(CASE WHEN sector = 'Acute' THEN amount ELSE 0 END)) OVER (), 1) AS acute_pct,
    ROUND(100 * SUM(CASE WHEN sector = 'Mental Health' THEN amount ELSE 0 END)
              / SUM(SUM(CASE WHEN sector = 'Mental Health' THEN amount ELSE 0 END)) OVER (), 1) AS mental_health_pct,
    ROUND(100 * SUM(CASE WHEN sector = 'Community' THEN amount ELSE 0 END)
              / SUM(SUM(CASE WHEN sector = 'Community' THEN amount ELSE 0 END)) OVER (), 1) AS community_pct,
    ROUND(100 * SUM(CASE WHEN sector = 'Ambulance' THEN amount ELSE 0 END)
              / SUM(SUM(CASE WHEN sector = 'Ambulance' THEN amount ELSE 0 END)) OVER (), 1) AS ambulance_pct,
    ROUND(100 * SUM(CASE WHEN sector = 'Specialist' THEN amount ELSE 0 END)
              / SUM(SUM(CASE WHEN sector = 'Specialist' THEN amount ELSE 0 END)) OVER (), 1) AS specialist_pct
FROM v_notes_to_the_accounts
WHERE note = 'Operating Expenditure'
  AND is_total = 0
  AND financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
GROUP BY section
ORDER BY MIN(line_no);


-- name: choose_trust
-- Pick one trust, to see the notes as they appear in a single set of accounts.
-- Technique: a session variable as the parameter. If it is not set, COALESCE falls back to the
-- trust with the largest operating expenditure. CONVERT ... COLLATE gives the variable the
-- same collation as the tables.
SET @org_code = CONVERT(COALESCE(
    @org_code,
    (SELECT org_code
     FROM v_notes_to_the_accounts
     WHERE sub_code = 'EXP0390'
       AND financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
     ORDER BY amount DESC
     LIMIT 1)
) USING utf8mb4) COLLATE utf8mb4_unicode_ci;
SELECT org_code, organisation_name, sector, region, trust_type
FROM nhs_silver.dim_trust
WHERE org_code = @org_code;


-- name: one_trust_against_its_peers
-- How the chosen trust spends its money, against the median trust of the same type. A positive
-- difference means a larger share of its costs goes on that heading.
-- Technique: each trust's cost shares are worked out first, then the median is taken with
-- ROW_NUMBER and COUNT, because MySQL has no MEDIAN function.
WITH shares AS (
    SELECT
        n.org_code,
        n.section,
        MIN(n.line_no)                                                       AS line_no,
        SUM(n.amount) / 1000                                                 AS cost_m,
        100 * SUM(n.amount) / SUM(SUM(n.amount)) OVER (PARTITION BY n.org_code) AS share_pct
    FROM v_notes_to_the_accounts n
    WHERE n.note = 'Operating Expenditure'
      AND n.is_total = 0
      AND n.financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
      AND n.sector = (SELECT sector FROM nhs_silver.dim_trust WHERE org_code = @org_code)
    GROUP BY n.org_code, n.section
),
ranked AS (
    SELECT section, share_pct,
           ROW_NUMBER() OVER (PARTITION BY section ORDER BY share_pct) AS position,
           COUNT(*)     OVER (PARTITION BY section)                    AS trusts
    FROM shares
),
medians AS (
    -- the middle trust, or the average of the middle two
    SELECT section, AVG(share_pct) AS median_pct, MAX(trusts) AS trusts
    FROM ranked
    WHERE position IN (FLOOR((trusts + 1) / 2), CEIL((trusts + 1) / 2))
    GROUP BY section
)
SELECT
    s.section,
    ROUND(s.cost_m, 1)                    AS trust_cost_m,
    ROUND(s.share_pct, 1)                 AS trust_share_pct,
    ROUND(m.median_pct, 1)                AS median_share_pct,
    ROUND(s.share_pct - m.median_pct, 1)  AS difference_points,
    m.trusts                              AS trusts_compared
FROM shares s
JOIN medians m USING (section)
WHERE s.org_code = @org_code
ORDER BY s.line_no;


-- name: one_trust_note
-- The full expenditure note for the chosen trust. A trust missing from last year's data shows
-- zeros in that column.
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
WHERE n.note = 'Operating Expenditure'
  AND n.org_code = @org_code
GROUP BY n.note, n.line_no, n.section, n.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY FIELD(n.note, 'Operating Expenditure'), n.line_no;


-- name: check_the_totals
-- Re-add every total from its own lines, for every trust and year. The differences should be
-- zero.
-- Technique: a self-join on rolls_up_to, which says which total each line feeds.
WITH lines_added AS (
    SELECT rolls_up_to AS sub_code, org_code, financial_year, SUM(amount) AS added
    FROM v_notes_to_the_accounts
    WHERE note IN ('Operating Expenditure')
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
ORDER BY FIELD(p.note, 'Operating Expenditure'), p.line_no;


-- name: check_against_other_statements
-- Total operating expenditure must agree with the Statement of Comprehensive Income, where
-- costs are negative. The staff heading must agree with the pay bill in the staff note, and
-- impairments with their own note.
-- Technique: one CTE brings the matching lines side by side for each trust and year, then
-- UNION ALL reports one row per check.
WITH trust_year AS (
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code IN ('OPX0030') THEN total_000s ELSE 0 END) AS note_total,
        SUM(CASE WHEN sub_code IN ('SCI0125A') THEN total_000s ELSE 0 END) AS statement_total,
        SUM(CASE WHEN sub_code IN ('EXP0130', 'EXP0300', 'EXP0320', 'EXP0350', 'EXP0380D', 'EXP0380H', 'EXP0380L') THEN total_000s ELSE 0 END) AS staff_lines,
        SUM(CASE WHEN sub_code IN ('STA0366') THEN total_000s ELSE 0 END) AS pay_bill,
        SUM(CASE WHEN sub_code IN ('EXP0260') THEN total_000s ELSE 0 END) AS impairments,
        SUM(CASE WHEN sub_code IN ('IMP0045') THEN total_000s ELSE 0 END) AS impairment_note
    FROM nhs_silver.fct_tac
    WHERE sub_code IN ('OPX0030', 'SCI0125A', 'EXP0130', 'EXP0300', 'EXP0320', 'EXP0350', 'EXP0380D', 'EXP0380H', 'EXP0380L', 'STA0366', 'EXP0260', 'IMP0045')
      AND main_code IN ('A08CY01', 'A02CY01', 'A09CY01', 'A12CY01')
    GROUP BY org_code, financial_year
)
SELECT 'Operating expenditure = Statement of Comprehensive Income' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(note_total + statement_total) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(note_total + statement_total)), 1) AS largest_difference_000s
FROM trust_year
UNION ALL
SELECT 'Staff heading = pay bill in the staff note' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(staff_lines - pay_bill) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(staff_lines - pay_bill)), 1) AS largest_difference_000s
FROM trust_year
UNION ALL
SELECT 'Impairments = impairment note' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(impairments - impairment_note) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(impairments - impairment_note)), 1) AS largest_difference_000s
FROM trust_year;
