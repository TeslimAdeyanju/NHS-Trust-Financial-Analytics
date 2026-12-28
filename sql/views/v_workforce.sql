-- v_workforce
-- Staff costs and whole-time equivalent (WTE) numbers from TAC09 (Staff schedule)
-- One row per trust per financial year
--
-- Monetary values in £000s; staff numbers are average whole-time equivalents.
-- Labels checked against NHS England's illustrative TAC workbooks (Notes 5.2 and 5.3).
--
-- Sub-codes used:
--   STA0330   Total gross staff costs (before recoveries)
--   STA0366   Total employee benefits excluding capitalised costs (the operating pay bill)
--   STA0370   Medical and dental WTE
--   STA0390   Administration and estates WTE
--   STA0400   Healthcare assistants and other support staff WTE
--   STA0410   Nursing, midwifery and health visiting WTE
--   STA0430   Scientific, therapeutic and technical WTE
--   STA0490   Total average WTE (also includes ambulance, learners, healthcare science,
--             social care and other staff, so the five groups above do not sum to it)
--   STA0530   Total days lost to sickness absence (2022/23 onwards)
--   STA0550   Average working days lost per WTE (2022/23 onwards)

USE nhs_gold;

DROP VIEW IF EXISTS v_workforce;
CREATE VIEW v_workforce AS
SELECT
    t.org_code,
    t.organisation_name,
    t.sector,
    t.region,
    t.trust_type,
    f.financial_year,

    -- main_code A09CY01 is the published total. The same SubCodes repeat under
    -- A09CY01P (permanent), A09CY01O (other) and, in 2025/26, A09CY01A.
    -- Staff costs (£000s)
    MAX(CASE WHEN f.main_code = 'A09CY01' AND f.sub_code = 'STA0366' THEN f.total_000s END) AS total_staff_cost_000s,
    MAX(CASE WHEN f.main_code = 'A09CY01' AND f.sub_code = 'STA0330' THEN f.total_000s END) AS gross_staff_cost_000s,

    -- Average staff numbers (WTE, not £)
    MAX(CASE WHEN f.main_code = 'A09CY01' AND f.sub_code = 'STA0490' THEN f.total_000s END) AS total_wte,
    MAX(CASE WHEN f.main_code = 'A09CY01' AND f.sub_code = 'STA0370' THEN f.total_000s END) AS medical_wte,
    MAX(CASE WHEN f.main_code = 'A09CY01' AND f.sub_code = 'STA0410' THEN f.total_000s END) AS nursing_wte,
    MAX(CASE WHEN f.main_code = 'A09CY01' AND f.sub_code = 'STA0390' THEN f.total_000s END) AS admin_estates_wte,
    MAX(CASE WHEN f.main_code = 'A09CY01' AND f.sub_code = 'STA0400' THEN f.total_000s END) AS healthcare_assistant_wte,
    MAX(CASE WHEN f.main_code = 'A09CY01' AND f.sub_code = 'STA0430' THEN f.total_000s END) AS scientific_tech_wte,

    -- Sickness absence
    MAX(CASE WHEN f.sub_code = 'STA0530' THEN f.total_000s END) AS total_days_lost_sickness,
    MAX(CASE WHEN f.sub_code = 'STA0550' THEN f.total_000s END) AS avg_days_lost_per_wte

FROM nhs_silver.fct_tac f
JOIN nhs_silver.dim_trust t ON f.org_code = t.org_code
WHERE f.worksheet_name = 'TAC09 Staff'
GROUP BY
    t.org_code,
    t.organisation_name,
    t.sector,
    t.region,
    t.trust_type,
    f.financial_year;
