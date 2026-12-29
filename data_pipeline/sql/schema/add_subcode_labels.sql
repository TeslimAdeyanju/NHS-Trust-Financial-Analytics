-- =============================================================================
-- Account code labels that complete dim_subcode
--
-- What it does: gives a name to every SubCode in the published TAC files that
-- the main schema script does not already label. A code with no label drops out
-- of any query that joins fct_tac to dim_subcode, so the lines listed no longer
-- add up to the reported total, like a ledger account missing from the chart
-- of accounts.
--
-- Source: NHS England's illustrative TAC forms for 2021/22 to 2025/26. Codes that
-- were later withdrawn, such as the old lease notes, take their wording
-- from the last form that used them.
--
-- How the flags are used:
--   is_subtotal = 0   a line that can be added up
--   is_subtotal = 1   a total, or a memorandum line that repeats money already
--                     counted elsewhere on the form. Leave it out of any sum.
--   analytics_category drives v_expenditure_breakdown (PAY and NON_PAY on TAC08).
--   unit = 'Mixed'    the code holds a number in one column and £000 in another;
--                     the MainCode says which.
--
-- Run by create_tables_mysql.sql on a new build. On a warehouse that is already
-- loaded, run it on its own. It drops nothing and is safe to run again:
--   mysql -u root -p < data_pipeline/sql/schema/add_subcode_labels.sql
-- =============================================================================

SET NAMES utf8mb4;
USE nhs_silver;

-- 1. Four worksheets that the loader creates with a placeholder title
INSERT INTO dim_worksheet (worksheet_name, schedule_title, category, sub_code_prefix) VALUES
    ('TAC00 - IFRS 16 Transition', 'Transition to IFRS 16 Leases on 1 April 2022',            'OTHER',         'TRA'),
    ('TAC10 Op leases',            'Operating Leases (IAS 17, 2021/22)',                      'OTHER',         'OPE'),
    ('TAC10X IAS 17 comparatives', 'Operating Leases (IAS 17), Comparatives in 2022/23',     'OTHER',         'OPE'),
    ('TAC23 Reval Res',            'Revaluation Reserve Movements (2021/22)',                 'EQUITY',        'RER')
AS new
ON DUPLICATE KEY UPDATE
    schedule_title  = new.schedule_title,
    category        = new.category,
    sub_code_prefix = new.sub_code_prefix;

-- 2. The labels, one block for each worksheet

-- TAC00 - IFRS 16 Transition
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('TRA0010', 'TAC00 - IFRS 16 Transition', 'Operating lease commitments under IAS 17 at 31 March 2022 (per audited TACs)', '+', '£000', 0, NULL),
    ('TRA0020', 'TAC00 - IFRS 16 Transition', 'Commitments acquired through absorption transfers on 1 April 2022', '+', '£000', 0, NULL),
    ('TRA0021', 'TAC00 - IFRS 16 Transition', 'Trust lease commitments to consolidated charity as at 31 March 2022 previously eliminated on consolidation', '+', '£000', 0, NULL),
    ('TRA0025', 'TAC00 - IFRS 16 Transition', 'Prior period adjustment made to disclosure in TAC10X (please allocate here by counterparty)', '+/-', '£000', 0, NULL),
    ('TRA0035', 'TAC00 - IFRS 16 Transition', 'Adjusted operating lease commitments under IAS17 at 31 March 2022', '+', '£000', 1, NULL),
    ('TRA0050', 'TAC00 - IFRS 16 Transition', 'IAS 17 operating lease commitment discounted at incremental borrowing rate', '+', '£000', 0, NULL),
    ('TRA0060', 'TAC00 - IFRS 16 Transition', 'Short-term leases (<= 12 months)', '-', '£000', 0, NULL),
    ('TRA0070', 'TAC00 - IFRS 16 Transition', 'Low value (underlying asset <£5k) leases', '-', '£000', 0, NULL),
    ('TRA0080', 'TAC00 - IFRS 16 Transition', 'Commitments for leases that had not commenced as at 31 March 2022', '-', '£000', 0, NULL),
    ('TRA0090', 'TAC00 - IFRS 16 Transition', 'Irrecoverable VAT previously included in IAS 17 commitment', '-', '£000', 0, NULL),
    ('TRA0091', 'TAC00 - IFRS 16 Transition', 'Services included in IAS 17 commitment not included in the IFRS 16 liability', '-', '£000', 0, NULL),
    ('TRA0092', 'TAC00 - IFRS 16 Transition', 'Commitments in respect of intangible operating leases out of scope for IFRS 16', '-', '£000', 0, NULL),
    ('TRA0100', 'TAC00 - IFRS 16 Transition', 'Differences in the assessment of the lease term', '+/-', '£000', 0, NULL),
    ('TRA0110', 'TAC00 - IFRS 16 Transition', 'Public sector leases without full documentation previously excluded from operating lease disclosure', '+', '£000', 0, NULL),
    ('TRA0120', 'TAC00 - IFRS 16 Transition', 'Variable lease payments based on an index or rate', '+', '£000', 0, NULL),
    ('TRA0125', 'TAC00 - IFRS 16 Transition', 'Rent increases/(decreases) reflected in the lease liability, not previously reflected in the IAS 17 commitment', '+/-', '£000', 0, NULL),
    ('TRA0130', 'TAC00 - IFRS 16 Transition', 'Amounts payable under residual value guarantees', '+', '£000', 0, NULL),
    ('TRA0140', 'TAC00 - IFRS 16 Transition', 'Termination penalties not previously included in commitment (where reasonably certain to be exercised)', '+', '£000', 0, NULL),
    ('TRA0150', 'TAC00 - IFRS 16 Transition', 'Correction of immaterial prior period error in IAS 17 disclosure', '+/-', '£000', 0, NULL),
    ('TRA0153', 'TAC00 - IFRS 16 Transition', 'Adjustments for contracts reassessed for being or containing a lease on transition to IFRS 16', '+/-', '£000', 0, NULL),
    ('TRA0155', 'TAC00 - IFRS 16 Transition', 'Immaterial differences arising from leases in consolidated subsidiaries with earlier adoption of IFRS 16', '+/-', '£000', 0, NULL),
    ('TRA0200', 'TAC00 - IFRS 16 Transition', 'Other adjustments', '+/-', '£000', 0, NULL),
    ('TRA0210', 'TAC00 - IFRS 16 Transition', 'Lease liability on 1 April 2022 for existing operating leases', '+/-', '£000', 1, NULL),
    ('TRA0220', 'TAC00 - IFRS 16 Transition', 'Finance lease liabilities under IAS 17 as at 31 March 2022', '+', '£000', 0, NULL),
    ('TRA0225', 'TAC00 - IFRS 16 Transition', 'Adjustments for finance lease liabilities incorrectly classified in TACs in 2021/22', '+/-', '£000', 0, NULL),
    ('TRA0230', 'TAC00 - IFRS 16 Transition', 'Total lease liabilities under IFRS 16 as at 1 April 2022', '+', '£000', 1, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC02 SoCI
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('SCI0180', 'TAC02 SoCI', 'Net finance costs', '+/-', '£000', 1, NULL),
    ('SCI0190A', 'TAC02 SoCI', 'Other gains/(losses)', '+/-', '£000', 0, NULL),
    ('SCI0200', 'TAC02 SoCI', 'Share of profit/(loss) of associates/ joint ventures', '+/-', '£000', 0, NULL),
    ('SCI0210', 'TAC02 SoCI', 'Gains/(losses) from transfers by absorption', '+/-', '£000', 0, NULL),
    ('SCI0230', 'TAC02 SoCI', 'Corporation tax expense', '-', '£000', 0, NULL),
    ('SCI0240A', 'TAC02 SoCI', 'Surplus/(deficit) from continuing operations', '+/-', '£000', 1, NULL),
    ('SCI0240B', 'TAC02 SoCI', 'Surplus/(deficit) from discontinued operations and the gain/(loss) on disposal of discontinued operations', '+/-', '£000', 0, NULL),
    ('SOC0100', 'TAC02 SoCI', 'Impairments', '-', '£000', 0, NULL),
    ('SOC0110', 'TAC02 SoCI', 'Revaluations', '+/-', '£000', 0, NULL),
    ('SOC0120', 'TAC02 SoCI', 'Share of comprehensive income from associates and joint ventures', '+/-', '£000', 0, NULL),
    ('SOC0125', 'TAC02 SoCI', 'Fair value gains/(losses) on equity instruments designated at FV through OCI', '+/-', '£000', 0, NULL),
    ('SOC0130', 'TAC02 SoCI', 'Other recognised gains and losses', '+/-', '£000', 0, NULL),
    ('SOC0140', 'TAC02 SoCI', 'Remeasurements of net defined benefit pension scheme liability / asset', '+/-', '£000', 0, NULL),
    ('SOC0145', 'TAC02 SoCI', 'Gain/(loss) on transfers by absorption (modified)', '+/-', '£000', 0, NULL),
    ('SOC0150', 'TAC02 SoCI', 'Other reserve movements', '+/-', '£000', 0, NULL),
    ('SOC0160', 'TAC02 SoCI', 'Fair value gains/(losses) on financial assets mandated at FV through OCI', '+/-', '£000', 0, NULL),
    ('SOC0170', 'TAC02 SoCI', 'Recycling gains/(losses) on disposal of financial assets mandated at FV through OCI', '+/-', '£000', 0, NULL),
    ('SOC0180', 'TAC02 SoCI', 'Foreign exchange gains/(losses) recognised directly in OCI', '+/-', '£000', 0, NULL),
    ('SOC0200', 'TAC02 SoCI', '(a) Surplus/ (deficit) for the period attributable to: (i) non-controlling interest, and', '+/-', '£000', 1, NULL),
    ('SOC0210', 'TAC02 SoCI', '(a) Surplus/ (deficit) for the period attributable to: (ii) owners of the parent', '+/-', '£000', 1, NULL),
    ('SOC0220', 'TAC02 SoCI', '(a) Surplus/ (deficit) for the period attributable to: TOTAL', '+/-', '£000', 1, NULL),
    ('SOC0230', 'TAC02 SoCI', '(b) total comprehensive income/ (expense) for the period attributable to: (i) non-controlling interest, and', '+/-', '£000', 1, NULL),
    ('SOC0240', 'TAC02 SoCI', '(b) total comprehensive income/ (expense) for the period attributable to: (ii) owners of the parent', '+/-', '£000', 1, NULL),
    ('SOC0250', 'TAC02 SoCI', '(b) total comprehensive income/ (expense) for the period attributable to: TOTAL', '+/-', '£000', 1, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC04 SOCIE
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('SCE0190', 'TAC04 SOCIE', 'Originating capital for trust established in year', '+', '£000', 0, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC06 Op Inc 1
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('INC0235', 'TAC06 Op Inc 1', 'Services delivered as part of a mental health collaborative', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC0236', 'TAC06 Op Inc 1', 'Income for commissioning services from other providers as a mental health collaborative lead provider', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC0240', 'TAC06 Op Inc 1', 'Clinical partnerships providing mandatory services (including S75 agreements)', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC0250', 'TAC06 Op Inc 1', 'Clinical income for the secondary commissioning of mandatory services', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC0260', 'TAC06 Op Inc 1', 'Other clinical income from mandatory services', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC0270', 'TAC06 Op Inc 1', 'A&E income', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC0280', 'TAC06 Op Inc 1', 'PTS income', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC0290', 'TAC06 Op Inc 1', 'Other income', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC0310', 'TAC06 Op Inc 1', 'Income from other sources (e.g. local authorities)', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC0331', 'TAC06 Op Inc 1', 'Elective recovery fund', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC0333', 'TAC06 Op Inc 1', 'Additional pension contribution central funding', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC1110', 'TAC06 Op Inc 1', 'Patient care income from Clinical Commissioning Groups (up to June 2022)', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC1120', 'TAC06 Op Inc 1', 'NHS foundation trusts', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC1130', 'TAC06 Op Inc 1', 'NHS trusts', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC1150', 'TAC06 Op Inc 1', 'Department of Health and Social Care', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC1160', 'TAC06 Op Inc 1', 'NHS other (including UKHSA & MHRA)', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC1180', 'TAC06 Op Inc 1', 'Non NHS: overseas patients (non-reciprocal, chargeable to patient)', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC1190', 'TAC06 Op Inc 1', 'Injury cost recovery scheme', '+', '£000', 0, 'PATIENT_INCOME'),
    ('INC1200', 'TAC06 Op Inc 1', 'Non NHS: other', '+', '£000', 0, 'PATIENT_INCOME'),
    ('OPP0001', 'TAC06 Op Inc 1', 'Total income from patient care: continuing operations', '+', '£000', 1, NULL),
    ('OPP0002', 'TAC06 Op Inc 1', 'Total income from patient care: discontinued operations', '+', '£000', 1, NULL),
    ('OPP0010', 'TAC06 Op Inc 1', 'Overseas visitors charged directly: income recognised this year', '+', '£000', 1, NULL),
    ('OPP0020', 'TAC06 Op Inc 1', 'Overseas visitors charged directly: cash received in the year', '+', '£000', 1, NULL),
    ('OPP0030', 'TAC06 Op Inc 1', 'Overseas visitors charged directly: added to the allowance for impairment', '+', '£000', 1, NULL),
    ('OPP0040', 'TAC06 Op Inc 1', 'Overseas visitors charged directly: written off in the year', '+', '£000', 1, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC07 Op Inc 2
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('INC1230B', 'TAC07 Op Inc 2', 'Research and development (non-IFRS 15 e.g. IAS 20)', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1240B', 'TAC07 Op Inc 2', 'Education and training - notional income from apprenticeship fund', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1250A', 'TAC07 Op Inc 2', 'Donations/grants of physical assets (non-cash) - received from NHS charities', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1250B', 'TAC07 Op Inc 2', 'Donations/grants of physical assets (non-cash) - received from other bodies (including independent charities)', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1250C', 'TAC07 Op Inc 2', 'Peppercorn leased assets recognised', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1255A', 'TAC07 Op Inc 2', 'Donated equipment from DHSC/UKHSA for COVID response (non-cash)', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1255B', 'TAC07 Op Inc 2', 'Donated equipment from NHSE for COVID response (non-cash)', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1260A', 'TAC07 Op Inc 2', 'Cash donations for the purchase of capital assets - received from NHS charities', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1260B', 'TAC07 Op Inc 2', 'Cash donations for the purchase of capital assets - received from other bodies (including independent charities)', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1260C', 'TAC07 Op Inc 2', 'Cash grants for the purchase of capital assets - received from other bodies', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1270A', 'TAC07 Op Inc 2', 'Charitable and other contributions to expenditure - received from NHS charities', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1270B', 'TAC07 Op Inc 2', 'Charitable and other contributions to expenditure - received from other bodies (including independent charities)', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1274A', 'TAC07 Op Inc 2', 'Contributions to expenditure - receipt of equipment donated from DHSC/UKHSA for COVID response below capitalisation threshold', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1274B', 'TAC07 Op Inc 2', 'Contributions to expenditure - receipt of equipment donated from NHSE for COVID response below capitalisation threshold', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1275', 'TAC07 Op Inc 2', 'Contributions to expenditure - consumables (inventory) donated from DHSC group bodies for COVID response', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1300', 'TAC07 Op Inc 2', 'Support from DHSC for mergers', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1310A', 'TAC07 Op Inc 2', 'Reimbursement and top up funding', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1320', 'TAC07 Op Inc 2', 'Income in respect of employee benefits accounted on a gross basis', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1330A', 'TAC07 Op Inc 2', 'Finance leases - variable lease receipts (previously contingent rent)', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1330B', 'TAC07 Op Inc 2', 'Finance leases - other income', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1340', 'TAC07 Op Inc 2', 'Rental revenue from operating leases', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1340A', 'TAC07 Op Inc 2', 'Operating leases - minimum lease receipts', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1340B', 'TAC07 Op Inc 2', 'Operating leases - variable lease receipts', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1345', 'TAC07 Op Inc 2', 'Insurance contracts (IFRS 17) - insurance revenue', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1346', 'TAC07 Op Inc 2', 'Reinsurance contracts (IFRS 17) - amounts recovered from reinsurer', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1350', 'TAC07 Op Inc 2', 'Other (recognised in accordance with IFRS 15)', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1355', 'TAC07 Op Inc 2', 'Other (recognised in accordance with standards other than IFRS 15)', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1355A', 'TAC07 Op Inc 2', 'Amortisation of PFI deferred income / credits', '+', '£000', 0, 'OTHER_INCOME'),
    ('INC1361', 'TAC07 Op Inc 2', 'Total other operating income: continuing operations', '+', '£000', 1, NULL),
    ('INC1362', 'TAC07 Op Inc 2', 'Total other operating income: discontinued operations', '+', '£000', 1, NULL),
    ('INC1364', 'TAC07 Op Inc 2', 'Total income from patient care activities (from TAC06)', '+', '£000', 1, NULL),
    ('OPO0010', 'TAC07 Op Inc 2', 'Charitable fund incoming resources', '+', '£000', 0, 'OTHER_INCOME'),
    ('OPO0110', 'TAC07 Op Inc 2', 'Fees and charges: income', '+', '£000', 1, NULL),
    ('OPO0120', 'TAC07 Op Inc 2', 'Fees and charges: full cost', '-', '£000', 1, NULL),
    ('OPO0130', 'TAC07 Op Inc 2', 'Fees and charges: surplus / (deficit)', '+/-', '£000', 1, NULL),
    ('OPO0300', 'TAC07 Op Inc 2', 'Minimum lease receipts', '+', '£000', 1, NULL),
    ('OPO0310', 'TAC07 Op Inc 2', 'Variable lease receipts', '+', '£000', 1, NULL),
    ('OPO0320', 'TAC07 Op Inc 2', 'Total in-year operating lease income', '+', '£000', 1, NULL),
    ('OPO0330', 'TAC07 Op Inc 2', 'Income generated from owned assets', '+', '£000', 1, NULL),
    ('OPO0340', 'TAC07 Op Inc 2', 'Income generated from subleased right of use assets', '+', '£000', 1, NULL),
    ('OPO0350', 'TAC07 Op Inc 2', 'Future minimum lease receipts due: Not later than one year', '+', '£000', 1, NULL),
    ('OPO0360', 'TAC07 Op Inc 2', 'Future minimum lease receipts due: Later than one year and not later than two years', '+', '£000', 1, NULL),
    ('OPO0370', 'TAC07 Op Inc 2', 'Future minimum lease receipts due: Later than two years and not later than three years', '+', '£000', 1, NULL),
    ('OPO0380', 'TAC07 Op Inc 2', 'Future minimum lease receipts due: Later than three years and not later than four years', '+', '£000', 1, NULL),
    ('OPO0390', 'TAC07 Op Inc 2', 'Future minimum lease receipts due: Later than four years and not later than five years', '+', '£000', 1, NULL),
    ('OPO0400', 'TAC07 Op Inc 2', 'Future minimum lease receipts due: Later than five years', '+', '£000', 1, NULL),
    ('OPO0410', 'TAC07 Op Inc 2', 'Future minimum lease receipts due: total', '+', '£000', 1, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC08 Op Exp
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('EXP0102', 'TAC08 Op Exp', 'Mental health collaboratives (lead provider) - purchase of healthcare from NHS bodies', '+', '£000', 0, 'NON_PAY'),
    ('EXP0112', 'TAC08 Op Exp', 'Mental health collaboratives (lead provider) - purchase of healthcare from non-NHS bodies', '+', '£000', 0, 'NON_PAY'),
    ('EXP0120', 'TAC08 Op Exp', 'Purchase of social care', '+', '£000', 0, 'NON_PAY'),
    ('EXP0155', 'TAC08 Op Exp', 'Supplies and services – clinical: utilisation of consumables donated from DHSC group bodies for COVID response', '+', '£000', 0, 'NON_PAY'),
    ('EXP0165A', 'TAC08 Op Exp', 'Supplies and services - general: notional cost of equipment donated from DHSC/UKHSA for COVID response below capitalisation threshold', '+', '£000', 0, 'NON_PAY'),
    ('EXP0165B', 'TAC08 Op Exp', 'Supplies and services - general: notional cost of equipment donated from NHSE for COVID response below capitalisation threshold', '+', '£000', 0, 'NON_PAY'),
    ('EXP0230A', 'TAC08 Op Exp', 'Transport (business travel only)', '+', '£000', 0, 'NON_PAY'),
    ('EXP0230B', 'TAC08 Op Exp', 'Transport - other (including patient travel)', '+', '£000', 0, 'NON_PAY'),
    ('EXP0270A', 'TAC08 Op Exp', 'Movement in credit loss allowance: contract receivables/assets', '+/-', '£000', 0, 'NON_PAY'),
    ('EXP0270B', 'TAC08 Op Exp', 'Movement in credit loss allowance: all other receivables & investments', '+/-', '£000', 0, 'NON_PAY'),
    ('EXP0270C', 'TAC08 Op Exp', 'Movement in credit loss allowance: finance lease receivables', '+/-', '£000', 0, 'NON_PAY'),
    ('EXP0280A', 'TAC08 Op Exp', 'Audit services - statutory audit', '+', '£000', 0, 'NON_PAY'),
    ('EXP0280B', 'TAC08 Op Exp', 'Other auditor remuneration (payable to external auditor only)', '+', '£000', 0, 'NON_PAY'),
    ('EXP0290B', 'TAC08 Op Exp', 'Clinical negligence - excesses payable and premiums due to alternative insurers', '+', '£000', 0, 'NON_PAY'),
    ('EXP0310', 'TAC08 Op Exp', 'Research and development - non-staff', '+', '£000', 0, 'NON_PAY'),
    ('EXP0330A', 'TAC08 Op Exp', 'Education and training - non-staff', '+', '£000', 0, 'NON_PAY'),
    ('EXP0330B', 'TAC08 Op Exp', 'Education and training - notional expenditure funded from apprenticeship fund', '+', '£000', 0, 'NON_PAY'),
    ('EXP0340', 'TAC08 Op Exp', 'Operating lease expenditure (net)', '+', '£000', 0, 'NON_PAY'),
    ('EXP0340A', 'TAC08 Op Exp', 'Lease expenditure - short term leases (<= 12 months)', '+', '£000', 0, 'NON_PAY'),
    ('EXP0340B', 'TAC08 Op Exp', 'Lease expenditure - low value assets (<£5k, excluding short term leases)', '+', '£000', 0, 'NON_PAY'),
    ('EXP0340C', 'TAC08 Op Exp', 'Lease expenditure - variable lease payments not included in the liability', '+', '£000', 0, 'NON_PAY'),
    ('EXP0340D', 'TAC08 Op Exp', 'Lease expenditure - irrecoverable VAT (map to premises costs in accounts)', '+', '£000', 0, 'NON_PAY'),
    ('EXP0345', 'TAC08 Op Exp', 'Insurance contracts (IFRS 17) - insurance expenses (excluding financing)', '+', '£000', 0, 'NON_PAY'),
    ('EXP0346', 'TAC08 Op Exp', 'Reinsurance contracts (IFRS 17) - allocation of reinsurance premiums paid', '+', '£000', 0, 'NON_PAY'),
    ('EXP0360', 'TAC08 Op Exp', 'Redundancy costs - non-staff', '+', '£000', 0, 'NON_PAY'),
    ('EXP0375', 'TAC08 Op Exp', 'Charges to operating expenditure for off-SoFP PFI / LIFT schemes', '+', '£000', 0, 'NON_PAY'),
    ('EXP0379', 'TAC08 Op Exp', 'Inventories written down (consumables donated from DHSC group bodies for COVID response)', '+', '£000', 0, 'NON_PAY'),
    ('EXP0380A', 'TAC08 Op Exp', 'Inventories written down (net including drugs)', '+', '£000', 0, 'NON_PAY'),
    ('EXP0380B', 'TAC08 Op Exp', 'Provisions arising / released in year', '+/-', '£000', 0, 'NON_PAY'),
    ('EXP0380C', 'TAC08 Op Exp', 'Change in provisions discount rate', '+/-', '£000', 0, 'NON_PAY'),
    ('EXP0380D', 'TAC08 Op Exp', 'Internal audit - staff costs', '+', '£000', 0, 'PAY'),
    ('EXP0380E', 'TAC08 Op Exp', 'Internal audit - non-staff', '+', '£000', 0, 'NON_PAY'),
    ('EXP0380F', 'TAC08 Op Exp', 'Legal fees', '+', '£000', 0, 'NON_PAY'),
    ('EXP0380G', 'TAC08 Op Exp', 'Insurance (premiums paid as a policy holder, excluding reinsurance)', '+', '£000', 0, 'NON_PAY'),
    ('EXP0380H', 'TAC08 Op Exp', 'Early retirements - staff costs', '+', '£000', 0, 'PAY'),
    ('EXP0380I', 'TAC08 Op Exp', 'Early retirements - non-staff', '+', '£000', 0, 'NON_PAY'),
    ('EXP0380J', 'TAC08 Op Exp', 'Car parking and security', '+', '£000', 0, 'NON_PAY'),
    ('EXP0380K', 'TAC08 Op Exp', 'Hospitality', '+', '£000', 0, 'NON_PAY'),
    ('EXP0380L', 'TAC08 Op Exp', 'Other losses and special payments - staff costs', '+', '£000', 0, 'PAY'),
    ('EXP0380M', 'TAC08 Op Exp', 'Other losses and special payments - non-staff', '+', '£000', 0, 'NON_PAY'),
    ('EXP0380N', 'TAC08 Op Exp', 'Grossing up consortium arrangements', '+', '£000', 0, 'NON_PAY'),
    ('EXP0380O', 'TAC08 Op Exp', 'Other services (e.g. external payroll)', '+', '£000', 0, 'NON_PAY'),
    ('EXP0380Z', 'TAC08 Op Exp', 'Other', '+', '£000', 0, 'NON_PAY'),
    ('OPX0010', 'TAC08 Op Exp', 'Charitable fund audit', '+', '£000', 0, 'NON_PAY'),
    ('OPX0020', 'TAC08 Op Exp', 'Other NHS charitable fund resources expended', '+', '£000', 0, 'NON_PAY'),
    ('OPX0030', 'TAC08 Op Exp', 'Total operating expenditure: continuing operations', '+', '£000', 1, NULL),
    ('OPX0040', 'TAC08 Op Exp', 'Total operating expenditure: discontinued operations', '+', '£000', 1, NULL),
    ('OPX0050', 'TAC08 Op Exp', 'Other auditor remuneration: The auditing of accounts of any associate of the Trust', '+', '£000', 1, NULL),
    ('OPX0060', 'TAC08 Op Exp', 'Other auditor remuneration: Audit-related assurance services', '+', '£000', 1, NULL),
    ('OPX0070', 'TAC08 Op Exp', 'Other auditor remuneration: Taxation compliance services', '+', '£000', 1, NULL),
    ('OPX0080', 'TAC08 Op Exp', 'Other auditor remuneration: All taxation advisory services not falling within item 3 above', '+', '£000', 1, NULL),
    ('OPX0090', 'TAC08 Op Exp', 'Other auditor remuneration: internal audit services (only those payable to the external auditor)', '+', '£000', 1, NULL),
    ('OPX0100', 'TAC08 Op Exp', 'Other auditor remuneration: All assurance services not falling within items 1 to 5', '+', '£000', 1, NULL),
    ('OPX0110', 'TAC08 Op Exp', 'Other auditor remuneration: Corporate finance transaction services not falling within items 1 to 6 above', '+', '£000', 1, NULL),
    ('OPX0120', 'TAC08 Op Exp', 'Other auditor remuneration: All other non-audit services not falling within items 2 to 7 above', '+', '£000', 1, NULL),
    ('OPX0130', 'TAC08 Op Exp', 'Other auditor remuneration: total', '+', '£000', 1, NULL),
    ('OPX0140', 'TAC08 Op Exp', 'Limitation on auditor''s liability', '+', '£000', 1, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC09 Staff
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('STA0230', 'TAC09 Staff', 'Salaries and wages', '+', '£000', 0, 'PAY'),
    ('STA0240', 'TAC09 Staff', 'Social security costs', '+', '£000', 0, 'PAY'),
    ('STA0245', 'TAC09 Staff', 'Apprenticeship levy', '+', '£000', 0, 'PAY'),
    ('STA0250A', 'TAC09 Staff', 'Pension cost - employer contributions paid by NHSE on provider''s behalf', '+', '£000', 0, 'PAY'),
    ('STA0260', 'TAC09 Staff', 'Pension cost - other', '+', '£000', 0, 'PAY'),
    ('STA0270', 'TAC09 Staff', 'Other post employment benefits', '+', '£000', 0, 'PAY'),
    ('STA0280', 'TAC09 Staff', 'Other employment benefits', '+', '£000', 0, 'PAY'),
    ('STA0290', 'TAC09 Staff', 'Termination benefits', '+', '£000', 0, 'PAY'),
    ('STA0300', 'TAC09 Staff', 'Temporary staff - external bank', '+', '£000', 0, 'PAY'),
    ('STA0320', 'TAC09 Staff', 'NHS charitable funds staff', '+', '£000', 0, 'PAY'),
    ('STA0365', 'TAC09 Staff', 'Costs capitalised as part of assets', '+', '£000', 0, 'PAY'),
    ('STA0380', 'TAC09 Staff', 'Ambulance staff WTE', '+', 'No.', 0, 'STAFF_WTE'),
    ('STA0420', 'TAC09 Staff', 'Nursing, midwifery and health visiting learners WTE', '+', 'No.', 0, 'STAFF_WTE'),
    ('STA0440', 'TAC09 Staff', 'Healthcare science staff WTE', '+', 'No.', 0, 'STAFF_WTE'),
    ('STA0450', 'TAC09 Staff', 'Social care staff WTE', '+', 'No.', 0, 'STAFF_WTE'),
    ('STA0480', 'TAC09 Staff', 'Other staff WTE', '+', 'No.', 0, 'STAFF_WTE'),
    ('STA0500', 'TAC09 Staff', 'Number of employees (WTE) engaged on capital projects', '+', 'No.', 1, 'STAFF_WTE'),
    ('STA0510', 'TAC09 Staff', 'No of early retirements on the grounds of ill-health', '+', 'No.', 0, NULL),
    ('STA0520', 'TAC09 Staff', 'Value of early retirements on the grounds of ill-health', '+', '£000', 0, NULL),
    ('STA0540', 'TAC09 Staff', 'Average WTEs for calendar year', '+', 'No.', 0, 'STAFF_WTE'),
    ('STA0560', 'TAC09 Staff', 'Exit packages by cost: <£10,000', '+', 'Mixed', 0, NULL),
    ('STA0570', 'TAC09 Staff', 'Exit packages by cost: £10,000 - £25,000', '+', 'Mixed', 0, NULL),
    ('STA0580', 'TAC09 Staff', 'Exit packages by cost: £25,001 - £50,000', '+', 'Mixed', 0, NULL),
    ('STA0590', 'TAC09 Staff', 'Exit packages by cost: £50,001 - £100,000', '+', 'Mixed', 0, NULL),
    ('STA0600', 'TAC09 Staff', 'Exit packages by cost: £100,001 - £150,000', '+', 'Mixed', 0, NULL),
    ('STA0610', 'TAC09 Staff', 'Exit packages by cost: £150,001 - £200,000', '+', 'Mixed', 0, NULL),
    ('STA0620', 'TAC09 Staff', 'Exit packages by cost: >£200,000', '+', 'Mixed', 0, NULL),
    ('STA0630', 'TAC09 Staff', 'Exit packages by cost: total', '+', 'Mixed', 1, NULL),
    ('STA0720', 'TAC09 Staff', 'Voluntary redundancies including early retirement contractual costs', '+', 'Mixed', 0, NULL),
    ('STA0730', 'TAC09 Staff', 'Mutually agreed resignations (MARS) contractual costs', '+', 'Mixed', 0, NULL),
    ('STA0740', 'TAC09 Staff', 'Early retirements in the efficiency of the service contractual costs', '+', 'Mixed', 0, NULL),
    ('STA0750', 'TAC09 Staff', 'Contractual payments in lieu of notice', '+', 'Mixed', 0, NULL),
    ('STA0760', 'TAC09 Staff', 'Exit payments following employment tribunals or court orders', '+', 'Mixed', 0, NULL),
    ('STA0770', 'TAC09 Staff', 'Non-contractual payments requiring HMT / DHSC approval (special severance payments)', '+', 'Mixed', 0, NULL),
    ('STA0780', 'TAC09 Staff', 'Other exit packages: total', '+', 'Mixed', 1, NULL),
    ('STA0790', 'TAC09 Staff', 'Non-contractual payments requiring HMT / DHSC approval made to individuals where the payment value was more than 12 months’ of their annual salary', '+', 'Mixed', 1, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC10 Op leases
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('OPE0010', 'TAC10 Op leases', 'Operating lease income (trust as landlord): minimum lease receipts', '+', '£000', 0, NULL),
    ('OPE0020', 'TAC10 Op leases', 'Operating lease income (trust as landlord): contingent rents', '+', '£000', 0, NULL),
    ('OPE0030', 'TAC10 Op leases', 'Operating lease income (trust as landlord): other', '+', '£000', 0, NULL),
    ('OPE0040', 'TAC10 Op leases', 'Operating lease income (trust as landlord): total for the year', '+', '£000', 1, NULL),
    ('OPE0050', 'TAC10 Op leases', 'Future operating lease receipts, land: due within one year', '+', '£000', 0, NULL),
    ('OPE0060', 'TAC10 Op leases', 'Future operating lease receipts, land: due in one to five years', '+', '£000', 0, NULL),
    ('OPE0070', 'TAC10 Op leases', 'Future operating lease receipts, land: due after five years', '+', '£000', 0, NULL),
    ('OPE0080', 'TAC10 Op leases', 'Future operating lease receipts, land: total', '+', '£000', 1, NULL),
    ('OPE0090', 'TAC10 Op leases', 'Future operating lease receipts, buildings: due within one year', '+', '£000', 0, NULL),
    ('OPE0100', 'TAC10 Op leases', 'Future operating lease receipts, buildings: due in one to five years', '+', '£000', 0, NULL),
    ('OPE0110', 'TAC10 Op leases', 'Future operating lease receipts, buildings: due after five years', '+', '£000', 0, NULL),
    ('OPE0120', 'TAC10 Op leases', 'Future operating lease receipts, buildings: total', '+', '£000', 1, NULL),
    ('OPE0130', 'TAC10 Op leases', 'Future operating lease receipts, other: due within one year', '+', '£000', 0, NULL),
    ('OPE0140', 'TAC10 Op leases', 'Future operating lease receipts, other: due in one to five years', '+', '£000', 0, NULL),
    ('OPE0150', 'TAC10 Op leases', 'Future operating lease receipts, other: due after five years', '+', '£000', 0, NULL),
    ('OPE0160', 'TAC10 Op leases', 'Future operating lease receipts, other: total', '+', '£000', 1, NULL),
    ('OPE0170', 'TAC10 Op leases', 'Future operating lease receipts, all leases: due within one year', '+', '£000', 0, NULL),
    ('OPE0180', 'TAC10 Op leases', 'Future operating lease receipts, all leases: due in one to five years', '+', '£000', 0, NULL),
    ('OPE0190', 'TAC10 Op leases', 'Future operating lease receipts, all leases: due after five years', '+', '£000', 0, NULL),
    ('OPE0200', 'TAC10 Op leases', 'Future operating lease receipts, all leases: total', '+', '£000', 1, NULL),
    ('OPE0210', 'TAC10 Op leases', 'Operating lease cost (trust as tenant): minimum lease payments', '+', '£000', 0, NULL),
    ('OPE0220', 'TAC10 Op leases', 'Operating lease cost (trust as tenant): contingent rents', '+', '£000', 0, NULL),
    ('OPE0230', 'TAC10 Op leases', 'Operating lease cost (trust as tenant): sublease receipts', '-', '£000', 0, NULL),
    ('OPE0240', 'TAC10 Op leases', 'Operating lease cost (trust as tenant): total for the year', '+', '£000', 1, NULL),
    ('OPE0250', 'TAC10 Op leases', 'Future operating lease payments, land: due within one year', '+', '£000', 0, NULL),
    ('OPE0260', 'TAC10 Op leases', 'Future operating lease payments, land: due in one to five years', '+', '£000', 0, NULL),
    ('OPE0270', 'TAC10 Op leases', 'Future operating lease payments, land: due after five years', '+', '£000', 0, NULL),
    ('OPE0280', 'TAC10 Op leases', 'Future operating lease payments, land: total', '+', '£000', 1, NULL),
    ('OPE0290', 'TAC10 Op leases', 'Future operating lease payments, land: sublease payments receivable', '-', '£000', 0, NULL),
    ('OPE0300', 'TAC10 Op leases', 'Future operating lease payments, buildings: due within one year', '+', '£000', 0, NULL),
    ('OPE0310', 'TAC10 Op leases', 'Future operating lease payments, buildings: due in one to five years', '+', '£000', 0, NULL),
    ('OPE0320', 'TAC10 Op leases', 'Future operating lease payments, buildings: due after five years', '+', '£000', 0, NULL),
    ('OPE0330', 'TAC10 Op leases', 'Future operating lease payments, buildings: total', '+', '£000', 1, NULL),
    ('OPE0340', 'TAC10 Op leases', 'Future operating lease payments, buildings: sublease payments receivable', '-', '£000', 0, NULL),
    ('OPE0350', 'TAC10 Op leases', 'Future operating lease payments, other: due within one year', '+', '£000', 0, NULL),
    ('OPE0360', 'TAC10 Op leases', 'Future operating lease payments, other: due in one to five years', '+', '£000', 0, NULL),
    ('OPE0370', 'TAC10 Op leases', 'Future operating lease payments, other: due after five years', '+', '£000', 0, NULL),
    ('OPE0380', 'TAC10 Op leases', 'Future operating lease payments, other: total', '+', '£000', 1, NULL),
    ('OPE0390', 'TAC10 Op leases', 'Future operating lease payments, other: sublease payments receivable', '-', '£000', 0, NULL),
    ('OPE0400', 'TAC10 Op leases', 'Future operating lease payments, all leases: due within one year', '+', '£000', 0, NULL),
    ('OPE0410', 'TAC10 Op leases', 'Future operating lease payments, all leases: due in one to five years', '+', '£000', 0, NULL),
    ('OPE0420', 'TAC10 Op leases', 'Future operating lease payments, all leases: due after five years', '+', '£000', 0, NULL),
    ('OPE0430', 'TAC10 Op leases', 'Future operating lease payments, all leases: total', '+', '£000', 1, NULL),
    ('OPE0440', 'TAC10 Op leases', 'Future operating lease payments, all leases: sublease payments receivable', '-', '£000', 0, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC11 Finance & other
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('FIN0136', 'TAC11 Finance & other', 'Lease liability remeasurements where NBV of the asset is nil', '+', '£000', 0, NULL),
    ('SCI1100', 'TAC11 Finance & other', 'Gains on disposal of property, plant and equipment', '+', '£000', 0, NULL),
    ('SCI1150', 'TAC11 Finance & other', 'Losses on disposal of property, plant and equipment', '-', '£000', 0, NULL),
    ('SCI1300', 'TAC11 Finance & other', 'PFI and LIFT: main finance costs', '+', '£000', 0, NULL),
    ('SCI1310', 'TAC11 Finance & other', 'PFI and LIFT: contingent finance costs', '+', '£000', 0, NULL),
    ('SCI1325', 'TAC11 Finance & other', 'Insurance contract net finance expenses', '+/-', '£000', 0, NULL),
    ('SCI1326', 'TAC11 Finance & other', 'Reinsurance contract net finance expenses', '+/-', '£000', 0, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC12 Impairment
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('IMP0046', 'TAC12 Impairment', 'Less: right of use asset impairments eliminated on consolidating charitable funds (charged to operating result)', NULL, '£000', 0, NULL),
    ('IMP0051', 'TAC12 Impairment', 'Less: right of use asset impairments eliminated on consolidating charitable funds (charged to revaluation reserve)', NULL, '£000', 0, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC13 Intangibles
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('INT0070', 'TAC13 Intangibles', 'Additions - leased', '+', '£000', 0, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC14 PPE
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('PPE0085', 'TAC14 PPE', 'Additions - equipment donated from DHSC/UKHSA for COVID response (non-cash)', '+', '£000', 0, NULL),
    ('PPE0086', 'TAC14 PPE', 'Additions - equipment donated from NHSE for COVID response (non-cash)', '+', '£000', 0, NULL),
    ('PPE0370', 'TAC14 PPE', 'Net book value: finance leased assets', '+', '£000', 0, NULL),
    ('PPE0415', 'TAC14 PPE', 'Net book value: owned, equipment donated by DHSC, UKHSA and NHSE for COVID response', '+', '£000', 0, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC14A RoU Assets
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('ROU0035', 'TAC14A RoU Assets', 'Reclassification of existing finance leased assets to right of use assets on 1 April 2022', '+', '£000', 0, NULL),
    ('ROU0036', 'TAC14A RoU Assets', 'Recognition of right of use assets for existing operating leases on initial application of IFRS 16 on 1 April 2022', '+', '£000', 0, NULL),
    ('ROU0037', 'TAC14A RoU Assets', 'Derecognition of right of use assets for subleases reassessed as finance leases on initial application of IFRS 16 on 1 April 2022', '-', '£000', 0, NULL),
    ('ROU0225', 'TAC14A RoU Assets', 'Accumulated depreciation: reclassification of finance leased assets on 1 April 2022', '+', '£000', 0, NULL),
    ('ROU0226', 'TAC14A RoU Assets', 'Accumulated depreciation: derecognition for subleases reassessed as finance leases on 1 April 2022', '-', '£000', 0, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC15 Investments & groups
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('IGR0010', 'TAC15 Investments & groups', 'Investment property: carrying value at 1 April', '+', '£000', 0, NULL),
    ('IGR0030', 'TAC15 Investments & groups', 'Investment property: carrying value at 1 April, restated', '+', '£000', 1, NULL),
    ('IGR0190', 'TAC15 Investments & groups', 'Joint ventures and associates: carrying value at 1 April', '+', '£000', 0, NULL),
    ('IGR0210', 'TAC15 Investments & groups', 'Joint ventures and associates: carrying value at 1 April, restated', '+', '£000', 1, NULL),
    ('IGR0350', 'TAC15 Investments & groups', 'Other investments: carrying value at 1 April', '+', '£000', 0, NULL),
    ('IGR0370', 'TAC15 Investments & groups', 'Other investments: carrying value at 1 April, restated', '+', '£000', 1, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC16 AHFS
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('AHS0065', 'TAC16 AHFS', 'Assets purchased for subsequent disposal', '+', '£000', 0, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC18 Receivables
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('REC0591', 'TAC18 Receivables', 'Current: Insurance contract assets', '+', '£000', 0, NULL),
    ('REC0592', 'TAC18 Receivables', 'Current: Reinsurance contract assets', '+', '£000', 0, NULL),
    ('REC0621', 'TAC18 Receivables', 'Non-current: Insurance contract assets', '+', '£000', 0, NULL),
    ('REC0622', 'TAC18 Receivables', 'Non-current: Reinsurance contract assets', '+', '£000', 0, NULL),
    ('REC0650', 'TAC18 Receivables', 'Finance lease receivables, land: gross total', '+', '£000', 1, NULL),
    ('REC0660', 'TAC18 Receivables', 'Finance lease receivables, land: gross, due within one year', '+', '£000', 0, NULL),
    ('REC0670', 'TAC18 Receivables', 'Finance lease receivables, land: gross, due in one to five years', '+', '£000', 0, NULL),
    ('REC0680', 'TAC18 Receivables', 'Finance lease receivables, land: gross, due after five years', '+', '£000', 0, NULL),
    ('REC0690', 'TAC18 Receivables', 'Finance lease receivables, land: unearned interest income', '-', '£000', 0, NULL),
    ('REC0700', 'TAC18 Receivables', 'Finance lease receivables, land: allowance for uncollectable payments', '-', '£000', 0, NULL),
    ('REC0710', 'TAC18 Receivables', 'Finance lease receivables, land: net total', '+', '£000', 1, NULL),
    ('REC0720', 'TAC18 Receivables', 'Finance lease receivables, land: net, due within one year', '+', '£000', 0, NULL),
    ('REC0730', 'TAC18 Receivables', 'Finance lease receivables, land: net, due in one to five years', '+', '£000', 0, NULL),
    ('REC0740', 'TAC18 Receivables', 'Finance lease receivables, land: net, due after five years', '+', '£000', 0, NULL),
    ('REC0750', 'TAC18 Receivables', 'Finance lease receivables, buildings: gross total', '+', '£000', 1, NULL),
    ('REC0760', 'TAC18 Receivables', 'Finance lease receivables, buildings: gross, due within one year', '+', '£000', 0, NULL),
    ('REC0770', 'TAC18 Receivables', 'Finance lease receivables, buildings: gross, due in one to five years', '+', '£000', 0, NULL),
    ('REC0780', 'TAC18 Receivables', 'Finance lease receivables, buildings: gross, due after five years', '+', '£000', 0, NULL),
    ('REC0790', 'TAC18 Receivables', 'Finance lease receivables, buildings: unearned interest income', '-', '£000', 0, NULL),
    ('REC0800', 'TAC18 Receivables', 'Finance lease receivables, buildings: allowance for uncollectable payments', '-', '£000', 0, NULL),
    ('REC0810', 'TAC18 Receivables', 'Finance lease receivables, buildings: net total', '+', '£000', 1, NULL),
    ('REC0820', 'TAC18 Receivables', 'Finance lease receivables, buildings: net, due within one year', '+', '£000', 0, NULL),
    ('REC0830', 'TAC18 Receivables', 'Finance lease receivables, buildings: net, due in one to five years', '+', '£000', 0, NULL),
    ('REC0840', 'TAC18 Receivables', 'Finance lease receivables, buildings: net, due after five years', '+', '£000', 0, NULL),
    ('REC0850', 'TAC18 Receivables', 'Finance lease receivables, other: gross total', '+', '£000', 1, NULL),
    ('REC0860', 'TAC18 Receivables', 'Finance lease receivables, other: gross, due within one year', '+', '£000', 0, NULL),
    ('REC0870', 'TAC18 Receivables', 'Finance lease receivables, other: gross, due in one to five years', '+', '£000', 0, NULL),
    ('REC0880', 'TAC18 Receivables', 'Finance lease receivables, other: gross, due after five years', '+', '£000', 0, NULL),
    ('REC0890', 'TAC18 Receivables', 'Finance lease receivables, other: unearned interest income', '-', '£000', 0, NULL),
    ('REC0900', 'TAC18 Receivables', 'Finance lease receivables, other: allowance for uncollectable payments', '-', '£000', 0, NULL),
    ('REC0910', 'TAC18 Receivables', 'Finance lease receivables, other: net total', '+', '£000', 1, NULL),
    ('REC0920', 'TAC18 Receivables', 'Finance lease receivables, other: net, due within one year', '+', '£000', 0, NULL),
    ('REC0930', 'TAC18 Receivables', 'Finance lease receivables, other: net, due in one to five years', '+', '£000', 0, NULL),
    ('REC0940', 'TAC18 Receivables', 'Finance lease receivables, other: net, due after five years', '+', '£000', 0, NULL),
    ('REC0950', 'TAC18 Receivables', 'Finance lease receivables, all leases: net total', '+', '£000', 1, NULL),
    ('REC0960', 'TAC18 Receivables', 'Finance lease receivables, all leases: net, due within one year', '+', '£000', 1, NULL),
    ('REC0970', 'TAC18 Receivables', 'Finance lease receivables, all leases: net, due in one to five years', '+', '£000', 1, NULL),
    ('REC0980', 'TAC18 Receivables', 'Finance lease receivables, all leases: net, due after five years', '+', '£000', 1, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC20 Payables
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('PAY0363', 'TAC20 Payables', 'Current: Insurance contract liabilities', '+', '£000', 0, NULL),
    ('PAY0364', 'TAC20 Payables', 'Current: Reinsurance contract liabilities', '+', '£000', 0, NULL),
    ('PAY0407', 'TAC20 Payables', 'Non-current: Insurance contract liabilities', '+', '£000', 0, NULL),
    ('PAY0408', 'TAC20 Payables', 'Non-current: Reinsurance contract liabilities', '+', '£000', 0, NULL),
    ('PAY0500', 'TAC20 Payables', 'Insurance contracts: net balance on insurance contracts at 1 April - brought forward', '+', '£000', 0, NULL),
    ('PAY0510', 'TAC20 Payables', 'Insurance contracts: implementation of IFRS 17 at 1 April 2024 transition date', '+', '£000', 0, NULL),
    ('PAY0520', 'TAC20 Payables', 'Insurance contracts: net balance on insurance contracts at 1 April - restated', '+', '£000', 1, NULL),
    ('PAY0530', 'TAC20 Payables', 'Insurance contracts: at start of period for new FTs', '+', '£000', 0, NULL),
    ('PAY0540', 'TAC20 Payables', 'Insurance contracts: premiums received', '+', '£000', 0, NULL),
    ('PAY0550', 'TAC20 Payables', 'Insurance contracts: claims and other insurance service expenses paid, including repayment of investment components', '-', '£000', 0, NULL),
    ('PAY0560', 'TAC20 Payables', 'Insurance contracts: insurance acquisition cash flows', '-', '£000', 0, NULL),
    ('PAY0570', 'TAC20 Payables', 'Insurance contracts: insurance revenue recognised', '-', '£000', 0, NULL),
    ('PAY0580', 'TAC20 Payables', 'Insurance contracts: incurred claims and other insurance service expenses', '+', '£000', 0, NULL),
    ('PAY0590', 'TAC20 Payables', 'Insurance contracts: amortisation of insurance acquisition cash flows', '+', '£000', 0, NULL),
    ('PAY0600', 'TAC20 Payables', 'Insurance contracts: losses and reversals of losses on onerous contracts', '+/-', '£000', 0, NULL),
    ('PAY0620', 'TAC20 Payables', 'Insurance contracts: net finance expenses from insurance contracts', '+/-', '£000', 0, NULL),
    ('PAY0630', 'TAC20 Payables', 'Insurance contracts: transfer by absorption', '+/-', '£000', 0, NULL),
    ('PAY0640', 'TAC20 Payables', 'Insurance contracts: investment components becoming repayable', '+/-', '£000', 0, NULL),
    ('PAY0650', 'TAC20 Payables', 'Insurance contracts: transfer to FT upon authorisation', '-', '£000', 0, NULL),
    ('PAY0690', 'TAC20 Payables', 'Insurance contracts: net balance on insurance contracts at 31 March', '+', '£000', 1, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC21 Borrowings
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('BOR0040', 'TAC21 Borrowings', 'Finance lease liabilities, land: gross total', '+', '£000', 1, NULL),
    ('BOR0050', 'TAC21 Borrowings', 'Finance lease liabilities, land: gross, due within one year', '+', '£000', 0, NULL),
    ('BOR0060', 'TAC21 Borrowings', 'Finance lease liabilities, land: gross, due in one to five years', '+', '£000', 0, NULL),
    ('BOR0070', 'TAC21 Borrowings', 'Finance lease liabilities, land: gross, due after five years', '+', '£000', 0, NULL),
    ('BOR0080', 'TAC21 Borrowings', 'Finance lease liabilities, land: finance charges for future periods', '-', '£000', 0, NULL),
    ('BOR0090', 'TAC21 Borrowings', 'Finance lease liabilities, land: net total', '+', '£000', 1, NULL),
    ('BOR0100', 'TAC21 Borrowings', 'Finance lease liabilities, land: net, due within one year', '+', '£000', 0, NULL),
    ('BOR0110', 'TAC21 Borrowings', 'Finance lease liabilities, land: net, due in one to five years', '+', '£000', 0, NULL),
    ('BOR0120', 'TAC21 Borrowings', 'Finance lease liabilities, land: net, due after five years', '+', '£000', 0, NULL),
    ('BOR0130', 'TAC21 Borrowings', 'Finance lease liabilities, buildings: gross total', '+', '£000', 1, NULL),
    ('BOR0140', 'TAC21 Borrowings', 'Finance lease liabilities, buildings: gross, due within one year', '+', '£000', 0, NULL),
    ('BOR0150', 'TAC21 Borrowings', 'Finance lease liabilities, buildings: gross, due in one to five years', '+', '£000', 0, NULL),
    ('BOR0160', 'TAC21 Borrowings', 'Finance lease liabilities, buildings: gross, due after five years', '+', '£000', 0, NULL),
    ('BOR0170', 'TAC21 Borrowings', 'Finance lease liabilities, buildings: finance charges for future periods', '-', '£000', 0, NULL),
    ('BOR0180', 'TAC21 Borrowings', 'Finance lease liabilities, buildings: net total', '+', '£000', 1, NULL),
    ('BOR0190', 'TAC21 Borrowings', 'Finance lease liabilities, buildings: net, due within one year', '+', '£000', 0, NULL),
    ('BOR0200', 'TAC21 Borrowings', 'Finance lease liabilities, buildings: net, due in one to five years', '+', '£000', 0, NULL),
    ('BOR0210', 'TAC21 Borrowings', 'Finance lease liabilities, buildings: net, due after five years', '+', '£000', 0, NULL),
    ('BOR0220', 'TAC21 Borrowings', 'Finance lease liabilities, other: gross total', '+', '£000', 1, NULL),
    ('BOR0230', 'TAC21 Borrowings', 'Finance lease liabilities, other: gross, due within one year', '+', '£000', 0, NULL),
    ('BOR0240', 'TAC21 Borrowings', 'Finance lease liabilities, other: gross, due in one to five years', '+', '£000', 0, NULL),
    ('BOR0250', 'TAC21 Borrowings', 'Finance lease liabilities, other: gross, due after five years', '+', '£000', 0, NULL),
    ('BOR0260', 'TAC21 Borrowings', 'Finance lease liabilities, other: finance charges for future periods', '-', '£000', 0, NULL),
    ('BOR0270', 'TAC21 Borrowings', 'Finance lease liabilities, other: net total', '+', '£000', 1, NULL),
    ('BOR0280', 'TAC21 Borrowings', 'Finance lease liabilities, other: net, due within one year', '+', '£000', 0, NULL),
    ('BOR0290', 'TAC21 Borrowings', 'Finance lease liabilities, other: net, due in one to five years', '+', '£000', 0, NULL),
    ('BOR0300', 'TAC21 Borrowings', 'Finance lease liabilities, other: net, due after five years', '+', '£000', 0, NULL),
    ('BOR0320', 'TAC21 Borrowings', 'Finance lease liabilities, all leases: net, due within one year', '+', '£000', 1, NULL),
    ('BOR0330', 'TAC21 Borrowings', 'Finance lease liabilities, all leases: net, due in one to five years', '+', '£000', 1, NULL),
    ('BOR0350', 'TAC21 Borrowings', 'Finance leases: future sublease payments receivable', '-', '£000', 0, NULL),
    ('BOR0400', 'TAC21 Borrowings', 'Finance leases: unguaranteed residual value (trust as landlord)', '+', '£000', 0, NULL),
    ('BOR0410', 'TAC21 Borrowings', 'Finance leases: allowance for uncollectable receipts (trust as landlord)', '-', '£000', 0, NULL),
    ('BOR0420', 'TAC21 Borrowings', 'Finance leases: contingent rents received (trust as landlord)', '+', '£000', 0, NULL),
    ('BOR0430', 'TAC21 Borrowings', 'Finance leases: contingent rents paid (trust as tenant)', '-', '£000', 0, NULL),
    ('BOR0566', 'TAC21 Borrowings', 'Lease liability remeasurements (taken to I&E where NBV of asset is nil)', '-', '£000', 0, NULL),
    ('SFP0620', 'TAC21 Borrowings', 'Revolving working capital facilities', '+', '£000', 0, NULL),
    ('SFP0690', 'TAC21 Borrowings', 'Revolving working capital facilities', '+', '£000', 0, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC22 Provisions
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('PRO0065', 'TAC22 Provisions', 'Lease dilapidations - amounts previously charged to revenue', '+', '£000', 0, NULL),
    ('PRO0105', 'TAC22 Provisions', 'Onerous lease provisions adjusted against the right of use asset value on initial application of IFRS 16', '-', '£000', 0, NULL),
    ('PRO0106', 'TAC22 Provisions', 'Implementation of IFRS 16 on 1 April 2022 - capitalised dilapidation provisions held by subsidiaries who transitioned at an earlier date', '+', '£000', 0, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC23 Reval Res
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('RER0010', 'TAC23 Reval Res', 'Revaluation reserve at 1 April 2021 - brought forward', '+', '£000', 0, NULL),
    ('RER0040', 'TAC23 Reval Res', 'At start of period for new FTs', '+', '£000', 0, NULL),
    ('RER0050', 'TAC23 Reval Res', 'Transfers by absorption', '+/-', '£000', 0, NULL),
    ('RER0060', 'TAC23 Reval Res', 'Net impairments', '-', '£000', 0, NULL),
    ('RER0070', 'TAC23 Reval Res', 'Revaluations', '+', '£000', 0, NULL),
    ('RER0080', 'TAC23 Reval Res', 'Transfers to the I&E reserve for impairments arising from consumption of economic benefits', '-', '£000', 0, NULL),
    ('RER0090', 'TAC23 Reval Res', 'Transfers to other reserves', '-', '£000', 0, NULL),
    ('RER0100', 'TAC23 Reval Res', 'Transfer to I&E reserve upon asset disposal', '-', '£000', 0, NULL),
    ('RER0110', 'TAC23 Reval Res', 'Other recognised gains and losses', '+/-', '£000', 0, NULL),
    ('RER0120', 'TAC23 Reval Res', 'Other reserve movements', '+/-', '£000', 0, NULL),
    ('RER0130', 'TAC23 Reval Res', 'Transfer to FT upon authorisation', '-', '£000', 0, NULL),
    ('RER0150', 'TAC23 Reval Res', 'Revaluation reserve at 31 March 2022', '+/-', '£000', 1, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC28 Disclosures
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('OTD0480', 'TAC28 Disclosures', 'Expected IFRS 16 effect on 1 April 2022: right of use assets recognised', '+', '£000', 0, NULL),
    ('OTD0490', 'TAC28 Disclosures', 'Expected IFRS 16 effect on 1 April 2022: lease liabilities recognised', '-', '£000', 0, NULL),
    ('OTD0500', 'TAC28 Disclosures', 'Expected IFRS 16 effect on 1 April 2022: changes to other balance sheet lines', '+/-', '£000', 0, NULL),
    ('OTD0510', 'TAC28 Disclosures', 'Expected IFRS 16 effect on 1 April 2022: net assets', '+/-', '£000', 1, NULL),
    ('OTD0520', 'TAC28 Disclosures', 'Expected IFRS 16 effect in 2022/23: extra depreciation', '-', '£000', 0, NULL),
    ('OTD0530', 'TAC28 Disclosures', 'Expected IFRS 16 effect in 2022/23: extra finance costs', '-', '£000', 0, NULL),
    ('OTD0540', 'TAC28 Disclosures', 'Expected IFRS 16 effect in 2022/23: lease rentals no longer charged', '+', '£000', 0, NULL),
    ('OTD0550', 'TAC28 Disclosures', 'Expected IFRS 16 effect in 2022/23: other income and expenditure', '+/-', '£000', 0, NULL),
    ('OTD0560', 'TAC28 Disclosures', 'Expected IFRS 16 effect in 2022/23: surplus or deficit', '+/-', '£000', 1, NULL),
    ('OTD0570', 'TAC28 Disclosures', 'Expected IFRS 16 effect in 2022/23: increase in capital additions', '+', '£000', 0, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- TAC29 Losses+SP
INSERT INTO dim_subcode (sub_code, worksheet_name, description, expected_sign, unit, is_subtotal, analytics_category) VALUES
    ('LSP0185', 'TAC29 Losses+SP', 'Ex gratia payments: overtime corrective payments (nationally funded)', '+', '£000', 0, NULL),
    ('LSP0186', 'TAC29 Losses+SP', 'Ex gratia payments: overtime corrective payments (locally agreed)', '+', '£000', 0, NULL),
    ('LSP0322', 'TAC29 Losses+SP', 'Payments of £95,000 or more: overtime corrective payments (nationally funded)', '+', '£000', 0, NULL),
    ('LSP0323', 'TAC29 Losses+SP', 'Payments of £95,000 or more: overtime corrective payments (locally agreed)', '+', '£000', 0, NULL),
    ('LSP0350', 'TAC29 Losses+SP', 'Recovered losses: compensation payments received', '+', '£000', 0, NULL)
AS new
ON DUPLICATE KEY UPDATE
    worksheet_name     = new.worksheet_name,
    description        = new.description,
    expected_sign      = new.expected_sign,
    unit               = new.unit,
    is_subtotal        = new.is_subtotal,
    analytics_category = new.analytics_category;

-- 3. Codes NHS England reused or redefined. One code has one label here, so the label
--    states each meaning and the years it applies to.
UPDATE dim_subcode SET description = 'IFRS 16 implementation on 1 April 2022 (up to 2024/25); withdrawal of the revaluation model for intangible assets on 1 April 2025 (from 2025/26)'
WHERE sub_code = 'SCE0032';
UPDATE dim_subcode SET description = 'Loss on return of donated COVID assets to DHSC (up to 2023/24); capital grants in kind issued (from 2024/25)'
WHERE sub_code = 'SCI1150A';
UPDATE dim_subcode SET description = 'IFRS 16 implementation: leases on 1 April 2022 (2022/23); PFI liability on 1 April 2023 (2023/24)'
WHERE sub_code = 'BOR0465';
UPDATE dim_subcode SET description = 'API income - Fixed (acute); the whole block contract before 2023/24'
WHERE sub_code = 'INC0198';
UPDATE dim_subcode SET description = 'API income (mental health); block contract income before 2023/24'
WHERE sub_code = 'INC0231';
UPDATE dim_subcode SET description = 'API income (community); block contract income before 2023/24'
WHERE sub_code = 'INC0302';
