-- v_notes_to_the_accounts
-- The notes behind income, operating expenditure, staff, finance costs and impairments, in one long
-- table: one row per trust, year and printed line. It is the detail under v_financial_statements.
-- Money is in £000s and staff numbers are whole-time equivalents: see the unit column.
--
-- Signs follow the notes, where costs are positive. In 'Other Gains and Losses' a loss is negative. In v_financial_statements the same costs are negative.
--
-- Two rules when using it:
--   1. Always filter on one note. Patient income is listed twice, by service and by payer.
--   2. Never add a line with is_total = 1 to the lines above it, or the amounts count twice.

USE nhs_gold;

DROP VIEW IF EXISTS v_notes_to_the_accounts;
CREATE VIEW v_notes_to_the_accounts AS
SELECT
    l.note,
    l.line_no,
    l.section,
    l.line_name,
    l.is_total,
    l.rolls_up_to,
    l.unit,
    f.sub_code,
    f.financial_year,
    t.org_code,
    t.organisation_name,
    t.sector,
    t.region,
    t.trust_type,
    f.total_000s * l.sign AS amount       -- £000s, or whole-time equivalents when unit = 'WTE'
FROM nhs_silver.dim_note_line l
JOIN nhs_silver.fct_tac f
    ON  f.sub_code  = l.sub_code
    AND f.main_code = l.main_code         -- some lines repeat under other columns, so read the total only
JOIN nhs_silver.dim_trust t
    ON  t.org_code = f.org_code;
