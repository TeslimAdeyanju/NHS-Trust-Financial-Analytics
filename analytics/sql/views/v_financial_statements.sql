-- v_financial_statements
-- The four main financial statements in one long table: one row per trust, year and printed line.
-- (Changes in Equity has one row per reserve as well.)
-- All monetary values in £000s, with the sign used in the accounts: costs and liabilities are negative.
--
-- Built for laying a statement out: sort by line_no, group by section, filter on statement.
-- This is the shape a Power BI matrix needs. For one row per trust with a column per line, use
-- v_profit_and_loss, v_balance_sheet or v_cash_flow.
--
-- Two rules when using it:
--   1. Always filter on one statement.
--   2. Never add a line with is_total = 1 to the lines above it, or the amounts count twice.
--
-- Changes in Equity: the form also has a Total column (A04CY01). It is left out here so that
-- adding the reserves gives the total once.

USE nhs_gold;

DROP VIEW IF EXISTS v_financial_statements;
CREATE VIEW v_financial_statements AS
SELECT
    l.statement,
    l.line_no,
    l.section,
    l.line_name,
    l.is_total,
    l.rolls_up_to,
    f.sub_code,
    CASE f.main_code
        WHEN 'A04CY02' THEN 'Charitable funds'
        WHEN 'A04CY03' THEN 'Non-controlling interest'
        WHEN 'A04CY04' THEN 'Public dividend capital'
        WHEN 'A04CY05' THEN 'Revaluation reserve'
        WHEN 'A04CY06' THEN 'Financial assets reserve'
        WHEN 'A04CY07' THEN 'Other reserves'
        WHEN 'A04CY08' THEN 'Merger reserve'
        WHEN 'A04CY09' THEN 'Income and expenditure reserve'
    END AS reserve,                       -- NULL for the other three statements
    f.financial_year,
    t.org_code,
    t.organisation_name,
    t.sector,
    t.region,
    t.trust_type,
    f.total_000s AS amount_000s
FROM nhs_silver.dim_statement_line l
JOIN nhs_silver.fct_tac f
    ON  f.sub_code = l.sub_code           -- each code belongs to one worksheet, and this uses its index
JOIN nhs_silver.dim_trust t
    ON  t.org_code = f.org_code
WHERE f.main_code <> 'A04CY01';
