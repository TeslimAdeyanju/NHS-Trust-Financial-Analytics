-- migrate_tac_2024_25_2025_26.sql
-- Upgrades an already-loaded warehouse for the 2024/25 and 2025/26 TAC files without
-- dropping anything. A fresh build from create_tables_mysql.sql does not need this.
-- Run from the repository root, then deploy_gold_views.sql, then the loader.

-- 1. ODS codes can now be 5 characters (G6V2S, North London NHS Foundation Trust).
--    Foreign key checks are paused because both sides of the key change type.
SET FOREIGN_KEY_CHECKS = 0;
ALTER TABLE nhs_bronze.stg_provider_list MODIFY org_code VARCHAR(5) NOT NULL;
ALTER TABLE nhs_silver.dim_trust         MODIFY org_code VARCHAR(5) NOT NULL;
ALTER TABLE nhs_silver.fct_tac           MODIFY org_code VARCHAR(5) NOT NULL;
SET FOREIGN_KEY_CHECKS = 1;

-- 2. The two new reporting years.
INSERT IGNORE INTO nhs_silver.dim_financial_year VALUES
    ('2024/25', '2024-04-01', '2025-03-31', '24/25', 1),
    ('2025/26', '2025-04-01', '2026-03-31', '25/26', 1);

-- 3. Correct the TAC09 staff labels, which were attached to the wrong SubCodes.
DELETE FROM nhs_silver.dim_subcode WHERE sub_code = 'STA0220';   -- never appears in the data
REPLACE INTO nhs_silver.dim_subcode
    (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('STA0250',  'TAC09 Staff', 'Employer contributions to the NHS pension scheme', '+', '£000', 0, 'PAY'),
    ('STA0310',  'TAC09 Staff', 'Temporary staff - agency/contract staff', '+', '£000', 0, 'PAY'),
    ('STA0330',  'TAC09 Staff', 'Total gross staff costs', '+', '£000', 1, 'PAY'),
    ('STA0340',  'TAC09 Staff', 'Recoveries from DHSC Group bodies netted off staff costs', '-', '£000', 0, 'PAY'),
    ('STA0350',  'TAC09 Staff', 'Recoveries from other bodies netted off staff costs', '-', '£000', 0, 'PAY'),
    ('STA0360',  'TAC09 Staff', 'Total staff costs', '+', '£000', 1, 'PAY'),
    ('STA0366',  'TAC09 Staff', 'Total employee benefits excluding capitalised costs', '+', '£000', 1, 'PAY'),
    ('STA0370',  'TAC09 Staff', 'Medical and dental WTE', '+', 'No.', 0, 'STAFF_WTE'),
    ('STA0390',  'TAC09 Staff', 'Administration and estates WTE', '+', 'No.', 0, 'STAFF_WTE'),
    ('STA0400',  'TAC09 Staff', 'Healthcare assistants and other support staff WTE', '+', 'No.', 0, 'STAFF_WTE'),
    ('STA0410',  'TAC09 Staff', 'Nursing, midwifery and health visiting WTE', '+', 'No.', 0, 'STAFF_WTE'),
    ('STA0430',  'TAC09 Staff', 'Scientific, therapeutic and technical WTE', '+', 'No.', 0, 'STAFF_WTE'),
    ('STA0490',  'TAC09 Staff', 'Total average WTE', '+', 'No.', 1, 'STAFF_WTE');
