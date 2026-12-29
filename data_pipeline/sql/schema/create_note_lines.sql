-- =============================================================================
-- create_note_lines.sql
-- The layout of the notes that explain income, costs, staff, finance costs and impairments.
--
-- It does for the notes what create_statement_lines.sql does for the four main
-- statements: the TAC files hold a code and an amount, and this table adds the
-- order, the heading and the total each line feeds.
--
--   note         the note the line belongs to. Always filter on one note.
--   main_code    the column of the form to read. Staff lines repeat the same people
--                under permanent and other, and impairments repeat as gross and
--                reversed, so only the total or net column is used.
--   section      a heading chosen to make the note readable. The NHS England form
--                prints operating expenditure as one long list with no headings.
--   is_total     1 when the line is a total. Never add a total to its lines.
--   rolls_up_to  the total this line feeds. Used to re-add every total as a check.
--   sign         -1 when the form shows a deduction as a positive number.
--   unit         £000, or WTE for staff numbers.
--
-- Safe to re-run: the table is rebuilt and holds no financial data.
-- Used by nhs_gold.v_notes_to_the_accounts.
-- =============================================================================

DROP TABLE IF EXISTS nhs_silver.dim_note_line;
CREATE TABLE nhs_silver.dim_note_line (
    sub_code        VARCHAR(20)  COLLATE utf8mb4_unicode_ci NOT NULL,
    note            VARCHAR(40)  COLLATE utf8mb4_unicode_ci NOT NULL,
    worksheet_name  VARCHAR(50)  COLLATE utf8mb4_unicode_ci NOT NULL,
    main_code       VARCHAR(20)  COLLATE utf8mb4_unicode_ci NOT NULL,
    line_no         SMALLINT     NOT NULL,
    section         VARCHAR(40)  COLLATE utf8mb4_unicode_ci NOT NULL,
    line_name       VARCHAR(100) COLLATE utf8mb4_unicode_ci NOT NULL,
    is_total        TINYINT(1)   NOT NULL,
    rolls_up_to     VARCHAR(20)  COLLATE utf8mb4_unicode_ci NULL,
    sign            TINYINT      NOT NULL,
    unit            VARCHAR(10)  COLLATE utf8mb4_unicode_ci NOT NULL,
    PRIMARY KEY (sub_code),
    UNIQUE KEY uq_note_line (note, line_no),
    CONSTRAINT fk_note_line_subcode FOREIGN KEY (sub_code) REFERENCES nhs_silver.dim_subcode (sub_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Patient Income by Service
INSERT INTO nhs_silver.dim_note_line
    (sub_code, note, worksheet_name, main_code, line_no, section, line_name, is_total, rolls_up_to, sign, unit)
VALUES
('INC0198', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 10, 'Acute services', 'Main contract: fixed part', 0, 'INC0350', 1, '£000'),
('INC0197', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 20, 'Acute services', 'Main contract: variable part', 0, 'INC0350', 1, '£000'),
('INC0200', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 30, 'Acute services', 'High cost drugs', 0, 'INC0350', 1, '£000'),
('INC0210', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 40, 'Acute services', 'Other acute income', 0, 'INC0350', 1, '£000'),
('INC0231', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 50, 'Mental health services', 'Main contract', 0, 'INC0350', 1, '£000'),
('INC0235', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 60, 'Mental health services', 'Mental health collaborative: services delivered', 0, 'INC0350', 1, '£000'),
('INC0236', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 70, 'Mental health services', 'Mental health collaborative: income to commission others', 0, 'INC0350', 1, '£000'),
('INC0240', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 80, 'Mental health services', 'Clinical partnerships', 0, 'INC0350', 1, '£000'),
('INC0250', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 90, 'Mental health services', 'Secondary commissioning', 0, 'INC0350', 1, '£000'),
('INC0260', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 100, 'Mental health services', 'Other mental health income', 0, 'INC0350', 1, '£000'),
('INC0270', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 110, 'Ambulance services', 'Accident and emergency', 0, 'INC0350', 1, '£000'),
('INC0280', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 120, 'Ambulance services', 'Patient transport', 0, 'INC0350', 1, '£000'),
('INC0290', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 130, 'Ambulance services', 'Other ambulance income', 0, 'INC0350', 1, '£000'),
('INC0302', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 140, 'Community services', 'Main contract', 0, 'INC0350', 1, '£000'),
('INC0310', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 150, 'Community services', 'Local authorities and other payers', 0, 'INC0350', 1, '£000'),
('INC0330', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 160, 'All services', 'Private patients', 0, 'INC0350', 1, '£000'),
('INC0331', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 170, 'All services', 'Elective recovery fund', 0, 'INC0350', 1, '£000'),
('INC0332', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 180, 'All services', 'Pay award: central funding', 0, 'INC0350', 1, '£000'),
('INC0333', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 190, 'All services', 'Pension contributions paid by NHS England', 0, 'INC0350', 1, '£000'),
('INC0340', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 200, 'All services', 'Other clinical income', 0, 'INC0350', 1, '£000'),
('INC0350', 'Patient Income by Service', 'TAC06 Op Inc 1', 'A06CY01', 210, 'Total', 'Total income from patient care', 1, NULL, 1, '£000');

-- Patient Income by Payer
INSERT INTO nhs_silver.dim_note_line
    (sub_code, note, worksheet_name, main_code, line_no, section, line_name, is_total, rolls_up_to, sign, unit)
VALUES
('INC1115', 'Patient Income by Payer', 'TAC06 Op Inc 1', 'A06CY01', 10, 'NHS commissioners', 'Integrated care boards', 0, 'INC1220', 1, '£000'),
('INC1110', 'Patient Income by Payer', 'TAC06 Op Inc 1', 'A06CY01', 20, 'NHS commissioners', 'Clinical commissioning groups (to June 2022)', 0, 'INC1220', 1, '£000'),
('INC1100', 'Patient Income by Payer', 'TAC06 Op Inc 1', 'A06CY01', 30, 'NHS commissioners', 'NHS England', 0, 'INC1220', 1, '£000'),
('INC1140', 'Patient Income by Payer', 'TAC06 Op Inc 1', 'A06CY01', 40, 'Other public bodies', 'Local authorities', 0, 'INC1220', 1, '£000'),
('INC1120', 'Patient Income by Payer', 'TAC06 Op Inc 1', 'A06CY01', 50, 'Other public bodies', 'NHS foundation trusts', 0, 'INC1220', 1, '£000'),
('INC1130', 'Patient Income by Payer', 'TAC06 Op Inc 1', 'A06CY01', 60, 'Other public bodies', 'NHS trusts', 0, 'INC1220', 1, '£000'),
('INC1160', 'Patient Income by Payer', 'TAC06 Op Inc 1', 'A06CY01', 70, 'Other public bodies', 'Other NHS bodies', 0, 'INC1220', 1, '£000'),
('INC1150', 'Patient Income by Payer', 'TAC06 Op Inc 1', 'A06CY01', 80, 'Other public bodies', 'Department of Health and Social Care', 0, 'INC1220', 1, '£000'),
('INC1170', 'Patient Income by Payer', 'TAC06 Op Inc 1', 'A06CY01', 90, 'Outside the public sector', 'Private patients', 0, 'INC1220', 1, '£000'),
('INC1180', 'Patient Income by Payer', 'TAC06 Op Inc 1', 'A06CY01', 100, 'Outside the public sector', 'Overseas patients charged directly', 0, 'INC1220', 1, '£000'),
('INC1190', 'Patient Income by Payer', 'TAC06 Op Inc 1', 'A06CY01', 110, 'Outside the public sector', 'Injury cost recovery scheme', 0, 'INC1220', 1, '£000'),
('INC1200', 'Patient Income by Payer', 'TAC06 Op Inc 1', 'A06CY01', 120, 'Outside the public sector', 'Other payers outside the NHS', 0, 'INC1220', 1, '£000'),
('INC1220', 'Patient Income by Payer', 'TAC06 Op Inc 1', 'A06CY01', 130, 'Total', 'Total income from patient care', 1, NULL, 1, '£000');

-- Other Operating Income
INSERT INTO nhs_silver.dim_note_line
    (sub_code, note, worksheet_name, main_code, line_no, section, line_name, is_total, rolls_up_to, sign, unit)
VALUES
('INC1240A', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 10, 'Education and research', 'Education and training', 0, 'INC1360', 1, '£000'),
('INC1240B', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 20, 'Education and research', 'Education: apprenticeship fund (notional)', 0, 'INC1360', 1, '£000'),
('INC1230A', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 30, 'Education and research', 'Research and development: contracts', 0, 'INC1360', 1, '£000'),
('INC1230B', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 40, 'Education and research', 'Research and development: other', 0, 'INC1360', 1, '£000'),
('INC1280A', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 50, 'Services to other bodies', 'Non-patient care services', 0, 'INC1360', 1, '£000'),
('INC1320', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 60, 'Services to other bodies', 'Staff costs recharged to others', 0, 'INC1360', 1, '£000'),
('INC1260A', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 70, 'Donations and grants', 'Cash for assets: NHS charities', 0, 'INC1360', 1, '£000'),
('INC1260B', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 80, 'Donations and grants', 'Cash for assets: other donors', 0, 'INC1360', 1, '£000'),
('INC1260C', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 90, 'Donations and grants', 'Cash for assets: grants', 0, 'INC1360', 1, '£000'),
('INC1250A', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 100, 'Donations and grants', 'Donated assets: NHS charities', 0, 'INC1360', 1, '£000'),
('INC1250B', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 110, 'Donations and grants', 'Donated assets: other donors', 0, 'INC1360', 1, '£000'),
('INC1250C', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 120, 'Donations and grants', 'Peppercorn leases recognised', 0, 'INC1360', 1, '£000'),
('INC1255A', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 130, 'Donations and grants', 'COVID equipment: Department of Health', 0, 'INC1360', 1, '£000'),
('INC1255B', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 140, 'Donations and grants', 'COVID equipment: NHS England', 0, 'INC1360', 1, '£000'),
('INC1270A', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 150, 'Donations and grants', 'Towards running costs: NHS charities', 0, 'INC1360', 1, '£000'),
('INC1270B', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 160, 'Donations and grants', 'Towards running costs: other donors', 0, 'INC1360', 1, '£000'),
('INC1274A', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 170, 'Donations and grants', 'COVID items for others: Department of Health', 0, 'INC1360', 1, '£000'),
('INC1274B', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 180, 'Donations and grants', 'COVID items for others: NHS England', 0, 'INC1360', 1, '£000'),
('INC1275', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 190, 'Donations and grants', 'COVID consumables donated', 0, 'INC1360', 1, '£000'),
('INC1340', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 200, 'Rent and leases', 'Operating lease rent (2021/22 only)', 0, 'INC1360', 1, '£000'),
('INC1340A', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 210, 'Rent and leases', 'Operating leases: minimum receipts', 0, 'INC1360', 1, '£000'),
('INC1340B', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 220, 'Rent and leases', 'Operating leases: variable receipts', 0, 'INC1360', 1, '£000'),
('INC1330A', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 230, 'Rent and leases', 'Finance leases: variable receipts', 0, 'INC1360', 1, '£000'),
('INC1330B', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 240, 'Rent and leases', 'Finance leases: other income', 0, 'INC1360', 1, '£000'),
('INC1310A', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 250, 'Other income', 'COVID reimbursement and top up funding', 0, 'INC1360', 1, '£000'),
('INC1300', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 260, 'Other income', 'Support for mergers', 0, 'INC1360', 1, '£000'),
('INC1345', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 270, 'Other income', 'Insurance contracts', 0, 'INC1360', 1, '£000'),
('INC1346', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 280, 'Other income', 'Reinsurance contracts', 0, 'INC1360', 1, '£000'),
('INC1355A', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 290, 'Other income', 'Private finance deferred income released', 0, 'INC1360', 1, '£000'),
('INC1350', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 300, 'Other income', 'Other income from contracts', 0, 'INC1360', 1, '£000'),
('INC1355', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 310, 'Other income', 'Other income under other standards', 0, 'INC1360', 1, '£000'),
('OPO0010', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 320, 'Other income', 'Charitable funds', 0, 'INC1360', 1, '£000'),
('INC1360', 'Other Operating Income', 'TAC07 Op Inc 2', 'A07CY01', 330, 'Total', 'Total other operating income', 1, NULL, 1, '£000');

-- Operating Expenditure
INSERT INTO nhs_silver.dim_note_line
    (sub_code, note, worksheet_name, main_code, line_no, section, line_name, is_total, rolls_up_to, sign, unit)
VALUES
('EXP0130', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 10, 'Staff', 'Staff and executive directors', 0, 'EXP0390', 1, '£000'),
('EXP0300', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 20, 'Staff', 'Research and development staff', 0, 'EXP0390', 1, '£000'),
('EXP0320', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 30, 'Staff', 'Education and training staff', 0, 'EXP0390', 1, '£000'),
('EXP0350', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 40, 'Staff', 'Redundancy: staff', 0, 'EXP0390', 1, '£000'),
('EXP0380D', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 50, 'Staff', 'Internal audit staff', 0, 'EXP0390', 1, '£000'),
('EXP0380H', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 60, 'Staff', 'Early retirements: staff', 0, 'EXP0390', 1, '£000'),
('EXP0380L', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 70, 'Staff', 'Losses and special payments: staff', 0, 'EXP0390', 1, '£000'),
('EXP0170', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 80, 'Drugs and supplies', 'Drugs', 0, 'EXP0390', 1, '£000'),
('EXP0150', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 90, 'Drugs and supplies', 'Clinical supplies', 0, 'EXP0390', 1, '£000'),
('EXP0155', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 100, 'Drugs and supplies', 'Clinical supplies: donated COVID items used', 0, 'EXP0390', 1, '£000'),
('EXP0160', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 110, 'Drugs and supplies', 'General supplies', 0, 'EXP0390', 1, '£000'),
('EXP0165A', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 120, 'Drugs and supplies', 'General supplies: COVID equipment, Department of Health', 0, 'EXP0390', 1, '£000'),
('EXP0165B', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 130, 'Drugs and supplies', 'General supplies: COVID equipment, NHS England', 0, 'EXP0390', 1, '£000'),
('EXP0100', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 140, 'Care bought from others', 'From NHS bodies', 0, 'EXP0390', 1, '£000'),
('EXP0110', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 150, 'Care bought from others', 'From outside the NHS', 0, 'EXP0390', 1, '£000'),
('EXP0102', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 160, 'Care bought from others', 'Mental health collaborative: from NHS bodies', 0, 'EXP0390', 1, '£000'),
('EXP0112', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 170, 'Care bought from others', 'Mental health collaborative: from outside the NHS', 0, 'EXP0390', 1, '£000'),
('EXP0120', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 180, 'Care bought from others', 'Social care', 0, 'EXP0390', 1, '£000'),
('EXP0220', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 190, 'Buildings', 'Premises', 0, 'EXP0390', 1, '£000'),
('EXP0210', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 200, 'Buildings', 'Business rates', 0, 'EXP0390', 1, '£000'),
('EXP0370', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 210, 'Buildings', 'Private finance schemes: service charges', 0, 'EXP0390', 1, '£000'),
('EXP0375', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 220, 'Buildings', 'Private finance schemes off the balance sheet', 0, 'EXP0390', 1, '£000'),
('EXP0340', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 230, 'Buildings', 'Operating leases (2021/22 only)', 0, 'EXP0390', 1, '£000'),
('EXP0340A', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 240, 'Buildings', 'Leases: short term', 0, 'EXP0390', 1, '£000'),
('EXP0340B', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 250, 'Buildings', 'Leases: low value', 0, 'EXP0390', 1, '£000'),
('EXP0340C', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 260, 'Buildings', 'Leases: variable payments', 0, 'EXP0390', 1, '£000'),
('EXP0340D', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 270, 'Buildings', 'Leases: irrecoverable VAT', 0, 'EXP0390', 1, '£000'),
('EXP0240', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 280, 'Depreciation and impairments', 'Depreciation', 0, 'EXP0390', 1, '£000'),
('EXP0250', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 290, 'Depreciation and impairments', 'Amortisation', 0, 'EXP0390', 1, '£000'),
('EXP0260', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 300, 'Depreciation and impairments', 'Impairments, net of reversals', 0, 'EXP0390', 1, '£000'),
('EXP0290A', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 310, 'Clinical negligence', 'Premium paid to NHS Resolution', 0, 'EXP0390', 1, '£000'),
('EXP0290B', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 320, 'Clinical negligence', 'Excesses and other insurers', 0, 'EXP0390', 1, '£000'),
('EXP0200', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 330, 'Other running costs', 'Establishment', 0, 'EXP0390', 1, '£000'),
('EXP0230A', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 340, 'Other running costs', 'Business travel', 0, 'EXP0390', 1, '£000'),
('EXP0230B', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 350, 'Other running costs', 'Other transport, including patients', 0, 'EXP0390', 1, '£000'),
('EXP0310', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 360, 'Other running costs', 'Research and development: other costs', 0, 'EXP0390', 1, '£000'),
('EXP0330A', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 370, 'Other running costs', 'Education and training: other costs', 0, 'EXP0390', 1, '£000'),
('EXP0330B', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 380, 'Other running costs', 'Education: apprenticeship fund (notional)', 0, 'EXP0390', 1, '£000'),
('EXP0190', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 390, 'Other running costs', 'Consultancy', 0, 'EXP0390', 1, '£000'),
('EXP0140', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 400, 'Other running costs', 'Non-executive directors', 0, 'EXP0390', 1, '£000'),
('EXP0280A', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 410, 'Other running costs', 'Statutory audit', 0, 'EXP0390', 1, '£000'),
('EXP0280B', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 420, 'Other running costs', 'Other work by the auditor', 0, 'EXP0390', 1, '£000'),
('EXP0380E', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 430, 'Other running costs', 'Internal audit: other costs', 0, 'EXP0390', 1, '£000'),
('EXP0380F', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 440, 'Other running costs', 'Legal fees', 0, 'EXP0390', 1, '£000'),
('EXP0380G', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 450, 'Other running costs', 'Insurance', 0, 'EXP0390', 1, '£000'),
('EXP0270A', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 460, 'Other running costs', 'Doubtful debts: contract receivables', 0, 'EXP0390', 1, '£000'),
('EXP0270B', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 470, 'Other running costs', 'Doubtful debts: other receivables', 0, 'EXP0390', 1, '£000'),
('EXP0270C', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 480, 'Other running costs', 'Doubtful debts: finance leases', 0, 'EXP0390', 1, '£000'),
('EXP0360', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 490, 'Other running costs', 'Redundancy: other costs', 0, 'EXP0390', 1, '£000'),
('EXP0379', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 500, 'Other running costs', 'COVID stock written down', 0, 'EXP0390', 1, '£000'),
('EXP0380A', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 510, 'Other running costs', 'Stock written down', 0, 'EXP0390', 1, '£000'),
('EXP0380B', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 520, 'Other running costs', 'Provisions made or released', 0, 'EXP0390', 1, '£000'),
('EXP0380C', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 530, 'Other running costs', 'Provisions: change in discount rate', 0, 'EXP0390', 1, '£000'),
('EXP0380I', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 540, 'Other running costs', 'Early retirements: other costs', 0, 'EXP0390', 1, '£000'),
('EXP0380J', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 550, 'Other running costs', 'Car parking and security', 0, 'EXP0390', 1, '£000'),
('EXP0380K', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 560, 'Other running costs', 'Hospitality', 0, 'EXP0390', 1, '£000'),
('EXP0380M', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 570, 'Other running costs', 'Losses and special payments: other', 0, 'EXP0390', 1, '£000'),
('EXP0380N', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 580, 'Other running costs', 'Consortium arrangements', 0, 'EXP0390', 1, '£000'),
('EXP0380O', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 590, 'Other running costs', 'Other services, such as payroll', 0, 'EXP0390', 1, '£000'),
('EXP0345', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 600, 'Other running costs', 'Insurance contracts', 0, 'EXP0390', 1, '£000'),
('EXP0346', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 610, 'Other running costs', 'Reinsurance contracts', 0, 'EXP0390', 1, '£000'),
('OPX0010', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 620, 'Other running costs', 'Charitable funds: audit', 0, 'EXP0390', 1, '£000'),
('OPX0020', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 630, 'Other running costs', 'Charitable funds: other spending', 0, 'EXP0390', 1, '£000'),
('EXP0380Z', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 640, 'Other running costs', 'Other', 0, 'EXP0390', 1, '£000'),
('EXP0390', 'Operating Expenditure', 'TAC08 Op Exp', 'A08CY01', 650, 'Total', 'Total operating expenditure', 1, NULL, 1, '£000');

-- Staff Costs
INSERT INTO nhs_silver.dim_note_line
    (sub_code, note, worksheet_name, main_code, line_no, section, line_name, is_total, rolls_up_to, sign, unit)
VALUES
('STA0230', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 10, 'Gross staff costs', 'Salaries and wages', 0, 'STA0330', 1, '£000'),
('STA0240', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 20, 'Gross staff costs', 'Social security', 0, 'STA0330', 1, '£000'),
('STA0245', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 30, 'Gross staff costs', 'Apprenticeship levy', 0, 'STA0330', 1, '£000'),
('STA0250', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 40, 'Gross staff costs', 'Pension contributions paid by trusts', 0, 'STA0330', 1, '£000'),
('STA0250A', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 50, 'Gross staff costs', 'Pension contributions paid by NHS England', 0, 'STA0330', 1, '£000'),
('STA0260', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 60, 'Gross staff costs', 'Other pension costs', 0, 'STA0330', 1, '£000'),
('STA0270', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 70, 'Gross staff costs', 'Other post employment benefits', 0, 'STA0330', 1, '£000'),
('STA0280', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 80, 'Gross staff costs', 'Other employment benefits', 0, 'STA0330', 1, '£000'),
('STA0290', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 90, 'Gross staff costs', 'Termination benefits', 0, 'STA0330', 1, '£000'),
('STA0300', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 100, 'Gross staff costs', 'External bank staff', 0, 'STA0330', 1, '£000'),
('STA0310', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 110, 'Gross staff costs', 'Agency and contract staff', 0, 'STA0330', 1, '£000'),
('STA0320', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 120, 'Gross staff costs', 'Charitable funds staff', 0, 'STA0330', 1, '£000'),
('STA0330', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 130, 'Gross staff costs', 'Gross staff costs', 1, 'STA0360', 1, '£000'),
('STA0340', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 140, 'From gross cost to pay bill', 'Recovered from NHS and health bodies', 0, 'STA0360', 1, '£000'),
('STA0350', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 150, 'From gross cost to pay bill', 'Recovered from other bodies', 0, 'STA0360', 1, '£000'),
('STA0360', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 160, 'From gross cost to pay bill', 'Total staff costs', 1, 'STA0366', 1, '£000'),
('STA0365', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 170, 'From gross cost to pay bill', 'Less: costs added to the value of assets', 0, 'STA0366', -1, '£000'),
('STA0366', 'Staff Costs', 'TAC09 Staff', 'A09CY01', 180, 'From gross cost to pay bill', 'Pay bill charged to the year', 1, NULL, 1, '£000');

-- Staff Numbers
INSERT INTO nhs_silver.dim_note_line
    (sub_code, note, worksheet_name, main_code, line_no, section, line_name, is_total, rolls_up_to, sign, unit)
VALUES
('STA0410', 'Staff Numbers', 'TAC09 Staff', 'A09CY01', 10, 'Clinical staff', 'Nurses, midwives and health visitors', 0, 'STA0490', 1, 'WTE'),
('STA0370', 'Staff Numbers', 'TAC09 Staff', 'A09CY01', 20, 'Clinical staff', 'Doctors and dentists', 0, 'STA0490', 1, 'WTE'),
('STA0430', 'Staff Numbers', 'TAC09 Staff', 'A09CY01', 30, 'Clinical staff', 'Scientific, therapeutic and technical staff', 0, 'STA0490', 1, 'WTE'),
('STA0440', 'Staff Numbers', 'TAC09 Staff', 'A09CY01', 40, 'Clinical staff', 'Healthcare scientists', 0, 'STA0490', 1, 'WTE'),
('STA0380', 'Staff Numbers', 'TAC09 Staff', 'A09CY01', 50, 'Clinical staff', 'Ambulance staff', 0, 'STA0490', 1, 'WTE'),
('STA0450', 'Staff Numbers', 'TAC09 Staff', 'A09CY01', 60, 'Clinical staff', 'Social care staff', 0, 'STA0490', 1, 'WTE'),
('STA0420', 'Staff Numbers', 'TAC09 Staff', 'A09CY01', 70, 'Clinical staff', 'Nursing and midwifery learners', 0, 'STA0490', 1, 'WTE'),
('STA0400', 'Staff Numbers', 'TAC09 Staff', 'A09CY01', 80, 'Support staff', 'Healthcare assistants and other support staff', 0, 'STA0490', 1, 'WTE'),
('STA0390', 'Staff Numbers', 'TAC09 Staff', 'A09CY01', 90, 'Support staff', 'Administration and estates', 0, 'STA0490', 1, 'WTE'),
('STA0480', 'Staff Numbers', 'TAC09 Staff', 'A09CY01', 100, 'Support staff', 'Other staff', 0, 'STA0490', 1, 'WTE'),
('STA0490', 'Staff Numbers', 'TAC09 Staff', 'A09CY01', 110, 'Total', 'Total whole-time equivalent staff', 1, NULL, 1, 'WTE');

-- Finance Income
INSERT INTO nhs_silver.dim_note_line
    (sub_code, note, worksheet_name, main_code, line_no, section, line_name, is_total, rolls_up_to, sign, unit)
VALUES
('FIN0010', 'Finance Income', 'TAC11 Finance & other', 'A11CY01', 10, 'Finance income', 'Interest on bank accounts', 0, 'FIN0070', 1, '£000'),
('FIN0030', 'Finance Income', 'TAC11 Finance & other', 'A11CY01', 20, 'Finance income', 'Interest on finance leases', 0, 'FIN0070', 1, '£000'),
('FIN0040', 'Finance Income', 'TAC11 Finance & other', 'A11CY01', 30, 'Finance income', 'Interest on other investments', 0, 'FIN0070', 1, '£000'),
('FIN0050', 'Finance Income', 'TAC11 Finance & other', 'A11CY01', 40, 'Finance income', 'Charitable funds investment income', 0, 'FIN0070', 1, '£000'),
('FIN0060', 'Finance Income', 'TAC11 Finance & other', 'A11CY01', 50, 'Finance income', 'Other finance income', 0, 'FIN0070', 1, '£000'),
('FIN0070', 'Finance Income', 'TAC11 Finance & other', 'A11CY01', 60, 'Total', 'Total finance income', 1, NULL, 1, '£000');

-- Finance Costs
INSERT INTO nhs_silver.dim_note_line
    (sub_code, note, worksheet_name, main_code, line_no, section, line_name, is_total, rolls_up_to, sign, unit)
VALUES
('SCI1280', 'Finance Costs', 'TAC11 Finance & other', 'A11CY01', 10, 'Private finance schemes', 'Interest on private finance schemes', 0, 'SCI1340', 1, '£000'),
('SCI1300', 'Finance Costs', 'TAC11 Finance & other', 'A11CY01', 20, 'Private finance schemes', 'Interest: separate line up to 2022/23', 0, 'SCI1340', 1, '£000'),
('SCI1290', 'Finance Costs', 'TAC11 Finance & other', 'A11CY01', 30, 'Private finance schemes', 'Contingent rent', 0, 'SCI1340', 1, '£000'),
('SCI1310', 'Finance Costs', 'TAC11 Finance & other', 'A11CY01', 40, 'Private finance schemes', 'Contingent rent: separate line up to 2022/23', 0, 'SCI1340', 1, '£000'),
('SCI1295', 'Finance Costs', 'TAC11 Finance & other', 'A11CY01', 50, 'Private finance schemes', 'Debt increased by inflation', 0, 'SCI1340', 1, '£000'),
('SCI1260', 'Finance Costs', 'TAC11 Finance & other', 'A11CY01', 60, 'Loans and leases', 'Interest on leases', 0, 'SCI1340', 1, '£000'),
('SCI1210', 'Finance Costs', 'TAC11 Finance & other', 'A11CY01', 70, 'Loans and leases', 'Interest on government capital loans', 0, 'SCI1340', 1, '£000'),
('SCI1220', 'Finance Costs', 'TAC11 Finance & other', 'A11CY01', 80, 'Loans and leases', 'Interest on government revenue loans', 0, 'SCI1340', 1, '£000'),
('SCI1240', 'Finance Costs', 'TAC11 Finance & other', 'A11CY01', 90, 'Loans and leases', 'Interest on other loans', 0, 'SCI1340', 1, '£000'),
('SCI1250', 'Finance Costs', 'TAC11 Finance & other', 'A11CY01', 100, 'Loans and leases', 'Interest on bank overdrafts', 0, 'SCI1340', 1, '£000'),
('SCI1270', 'Finance Costs', 'TAC11 Finance & other', 'A11CY01', 110, 'Other finance costs', 'Interest on late payment of suppliers', 0, 'SCI1340', 1, '£000'),
('SCI1320', 'Finance Costs', 'TAC11 Finance & other', 'A11CY01', 120, 'Other finance costs', 'Provisions: unwinding of discount', 0, 'SCI1340', 1, '£000'),
('SCI1325', 'Finance Costs', 'TAC11 Finance & other', 'A11CY01', 130, 'Other finance costs', 'Insurance contracts', 0, 'SCI1340', 1, '£000'),
('SCI1326', 'Finance Costs', 'TAC11 Finance & other', 'A11CY01', 140, 'Other finance costs', 'Reinsurance contracts', 0, 'SCI1340', 1, '£000'),
('SCI1330', 'Finance Costs', 'TAC11 Finance & other', 'A11CY01', 150, 'Other finance costs', 'Other finance costs', 0, 'SCI1340', 1, '£000'),
('SCI1340', 'Finance Costs', 'TAC11 Finance & other', 'A11CY01', 160, 'Total', 'Total finance costs', 1, NULL, 1, '£000');

-- Other Gains and Losses
INSERT INTO nhs_silver.dim_note_line
    (sub_code, note, worksheet_name, main_code, line_no, section, line_name, is_total, rolls_up_to, sign, unit)
VALUES
('SCI1100', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 10, 'Gains on disposal', 'Property and equipment (2021/22 only)', 0, 'SCI1200', 1, '£000'),
('SCI1100A', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 20, 'Gains on disposal', 'Property and equipment: sale', 0, 'SCI1200', 1, '£000'),
('SCI1100B', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 30, 'Gains on disposal', 'Property and equipment: leased out', 0, 'SCI1200', 1, '£000'),
('SCI1110', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 40, 'Gains on disposal', 'Intangible assets', 0, 'SCI1200', 1, '£000'),
('SCI1115A', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 50, 'Gains on disposal', 'Leased assets: sublet', 0, 'SCI1200', 1, '£000'),
('SCI1115B', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 60, 'Gains on disposal', 'Leased assets: lease ended', 0, 'SCI1200', 1, '£000'),
('SCI1120', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 70, 'Gains on disposal', 'Investment property', 0, 'SCI1200', 1, '£000'),
('SCI1130A', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 80, 'Gains on disposal', 'Financial assets at amortised cost', 0, 'SCI1200', 1, '£000'),
('SCI1130B', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 90, 'Gains on disposal', 'Other investments', 0, 'SCI1200', 1, '£000'),
('SCI1140', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 100, 'Gains on disposal', 'Assets held for sale', 0, 'SCI1200', 1, '£000'),
('SCI1150', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 110, 'Losses on disposal', 'Property and equipment (2021/22 only)', 0, 'SCI1200', 1, '£000'),
('SCI1150A', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 120, 'Losses on disposal', 'Donated COVID assets returned and grants in kind', 0, 'SCI1200', 1, '£000'),
('SCI1150B', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 130, 'Losses on disposal', 'Property and equipment: sale or scrapping', 0, 'SCI1200', 1, '£000'),
('SCI1150C', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 140, 'Losses on disposal', 'Property and equipment: leased out', 0, 'SCI1200', 1, '£000'),
('SCI1160', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 150, 'Losses on disposal', 'Intangible assets', 0, 'SCI1200', 1, '£000'),
('SCI1165A', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 160, 'Losses on disposal', 'Leased assets: sublet', 0, 'SCI1200', 1, '£000'),
('SCI1165B', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 170, 'Losses on disposal', 'Leased assets: lease ended', 0, 'SCI1200', 1, '£000'),
('SCI1170', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 180, 'Losses on disposal', 'Investment property', 0, 'SCI1200', 1, '£000'),
('SCI1180A', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 190, 'Losses on disposal', 'Financial assets at amortised cost', 0, 'SCI1200', 1, '£000'),
('SCI1180B', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 200, 'Losses on disposal', 'Other investments', 0, 'SCI1200', 1, '£000'),
('SCI1190', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 210, 'Losses on disposal', 'Assets held for sale', 0, 'SCI1200', 1, '£000'),
('SCI1191', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 220, 'Losses on disposal', 'Peppercorn leased assets', 0, 'SCI1200', 1, '£000'),
('FIN0110', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 230, 'Losses on disposal', 'Charitable funds assets, net', 0, 'SCI1200', 1, '£000'),
('SCI1200', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 240, 'Total', 'Net gain or loss on disposal', 1, 'SCI1205', 1, '£000'),
('SCI0220A', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 250, 'Changes in value', 'Investment property', 0, 'SCI1205', 1, '£000'),
('SCI0220B', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 260, 'Changes in value', 'Financial assets', 0, 'SCI1205', 1, '£000'),
('SCI0220C', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 270, 'Changes in value', 'Financial liabilities', 0, 'SCI1205', 1, '£000'),
('SCI0220D', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 280, 'Changes in value', 'Financial assets: recycled on disposal', 0, 'SCI1205', 1, '£000'),
('FIN0120', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 290, 'Changes in value', 'Charitable funds investments', 0, 'SCI1205', 1, '£000'),
('FIN0130', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 300, 'Changes in value', 'Charitable funds: recycled on disposal', 0, 'SCI1205', 1, '£000'),
('FIN0133', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 310, 'Changes in value', 'Finance leases receivable: remeasured', 0, 'SCI1205', 1, '£000'),
('FIN0134', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 320, 'Changes in value', 'Finance leases receivable: ended', 0, 'SCI1205', 1, '£000'),
('FIN0135', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 330, 'Changes in value', 'Charitable fund no longer controlled', 0, 'SCI1205', 1, '£000'),
('FIN0136', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 340, 'Changes in value', 'Lease liabilities remeasured', 0, 'SCI1205', 1, '£000'),
('SCI1201', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 350, 'Changes in value', 'Foreign exchange', 0, 'SCI1205', 1, '£000'),
('SCI1203', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 360, 'Changes in value', 'Other gains and losses', 0, 'SCI1205', 1, '£000'),
('SCI1205', 'Other Gains and Losses', 'TAC11 Finance & other', 'A11CY01', 370, 'Total', 'Total other gains and losses', 1, NULL, 1, '£000');

-- Discontinued Operations
INSERT INTO nhs_silver.dim_note_line
    (sub_code, note, worksheet_name, main_code, line_no, section, line_name, is_total, rolls_up_to, sign, unit)
VALUES
('FIN0140', 'Discontinued Operations', 'TAC11 Finance & other', 'A11CY01', 10, 'Discontinued operations', 'Income', 0, 'FIN0190', 1, '£000'),
('FIN0150', 'Discontinued Operations', 'TAC11 Finance & other', 'A11CY01', 20, 'Discontinued operations', 'Operating expenses', 0, 'FIN0190', 1, '£000'),
('FIN0160', 'Discontinued Operations', 'TAC11 Finance & other', 'A11CY01', 30, 'Discontinued operations', 'Gain on disposal', 0, 'FIN0190', 1, '£000'),
('FIN0170', 'Discontinued Operations', 'TAC11 Finance & other', 'A11CY01', 40, 'Discontinued operations', 'Loss on disposal', 0, 'FIN0190', 1, '£000'),
('FIN0180', 'Discontinued Operations', 'TAC11 Finance & other', 'A11CY01', 50, 'Discontinued operations', 'Corporation tax', 0, 'FIN0190', 1, '£000'),
('FIN0190', 'Discontinued Operations', 'TAC11 Finance & other', 'A11CY01', 60, 'Total', 'Result of discontinued operations', 1, NULL, 1, '£000');

-- Impairments
INSERT INTO nhs_silver.dim_note_line
    (sub_code, note, worksheet_name, main_code, line_no, section, line_name, is_total, rolls_up_to, sign, unit)
VALUES
('IMP0040', 'Impairments', 'TAC12 Impairment', 'A12CY01', 10, 'Charged to the operating result', 'Changes in market price', 0, 'IMP0045', 1, '£000'),
('IMP0020', 'Impairments', 'TAC12 Impairment', 'A12CY01', 20, 'Charged to the operating result', 'Construction abandoned', 0, 'IMP0045', 1, '£000'),
('IMP0025', 'Impairments', 'TAC12 Impairment', 'A12CY01', 30, 'Charged to the operating result', 'Unforeseen obsolescence', 0, 'IMP0045', 1, '£000'),
('IMP0010', 'Impairments', 'TAC12 Impairment', 'A12CY01', 40, 'Charged to the operating result', 'Loss or damage', 0, 'IMP0045', 1, '£000'),
('IMP0015', 'Impairments', 'TAC12 Impairment', 'A12CY01', 50, 'Charged to the operating result', 'Built to a higher standard than needed', 0, 'IMP0045', 1, '£000'),
('IMP0030', 'Impairments', 'TAC12 Impairment', 'A12CY01', 60, 'Charged to the operating result', 'Catastrophe', 0, 'IMP0045', 1, '£000'),
('IMP0044', 'Impairments', 'TAC12 Impairment', 'A12CY01', 70, 'Charged to the operating result', 'Charitable funds assets', 0, 'IMP0045', 1, '£000'),
('IMP0035', 'Impairments', 'TAC12 Impairment', 'A12CY01', 80, 'Charged to the operating result', 'Other causes', 0, 'IMP0045', 1, '£000'),
('IMP0045', 'Impairments', 'TAC12 Impairment', 'A12CY01', 90, 'Charged to the operating result', 'Impairments charged to the operating result', 1, 'IMP0055', 1, '£000'),
('IMP0050', 'Impairments', 'TAC12 Impairment', 'A12CY01', 100, 'Charged to the revaluation reserve', 'Impairments set against earlier gains', 0, 'IMP0055', 1, '£000'),
('IMP0055', 'Impairments', 'TAC12 Impairment', 'A12CY01', 110, 'Total', 'Total impairments, net of reversals', 1, NULL, 1, '£000');
