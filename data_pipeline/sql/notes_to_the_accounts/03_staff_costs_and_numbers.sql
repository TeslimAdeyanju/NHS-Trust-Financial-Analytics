-- =============================================================================
-- 03_staff_costs_and_numbers.sql
-- Note: Staff Costs and Numbers (TAC09 Staff)
--
-- The largest cost in the NHS: what staff cost, how many there are and what was paid to
-- those who left. Staff are counted as whole-time equivalents, so two people who each
-- work half a week count as one.
--
-- Source: nhs_gold.v_notes_to_the_accounts, which holds every line of these notes in
-- print order. Amounts are £000s in the data; columns ending _m are £ million. Costs
-- are positive here, as they are in the notes.
-- No query names a year or a trust: this year is the latest year in the data.
--
-- Each "-- name:" block becomes one section of the matching notebook
-- (data_pipeline/python/reporting/build_notebooks.py). The file also runs top to bottom in any MySQL client:
--     mysql -u root -p nhs_gold < data_pipeline/sql/notes_to_the_accounts/03_staff_costs_and_numbers.sql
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
WHERE n.note = 'Staff Costs'
GROUP BY n.financial_year, y.this_year
ORDER BY n.financial_year DESC;


-- name: staff_costs
-- What makes up the pay bill. NHS England pays part of the pension contribution for trusts. It
-- is shown as a cost here and as the same amount of income, so it does not change the result.
-- Lines that are zero in both years are left out.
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
WHERE n.note = 'Staff Costs'
GROUP BY n.line_no, n.section, n.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY n.line_no;


-- name: staff_numbers
-- Average whole-time equivalent staff in each group. Lines that are zero in both years are
-- left out.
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
    ROUND(SUM(CASE WHEN n.financial_year = y.this_year THEN n.amount ELSE 0 END), 0) AS this_year_wte,
    ROUND(SUM(CASE WHEN n.financial_year = y.last_year THEN n.amount ELSE 0 END), 0) AS last_year_wte,
    ROUND(SUM(CASE WHEN n.financial_year = y.this_year THEN n.amount
                   ELSE -n.amount END), 0)                                          AS change_wte
FROM v_notes_to_the_accounts n
JOIN years y ON n.financial_year IN (y.this_year, y.last_year)
WHERE n.note = 'Staff Numbers'
GROUP BY n.line_no, n.section, n.line_name
HAVING this_year_wte <> 0 OR last_year_wte <> 0
ORDER BY n.line_no;


-- name: five_year_summary
-- The pay bill, staff numbers and cost of one whole-time equivalent for every year. The cost
-- includes pension and national insurance, so it is not average salary.
-- Technique: conditional aggregation across two notes. The cost per person divides the
-- national pay bill by national staff numbers.
SELECT
    financial_year,
    COUNT(DISTINCT org_code) AS trusts,
    ROUND(SUM(CASE WHEN sub_code = 'STA0366' THEN amount ELSE 0 END) / 1000, 1) AS pay_bill_m,
    ROUND(SUM(CASE WHEN sub_code = 'STA0490' THEN amount ELSE 0 END), 0) AS staff_wte,
    ROUND(SUM(CASE WHEN sub_code = 'STA0366' THEN amount END)
        / SUM(CASE WHEN sub_code = 'STA0490' THEN amount END), 1) AS cost_per_wte_000s
FROM v_notes_to_the_accounts
WHERE note IN ('Staff Costs', 'Staff Numbers')
GROUP BY financial_year
ORDER BY financial_year;


-- name: same_trusts_compared
-- The latest two years again, using only trusts that appear in both. It removes the effect of
-- trusts that merged or are missing, so the change shown is a real one.
-- Technique: the inner query keeps trusts with a row in both years, using GROUP BY and HAVING
-- COUNT.
WITH years AS (
    SELECT MAX(financial_year) AS this_year,
           (SELECT MAX(financial_year) FROM nhs_silver.fct_tac
            WHERE financial_year < (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)) AS last_year
    FROM nhs_silver.fct_tac
),
both_years AS (
    SELECT n.org_code
    FROM v_notes_to_the_accounts n
    JOIN years y ON n.financial_year IN (y.this_year, y.last_year)
    WHERE n.sub_code = 'STA0366'
    GROUP BY n.org_code
    HAVING COUNT(DISTINCT n.financial_year) = 2
)
SELECT
    n.financial_year,
    COUNT(DISTINCT n.org_code) AS trusts,
    ROUND(SUM(CASE WHEN n.sub_code = 'STA0366' THEN n.amount END) / 1000, 1) AS pay_bill_m,
    ROUND(SUM(CASE WHEN n.sub_code = 'STA0490' THEN n.amount END), 0)        AS staff_wte,
    ROUND(SUM(CASE WHEN n.sub_code = 'STA0310' THEN n.amount END) / 1000, 1) AS agency_m
FROM v_notes_to_the_accounts n
JOIN both_years USING (org_code)
JOIN years y ON n.financial_year IN (y.this_year, y.last_year)
WHERE n.note IN ('Staff Costs', 'Staff Numbers')
GROUP BY n.financial_year
ORDER BY n.financial_year;


-- name: what_drove_the_pay_bill
-- How much each part of staff cost added since the first year in the data.
-- Technique: a CTE pivots the first and latest year, then a window function gives each line
-- its share of the net increase.
WITH years AS (
    SELECT MIN(financial_year) AS first_year, MAX(financial_year) AS this_year
    FROM nhs_silver.fct_tac
),
by_line AS (
    SELECT
        n.line_no,
        n.line_name,
        SUM(CASE WHEN n.financial_year = y.first_year THEN n.amount ELSE 0 END) / 1000 AS first_year_m,
        SUM(CASE WHEN n.financial_year = y.this_year  THEN n.amount ELSE 0 END) / 1000 AS this_year_m
    FROM v_notes_to_the_accounts n
    JOIN years y ON n.financial_year IN (y.first_year, y.this_year)
    WHERE n.note = 'Staff Costs'
      AND n.is_total = 0
    GROUP BY n.line_no, n.line_name
)
SELECT
    line_name,
    ROUND(first_year_m, 1)                                                                 AS first_year_m,
    ROUND(this_year_m, 1)                                                                  AS this_year_m,
    ROUND(this_year_m - first_year_m, 1)                                                   AS increase_m,
    ROUND(100 * (this_year_m / NULLIF(first_year_m, 0) - 1), 1)                            AS growth_pct,
    ROUND(100 * (this_year_m - first_year_m) / SUM(this_year_m - first_year_m) OVER (), 1) AS share_of_increase_pct
FROM by_line
WHERE ABS(this_year_m) >= 1 OR ABS(first_year_m) >= 1      -- leave out lines under £1 million
ORDER BY increase_m DESC;


-- name: temporary_staff
-- Spending on temporary staff for every year. Agency staff come from an outside company.
-- External bank staff are bought from an outside staff bank. A trust's own bank staff are
-- inside salaries and are not shown separately.
-- Technique: conditional aggregation, with LAG to compare agency spending with the year
-- before.
SELECT
    financial_year,
    ROUND(SUM(CASE WHEN sub_code = 'STA0310' THEN amount ELSE 0 END) / 1000, 1) AS agency_m,
    ROUND(SUM(CASE WHEN sub_code = 'STA0300' THEN amount ELSE 0 END) / 1000, 1) AS external_bank_m,
    ROUND(100 * SUM(CASE WHEN sub_code = 'STA0310' THEN amount ELSE 0 END)
              / SUM(CASE WHEN sub_code = 'STA0330' THEN amount END), 1) AS agency_share_of_staff_cost_pct,
    ROUND(100 * (SUM(CASE WHEN sub_code = 'STA0310' THEN amount ELSE 0 END)
              / LAG(SUM(CASE WHEN sub_code = 'STA0310' THEN amount ELSE 0 END)) OVER (ORDER BY financial_year) - 1), 1)
                                                                        AS agency_change_pct
FROM v_notes_to_the_accounts
WHERE note = 'Staff Costs'
GROUP BY financial_year
ORDER BY financial_year;


-- name: agency_by_type_of_trust
-- Agency spending as a share of gross staff cost, by type of trust, in every year.
-- Technique: the ratio is worked out from the summed amounts of each type of trust, not as an
-- average of trust percentages.
SELECT
    financial_year,
    ROUND(100 * SUM(CASE WHEN sector = 'Acute' AND sub_code = 'STA0310' THEN amount ELSE 0 END)
              / SUM(CASE WHEN sector = 'Acute' AND sub_code = 'STA0330' THEN amount END), 1) AS acute_pct,
    ROUND(100 * SUM(CASE WHEN sector = 'Mental Health' AND sub_code = 'STA0310' THEN amount ELSE 0 END)
              / SUM(CASE WHEN sector = 'Mental Health' AND sub_code = 'STA0330' THEN amount END), 1) AS mental_health_pct,
    ROUND(100 * SUM(CASE WHEN sector = 'Community' AND sub_code = 'STA0310' THEN amount ELSE 0 END)
              / SUM(CASE WHEN sector = 'Community' AND sub_code = 'STA0330' THEN amount END), 1) AS community_pct,
    ROUND(100 * SUM(CASE WHEN sector = 'Ambulance' AND sub_code = 'STA0310' THEN amount ELSE 0 END)
              / SUM(CASE WHEN sector = 'Ambulance' AND sub_code = 'STA0330' THEN amount END), 1) AS ambulance_pct,
    ROUND(100 * SUM(CASE WHEN sector = 'Specialist' AND sub_code = 'STA0310' THEN amount ELSE 0 END)
              / SUM(CASE WHEN sector = 'Specialist' AND sub_code = 'STA0330' THEN amount END), 1) AS specialist_pct
FROM v_notes_to_the_accounts
WHERE note = 'Staff Costs'
GROUP BY financial_year
ORDER BY financial_year;


-- name: exit_packages
-- What was paid to staff who left. Compulsory redundancies are separate from departures that
-- were agreed, such as voluntary redundancy and mutually agreed resignation. These are the
-- numbers each trust returned.
-- Technique: this ledger keeps numbers and costs in different columns of the form, so the
-- pivot is on main_code and not on the account code.
SELECT
    financial_year,
    ROUND(SUM(CASE WHEN main_code = 'A09CY17' THEN total_000s END), 0)        AS compulsory_number,
    ROUND(SUM(CASE WHEN main_code = 'A09CY19' THEN total_000s END), 0)        AS agreed_number,
    ROUND(SUM(CASE WHEN main_code = 'A09CY21' THEN total_000s END), 0)        AS total_number,
    ROUND(SUM(CASE WHEN main_code = 'A09CY18' THEN total_000s END) / 1000, 1) AS compulsory_cost_m,
    ROUND(SUM(CASE WHEN main_code = 'A09CY20' THEN total_000s END) / 1000, 1) AS agreed_cost_m,
    ROUND(SUM(CASE WHEN main_code = 'A09CY22' THEN total_000s END) / 1000, 1) AS total_cost_m,
    ROUND(SUM(CASE WHEN main_code = 'A09CY22' THEN total_000s END)
        / SUM(CASE WHEN main_code = 'A09CY21' THEN total_000s END), 1)        AS average_cost_000s
FROM nhs_silver.fct_tac
WHERE sub_code = 'STA0630'        -- the total of the size bands
GROUP BY financial_year
ORDER BY financial_year;


-- name: choose_trust
-- Pick one trust, to see the notes as they appear in a single set of accounts.
-- Technique: a session variable as the parameter. If it is not set, COALESCE falls back to the
-- trust with the largest pay bill. CONVERT ... COLLATE gives the variable the same collation
-- as the tables.
SET @org_code = CONVERT(COALESCE(
    @org_code,
    (SELECT org_code
     FROM v_notes_to_the_accounts
     WHERE sub_code = 'STA0366'
       AND financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
     ORDER BY amount DESC
     LIMIT 1)
) USING utf8mb4) COLLATE utf8mb4_unicode_ci;
SELECT org_code, organisation_name, sector, region, trust_type
FROM nhs_silver.dim_trust
WHERE org_code = @org_code;


-- name: one_trust_costs
-- What makes up the pay bill of the chosen trust. A trust missing from last year's data shows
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
WHERE n.note = 'Staff Costs'
  AND n.org_code = @org_code
GROUP BY n.note, n.line_no, n.section, n.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY FIELD(n.note, 'Staff Costs'), n.line_no;


-- name: one_trust_numbers
-- The staff the chosen trust employed, and the share each group makes up. The last column is
-- the same share across all trusts of its type.
-- Technique: window functions over grouped sums give both shares in one pass.
SELECT
    section,
    line_name,
    ROUND(SUM(CASE WHEN org_code = @org_code THEN amount ELSE 0 END), 0)                          AS trust_wte,
    ROUND(100 * SUM(CASE WHEN org_code = @org_code THEN amount ELSE 0 END)
              / SUM(SUM(CASE WHEN org_code = @org_code THEN amount ELSE 0 END)) OVER (), 1)       AS trust_share_pct,
    ROUND(100 * SUM(amount) / SUM(SUM(amount)) OVER (), 1)                                        AS same_type_share_pct
FROM v_notes_to_the_accounts
WHERE note = 'Staff Numbers'
  AND is_total = 0
  AND financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
  AND sector = (SELECT sector FROM nhs_silver.dim_trust WHERE org_code = @org_code)
GROUP BY line_no, section, line_name
ORDER BY line_no;


-- name: check_the_totals
-- Re-add every total from its own lines, for every trust and year. The differences should be
-- zero.
-- Technique: a self-join on rolls_up_to, which says which total each line feeds.
WITH lines_added AS (
    SELECT rolls_up_to AS sub_code, org_code, financial_year, SUM(amount) AS added
    FROM v_notes_to_the_accounts
    WHERE note IN ('Staff Costs', 'Staff Numbers')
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
ORDER BY FIELD(p.note, 'Staff Costs', 'Staff Numbers'), p.line_no;


-- name: check_against_other_notes
-- The pay bill must agree with the staff lines in the expenditure note. The pension
-- contributions NHS England pays must appear as the same amount of cost and income.
-- Technique: one CTE brings the matching lines side by side for each trust and year, then
-- UNION ALL reports one row per check.
WITH trust_year AS (
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code IN ('STA0366') THEN total_000s ELSE 0 END) AS pay_bill,
        SUM(CASE WHEN sub_code IN ('EXP0130', 'EXP0300', 'EXP0320', 'EXP0350', 'EXP0380D', 'EXP0380H', 'EXP0380L') THEN total_000s ELSE 0 END) AS staff_lines,
        SUM(CASE WHEN sub_code IN ('STA0250A') THEN total_000s ELSE 0 END) AS pension_cost,
        SUM(CASE WHEN sub_code IN ('INC0333') THEN total_000s ELSE 0 END) AS pension_income
    FROM nhs_silver.fct_tac
    WHERE sub_code IN ('STA0366', 'EXP0130', 'EXP0300', 'EXP0320', 'EXP0350', 'EXP0380D', 'EXP0380H', 'EXP0380L', 'STA0250A', 'INC0333')
      AND main_code IN ('A09CY01', 'A08CY01', 'A06CY01')
    GROUP BY org_code, financial_year
)
SELECT 'Pay bill = staff lines in the expenditure note' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(pay_bill - staff_lines) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(pay_bill - staff_lines)), 1) AS largest_difference_000s
FROM trust_year
UNION ALL
SELECT 'Pension paid by NHS England: cost = income' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(pension_cost - pension_income) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(pension_cost - pension_income)), 1) AS largest_difference_000s
FROM trust_year;
