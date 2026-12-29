-- =============================================================================
-- create_statement_lines.sql
-- The layout of the four main financial statements: one row per printed line.
--
-- The TAC files hold a code and an amount. They do not say which order the lines
-- are printed in, which heading they sit under, or which total they add up to.
-- This table adds that, so a statement can be laid out by joining to it instead
-- of writing one CASE expression per line.
--
--   line_no      print order within the statement
--   section      the heading the line sits under
--   line_name    plain name, without a year in it
--   is_total     1 when the line is a total of other lines. Never add a total to its lines.
--   rolls_up_to  the total this line feeds. Used to re-add every total as a check.
--
-- Safe to re-run: the table is rebuilt and holds no financial data.
-- Used by nhs_gold.v_financial_statements.
-- =============================================================================

DROP TABLE IF EXISTS nhs_silver.dim_statement_line;
CREATE TABLE nhs_silver.dim_statement_line (
    sub_code        VARCHAR(20)  COLLATE utf8mb4_unicode_ci NOT NULL,
    statement       VARCHAR(30)  COLLATE utf8mb4_unicode_ci NOT NULL,
    worksheet_name  VARCHAR(50)  COLLATE utf8mb4_unicode_ci NOT NULL,
    line_no         SMALLINT     NOT NULL,
    section         VARCHAR(40)  COLLATE utf8mb4_unicode_ci NOT NULL,
    line_name       VARCHAR(100) COLLATE utf8mb4_unicode_ci NOT NULL,
    is_total        TINYINT(1)   NOT NULL,
    rolls_up_to     VARCHAR(20)  COLLATE utf8mb4_unicode_ci NULL,
    PRIMARY KEY (sub_code),
    UNIQUE KEY uq_statement_line (statement, line_no),
    CONSTRAINT fk_statement_line_subcode FOREIGN KEY (sub_code) REFERENCES nhs_silver.dim_subcode (sub_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Comprehensive Income (TAC02 SoCI)
INSERT INTO nhs_silver.dim_statement_line
    (sub_code, statement, worksheet_name, line_no, section, line_name, is_total, rolls_up_to)
VALUES
('SCI0100A', 'Comprehensive Income', 'TAC02 SoCI', 10, 'Operating result', 'Income from patient care', 0, 'SCI0140A'),
('SCI0110A', 'Comprehensive Income', 'TAC02 SoCI', 20, 'Operating result', 'Other operating income', 0, 'SCI0140A'),
('SCI0125A', 'Comprehensive Income', 'TAC02 SoCI', 30, 'Operating result', 'Operating expenses', 0, 'SCI0140A'),
('SCI0140A', 'Comprehensive Income', 'TAC02 SoCI', 40, 'Operating result', 'Operating surplus/(deficit)', 1, 'SCI0240A'),
('SCI0150', 'Comprehensive Income', 'TAC02 SoCI', 50, 'Finance costs', 'Finance income', 0, 'SCI0180'),
('SCI0160', 'Comprehensive Income', 'TAC02 SoCI', 60, 'Finance costs', 'Finance expense', 0, 'SCI0180'),
('SCI0170', 'Comprehensive Income', 'TAC02 SoCI', 70, 'Finance costs', 'PDC dividend', 0, 'SCI0180'),
('SCI0180', 'Comprehensive Income', 'TAC02 SoCI', 80, 'Finance costs', 'Net finance costs', 1, 'SCI0240A'),
('SCI0190A', 'Comprehensive Income', 'TAC02 SoCI', 90, 'Result for the year', 'Other gains/(losses)', 0, 'SCI0240A'),
('SCI0200', 'Comprehensive Income', 'TAC02 SoCI', 100, 'Result for the year', 'Share of joint ventures and associates', 0, 'SCI0240A'),
('SCI0210', 'Comprehensive Income', 'TAC02 SoCI', 110, 'Result for the year', 'Gains/(losses) on transfers between NHS bodies', 0, 'SCI0240A'),
('SCI0230', 'Comprehensive Income', 'TAC02 SoCI', 120, 'Result for the year', 'Corporation tax', 0, 'SCI0240A'),
('SCI0240A', 'Comprehensive Income', 'TAC02 SoCI', 130, 'Result for the year', 'Surplus/(deficit) from continuing operations', 1, 'SCI0240'),
('SCI0240B', 'Comprehensive Income', 'TAC02 SoCI', 140, 'Result for the year', 'Surplus/(deficit) from discontinued operations', 0, 'SCI0240'),
('SCI0240', 'Comprehensive Income', 'TAC02 SoCI', 150, 'Result for the year', 'Surplus/(deficit) for the year', 1, 'SOC0190'),
('SOC0100', 'Comprehensive Income', 'TAC02 SoCI', 160, 'Other comprehensive income', 'Impairments charged to reserves', 0, 'SOC0190'),
('SOC0110', 'Comprehensive Income', 'TAC02 SoCI', 170, 'Other comprehensive income', 'Revaluations', 0, 'SOC0190'),
('SOC0120', 'Comprehensive Income', 'TAC02 SoCI', 180, 'Other comprehensive income', 'Share of joint ventures and associates', 0, 'SOC0190'),
('SOC0125', 'Comprehensive Income', 'TAC02 SoCI', 190, 'Other comprehensive income', 'Fair value of equity investments', 0, 'SOC0190'),
('SOC0130', 'Comprehensive Income', 'TAC02 SoCI', 200, 'Other comprehensive income', 'Other recognised gains and losses', 0, 'SOC0190'),
('SOC0140', 'Comprehensive Income', 'TAC02 SoCI', 210, 'Other comprehensive income', 'Pension scheme remeasurements', 0, 'SOC0190'),
('SOC0145', 'Comprehensive Income', 'TAC02 SoCI', 220, 'Other comprehensive income', 'Gains/(losses) on modified transfers', 0, 'SOC0190'),
('SOC0150', 'Comprehensive Income', 'TAC02 SoCI', 230, 'Other comprehensive income', 'Other reserve movements', 0, 'SOC0190'),
('SOC0160', 'Comprehensive Income', 'TAC02 SoCI', 240, 'Other comprehensive income', 'Fair value of financial assets', 0, 'SOC0190'),
('SOC0170', 'Comprehensive Income', 'TAC02 SoCI', 250, 'Other comprehensive income', 'Financial assets sold: gains moved to the result', 0, 'SOC0190'),
('SOC0180', 'Comprehensive Income', 'TAC02 SoCI', 260, 'Other comprehensive income', 'Foreign exchange', 0, 'SOC0190'),
('SOC0190', 'Comprehensive Income', 'TAC02 SoCI', 270, 'Other comprehensive income', 'Total comprehensive income/(expense)', 1, NULL);

-- Financial Position (TAC03 SoFP)
INSERT INTO nhs_silver.dim_statement_line
    (sub_code, statement, worksheet_name, line_no, section, line_name, is_total, rolls_up_to)
VALUES
('BAL1100', 'Financial Position', 'TAC03 SoFP', 10, 'Non-current assets', 'Intangible assets', 0, 'BAL1180'),
('BAL1110', 'Financial Position', 'TAC03 SoFP', 20, 'Non-current assets', 'Property, plant and equipment', 0, 'BAL1180'),
('BAL1115', 'Financial Position', 'TAC03 SoFP', 30, 'Non-current assets', 'Right of use assets', 0, 'BAL1180'),
('BAL1120', 'Financial Position', 'TAC03 SoFP', 40, 'Non-current assets', 'Investment property', 0, 'BAL1180'),
('BAL1130', 'Financial Position', 'TAC03 SoFP', 50, 'Non-current assets', 'Joint ventures and associates', 0, 'BAL1180'),
('BAL1140', 'Financial Position', 'TAC03 SoFP', 60, 'Non-current assets', 'Other financial assets', 0, 'BAL1180'),
('BAL1150', 'Financial Position', 'TAC03 SoFP', 70, 'Non-current assets', 'Receivables', 0, 'BAL1180'),
('BAL1170', 'Financial Position', 'TAC03 SoFP', 80, 'Non-current assets', 'Other assets', 0, 'BAL1180'),
('BAL1180', 'Financial Position', 'TAC03 SoFP', 90, 'Non-current assets', 'Total non-current assets', 1, 'BAL1330'),
('BAL1190', 'Financial Position', 'TAC03 SoFP', 100, 'Current assets', 'Inventories', 0, 'BAL1250'),
('BAL1200', 'Financial Position', 'TAC03 SoFP', 110, 'Current assets', 'Receivables', 0, 'BAL1250'),
('BAL1210', 'Financial Position', 'TAC03 SoFP', 120, 'Current assets', 'Other financial assets', 0, 'BAL1250'),
('BAL1220', 'Financial Position', 'TAC03 SoFP', 130, 'Current assets', 'Other assets', 0, 'BAL1250'),
('BAL1230', 'Financial Position', 'TAC03 SoFP', 140, 'Current assets', 'Assets held for sale', 0, 'BAL1250'),
('BAL1240', 'Financial Position', 'TAC03 SoFP', 150, 'Current assets', 'Cash and cash equivalents', 0, 'BAL1250'),
('BAL1250', 'Financial Position', 'TAC03 SoFP', 160, 'Current assets', 'Total current assets', 1, 'BAL1330'),
('BAL1260', 'Financial Position', 'TAC03 SoFP', 170, 'Current liabilities', 'Trade and other payables', 0, 'BAL1320'),
('BAL1270', 'Financial Position', 'TAC03 SoFP', 180, 'Current liabilities', 'Borrowings', 0, 'BAL1320'),
('BAL1280', 'Financial Position', 'TAC03 SoFP', 190, 'Current liabilities', 'Other financial liabilities', 0, 'BAL1320'),
('BAL1290', 'Financial Position', 'TAC03 SoFP', 200, 'Current liabilities', 'Provisions', 0, 'BAL1320'),
('BAL1300', 'Financial Position', 'TAC03 SoFP', 210, 'Current liabilities', 'Other liabilities', 0, 'BAL1320'),
('BAL1310', 'Financial Position', 'TAC03 SoFP', 220, 'Current liabilities', 'Liabilities in disposal groups', 0, 'BAL1320'),
('BAL1320', 'Financial Position', 'TAC03 SoFP', 230, 'Current liabilities', 'Total current liabilities', 1, 'BAL1330'),
('BAL1330', 'Financial Position', 'TAC03 SoFP', 240, 'Net assets', 'Total assets less current liabilities', 1, 'BAL1400'),
('BAL1340', 'Financial Position', 'TAC03 SoFP', 250, 'Non-current liabilities', 'Trade and other payables', 0, 'BAL1390'),
('BAL1350', 'Financial Position', 'TAC03 SoFP', 260, 'Non-current liabilities', 'Borrowings', 0, 'BAL1390'),
('BAL1360', 'Financial Position', 'TAC03 SoFP', 270, 'Non-current liabilities', 'Other financial liabilities', 0, 'BAL1390'),
('BAL1370', 'Financial Position', 'TAC03 SoFP', 280, 'Non-current liabilities', 'Provisions', 0, 'BAL1390'),
('BAL1380', 'Financial Position', 'TAC03 SoFP', 290, 'Non-current liabilities', 'Other liabilities', 0, 'BAL1390'),
('BAL1390', 'Financial Position', 'TAC03 SoFP', 300, 'Non-current liabilities', 'Total non-current liabilities', 1, 'BAL1400'),
('BAL1400', 'Financial Position', 'TAC03 SoFP', 310, 'Net assets', 'Total assets employed', 1, NULL),
('BAL1410', 'Financial Position', 'TAC03 SoFP', 320, 'Taxpayers'' equity', 'Public dividend capital', 0, 'BAL1500'),
('BAL1420', 'Financial Position', 'TAC03 SoFP', 330, 'Taxpayers'' equity', 'Revaluation reserve', 0, 'BAL1500'),
('BAL1430', 'Financial Position', 'TAC03 SoFP', 340, 'Taxpayers'' equity', 'Financial assets reserve', 0, 'BAL1500'),
('BAL1440', 'Financial Position', 'TAC03 SoFP', 350, 'Taxpayers'' equity', 'Other reserves', 0, 'BAL1500'),
('BAL1450', 'Financial Position', 'TAC03 SoFP', 360, 'Taxpayers'' equity', 'Merger reserve', 0, 'BAL1500'),
('BAL1460', 'Financial Position', 'TAC03 SoFP', 370, 'Taxpayers'' equity', 'Income and expenditure reserve', 0, 'BAL1500'),
('BAL1470', 'Financial Position', 'TAC03 SoFP', 380, 'Taxpayers'' equity', 'Non-controlling interest', 0, 'BAL1500'),
('BAL1490', 'Financial Position', 'TAC03 SoFP', 390, 'Taxpayers'' equity', 'Charitable fund reserves', 0, 'BAL1500'),
('BAL1500', 'Financial Position', 'TAC03 SoFP', 400, 'Taxpayers'' equity', 'Total taxpayers'' equity', 1, NULL);

-- Changes in Equity (TAC04 SOCIE)
INSERT INTO nhs_silver.dim_statement_line
    (sub_code, statement, worksheet_name, line_no, section, line_name, is_total, rolls_up_to)
VALUES
('SCE0010', 'Changes in Equity', 'TAC04 SOCIE', 10, 'Opening equity', 'Equity at 1 April', 0, 'SCE0270'),
('SCE0031', 'Changes in Equity', 'TAC04 SOCIE', 20, 'Opening equity', 'PFI liabilities remeasured under IFRS 16', 0, 'SCE0270'),
('SCE0032', 'Changes in Equity', 'TAC04 SOCIE', 30, 'Opening equity', 'Other changes in accounting rules', 0, 'SCE0270'),
('SCE0040', 'Changes in Equity', 'TAC04 SOCIE', 40, 'Opening equity', 'New foundation trusts', 0, 'SCE0270'),
('SCE0050', 'Changes in Equity', 'TAC04 SOCIE', 50, 'Comprehensive income', 'Surplus/(deficit) for the year', 0, 'SCE0270'),
('SCE0055', 'Changes in Equity', 'TAC04 SOCIE', 60, 'Comprehensive income', 'Gains/(losses) on modified transfers', 0, 'SCE0270'),
('SCE0090', 'Changes in Equity', 'TAC04 SOCIE', 70, 'Comprehensive income', 'Impairments charged to reserves', 0, 'SCE0270'),
('SCE0100', 'Changes in Equity', 'TAC04 SOCIE', 80, 'Comprehensive income', 'Revaluations: property, plant and equipment', 0, 'SCE0270'),
('SCE0110', 'Changes in Equity', 'TAC04 SOCIE', 90, 'Comprehensive income', 'Revaluations: intangible assets', 0, 'SCE0270'),
('SCE0112', 'Changes in Equity', 'TAC04 SOCIE', 100, 'Comprehensive income', 'Revaluations: right of use assets', 0, 'SCE0270'),
('SCE0115', 'Changes in Equity', 'TAC04 SOCIE', 110, 'Comprehensive income', 'Revaluations: charitable fund assets', 0, 'SCE0270'),
('SCE0130', 'Changes in Equity', 'TAC04 SOCIE', 120, 'Comprehensive income', 'Share of joint ventures and associates', 0, 'SCE0270'),
('SCE0140', 'Changes in Equity', 'TAC04 SOCIE', 130, 'Comprehensive income', 'Fair value of financial assets', 0, 'SCE0270'),
('SCE0145', 'Changes in Equity', 'TAC04 SOCIE', 140, 'Comprehensive income', 'Fair value of equity investments', 0, 'SCE0270'),
('SCE0150', 'Changes in Equity', 'TAC04 SOCIE', 150, 'Comprehensive income', 'Financial assets sold: gains moved to the result', 0, 'SCE0270'),
('SCE0160', 'Changes in Equity', 'TAC04 SOCIE', 160, 'Comprehensive income', 'Foreign exchange', 0, 'SCE0270'),
('SCE0170', 'Changes in Equity', 'TAC04 SOCIE', 170, 'Comprehensive income', 'Other recognised gains and losses', 0, 'SCE0270'),
('SCE0180', 'Changes in Equity', 'TAC04 SOCIE', 180, 'Comprehensive income', 'Pension scheme remeasurements', 0, 'SCE0270'),
('SCE0060', 'Changes in Equity', 'TAC04 SOCIE', 190, 'Transfers between reserves', 'Transfers between NHS bodies', 0, 'SCE0270'),
('SCE0065', 'Changes in Equity', 'TAC04 SOCIE', 200, 'Transfers between reserves', 'Transfers between NHS bodies: charitable funds', 0, 'SCE0270'),
('SCE0070', 'Changes in Equity', 'TAC04 SOCIE', 210, 'Transfers between reserves', 'Impairments from use of the asset', 0, 'SCE0270'),
('SCE0080', 'Changes in Equity', 'TAC04 SOCIE', 220, 'Transfers between reserves', 'Other transfers between reserves', 0, 'SCE0270'),
('SCE0120', 'Changes in Equity', 'TAC04 SOCIE', 230, 'Transfers between reserves', 'Disposal of revalued assets', 0, 'SCE0270'),
('SCE0255', 'Changes in Equity', 'TAC04 SOCIE', 240, 'Transfers between reserves', 'Charitable fund consolidation', 0, 'SCE0270'),
('SCE0190', 'Changes in Equity', 'TAC04 SOCIE', 250, 'Government funding', 'Capital for a new trust', 0, 'SCE0270'),
('SCE0200', 'Changes in Equity', 'TAC04 SOCIE', 260, 'Government funding', 'Public dividend capital received', 0, 'SCE0270'),
('SCE0210', 'Changes in Equity', 'TAC04 SOCIE', 270, 'Government funding', 'Public dividend capital repaid', 0, 'SCE0270'),
('SCE0220', 'Changes in Equity', 'TAC04 SOCIE', 280, 'Government funding', 'Public dividend capital written off', 0, 'SCE0270'),
('SCE0230', 'Changes in Equity', 'TAC04 SOCIE', 290, 'Government funding', 'Other movements in public dividend capital', 0, 'SCE0270'),
('SCE0240', 'Changes in Equity', 'TAC04 SOCIE', 300, 'Other movements', 'Reserves eliminated on dissolution', 0, 'SCE0270'),
('SCE0250', 'Changes in Equity', 'TAC04 SOCIE', 310, 'Other movements', 'Other reserve movements', 0, 'SCE0270'),
('SCE0260', 'Changes in Equity', 'TAC04 SOCIE', 320, 'Other movements', 'Transfer to foundation trust', 0, 'SCE0270'),
('SCE0270', 'Changes in Equity', 'TAC04 SOCIE', 330, 'Closing equity', 'Equity at 31 March', 1, NULL);

-- Cash Flows (TAC05 SoCF)
INSERT INTO nhs_silver.dim_statement_line
    (sub_code, statement, worksheet_name, line_no, section, line_name, is_total, rolls_up_to)
VALUES
('SCF0100A', 'Cash Flows', 'TAC05 SoCF', 10, 'Operating activities', 'Operating result: continuing operations', 0, 'SCF0100'),
('SCF0100B', 'Cash Flows', 'TAC05 SoCF', 20, 'Operating activities', 'Operating result: discontinued operations', 0, 'SCF0100'),
('SCF0100', 'Cash Flows', 'TAC05 SoCF', 30, 'Operating activities', 'Operating surplus/(deficit)', 1, 'SCF0180'),
('SCF0105', 'Cash Flows', 'TAC05 SoCF', 40, 'Operating activities', 'Depreciation and amortisation', 0, 'SCF0180'),
('SCF0110', 'Cash Flows', 'TAC05 SoCF', 50, 'Operating activities', 'Impairments and reversals', 0, 'SCF0180'),
('SCF0120', 'Cash Flows', 'TAC05 SoCF', 60, 'Operating activities', 'Donated income for assets', 0, 'SCF0180'),
('SCF0125', 'Cash Flows', 'TAC05 SoCF', 70, 'Operating activities', 'PFI deferred income released', 0, 'SCF0180'),
('SCF0130', 'Cash Flows', 'TAC05 SoCF', 80, 'Operating activities', 'Pension contributions less charge', 0, 'SCF0180'),
('SCF0135', 'Cash Flows', 'TAC05 SoCF', 90, 'Operating activities', '(Increase)/decrease in receivables', 0, 'SCF0180'),
('SCF0140A', 'Cash Flows', 'TAC05 SoCF', 100, 'Operating activities', '(Increase)/decrease in other assets', 0, 'SCF0180'),
('SCF0150', 'Cash Flows', 'TAC05 SoCF', 110, 'Operating activities', '(Increase)/decrease in inventories', 0, 'SCF0180'),
('SCF0155', 'Cash Flows', 'TAC05 SoCF', 120, 'Operating activities', 'Increase/(decrease) in payables', 0, 'SCF0180'),
('SCF0160', 'Cash Flows', 'TAC05 SoCF', 130, 'Operating activities', 'Increase/(decrease) in other liabilities', 0, 'SCF0180'),
('SCF0165', 'Cash Flows', 'TAC05 SoCF', 140, 'Operating activities', 'Increase/(decrease) in provisions', 0, 'SCF0180'),
('CFS0010', 'Cash Flows', 'TAC05 SoCF', 150, 'Operating activities', 'Charitable funds: working capital', 0, 'SCF0180'),
('SCF0170', 'Cash Flows', 'TAC05 SoCF', 160, 'Operating activities', 'Corporation tax', 0, 'SCF0180'),
('SCF0175A', 'Cash Flows', 'TAC05 SoCF', 170, 'Operating activities', 'Discontinued operations', 0, 'SCF0180'),
('CFS0020', 'Cash Flows', 'TAC05 SoCF', 180, 'Operating activities', 'Charitable funds: other', 0, 'SCF0180'),
('SCF0175B', 'Cash Flows', 'TAC05 SoCF', 190, 'Operating activities', 'Other operating cash flows', 0, 'SCF0180'),
('SCF0180', 'Cash Flows', 'TAC05 SoCF', 200, 'Operating activities', 'Net cash from operating activities', 1, 'SCF0320'),
('SCF0185', 'Cash Flows', 'TAC05 SoCF', 210, 'Investing activities', 'Interest received', 0, 'SCF0240'),
('SCF0190', 'Cash Flows', 'TAC05 SoCF', 220, 'Investing activities', 'Financial assets bought', 0, 'SCF0240'),
('SCF0195', 'Cash Flows', 'TAC05 SoCF', 230, 'Investing activities', 'Financial assets sold', 0, 'SCF0240'),
('SCF0200', 'Cash Flows', 'TAC05 SoCF', 240, 'Investing activities', 'Intangible assets bought', 0, 'SCF0240'),
('SCF0205', 'Cash Flows', 'TAC05 SoCF', 250, 'Investing activities', 'Intangible assets sold', 0, 'SCF0240'),
('SCF0210', 'Cash Flows', 'TAC05 SoCF', 260, 'Investing activities', 'Property, plant and equipment bought', 0, 'SCF0240'),
('SCF0215', 'Cash Flows', 'TAC05 SoCF', 270, 'Investing activities', 'Property, plant and equipment sold', 0, 'SCF0240'),
('SCF0216A', 'Cash Flows', 'TAC05 SoCF', 280, 'Investing activities', 'Up-front costs of new leases', 0, 'SCF0240'),
('SCF0216B', 'Cash Flows', 'TAC05 SoCF', 290, 'Investing activities', 'Lease incentives received', 0, 'SCF0240'),
('SCF0216C', 'Cash Flows', 'TAC05 SoCF', 300, 'Investing activities', 'Lease termination fees', 0, 'SCF0240'),
('SCF0220', 'Cash Flows', 'TAC05 SoCF', 310, 'Investing activities', 'Cash donations to buy assets', 0, 'SCF0240'),
('SCF0226', 'Cash Flows', 'TAC05 SoCF', 320, 'Investing activities', 'PFI capital prepayments', 0, 'SCF0240'),
('SCF0227', 'Cash Flows', 'TAC05 SoCF', 330, 'Investing activities', 'Finance lease receipts', 0, 'SCF0240'),
('CFS0030', 'Cash Flows', 'TAC05 SoCF', 340, 'Investing activities', 'Charitable funds', 0, 'SCF0240'),
('SCF0235A', 'Cash Flows', 'TAC05 SoCF', 350, 'Investing activities', 'Discontinued operations', 0, 'SCF0240'),
('SCF0230', 'Cash Flows', 'TAC05 SoCF', 360, 'Investing activities', 'Businesses acquired', 0, 'SCF0240'),
('SCF0235', 'Cash Flows', 'TAC05 SoCF', 370, 'Investing activities', 'Businesses disposed of', 0, 'SCF0240'),
('SCF0240', 'Cash Flows', 'TAC05 SoCF', 380, 'Investing activities', 'Net cash from investing activities', 1, 'SCF0320'),
('SCF0245', 'Cash Flows', 'TAC05 SoCF', 390, 'Financing activities', 'Public dividend capital received', 0, 'SCF0315'),
('SCF0250', 'Cash Flows', 'TAC05 SoCF', 400, 'Financing activities', 'Public dividend capital repaid', 0, 'SCF0315'),
('CFS1000', 'Cash Flows', 'TAC05 SoCF', 410, 'Financing activities', 'Movement in government loans', 0, 'SCF0315'),
('CFS1010', 'Cash Flows', 'TAC05 SoCF', 420, 'Financing activities', 'Movement in other loans', 0, 'SCF0315'),
('SCF0275', 'Cash Flows', 'TAC05 SoCF', 430, 'Financing activities', 'Other capital receipts', 0, 'SCF0315'),
('SCF0280', 'Cash Flows', 'TAC05 SoCF', 440, 'Financing activities', 'Lease repayments: capital', 0, 'SCF0315'),
('SCF0285', 'Cash Flows', 'TAC05 SoCF', 450, 'Financing activities', 'PFI payments: capital', 0, 'SCF0315'),
('SCF0290A', 'Cash Flows', 'TAC05 SoCF', 460, 'Financing activities', 'Interest on government loans', 0, 'SCF0315'),
('SCF0290C', 'Cash Flows', 'TAC05 SoCF', 470, 'Financing activities', 'Interest on other loans', 0, 'SCF0315'),
('SCF0290B', 'Cash Flows', 'TAC05 SoCF', 480, 'Financing activities', 'Other interest', 0, 'SCF0315'),
('SCF0295', 'Cash Flows', 'TAC05 SoCF', 490, 'Financing activities', 'Lease payments: interest', 0, 'SCF0315'),
('SCF0300', 'Cash Flows', 'TAC05 SoCF', 500, 'Financing activities', 'PFI payments: interest', 0, 'SCF0315'),
('SCF0305', 'Cash Flows', 'TAC05 SoCF', 510, 'Financing activities', 'PDC dividend paid', 0, 'SCF0315'),
('SCF0310A', 'Cash Flows', 'TAC05 SoCF', 520, 'Financing activities', 'Discontinued operations', 0, 'SCF0315'),
('CFS0040', 'Cash Flows', 'TAC05 SoCF', 530, 'Financing activities', 'Charitable funds', 0, 'SCF0315'),
('SCF0310', 'Cash Flows', 'TAC05 SoCF', 540, 'Financing activities', 'Other financing cash flows', 0, 'SCF0315'),
('SCF0315', 'Cash Flows', 'TAC05 SoCF', 550, 'Financing activities', 'Net cash from financing activities', 1, 'SCF0320'),
('SCF0320', 'Cash Flows', 'TAC05 SoCF', 560, 'Movement in cash', 'Increase/(decrease) in cash', 1, 'SCF0355'),
('SCF0325A', 'Cash Flows', 'TAC05 SoCF', 570, 'Movement in cash', 'Cash at 1 April as reported', 0, 'SCF0325'),
('SCF0325B', 'Cash Flows', 'TAC05 SoCF', 580, 'Movement in cash', 'Prior period adjustments', 0, 'SCF0325'),
('SCF0325', 'Cash Flows', 'TAC05 SoCF', 590, 'Movement in cash', 'Cash at 1 April', 1, 'SCF0355'),
('SCF0345', 'Cash Flows', 'TAC05 SoCF', 600, 'Movement in cash', 'New foundation trusts', 0, 'SCF0355'),
('SCF0350', 'Cash Flows', 'TAC05 SoCF', 610, 'Movement in cash', 'Transfers between NHS bodies', 0, 'SCF0355'),
('SCF0115', 'Cash Flows', 'TAC05 SoCF', 620, 'Movement in cash', 'Foreign exchange', 0, 'SCF0355'),
('SCF0340', 'Cash Flows', 'TAC05 SoCF', 630, 'Movement in cash', 'Transferred to a foundation trust', 0, 'SCF0355'),
('SCF0355', 'Cash Flows', 'TAC05 SoCF', 640, 'Movement in cash', 'Cash at 31 March', 1, NULL);

-- Databases built before this file existed also need the index that v_financial_statements reads.
-- MySQL has no ADD INDEX IF NOT EXISTS, so check first and do nothing if it is there.
SET @add_index = IF(
    (SELECT COUNT(*) FROM information_schema.statistics
     WHERE table_schema = 'nhs_silver' AND table_name = 'fct_tac' AND index_name = 'idx_fct_statement') = 0,
    'ALTER TABLE nhs_silver.fct_tac ADD INDEX idx_fct_statement (sub_code, financial_year, org_code, main_code, total_000s)',
    'DO 0');
PREPARE add_index FROM @add_index;
EXECUTE add_index;
DEALLOCATE PREPARE add_index;
