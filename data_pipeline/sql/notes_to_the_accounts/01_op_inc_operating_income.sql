-- =============================================================================
-- 01_op_inc_operating_income.sql
-- Note: Operating Income (TAC06 Op Inc 1 and TAC07 Op Inc 2)
--
-- The two income lines on the income statement, opened up. Patient care income is shown
-- twice, first by the service it paid for and then by who paid. Other operating income
-- covers everything else, such as training, research and donations.
--
-- Source: nhs_gold.v_notes_to_the_accounts, which holds every line of these notes in
-- print order. Amounts are £000s in the data; columns ending _m are £ million. Costs
-- are positive here, as they are in the notes.
-- No query names a year or a trust: this year is the latest year in the data.
--
-- Each "-- name:" block becomes one section of the matching notebook
-- (data_pipeline/python/reporting/build_notebooks.py). The file also runs top to bottom in any MySQL client:
--     mysql -u root -p nhs_gold < data_pipeline/sql/notes_to_the_accounts/01_op_inc_operating_income.sql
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
WHERE n.note = 'Patient Income by Service'
GROUP BY n.financial_year, y.this_year
ORDER BY n.financial_year DESC;


-- name: patient_income_by_service
-- What patients were treated for. The main contract has a fixed part, agreed in advance, and a
-- variable part that follows the number of patients treated. Lines that are zero in both years
-- are left out.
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
WHERE n.note = 'Patient Income by Service'
GROUP BY n.line_no, n.section, n.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY n.line_no;


-- name: patient_income_by_payer
-- The same total, split by who paid. In July 2022 integrated care boards replaced clinical
-- commissioning groups as the local NHS bodies that buy care. Lines that are zero in both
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
WHERE n.note = 'Patient Income by Payer'
GROUP BY n.line_no, n.section, n.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY n.line_no;


-- name: other_operating_income
-- Income that does not come from treating patients. Lines that are zero in both years are left
-- out.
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
WHERE n.note = 'Other Operating Income'
GROUP BY n.line_no, n.section, n.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY n.line_no;


-- name: five_year_summary
-- Income by service for every year, with other operating income added to reach the total.
-- Technique: conditional aggregation on the section heading. Each year is a row, so a new year
-- adds itself.
SELECT
    financial_year,
    COUNT(DISTINCT org_code) AS trusts,
    ROUND(SUM(CASE WHEN section = 'Acute services' THEN amount ELSE 0 END) / 1000, 1) AS acute_m,
    ROUND(SUM(CASE WHEN section = 'Mental health services' THEN amount ELSE 0 END) / 1000, 1) AS mental_health_m,
    ROUND(SUM(CASE WHEN section = 'Ambulance services' THEN amount ELSE 0 END) / 1000, 1) AS ambulance_m,
    ROUND(SUM(CASE WHEN section = 'Community services' THEN amount ELSE 0 END) / 1000, 1) AS community_m,
    ROUND(SUM(CASE WHEN section = 'All services' THEN amount ELSE 0 END) / 1000, 1) AS all_services_m,
    ROUND(SUM(CASE WHEN note = 'Other Operating Income' AND is_total = 0 THEN amount ELSE 0 END) / 1000, 1) AS other_operating_m,
    ROUND(SUM(CASE WHEN is_total = 0 THEN amount ELSE 0 END) / 1000, 1) AS total_income_m
FROM v_notes_to_the_accounts
WHERE note IN ('Patient Income by Service', 'Other Operating Income')
GROUP BY financial_year
ORDER BY financial_year;


-- name: who_pays
-- The share of patient care income from each payer. It shows how much of the money is now
-- decided locally.
-- Technique: each payer divided by the total line of the same year, so the shares add up to
-- 100.
SELECT
    financial_year,
    ROUND(100 * SUM(CASE WHEN sub_code IN ('INC1110', 'INC1115') THEN amount ELSE 0 END)
              / SUM(CASE WHEN is_total = 1 THEN amount END), 1) AS local_commissioners_pct,
    ROUND(100 * SUM(CASE WHEN sub_code = 'INC1100' THEN amount ELSE 0 END)
              / SUM(CASE WHEN is_total = 1 THEN amount END), 1) AS nhs_england_pct,
    ROUND(100 * SUM(CASE WHEN section = 'Other public bodies' THEN amount ELSE 0 END)
              / SUM(CASE WHEN is_total = 1 THEN amount END), 1) AS other_public_bodies_pct,
    ROUND(100 * SUM(CASE WHEN section = 'Outside the public sector' THEN amount ELSE 0 END)
              / SUM(CASE WHEN is_total = 1 THEN amount END), 1) AS outside_public_sector_pct
FROM v_notes_to_the_accounts
WHERE note = 'Patient Income by Payer'
GROUP BY financial_year
ORDER BY financial_year;


-- name: income_by_type_of_trust
-- The latest year split by type of trust. Trusts often provide more than one kind of service:
-- some community trusts, for example, also earn mental health income.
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
WHERE note IN ('Patient Income by Service', 'Other Operating Income')
  AND financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
GROUP BY note, section
ORDER BY FIELD(note, 'Patient Income by Service', 'Other Operating Income'), MIN(line_no);


-- name: overseas_patients
-- Patients who must pay for their own care: what was billed, what was collected and what was
-- given up. Cash and write-offs include earlier years' bills, so the columns do not add up to
-- one another.
-- Technique: a pivot on four account codes read straight from the fact table, because they are
-- a memorandum and not part of the income note.
SELECT
    financial_year,
    ROUND(SUM(CASE WHEN sub_code = 'OPP0010' THEN total_000s END) / 1000, 1) AS billed_m,
    ROUND(SUM(CASE WHEN sub_code = 'OPP0020' THEN total_000s END) / 1000, 1) AS cash_received_m,
    ROUND(SUM(CASE WHEN sub_code = 'OPP0030' THEN total_000s END) / 1000, 1) AS added_to_doubtful_debts_m,
    ROUND(SUM(CASE WHEN sub_code = 'OPP0040' THEN total_000s END) / 1000, 1) AS written_off_m,
    ROUND(100 * SUM(CASE WHEN sub_code = 'OPP0020' THEN total_000s END)
              / SUM(CASE WHEN sub_code = 'OPP0010' THEN total_000s END), 1)  AS cash_to_billed_pct
FROM nhs_silver.fct_tac
WHERE sub_code IN ('OPP0010', 'OPP0020', 'OPP0030', 'OPP0040')
GROUP BY financial_year
ORDER BY financial_year;


-- name: choose_trust
-- Pick one trust, to see the notes as they appear in a single set of accounts.
-- Technique: a session variable as the parameter. If it is not set, COALESCE falls back to the
-- trust with the largest patient care income. CONVERT ... COLLATE gives the variable the same
-- collation as the tables.
SET @org_code = CONVERT(COALESCE(
    @org_code,
    (SELECT org_code
     FROM v_notes_to_the_accounts
     WHERE sub_code = 'INC0350'
       AND financial_year = (SELECT MAX(financial_year) FROM nhs_silver.fct_tac)
     ORDER BY amount DESC
     LIMIT 1)
) USING utf8mb4) COLLATE utf8mb4_unicode_ci;
SELECT org_code, organisation_name, sector, region, trust_type
FROM nhs_silver.dim_trust
WHERE org_code = @org_code;


-- name: one_trust_note
-- The three income notes for the chosen trust. A trust missing from last year's data shows
-- zeros in that column.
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
WHERE n.note IN ('Patient Income by Service', 'Patient Income by Payer', 'Other Operating Income')
  AND n.org_code = @org_code
GROUP BY n.note, n.line_no, n.section, n.line_name
HAVING this_year_m <> 0 OR last_year_m <> 0
ORDER BY FIELD(n.note, 'Patient Income by Service', 'Patient Income by Payer', 'Other Operating Income'), n.line_no;


-- name: check_the_totals
-- Re-add every total from its own lines, for every trust and year. The differences should be
-- zero.
-- Technique: a self-join on rolls_up_to, which says which total each line feeds.
WITH lines_added AS (
    SELECT rolls_up_to AS sub_code, org_code, financial_year, SUM(amount) AS added
    FROM v_notes_to_the_accounts
    WHERE note IN ('Patient Income by Service', 'Patient Income by Payer', 'Other Operating Income')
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
ORDER BY FIELD(p.note, 'Patient Income by Service', 'Patient Income by Payer', 'Other Operating Income'), p.line_no;


-- name: check_against_income_statement
-- The two ways of listing patient income must agree, and both notes must agree with the
-- Statement of Comprehensive Income. Its lines cover continuing operations only, so the
-- matching figure from each note is used.
-- Technique: one CTE brings the matching lines side by side for each trust and year, then
-- UNION ALL reports one row per check.
WITH trust_year AS (
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code IN ('INC0350') THEN total_000s ELSE 0 END) AS by_service,
        SUM(CASE WHEN sub_code IN ('INC1220') THEN total_000s ELSE 0 END) AS by_payer,
        SUM(CASE WHEN sub_code IN ('OPP0001') THEN total_000s ELSE 0 END) AS patient_note,
        SUM(CASE WHEN sub_code IN ('SCI0100A') THEN total_000s ELSE 0 END) AS patient_statement,
        SUM(CASE WHEN sub_code IN ('INC1361') THEN total_000s ELSE 0 END) AS other_note,
        SUM(CASE WHEN sub_code IN ('SCI0110A') THEN total_000s ELSE 0 END) AS other_statement
    FROM nhs_silver.fct_tac
    WHERE sub_code IN ('INC0350', 'INC1220', 'OPP0001', 'SCI0100A', 'INC1361', 'SCI0110A')
      AND main_code IN ('A06CY01', 'A07CY01', 'A02CY01')
    GROUP BY org_code, financial_year
)
SELECT 'Patient income by service = by payer' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(by_service - by_payer) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(by_service - by_payer)), 1) AS largest_difference_000s
FROM trust_year
UNION ALL
SELECT 'Patient income = Statement of Comprehensive Income' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(patient_note - patient_statement) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(patient_note - patient_statement)), 1) AS largest_difference_000s
FROM trust_year
UNION ALL
SELECT 'Other operating income = Statement of Comprehensive Income' AS agreement, COUNT(*) AS trust_years_checked,
       SUM(ABS(other_note - other_statement) > 1) AS trust_years_that_differ, ROUND(MAX(ABS(other_note - other_statement)), 1) AS largest_difference_000s
FROM trust_year;
