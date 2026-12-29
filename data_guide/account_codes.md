# Account codes

Every SubCode in the NHS accounts data, grouped by book. The descriptions come from NHS England's 2025/26 guide,
with the heading added where a line is unclear without it. Each book title links to its full explanation.
Where a form has several columns, such as land, buildings and equipment, the column codes follow the account codes.

[Back to the data guide](README.md)

## The main financial statements

### [TAC02 SoCI](financial_statements/1_main_financial_statements.md#statement-of-comprehensive-income-tac02-soci): Statement of Comprehensive Income

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `SCI0100A` | Operating income from patient care activities | 1 | + |
| `SCI0110A` | Other operating income | 1 | + |
| `SCI0125A` | Operating expenses | 1 | - |
| `SCI0140A` | Operating surplus / (deficit) | 1 | +/- |
| `SCI0150` | Finance income | 1 | + |
| `SCI0160` | Finance expense | 1 | - |
| `SCI0170` | PDC dividend expense | 1 | - |
| `SCI0180` | Net finance costs | 1 | +/- |
| `SCI0190A` | Other gains/(losses) | 1 | +/- |
| `SCI0200` | Share of profit/(loss) of associates/ joint ventures | 1 | +/- |
| `SCI0210` | Gains/(losses) from transfers by absorption | 1 | +/- |
| `SCI0230` | Corporation tax expense | 1 | - |
| `SCI0240A` | Surplus/(deficit) from continuing operations | 1 | +/- |
| `SCI0240B` | Surplus/(deficit) from discontinued operations and the gain/(loss) on disposal of discontinued operations | 1 | +/- |
| `SCI0240` | Surplus/(deficit) for the year | 1 | +/- |
| `SOC0100` | Impairments | 1 | - |
| `SOC0110` | Revaluations | 1 | +/- |
| `SOC0120` | Share of comprehensive income from associates and joint ventures | 1 | +/- |
| `SOC0125` | Fair value gains/(losses) on equity instruments designated at FV through OCI | 1 | +/- |
| `SOC0130` | Other recognised gains and losses | 1 | +/- |
| `SOC0140` | Remeasurements of net defined benefit pension scheme liability / asset | 1 | +/- |
| `SOC0150` | Other reserve movements | 1 | +/- |
| `SOC0160` | Fair value gains/(losses) on financial assets mandated at FV through OCI | 1 | +/- |
| `SOC0170` | Recycling gains/(losses) on disposal of financial assets mandated at FV through OCI | 1 | +/- |
| `SOC0180` | Foreign exchange gains/(losses) recognised directly in OCI | 1 | +/- |
| `SOC0190` | Total comprehensive income / (expense) for the period | 1 | +/- |
| `SOC0200` | (a) Surplus/ (deficit) for the period attributable to: (i) non-controlling interest, and | 2 | +/- |
| `SOC0210` | (a) Surplus/ (deficit) for the period attributable to: (ii) owners of the parent | 2 | +/- |
| `SOC0220` | (a) Surplus/ (deficit) for the period attributable to: TOTAL | 2 | +/- |
| `SOC0230` | (b) total comprehensive income/ (expense) for the period attributable to: (i) non-controlling interest, and | 2 | +/- |
| `SOC0240` | (b) total comprehensive income/ (expense) for the period attributable to: (ii) owners of the parent | 2 | +/- |
| `SOC0250` | (b) total comprehensive income/ (expense) for the period attributable to: TOTAL | 2 | +/- |

### [TAC03 SoFP](financial_statements/1_main_financial_statements.md#statement-of-financial-position-tac03-sofp): Statement of Financial Position

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `BAL1100` | Intangible assets | 1 | + |
| `BAL1110` | Property, plant and equipment | 1 | + |
| `BAL1115` | Right of use assets | 1 | + |
| `BAL1120` | Investment property | 1 | + |
| `BAL1130` | Investments in joint ventures and associates | 1 | + |
| `BAL1140` | Non-current assets: Other investments / financial assets | 1 | + |
| `BAL1150` | Non-current assets: Receivables | 1 | + |
| `BAL1170` | Non-current assets: Other assets | 1 | + |
| `BAL1180` | Total non-current assets | 1 | + |
| `BAL1190` | Inventories | 1 | + |
| `BAL1200` | Current assets: Receivables | 1 | + |
| `BAL1210` | Current assets: Other investments / financial assets | 1 | + |
| `BAL1220` | Current assets: Other assets | 1 | + |
| `BAL1230` | Non-current assets held for sale and assets in disposal groups | 1 | + |
| `BAL1240` | Cash and cash equivalents | 1 | + |
| `BAL1250` | Total current assets | 1 | + |
| `BAL1260` | Current liabilities: Trade and other payables | 1 | - |
| `BAL1270` | Current liabilities: Borrowings | 1 | - |
| `BAL1280` | Current liabilities: Other financial liabilities | 1 | - |
| `BAL1290` | Current liabilities: Provisions | 1 | - |
| `BAL1300` | Current liabilities: Other liabilities | 1 | - |
| `BAL1310` | Liabilities in disposal groups | 1 | - |
| `BAL1320` | Total current liabilities | 1 | - |
| `BAL1330` | Total assets less current liabilities | 1 | +/- |
| `BAL1340` | Non-current liabilities: Trade and other payables | 1 | - |
| `BAL1350` | Non-current liabilities: Borrowings | 1 | - |
| `BAL1360` | Non-current liabilities: Other financial liabilities | 1 | - |
| `BAL1370` | Non-current liabilities: Provisions | 1 | - |
| `BAL1380` | Non-current liabilities: Other liabilities | 1 | - |
| `BAL1390` | Total non-current liabilities | 1 | - |
| `BAL1400` | Total assets employed | 1 | +/- |
| `BAL1410` | Public dividend capital | 1 | + |
| `BAL1420` | Revaluation reserve | 1 | + |
| `BAL1430` | Financial assets at FV through OCI reserve | 1 | +/- |
| `BAL1440` | Other reserves | 1 | +/- |
| `BAL1450` | Merger reserve | 1 | +/- |
| `BAL1460` | Income and expenditure reserve | 1 | +/- |
| `BAL1470` | Non-controlling Interest | 1 | + |
| `BAL1490` | Charitable fund reserves | 1 | + |
| `BAL1500` | Total taxpayers' and others' equity | 1 | +/- |

### [TAC04 SOCIE](financial_statements/1_main_financial_statements.md#statement-of-changes-in-equity-tac04-socie): Statement of Changes in Equity

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `SCE0010` | Taxpayers' and others' equity at 1 April 2025 - brought forward | 1 | +/- |
| `SCE0032` | Withdrawal of revaluation model for intangible assets on 1 April 2025 | 1 |  |
| `SCE0040` | At start of period for new FTs | 1 | +/- |
| `SCE0050` | Surplus/(deficit) for the year | 1 | +/- |
| `SCE0060` | Transfers by absorption: transfers between reserves | 1 |  |
| `SCE0065` | Transfers by absorption: transfers between reserves (charitable fund) | 1 |  |
| `SCE0070` | Transfer from reval reserve to I&E reserve for impairments arising from consumption of economic benefits | 1 |  |
| `SCE0080` | Transfers between reserves | 1 |  |
| `SCE0090` | Net impairments | 1 | +/- |
| `SCE0100` | Revaluations - property, plant and equipment | 1 | + |
| `SCE0112` | Revaluations - right of use assets | 1 | + |
| `SCE0115` | Revaluations and impairments - charitable fund assets | 1 | +/- |
| `SCE0120` | Transfer to retained earnings on disposal of assets | 1 |  |
| `SCE0130` | Share of comprehensive income from associates and joint ventures | 1 | +/- |
| `SCE0140` | Fair value gains/(losses) on financial assets mandated at FV through OCI | 1 | +/- |
| `SCE0145` | Fair value gains/(losses) on equity instruments designated at FV through OCI | 1 | +/- |
| `SCE0150` | Recycling gains/(losses) on disposal of financial assets mandated at FV through OCI | 1 | +/- |
| `SCE0160` | Foreign exchange gains/(losses) recognised directly in OCI | 1 | +/- |
| `SCE0170` | Other recognised gains and losses | 1 | +/- |
| `SCE0180` | Remeasurements of defined net benefit pension scheme liability / asset | 1 | +/- |
| `SCE0190` | Originating capital for trust established in year | 1 | + |
| `SCE0200` | Public dividend capital received | 1 | + |
| `SCE0210` | Public dividend capital repaid | 1 | - |
| `SCE0220` | Public dividend capital written off | 1 |  |
| `SCE0230` | Other movements in PDC in year | 1 | +/- |
| `SCE0240` | Reserves eliminated on dissolution | 1 | +/- |
| `SCE0250` | Other reserve movements | 1 | +/- |
| `SCE0255` | Other reserve movements - charitable fund consolidation adjustment | 1 | +/- |
| `SCE0260` | Transfer to FT upon authorisation | 1 | +/- |
| `SCE0270` | Taxpayers' and others' equity at 31 March 2026 | 1 | +/- |
| `SCE0020` | Prior period adjustment | 2 (prior year) | +/- |
| `SCE0021` | Implementation of IFRS 17 at 1 April 2024 transition date | 2 (prior year) | +/- |
| `SCE0030` | Taxpayers' and others' equity at 1 April 2024 - restated | 2 (prior year) | +/- |
| `SCE0110` | Revaluations - intangible assets | 2 (prior year) | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A04CY01` | Total | 1 |
| `A04CY02` | Charitable fund reserves | 1 |
| `A04CY03` | Non-controlling interest | 1 |
| `A04CY04` | Public Dividend Capital | 1 |
| `A04CY05` | Revaluation reserve | 1 |
| `A04CY06` | Financial assets at FV through OCI reserve | 1 |
| `A04CY07` | Other reserves | 1 |
| `A04CY08` | Merger reserve | 1 |
| `A04CY09` | Income and expenditure reserve | 1 |

### [TAC05 SoCF](financial_statements/1_main_financial_statements.md#statement-of-cash-flows-tac05-socf): Statement of Cash Flows

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `SCF0100A` | Operating surplus/(deficit) from continuing operations | 1 | +/- |
| `SCF0100B` | Operating surplus/(deficit) of discontinued operations | 1 | +/- |
| `SCF0100` | Operating surplus/(deficit) | 1 | +/- |
| `SCF0105` | Depreciation and amortisation | 1 | + |
| `SCF0110` | Impairments and reversals | 1 | + |
| `SCF0120` | Income recognised in respect of capital donations (cash and non-cash) | 1 | - |
| `SCF0125` | Amortisation of PFI deferred income / credit | 1 | - |
| `SCF0130` | On SoFP pension liability - employer contributions paid less net charge to the SOCI | 1 | +/- |
| `SCF0135` | (Increase)/decrease in receivables | 1 | +/- |
| `SCF0140A` | (Increase)/decrease in other assets | 1 | +/- |
| `SCF0150` | (Increase)/decrease in inventories | 1 | +/- |
| `SCF0155` | Increase/(decrease) in trade and other payables | 1 | +/- |
| `SCF0160` | Increase/(decrease) in other liabilities | 1 | +/- |
| `SCF0165` | Increase/(decrease) in provisions | 1 | +/- |
| `CFS0010` | Movements in charitable fund working capital | 1 | +/- |
| `SCF0170` | Corporation tax (paid) / received | 1 | +/- |
| `SCF0175A` | Movements in operating cash flows of discontinued operations | 1 | +/- |
| `CFS0020` | NHS charitable funds: other movements in operating cash flows | 1 | +/- |
| `SCF0175B` | Other movements in operating cash flows | 1 | +/- |
| `SCF0180` | Net cash generated from / (used in) operations | 1 | +/- |
| `SCF0185` | Interest received | 1 | + |
| `SCF0190` | Purchase of financial assets / investments | 1 | - |
| `SCF0195` | Proceeds from sales / settlements of financial assets / investments | 1 | + |
| `SCF0200` | Purchase of intangible assets | 1 | - |
| `SCF0205` | Proceeds from sales of intangible assets | 1 | + |
| `SCF0210` | Purchase of property, plant and equipment and investment property | 1 | - |
| `SCF0215` | Proceeds from sales of property, plant and equipment and investment property | 1 | + |
| `SCF0216A` | Initial direct costs or up front payments in respect of new right of use assets (lessee) | 1 | - |
| `SCF0216B` | Receipt of cash lease incentives (lessee) | 1 | + |
| `SCF0216C` | Lease termination fees paid (lessee) | 1 | - |
| `SCF0220` | Receipt of cash donations to purchase capital assets | 1 | + |
| `SCF0226` | Prepayment of PFI capital contributions (cash payments) | 1 | - |
| `SCF0227` | Finance lease receipts (principal and interest) | 1 | + |
| `CFS0030` | NHS charitable funds: net cash flows from investing activities | 1 | +/- |
| `SCF0235A` | Cash flows attributable to investing activities of discontinued operations | 1 | +/- |
| `SCF0230` | Cash movement from acquisitions of business units and subsidiaries (not absorption transfers) | 1 | +/- |
| `SCF0235` | Cash movement from disposals of business units and subsidiaries (not absorption transfers) | 1 | +/- |
| `SCF0240` | Net cash generated from/(used in) investing activities | 1 | +/- |
| `SCF0245` | Public dividend capital received | 1 | + |
| `SCF0250` | Public dividend capital repaid | 1 | - |
| `CFS1000` | Movement in loans from the Department of Health and Social Care | 1 | +/- |
| `CFS1010` | Movement in other loans | 1 | +/- |
| `SCF0275` | Other capital receipts | 1 | + |
| `SCF0280` | Capital element of lease liability repayments | 1 | - |
| `SCF0285` | Capital element of PFI, LIFT and other service concession payments | 1 | - |
| `SCF0290A` | Interest on DHSC loans | 1 | - |
| `SCF0290C` | Interest on other loans | 1 | - |
| `SCF0290B` | Other interest (e.g. overdrafts) | 1 | - |
| `SCF0295` | Interest element of lease liability repayments | 1 | - |
| `SCF0300` | Interest element of PFI, LIFT and other service concession obligations | 1 | - |
| `SCF0305` | PDC dividend (paid)/refunded | 1 | +/- |
| `SCF0310A` | Cash flows attributable to financing activities of discontinued operations | 1 | +/- |
| `CFS0040` | NHS charitable funds: net cash flows from financing activities | 1 | +/- |
| `SCF0310` | Cash flows from (used in) other financing activities | 1 | +/- |
| `SCF0315` | Net cash generated from/(used in) financing activities | 1 | +/- |
| `SCF0320` | Increase/(decrease) in cash and cash equivalents | 1 | +/- |
| `SCF0325A` | Cash and cash equivalents at 1 April - brought forward | 1 | +/- |
| `SCF0325B` | Prior period adjustments | 1 | +/- |
| `SCF0325` | Cash and cash equivalents at 1 April - restated | 1 | +/- |
| `SCF0345` | Cash and cash equivalents at start of period for new FTs | 1 | +/- |
| `SCF0350` | Cash and cash equivalents transferred by absorption | 1 | +/- |
| `SCF0115` | Unrealised gains/(losses) on foreign exchange | 1 | +/- |
| `SCF0340` | Cash transferred to NHS foundation trust upon authorisation as FT | 1 | +/- |
| `SCF0355` | Cash and cash equivalents at 31 March | 1 | +/- |

## Notes on income

### [TAC06 Op Inc 1](financial_statements/2_income.md#operating-income-from-patient-care-tac06-op-inc-1): Operating income from patient care

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `INC0197` | Aligned payment & incentive (API) income - Variable (based on activity) | 1 | + |
| `INC0198` | Aligned payment & incentive (API) income - Fixed (not variable based on activity) | 1 | + |
| `INC0200` | High cost drugs income from commissioners | 1 | + |
| `INC0210` | Other NHS clinical income | 1 | + |
| `INC0231` | Mental health services: Aligned payment & incentive (API) income | 1 | + |
| `INC0235` | Services delivered as part of a mental health collaborative | 1 | + |
| `INC0236` | Income for commissioning services from other providers as a mental health collaborative lead provider | 1 | + |
| `INC0240` | Clinical partnerships providing mandatory services (including S75 agreements) | 1 | + |
| `INC0250` | Clinical income for the secondary commissioning of mandatory services | 1 | + |
| `INC0260` | Other clinical income from mandatory services | 1 | + |
| `INC0270` | A&E income | 1 | + |
| `INC0280` | PTS income | 1 | + |
| `INC0290` | Other income | 1 | + |
| `INC0302` | Community services: Aligned payment & incentive (API) income | 1 | + |
| `INC0310` | Income from other sources (e.g. local authorities) | 1 | + |
| `INC0330` | Private patient income | 1 | + |
| `INC0332` | Pay award central funding | 1 | + |
| `INC0333` | Additional pension contribution central funding | 1 | + |
| `INC0340` | Other clinical income | 1 | + |
| `INC0350` | Total income from patient care activities | 1 | + |
| `INC1100` | NHS England (including central pay award funding) | 2 | + |
| `INC1115` | Integrated care boards | 2 | + |
| `INC1120` | NHS foundation trusts | 2 | + |
| `INC1130` | NHS trusts | 2 | + |
| `INC1140` | Local authorities | 2 | + |
| `INC1150` | Department of Health and Social Care | 2 | + |
| `INC1160` | NHS other (including UKHSA & MHRA) | 2 | + |
| `INC1170` | Non NHS: private patients | 2 | + |
| `INC1180` | Non NHS: overseas patients (non-reciprocal, chargeable to patient) | 2 | + |
| `INC1190` | Injury cost recovery scheme | 2 | + |
| `INC1200` | Non NHS: other | 2 | + |
| `INC1220` | Total income from patient care activities | 2 | + |
| `OPP0001` | Related to continuing operations | 2 | + |
| `OPP0002` | Related to discontinued operations | 2 | + |
| `OPP0010` | Income recognised this year | 3 | + |
| `OPP0020` | Cash payments received in-year (relating to invoices raised in current and previous years) | 3 | + |
| `OPP0030` | Amounts added to allowance for impairment of receivables (relating to invoices raised in current and prior years) | 3 | + |
| `OPP0040` | Amounts written off in-year (relating to invoices raised in current and previous years) | 3 | + |

### [TAC07 Op Inc 2](financial_statements/2_income.md#other-operating-income-tac07-op-inc-2): Other operating income

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `INC1230A` | Research and development (IFRS 15) | 1 | + |
| `INC1240A` | Education and training (excluding notional apprenticeship levy income) | 1 | + |
| `INC1280A` | Non-patient care services to other bodies | 1 | + |
| `INC1320` | Income in respect of employee benefits accounted on a gross basis | 1 | + |
| `INC1350` | Other (recognised in accordance with IFRS 15) | 1 | + |
| `INC1230B` | Research and development (non-IFRS 15 e.g. IAS 20) | 1 | + |
| `INC1240B` | Education and training - notional income from apprenticeship fund | 1 | + |
| `INC1250A` | Donations/grants of physical assets (non-cash) - received from NHS charities | 1 | + |
| `INC1250B` | Donations/grants of physical assets (non-cash) - received from other bodies (including independent charities) | 1 | + |
| `INC1250C` | Peppercorn leased assets recognised | 1 | + |
| `INC1260A` | Cash donations for the purchase of capital assets - received from NHS charities | 1 | + |
| `INC1260B` | Cash donations for the purchase of capital assets - received from other bodies (including independent charities) | 1 | + |
| `INC1260C` | Cash grants for the purchase of capital assets - received from other bodies | 1 | + |
| `INC1270A` | Charitable and other contributions to expenditure - received from NHS charities | 1 | + |
| `INC1270B` | Charitable and other contributions to expenditure - received from other bodies (including independent charities) | 1 | + |
| `INC1300` | Support from DHSC for mergers | 1 | + |
| `INC1330A` | Finance leases - variable lease receipts (previously contingent rent) | 1 | + |
| `INC1340A` | Operating leases - minimum lease receipts | 1 | + |
| `INC1340B` | Operating leases - variable lease receipts | 1 | + |
| `INC1345` | Insurance contracts (IFRS 17) - insurance revenue | 1 | + |
| `INC1346` | Reinsurance contracts (IFRS 17) - amounts recovered from reinsurer | 1 | + |
| `INC1355A` | Amortisation of PFI deferred income / credits | 1 | + |
| `OPO0010` | Charitable fund incoming resources | 1 | + |
| `INC1355` | Other (recognised in accordance with standards other than IFRS 15) | 1 | + |
| `INC1360` | Total other operating income | 1 | + |
| `INC1361` | Related to continuing operations | 1 | + |
| `INC1362` | Related to discontinued operations | 1 | + |
| `INC1364` | Total income from patient care activities (from TAC06) | 1 | + |
| `INC1365` | Total operating income | 1 | + |
| `OPO0110` | Income | 3 | + |
| `OPO0120` | Full cost | 3 | - |
| `OPO0130` | Surplus / (deficit) | 3 | +/- |
| `OPO0300` | Minimum lease receipts | 4 | + |
| `OPO0310` | Variable lease receipts | 4 | + |
| `OPO0320` | Total in-year operating lease income | 4 | + |
| `OPO0330` | Income generated from owned assets | 4 | + |
| `OPO0340` | Income generated from subleased right of use assets | 4 | + |
| `OPO0350` | Future minimum lease receipts due: Not later than one year | 4 | + |
| `OPO0360` | Future minimum lease receipts due: Later than one year and not later than two years | 4 | + |
| `OPO0370` | Future minimum lease receipts due: Later than two years and not later than three years | 4 | + |
| `OPO0380` | Future minimum lease receipts due: Later than three years and not later than four years | 4 | + |
| `OPO0390` | Future minimum lease receipts due: Later than four years and not later than five years | 4 | + |
| `OPO0400` | Future minimum lease receipts due: Later than five years | 4 | + |
| `OPO0410` | Total | 4 | + |

## Notes on expenditure and staff

### [TAC08 Op Exp](financial_statements/3_expenditure_and_staff.md#operating-expenditure-tac08-op-exp): Operating expenditure

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `EXP0100` | Purchase of healthcare from NHS and DHSC group bodies (excl. expenses as a mental health collaborative lead provider) | 1 | + |
| `EXP0110` | Purchase of healthcare from non-NHS and non-DHSC group bodies (excl. expenses as a mental health collaborative lead provider) | 1 | + |
| `EXP0102` | Mental health collaboratives (lead provider) - purchase of healthcare from NHS bodies | 1 | + |
| `EXP0112` | Mental health collaboratives (lead provider) - purchase of healthcare from non-NHS bodies | 1 | + |
| `EXP0120` | Purchase of social care | 1 | + |
| `EXP0130` | Staff and executive directors costs | 1 | + |
| `EXP0140` | Non-executive directors | 1 | + |
| `EXP0380H` | Early retirements - staff costs | 1 | + |
| `EXP0380I` | Early retirements - non-staff | 1 | + |
| `EXP0350` | Redundancy costs - staff costs | 1 | + |
| `EXP0360` | Redundancy costs - non-staff | 1 | + |
| `EXP0150` | Supplies and services – clinical (excluding drugs costs) | 1 | + |
| `EXP0155` | Supplies and services – clinical: utilisation of consumables donated from DHSC group bodies for COVID response | 1 | + |
| `EXP0160` | Supplies and services - general | 1 | + |
| `EXP0170` | Drugs costs (drugs inventory consumed and purchase of non-inventory drugs) | 1 | + |
| `EXP0380A` | Inventories written down (net including drugs) | 1 | + |
| `EXP0379` | Inventories written down (consumables donated from DHSC group bodies for COVID response) | 1 | + |
| `EXP0200` | Establishment | 1 | + |
| `EXP0210` | Premises - business rates collected by local authorities | 1 | + |
| `EXP0220` | Premises - other | 1 | + |
| `EXP0230A` | Transport (business travel only) | 1 | + |
| `EXP0230B` | Transport - other (including patient travel) | 1 | + |
| `EXP0340A` | Lease expenditure - short term leases (&lt;= 12 months) | 1 | + |
| `EXP0340B` | Lease expenditure - low value assets (&lt;£5k, excluding short term leases) | 1 | + |
| `EXP0340C` | Lease expenditure - variable lease payments not included in the liability | 1 | + |
| `EXP0340D` | Lease expenditure - irrecoverable VAT (map to premises costs in accounts) | 1 | + |
| `EXP0370` | Charges to operating expenditure for on-SoFP IFRIC 12 schemes (e.g. PFI / LIFT) on IFRS basis | 1 | + |
| `EXP0375` | Charges to operating expenditure for off-SoFP PFI / LIFT schemes | 1 | + |
| `EXP0380J` | Car parking and security | 1 | + |
| `EXP0380K` | Hospitality | 1 | + |
| `EXP0240` | Depreciation | 1 | + |
| `EXP0250` | Amortisation | 1 | + |
| `EXP0260` | Impairments net of (reversals) | 1 | +/- |
| `EXP0270A` | Movement in credit loss allowance: contract receivables/assets | 1 | +/- |
| `EXP0270C` | Movement in credit loss allowance: finance lease receivables | 1 | +/- |
| `EXP0270B` | Movement in credit loss allowance: all other receivables & investments | 1 | +/- |
| `EXP0380B` | Provisions arising / released in year | 1 | +/- |
| `EXP0380C` | Change in provisions discount rate | 1 | +/- |
| `EXP0290A` | Clinical negligence - amounts payable to NHS Resolution (premium) | 1 | + |
| `EXP0290B` | Clinical negligence - excesses payable and premiums due to alternative insurers | 1 | + |
| `EXP0380G` | Insurance (premiums paid as a policy holder, excluding reinsurance) | 1 | + |
| `EXP0345` | Insurance contracts (IFRS 17) - insurance expenses (excluding financing) | 1 | + |
| `EXP0346` | Reinsurance contracts (IFRS 17) - allocation of reinsurance premiums paid | 1 | + |
| `EXP0300` | Research and development - staff costs | 1 | + |
| `EXP0310` | Research and development - non-staff | 1 | + |
| `EXP0320` | Education and training - staff costs | 1 | + |
| `EXP0330A` | Education and training - non-staff | 1 | + |
| `EXP0330B` | Education and training - notional expenditure funded from apprenticeship fund | 1 | + |
| `EXP0190` | Consultancy | 1 | + |
| `EXP0280A` | Audit services - statutory audit | 1 | + |
| `EXP0280B` | Other auditor remuneration (payable to external auditor only) | 1 | + |
| `OPX0010` | Charitable fund audit | 1 | + |
| `EXP0380D` | Internal audit - staff costs | 1 | + |
| `EXP0380E` | Internal audit - non-staff | 1 | + |
| `EXP0380F` | Legal fees | 1 | + |
| `EXP0380L` | Other losses and special payments - staff costs | 1 | + |
| `EXP0380M` | Other losses and special payments - non-staff | 1 | + |
| `EXP0380N` | Grossing up consortium arrangements | 1 | + |
| `EXP0380O` | Other services (e.g. external payroll) | 1 | + |
| `OPX0020` | Other NHS charitable fund resources expended | 1 | + |
| `EXP0380Z` | Other | 1 | + |
| `EXP0390` | Total operating expenditure | 1 | + |
| `OPX0030` | Related to continuing operations | 1 | + |
| `OPX0040` | Related to discontinued operations | 1 | + |
| `OPX0050` | 1. The auditing of accounts of any associate of the Trust | 2 | + |
| `OPX0060` | 2. Audit-related assurance services | 2 | + |
| `OPX0070` | 3. Taxation compliance services | 2 | + |
| `OPX0080` | 4. All taxation advisory services not falling within item 3 above | 2 | + |
| `OPX0090` | 5. internal audit services (only those payable to the external auditor) | 2 | + |
| `OPX0100` | 6. All assurance services not falling within items 1 to 5 | 2 | + |
| `OPX0110` | 7. Corporate finance transaction services not falling within items 1 to 6 above | 2 | + |
| `OPX0120` | 8. All other non-audit services not falling within items 2 to 7 above | 2 | + |
| `OPX0130` | Other auditor remuneration paid to the external auditor is analysed as follows: TOTAL | 2 | + |
| `OPX0140` | Limitation on auditor's liability | 3 | + |

### [TAC09 Staff](financial_statements/3_expenditure_and_staff.md#staff-costs-and-numbers-tac09-staff): Staff costs and numbers

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `STA0230` | Salaries and wages | 2 | + |
| `STA0240` | Social security costs | 2 | + |
| `STA0245` | Apprenticeship levy | 2 | + |
| `STA0250` | Pension cost - employer contributions to NHS pension scheme | 2 | + |
| `STA0250A` | Pension cost - employer contributions paid by NHSE on provider's behalf | 2 | + |
| `STA0260` | Pension cost - other | 2 | + |
| `STA0270` | Other post employment benefits | 2 | + |
| `STA0280` | Other employment benefits | 2 | + |
| `STA0290` | Termination benefits | 2 | + |
| `STA0300` | Temporary staff - external bank | 2 | + |
| `STA0310` | Temporary staff - agency/contract staff | 2 | + |
| `STA0320` | NHS charitable funds staff | 2 | + |
| `STA0330` | Total gross staff costs | 2 | + |
| `STA0340` | Recoveries from DHSC Group bodies in respect of staff cost netted off expenditure | 2 | - |
| `STA0350` | Recoveries from other bodies in respect of staff cost netted off expenditure | 2 | - |
| `STA0360` | Total staff costs | 2 | + |
| `STA0365` | Costs capitalised as part of assets | 2 | + |
| `STA0366` | Total employee benefits excl. capitalised costs | 2 | + |
| `STA0370` | Medical and dental | 3 | + |
| `STA0380` | Ambulance staff | 3 | + |
| `STA0390` | Administration and estates | 3 | + |
| `STA0400` | Healthcare assistants and other support staff | 3 | + |
| `STA0410` | Nursing, midwifery and health visiting staff | 3 | + |
| `STA0420` | Nursing, midwifery and health visiting learners | 3 | + |
| `STA0430` | Scientific, therapeutic and technical staff | 3 | + |
| `STA0440` | Healthcare science staff | 3 | + |
| `STA0450` | Social care staff | 3 | + |
| `STA0480` | Other | 3 | + |
| `STA0490` | Total average numbers | 3 | + |
| `STA0500` | Number of employees (WTE) engaged on capital projects | 3 | + |
| `STA0510` | No of early retirements on the grounds of ill-health | 5 | + |
| `STA0520` | Value of early retirements on the grounds of ill-health | 5 | + |
| `STA0530` | Total days lost in calendar year | 6 | + |
| `STA0540` | Average WTEs for calendar year | 6 | + |
| `STA0550` | Average working days lost (per WTE) | 6 | + |
| `STA0560` | &lt;£10,000 | 7 | + |
| `STA0570` | £10,000 - £25,000 | 7 | + |
| `STA0580` | £25,001 - £50,000 | 7 | + |
| `STA0590` | £50,001 - £100,000 | 7 | + |
| `STA0600` | £100,001 - £150,000 | 7 | + |
| `STA0610` | £150,001 - £200,000 | 7 | + |
| `STA0620` | >£200,000 | 7 | + |
| `STA0630` | Exit package cost band (including any special payment element): Total | 7 | + |
| `STA0720` | Voluntary redundancies including early retirement contractual costs | 9 | + |
| `STA0730` | Mutually agreed resignations (MARS) contractual costs | 9 | + |
| `STA0740` | Early retirements in the efficiency of the service contractual costs | 9 | + |
| `STA0750` | Contractual payments in lieu of notice | 9 | + |
| `STA0760` | Exit payments following employment tribunals or court orders | 9 | + |
| `STA0770` | Non-contractual payments requiring HMT / DHSC approval (special severance payments) | 9 | + |
| `STA0780` | Total | 9 | + |
| `STA0790` | Non-contractual payments requiring HMT / DHSC approval made to individuals where the payment value was more than 12 months’ of their annual salary | 9 | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A09CY01` | Total | 2 |
| `A09CY01P` | Permanent | 2 |
| `A09CY01O` | Other | 2 |
| `A09CY01` | Total (number) | 3 |
| `A09CY01P` | Permanent (number) | 3 |
| `A09CY01O` | Other (number) | 3 |
| `A09CY14` | amount | 5 |
| `A09CY15` | amount (number) | 5 |
| `A09CY17` | Number of compulsory redundancies (number) | 7 |
| `A09CY18` | Cost of compulsory redundancies | 7 |
| `A09CY19` | Number of other departures agreed (number) | 7 |
| `A09CY20` | Cost of other departures agreed | 7 |
| `A09CY21` | Total number of exit packages (number) | 7 |
| `A09CY22` | Total cost of exit packages | 7 |
| `A09CY23` | Number of departures where special payments have been made (number) | 7 |
| `A09CY24` | Cost of special payment element included in exit packages | 7 |
| `A09CY25` | Payments agreed (number) | 9 |
| `A09CY26` | Total value of agreements | 9 |

## Notes on finance costs, gains and impairments

### [TAC11 Finance & other](financial_statements/4_finance_costs_gains_and_impairments.md#finance-income-finance-costs-other-gains-and-losses-tac11-finance--other): Finance income, finance costs, other gains and losses

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `FIN0010` | Interest on bank accounts | 1 | + |
| `FIN0030` | Interest income on finance leases | 1 | + |
| `FIN0040` | Interest on other investments / financial assets | 1 | + |
| `FIN0050` | NHS charitable fund investment income | 1 | + |
| `FIN0060` | Other | 1 | + |
| `FIN0070` | Total finance revenue | 1 | + |
| `SCI1210` | Capital loans | 2 | + |
| `SCI1220` | Revenue support / working capital loans | 2 | + |
| `SCI1240` | Interest on other loans | 2 | + |
| `SCI1250` | Interest on bank overdrafts | 2 | + |
| `SCI1260` | Interest on lease obligations | 2 | + |
| `SCI1270` | Interest on the late payment of commercial debt | 2 | + |
| `SCI1280` | Main finance costs | 2 | + |
| `SCI1290` | Contingent finance costs (should be nil on an IFRS 16 basis) | 2 | + |
| `SCI1295` | Remeasurement of PFI / other service concession liability resulting from change in index or rate | 2 | +/- |
| `FIN0080` | Total interest expense | 2 | + |
| `SCI1320` | Unwinding of discount on provisions | 2 | +/- |
| `SCI1325` | Insurance contract net finance expenses | 2 | +/- |
| `SCI1326` | Reinsurance contract net finance expenses | 2 | +/- |
| `SCI1330` | Other finance costs | 2 | + |
| `SCI1340` | Total finance expenditure | 2 | + |
| `FIN0089` | Total liability accruing in year under this legislation as a result of late payments | 3 | + |
| `FIN0090` | Amounts actually paid and included within other interest arising from claims made under this legislation | 3 | + |
| `FIN0100` | Compensation paid to cover debt recovery costs under this legislation | 3 | + |
| `SCI1100A` | Gains on disposal of property, plant and equipment (sale) | 4 | + |
| `SCI1100B` | Gains on disposal of PPE from creation of a finance lease (lessor) | 4 | + |
| `SCI1110` | Gains on disposal of intangible assets (sale) | 4 | + |
| `SCI1115A` | Gains on disposal of right of use assets (creation of a sublease) | 4 | + |
| `SCI1115B` | Gains on disposal of right of use assets (lease termination - lessee) | 4 | + |
| `SCI1120` | Gains on disposal of investment properties (sale) | 4 | + |
| `SCI1130A` | Gain on disposal of financial assets held at amortised cost | 4 | + |
| `SCI1130B` | Gain on disposal of other financial assets / investments | 4 | + |
| `SCI1140` | Gains on disposal of assets held for sale | 4 | + |
| `SCI1150B` | Losses on disposal of property, plant and equipment (sale or other derecognition) | 4 | - |
| `SCI1150C` | Losses on disposal of PPE from creation of a finance lease (lessor) | 4 | - |
| `SCI1160` | Losses on disposal of intangible assets (sale or other derecognition) | 4 | - |
| `SCI1165A` | Losses on disposal of right of use assets (creation of a sublease) | 4 | - |
| `SCI1165B` | Losses on disposal of right of use assets (lease termination - lessee) | 4 | - |
| `SCI1170` | Losses on disposal of investment properties (sale or other derecognition) | 4 | - |
| `SCI1180A` | Losses disposal of financial assets held at amortised cost | 4 | - |
| `SCI1180B` | Losses on disposal of other financial assets / investments | 4 | - |
| `SCI1190` | Losses on disposal of assets held for sale | 4 | - |
| `SCI1191` | Losses on disposal of peppercorn leased assets (new peppercorn lease as lessor, terminated peppercorn lease as lessee) | 4 | - |
| `SCI1150A` | Capital grants in kind issued | 4 | - |
| `FIN0110` | Gains / losses on disposal of charitable fund assets | 4 | +/- |
| `SCI1200` | Total gains/(losses) on disposal of assets | 4 | +/- |
| `SCI1201` | Gains/(losses) on foreign exchange | 4 | +/- |
| `SCI0220A` | Fair value gains/(losses) on investment properties | 4 | +/- |
| `SCI0220B` | Fair value gains/(losses) on financial assets / investments | 4 | +/- |
| `FIN0120` | Fair value gains/(losses) on charitable fund investments & investment properties | 4 | +/- |
| `SCI0220C` | Fair value gains/(losses) on financial liabilities | 4 | +/- |
| `SCI0220D` | Recycling gains/(losses) on disposal of financial assets mandated as FV through OCI | 4 | +/- |
| `FIN0130` | Recycling gains/(losses) on disposal of charitable fund financial assets mandated as FV through OCI | 4 | +/- |
| `FIN0133` | Gains/(losses) on remeasurement of finance lease receivables (lessor) | 4 | +/- |
| `FIN0134` | Gains/(losses) on termination of finance leases (lessor) | 4 | +/- |
| `FIN0136` | Lease liability remeasurements where NBV of the asset is nil | 4 | + |
| `FIN0135` | Loss associated with loss of controlling interest in charitable fund | 4 | - |
| `SCI1203` | Other gains/(losses) | 4 | +/- |
| `SCI1205` | Total other gains/(losses) | 4 | +/- |
| `FIN0140` | Operating income of discontinued operations | 5 | + |
| `FIN0150` | Operating expenses of discontinued operations | 5 | - |
| `FIN0160` | Gain on disposal of discontinued operations | 5 | + |
| `FIN0170` | (Loss) on disposal of discontinued operations | 5 | - |
| `FIN0180` | Corporation tax expense attributable to discontinued operations | 5 | +/- |
| `FIN0190` | Total | 5 | +/- |

### [TAC12 Impairment](financial_statements/4_finance_costs_gains_and_impairments.md#impairments-tac12-impairment): Impairments

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `IMP0010` | Loss or damage resulting from normal operations | 1 |  |
| `IMP0015` | Over specification of assets | 1 |  |
| `IMP0020` | Abandonment of assets in the course of construction | 1 |  |
| `IMP0025` | Unforeseen obsolescence | 1 |  |
| `IMP0030` | Loss as a result of a catastrophe | 1 |  |
| `IMP0035` | Other | 1 |  |
| `IMP0040` | Changes in market price | 1 |  |
| `IMP0044` | Impairments of charitable fund assets | 1 |  |
| `IMP0045` | Total impairments and (reversals) charged to operating surplus / deficit | 1 |  |
| `IMP0050` | Total net impairments charged to revaluation reserve | 1 |  |
| `IMP0055` | Total impairments and (reversals) | 1 |  |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A12CY01` | Net impairments | 1 |
| `A12CY02` | Impairments | 1 |
| `A12CY03` | Reversals | 1 |

## Notes on what the trust owns

### [TAC13 Intangibles](financial_statements/5_what_the_trust_owns.md#intangible-assets-tac13-intangibles): Intangible assets

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `INT0010` | Cost at 1 April 2025 - brought forward | 1 | + |
| `INT0040` | At start of period for new FTs | 1 | + |
| `INT0050` | Transfers by absorption | 1 | +/- |
| `INT0060` | Additions - purchased / internally generated | 1 | + |
| `INT0080` | Additions - donations of physical assets (non-cash) | 1 | + |
| `INT0090` | Additions - assets purchased from cash donations/grants | 1 | + |
| `INT0095` | Transfer of donated assets (non-cash) from consolidated charitable fund to trust | 1 | + |
| `INT0145` | Remeasurements - retranslation gains / (losses) on foreign operations | 1 | +/- |
| `INT0150` | Reclassifications | 1 | +/- |
| `INT0160` | Transfers to/from assets held for sale and assets in disposal groups | 1 | +/- |
| `INT0170` | Disposals/derecognition | 1 | - |
| `INT0180` | Transfer to FT upon authorisation | 1 | - |
| `INT0190` | Cost at 31 March 2026 | 1 | + |
| `INT0200` | Accumulated amortisation at 1 April 2025 - brought forward | 1 | + |
| `INT0230` | At start of period for new FTs | 1 | + |
| `INT0240` | Transfers by absorption | 1 | +/- |
| `INT0250` | Provided during the year | 1 | + |
| `INT0255` | Transfer of donated assets (non-cash) from consolidated charitable fund to trust | 1 | - |
| `INT0260` | Impairments charged to operating expenses | 1 | + |
| `INT0280` | Reversal of impairments credited to operating expenses | 1 | - |
| `INT0305` | Remeasurements - retranslation gains / (losses) on foreign operations | 1 | +/- |
| `INT0310` | Reclassifications | 1 | +/- |
| `INT0320` | Transfers to/from assets held for sale and assets in disposal groups | 1 | +/- |
| `INT0330` | Disposals/derecognition | 1 | - |
| `INT0340` | Transfer to FT upon authorisation | 1 | - |
| `INT0350` | Accumulated amortisation at 31 March 2026 | 1 | + |
| `INT0360` | Net book value at 31 March 2026 | 1 | + |
| `INT0020` | Prior period adjustment | 3 (prior year) | +/- |
| `INT0030` | Valuation / gross cost at 1 April 2024 - restated | 3 (prior year) | + |
| `INT0100` | Impairments charged to operating expenses | 3 (prior year) | - |
| `INT0110` | Impairments charged to the revaluation reserve | 3 (prior year) | - |
| `INT0120` | Reversal of impairments credited to operating expenses | 3 (prior year) | + |
| `INT0130` | Reversal of impairments credited to the revaluation reserve | 3 (prior year) | + |
| `INT0140` | Revaluations | 3 (prior year) | +/- |
| `INT0210` | Prior period adjustment | 3 (prior year) | +/- |
| `INT0220` | Accumulated amortisation at 1 April 2024 - restated | 3 (prior year) | + |
| `INT0270` | Impairments charged to the revaluation reserve | 3 (prior year) | + |
| `INT0290` | Reversal of impairments credited to the revaluation reserve | 3 (prior year) | - |
| `INT0300` | Revaluations | 3 (prior year) | +/- |
| `INT0390` | Information technology | 6 | + |
| `INT0400` | Development expenditure | 6 | + |
| `INT0410` | Websites | 6 | + |
| `INT0430` | Software licences | 6 | + |
| `INT0440` | Licences & trademarks | 6 | + |
| `INT0450` | Patents | 6 | + |
| `INT0460` | Other (purchased) | 6 | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A13CY01` | Total | 1 |
| `A13CY02` | Software licences | 1 |
| `A13CY03` | Licences & trademarks | 1 |
| `A13CY04` | Patents | 1 |
| `A13CY05` | IT (internally generated and 3rd party) | 1 |
| `A13CY06` | Development expenditure | 1 |
| `A13CY07` | Goodwill | 1 |
| `A13CY08` | Websites | 1 |
| `A13CY09` | Intangible assets under construction | 1 |
| `A13CY10` | Other (purchased) | 1 |
| `A13CY11` | Charitable fund intangible assets | 1 |
| `A13CY15` | Min life (years) | 6 |
| `A13CY16` | Max life (years) | 6 |

### [TAC14 PPE](financial_statements/5_what_the_trust_owns.md#property-plant-and-equipment-tac14-ppe): Property, plant and equipment

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `PPE0010` | Valuation / gross cost at 1 April 2025 - brought forward | 1 | + |
| `PPE0040` | At start of period for new FTs | 1 | + |
| `PPE0050` | Transfers by absorption | 1 | +/- |
| `PPE0060` | Additions - purchased (including capital lifecycle additions) | 1 | + |
| `PPE0070` | Additions - IFRIC 12 scheme assets (excluding lifecycle) | 1 | + |
| `PPE0080` | Additions - donations of physical assets (non-cash) | 1 | + |
| `PPE0090` | Additions - assets purchased from cash donations/grants | 1 | + |
| `PPE0095` | Transfer of donated assets (non-cash) from consolidated charitable fund to trust | 1 | + |
| `PPE0096` | Additions - assets re-recognised at the end of an intra-government finance lease (trust was lessor) | 1 | + |
| `PPE0097` | Additions - assets re-recognised at the end of an external to government finance lease (trust was lessor) | 1 | + |
| `PPE0100` | Impairments charged to operating expenses | 1 | - |
| `PPE0110` | Impairments charged to the revaluation reserve | 1 | - |
| `PPE0120` | Reversal of impairments credited to operating expenses | 1 | + |
| `PPE0130` | Reversal of impairments credited to the revaluation reserve | 1 | + |
| `PPE0140` | Revaluations | 1 | +/- |
| `PPE0145` | Remeasurements - retranslation gains / (losses) on foreign operations | 1 | +/- |
| `PPE0150` | Reclassifications | 1 | +/- |
| `PPE0160` | Transfers to/from assets held for sale and assets in disposal groups | 1 | +/- |
| `PPE0170` | Disposals/derecognition | 1 | - |
| `PPE0172` | Disposals - new finance lease (lessor) | 1 | - |
| `PPE0151` | Reclassifications from RoU assets where ownership has transferred | 1 | + |
| `PPE0180` | Transfer to FT upon authorisation | 1 | - |
| `PPE0190` | Valuation/gross cost at 31 March 2026 | 1 | + |
| `PPE0200` | Accumulated depreciation at 1 April 2025 - brought forward | 1 | + |
| `PPE0230` | At start of period for new FTs | 1 | + |
| `PPE0240` | Transfers by absorption | 1 | +/- |
| `PPE0250` | Provided during the year | 1 | + |
| `PPE0255` | Transfer of donated assets (non-cash) from consolidated charitable fund to trust | 1 | - |
| `PPE0260` | Impairments charged to operating expenses | 1 | + |
| `PPE0270` | Impairments charged to the revaluation reserve | 1 | + |
| `PPE0280` | Reversal of impairments credited to operating expenses | 1 | - |
| `PPE0290` | Reversal of impairments credited to the revaluation reserve | 1 | - |
| `PPE0300` | Revaluations | 1 | +/- |
| `PPE0305` | Remeasurements - retranslation gains / (losses) on foreign operations | 1 | +/- |
| `PPE0310` | Reclassifications | 1 | +/- |
| `PPE0320` | Transfers to/from assets held for sale and assets in disposal groups | 1 | +/- |
| `PPE0330` | Disposals/derecognition | 1 | - |
| `PPE0332` | Disposals - new finance lease (lessor) | 1 | - |
| `PPE0311` | Reclassifications from RoU assets where ownership has transferred | 1 | + |
| `PPE0340` | Transfer to FT upon authorisation | 1 | - |
| `PPE0350` | Accumulated depreciation at 31 March 2026 | 1 | + |
| `PPE0020` | Prior period adjustment | 3 (prior year) | +/- |
| `PPE0030` | Valuation / gross cost at 1 April 2024 - restated | 3 (prior year) | + |
| `ROU0145` | Remeasurements - retranslation gains / (losses) on foreign operations | 3 (prior year) | +/- |
| `PPE0210` | Prior period adjustment | 3 (prior year) | +/- |
| `PPE0220` | Accumulated depreciation at 1 April 2024 - restated | 3 (prior year) | + |
| `PPE0360` | Owned - purchased | 4 | + |
| `PPE0380` | On-SoFP PFI contracts and other service concession arrangements | 4 | + |
| `PPE0390` | Off-SoFP PFI residual interests | 4 | + |
| `PPE0410` | Owned - donated / granted | 4 | + |
| `PPE0420` | NBV total at 31 March 2026 | 4 | + |
| `PPE0490` | Land | 10 | + |
| `PPE0500` | Buildings excluding dwellings | 10 | + |
| `PPE0510` | Dwellings | 10 | + |
| `PPE0520` | Plant & machinery | 10 | + |
| `PPE0530` | Transport equipment | 10 | + |
| `PPE0540` | Information technology | 10 | + |
| `PPE0550` | Furniture & fittings | 10 | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A14CY01` | Total | 1 |
| `A14CY02` | Land | 1 |
| `A14CY03` | Buildings excluding dwellings | 1 |
| `A14CY04` | Dwellings | 1 |
| `A14CY05` | Assets under construction and payments on account | 1 |
| `A14CY06` | Plant & machinery | 1 |
| `A14CY07` | Transport equipment | 1 |
| `A14CY08` | Information technology | 1 |
| `A14CY09` | Furniture & fittings | 1 |
| `A14CY10` | Charitable fund PPE assets | 1 |
| `A14CY01` | Total | 4 |
| `A14CY02` | Land | 4 |
| `A14CY03` | Buildings excluding dwellings | 4 |
| `A14CY04` | Dwellings | 4 |
| `A14CY05` | Assets under construction and payments on account | 4 |
| `A14CY06` | Plant & machinery | 4 |
| `A14CY07` | Transport equipment | 4 |
| `A14CY08` | Information technology | 4 |
| `A14CY09` | Furniture & fittings | 4 |
| `A14CY10` | Charitable fund PPE assets | 4 |
| `A14CY15` | Min life (years) | 10 |
| `A14CY16` | Max life (years) | 10 |

### [TAC14A RoU Assets](financial_statements/5_what_the_trust_owns.md#right-of-use-assets-tac14a-rou-assets): Right of use assets

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `ROU0010` | Valuation / gross cost at 1 April 2025 - brought forward | 1 | + |
| `ROU0040` | At start of period for new FTs | 1 | + |
| `ROU0050` | Transfers by absorption | 1 | +/- |
| `ROU0070` | Additions - lease liability | 1 | + |
| `ROU0071` | Additions - up front lease payments (before or on commencement) | 1 | + |
| `ROU0072` | Additions - initial direct costs of obtaining a lease | 1 | + |
| `ROU0073` | Additions - cash lease incentives (reduce the RoU addition value) | 1 | - |
| `ROU0080` | Additions - peppercorn leases | 1 | + |
| `ROU0081` | Re-recognition of RoU asset at end of sublease - intra-gov sublease | 1 | + |
| `ROU0082` | Re-recognition of RoU asset at end of sublease - ext to gov sublease | 1 | + |
| `ROU0096` | Remeasurements of the lease liability | 1 | +/- |
| `ROU0097` | Dilapidation provisions arising (capitalised in RoU asset) | 1 | + |
| `ROU0098` | Dilapidation provisions reversed unused | 1 | - |
| `ROU0099` | Dilapidation provisions - change in discount rate | 1 | +/- |
| `ROU0100` | Impairments charged to operating expenses | 1 | - |
| `ROU0110` | Impairments charged to the revaluation reserve | 1 | - |
| `ROU0120` | Reversal of impairments credited to operating expenses | 1 | + |
| `ROU0130` | Reversal of impairments credited to the revaluation reserve | 1 | + |
| `ROU0140` | Revaluations | 1 | +/- |
| `ROU0145` | Remeasurements - retranslation gains / (losses) on foreign operations | 1 | +/- |
| `ROU0150` | Reclassifications | 1 | +/- |
| `ROU0171` | Disposals/derecognition - lease termination | 1 | - |
| `ROU0172` | Disposals/derecognition - peppercorn lease termination | 1 | - |
| `ROU0173` | Disposals/derecognition - new sublease (leased to intra-government body) | 1 | - |
| `ROU0174` | Disposals/derecognition - new sublease (leased to external to government) | 1 | - |
| `ROU0175` | Disposals/derecognition - new peppercorn sublease (intra-government) | 1 | - |
| `ROU0176` | Disposals/derecognition - new peppercorn sublease (ext to government) | 1 | - |
| `ROU0151` | Reclassifications to PPE where ownership has transferred | 1 | - |
| `ROU0180` | Transfer to FT upon authorisation | 1 | - |
| `ROU0190` | Valuation/gross cost at 31 March 2026 | 1 | + |
| `ROU0200` | Accumulated depreciation at 1 April 2025 - brought forward | 1 | + |
| `ROU0230` | At start of period for new FTs | 1 | + |
| `ROU0240` | Transfers by absorption | 1 | +/- |
| `ROU0250` | Provided during the year - right of use asset | 1 | + |
| `ROU0251` | Provided during the year - peppercorn leased asset | 1 | + |
| `ROU0260` | Impairments charged to operating expenses | 1 | + |
| `ROU0270` | Impairments charged to the revaluation reserve | 1 | + |
| `ROU0280` | Reversal of impairments credited to operating expenses | 1 | - |
| `ROU0290` | Reversal of impairments credited to the revaluation reserve | 1 | - |
| `ROU0300` | Revaluations | 1 | +/- |
| `ROU0305` | Remeasurements - retranslation gains / (losses) on foreign operations | 1 | +/- |
| `ROU0310` | Reclassifications | 1 | +/- |
| `ROU0331` | Disposals/derecognition - lease termination | 1 | - |
| `ROU0332` | Disposals/derecognition - peppercorn lease termination | 1 | - |
| `ROU0333` | Disposals/derecognition - new sublease (leased to intra-government body) | 1 | - |
| `ROU0334` | Disposals/derecognition - new sublease (leased to external to government) | 1 | - |
| `ROU0335` | Disposals/derecognition - new peppercorn sublease (intra-government) | 1 | - |
| `ROU0336` | Disposals/derecognition - new peppercorn sublease (ext to government) | 1 | - |
| `ROU0311` | Reclassifications to PPE where ownership has transferred | 1 | - |
| `ROU0340` | Transfer to FT upon authorisation | 1 | - |
| `ROU0350` | Accumulated depreciation at 31 March 2026 | 1 | + |
| `ROU0360` | Net book value at 31 March 2026 | 1 | + |
| `ROU0361` | Leased from other NHS providers | 1 | + |
| `ROU0362` | Leased from other DHSC group bodies | 1 | + |
| `ROU0020` | Prior period adjustment | TAC14X (prior year) | +/- |
| `ROU0030` | Valuation / gross cost at 1 April 2024 - restated | TAC14X (prior year) | + |
| `ROU0210` | Prior period adjustment | TAC14X (prior year) | +/- |
| `ROU0220` | Accumulated depreciation at 1 April 2024 - restated | TAC14X (prior year) | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A14ACY01` | Total | 1 |
| `A14ACY02` | Property (land and buildings) | 1 |
| `A14ACY03` | Plant & machinery | 1 |
| `A14ACY04` | Transport equipment | 1 |
| `A14ACY05` | Information technology | 1 |
| `A14ACY06` | Furniture & fittings | 1 |
| `A14ACY07` | Intangible assets | 1 |
| `A14ACY08` | Charitable fund RoU assets | 1 |
| `A14ACY13` | Of which: leased from DHSC group bodies | 1 |

### [TAC14X RoU Assets PY](financial_statements/5_what_the_trust_owns.md#right-of-use-assets-prior-year-tac14x-rou-assets-py): Right of use assets, prior year

The same codes as `TAC14A RoU Assets`, for the prior year.

### [TAC15 Investments & groups](financial_statements/5_what_the_trust_owns.md#investments-tac15-investments--groups): Investments

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `IGR0010` | Carrying value at 1 April | 1 | + |
| `IGR0020` | Prior period adjustments | 1 | +/- |
| `IGR0030` | Carrying value at 1 April - restated | 1 | + |
| `IGR0040` | At start of period for new FTs | 1 | + |
| `IGR0050` | Transfers by absorption | 1 | + |
| `IGR0060` | Additions | 1 | + |
| `IGR0062` | Remeasurements of the lease liability | 1 | +/- |
| `IGR0065` | Capitalised dilapidation provisions | 1 | +/- |
| `IGR0080` | Fair value gains [taken to I&E] | 1 | + |
| `IGR0090` | Fair value losses (impairment) [taken to I&E] | 1 | - |
| `IGR0100` | Reclassifications to/from PPE | 1 | +/- |
| `IGR0105` | Reclassifications to/from RoU assets | 1 | +/- |
| `IGR0110` | Transfers to/from assets held for sale and assets in disposal groups | 1 | +/- |
| `IGR0120` | Disposals | 1 | - |
| `IGR0130` | Transfer to FT upon authorisation | 1 | - |
| `IGR0140` | Carrying value at 31 March | 1 | + |
| `IGR0190` | Carrying value at 1 April | 2 | + |
| `IGR0200` | Prior period adjustments | 2 | +/- |
| `IGR0210` | Carrying value at 1 April - restated | 2 | + |
| `IGR0220` | At start of period for new FTs | 2 | + |
| `IGR0230` | Transfers by absorption | 2 | + |
| `IGR0240` | Additions | 2 | + |
| `IGR0250` | Share of profit/(loss) | 2 | +/- |
| `IGR0260` | Impairments | 2 | - |
| `IGR0270` | Reversal of impairment | 2 | + |
| `IGR0280` | Transfers to/from assets held for sale and assets in disposal groups | 2 | +/- |
| `IGR0290` | Disbursements / dividends received | 2 | - |
| `IGR0300` | Disposals | 2 | - |
| `IGR0310` | Share of Other Comprehensive Income recognised by joint ventures/associates | 2 | +/- |
| `IGR0320` | Other equity movements (translation gains/losses) | 2 | +/- |
| `IGR0330` | Transfer to FT upon authorisation | 2 | - |
| `IGR0340` | Carrying value at 31 March | 2 | + |
| `IGR0350` | Carrying value at 1 April | 3 | + |
| `IGR0360` | Prior period adjustments | 3 | +/- |
| `IGR0370` | Carrying value at 1 April - restated | 3 | + |
| `IGR0380` | At start of period for new FTs | 3 | + |
| `IGR0390` | Transfers by absorption | 3 | + |
| `IGR0400` | Additions | 3 | + |
| `IGR0410` | Fair value gains [taken to I&E] (for assets held at FV through I&E) | 3 | + |
| `IGR0420` | Fair value losses [taken to I&E] (for assets held at FV through I&E) | 3 | - |
| `IGR0430` | Fair value movements [taken to OCI] (for financial assets mandated as FV through OCI) | 3 | +/- |
| `IGR0435` | Fair value movements [taken to OCI] (for equity instruments designated as FV through OCI) | 3 | +/- |
| `IGR0439` | (Increase)/decrease in credit loss allowance (stages 1 and 2) | 3 |  |
| `IGR0440` | Net impairments on credit impaired financial assets (stage 3 credit losses) | 3 |  |
| `IGR0460` | Transfers to/from assets held for sale and assets in disposal groups | 3 | +/- |
| `IGR0470` | Amortisation at the effective interest rate (assets held at amortised cost only where applicable) | 3 | +/- |
| `IGR0475` | Current portion of loans receivable transferred to current financial assets | 3 | - |
| `IGR0480` | Disposals | 3 | - |
| `IGR0490` | Transfer to FT upon authorisation | 3 | - |
| `IGR0500` | Carrying value at 31 March | 3 | + |
| `IGR0505` | Loans receivable within 12 months transferred from non-current financial assets | 4 | + |
| `IGR0510` | NLF deposits (where not considered to be cash equivalents) | 4 | + |
| `IGR0515` | Other current financial assets | 4 | + |
| `IGR0520` | Total current investments / financial assets at 31 March | 4 | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A15CY01` | Investment property | 1 |
| `A15CY01A` | RoU assets classified as investment property | 1 |
| `A15CY02` | Charitable fund investment property | 1 |
| `A15CY03` | Investments in JVs and associates outside of the WGA boundary | 2 |
| `A15CY04` | Investments in JVs and associates designated as DHSC group bodies | 2 |
| `A15CY01` | Other investment / financial assets | 3 |
| `A15CY02` | Charitable fund investments | 3 |
| `A15CY01` | Other investment / financial assets | 4 |
| `A15CY02` | Charitable fund investments | 4 |

### [TAC16 AHFS](financial_statements/5_what_the_trust_owns.md#assets-held-for-sale-tac16-ahfs): Assets held for sale

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `AHS0010` | NBV of non-current assets for sale and assets in disposal groups at 1 April 2025 - brought forward | 1 | + |
| `AHS0040` | At start of period for new FTs | 1 | + |
| `AHS0050` | Transfers by absorption | 1 | +/- |
| `AHS0060` | Plus assets classified as available for sale in the year | 1 | + |
| `AHS0065` | Assets purchased for subsequent disposal | 1 | + |
| `AHS0070` | Less assets sold in year | 1 | - |
| `AHS0080` | Less impairment of assets held for sale | 1 | - |
| `AHS0090` | Plus reversal of impairment of assets held for sale | 1 | + |
| `AHS0100` | Less assets no longer classified as held for sale, for reasons other than disposal by sale | 1 | - |
| `AHS0110` | Transfer to FT upon authorisation | 1 | - |
| `AHS0120` | NBV of non-current assets for sale and assets in disposal groups at 31 March 2026 | 1 | + |
| `AHS0020` | Prior period adjustment | 3 (prior year) | +/- |
| `AHS0030` | NBV of non-current assets for sale and assets in disposal groups at 1 April 2024 - restated | 3 (prior year) | + |
| `AHS0130` | Provisions | 4 | + |
| `AHS0140` | Trade and other payables | 4 | + |
| `AHS0150` | Other | 4 | + |
| `AHS0160` | Categorised as: Total | 4 | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A16CY01` | Total | 1 |
| `A16CY02` | Intangible assets | 1 |
| `A16CY03` | PPE: Land | 1 |
| `A16CY04` | PPE: Buildings excl. dwellings | 1 |
| `A16CY05` | PPE: Dwellings | 1 |
| `A16CY06` | PPE: Assets under construction | 1 |
| `A16CY07` | PPE: Plant & machinery | 1 |
| `A16CY08` | PPE: Transport equipment | 1 |
| `A16CY09` | PPE: Information technology | 1 |
| `A16CY10` | PPE: Furniture & fittings | 1 |
| `A16CY11` | Investment properties | 1 |
| `A16CY12` | Interests in JVs and associates | 1 |
| `A16CY13` | Other investments / financial assets | 1 |
| `A16CY14` | Charitable fund assets held for sale | 1 |

### [TAC17 Inventories](financial_statements/5_what_the_trust_owns.md#inventories-tac17-inventories): Inventories

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `INV0010` | Carrying value at 1 April 2025 - brought forward | 1 | + |
| `INV0040` | At start of period for new FTs | 1 | + |
| `INV0050` | Transfers by absorption | 1 | +/- |
| `INV0060` | Additions (purchased) | 1 | + |
| `INV0070` | Inventories consumed (recognised in expenses) | 1 | - |
| `INV0080` | Write-down of inventories recognised as an expense | 1 | - |
| `INV0090` | Reversal of any write down of inventories | 1 | + |
| `INV0100` | Transfer (to) / from inventory work in progress | 1 |  |
| `INV0110` | Other | 1 | +/- |
| `INV0115` | Movement in charitable funds inventories | 1 | +/- |
| `INV0120` | Transfer to FT upon authorisation | 1 | - |
| `INV0130` | Carrying value at 31 March 2026 | 1 | + |
| `INV0140` | Held at lower of cost and NRV | 1 | + |
| `INV0150` | Held at fair value less costs to sell | 1 | + |
| `INV0020` | Prior period adjustment | 2 (prior year) | +/- |
| `INV0030` | Carrying value at 1 April 2024 - restated | 2 (prior year) | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A17CY01` | Total | 1 |
| `A17CY02` | Drugs | 1 |
| `A17CY03` | Consumables | 1 |
| `A17CY03A` | Consumables donated from DHSC group bodies | 1 |
| `A17CY04` | Work in progress | 1 |
| `A17CY05` | Energy | 1 |
| `A17CY06` | Other | 1 |
| `A17CY07` | Charitable fund inventory | 1 |

### [TAC18 Receivables](financial_statements/5_what_the_trust_owns.md#receivables-tac18-receivables): Receivables

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `REC0001` | Current: Contract receivables (IFRS 15): invoiced | 1 | + |
| `REC0002` | Current: Contract receivables (IFRS 15): not yet invoiced / non-invoiced | 1 | + |
| `REC0005` | Current: Contract assets (IFRS 15) | 1 | + |
| `REC0020` | Current: Capital receivables (including accrued capital related income) | 1 | + |
| `REC0039` | Current: Allowance for impaired contract receivables / assets | 1 | - |
| `REC0040` | Current: Allowance for impaired other receivables | 1 | - |
| `REC0050` | Current: Deposits and advances | 1 | + |
| `REC0060` | Current: Prepayments (revenue) [non-PFI] | 1 | + |
| `REC0070` | Current: Prepayments (capital) [non-PFI] | 1 | + |
| `REC0080` | Current: PFI prepayments - capital contributions | 1 | + |
| `REC0090` | Current: PFI lifecycle prepayments (revenue) | 1 | + |
| `REC0100` | Current: PFI lifecycle prepayments (capital) | 1 | + |
| `REC0110` | Interest receivable (excludes finance lease interest) | 1 | + |
| `REC0119` | Finance lease receivables - invoiced / due but not yet paid (included in AoB) | 1 | + |
| `REC0120` | Finance lease receivables - not yet invoiced / not relating to current year (excluded from AoB) | 1 | + |
| `REC0125` | Current: Operating lease receivables | 1 | + |
| `REC0130` | PDC dividend receivable | 1 | + |
| `REC0140` | Current: VAT receivable | 1 | + |
| `REC0150` | Current: Corporation and other taxes receivable | 1 | + |
| `REC0155` | Current: Clinician pension tax provision reimbursement funding from NHSE | 1 | + |
| `REC0160` | Current: Other receivables | 1 | + |
| `REC0165` | Current: NHS charitable funds: receivables | 1 | + |
| `REC0170` | Total current receivables | 1 | + |
| `REC0171` | Non-current: Contract receivables (IFRS 15): invoiced | 1 | + |
| `REC0172` | Non-current: Contract receivables (IFRS 15): not yet invoiced / non-invoiced | 1 | + |
| `REC0175` | Non-current: Contract assets (IFRS 15) | 1 | + |
| `REC0190` | Non-current: Capital receivables (including accrued capital related income) | 1 | + |
| `REC0209` | Non-current: Allowance for impaired contract receivables / assets | 1 | - |
| `REC0210` | Non-current: Allowance for impaired other receivables | 1 | - |
| `REC0220` | Non-current: Deposits and advances | 1 | + |
| `REC0230` | Non-current: Prepayments (revenue) [non-PFI] | 1 | + |
| `REC0240` | Non-current: Prepayments (capital) [non-PFI] | 1 | + |
| `REC0250` | Non-current: PFI prepayments - capital contributions | 1 | + |
| `REC0260` | Non-current: PFI lifecycle prepayments (revenue) | 1 | + |
| `REC0270` | Non-current: PFI lifecycle prepayments (capital) | 1 | + |
| `REC0280` | Interest receivable | 1 | + |
| `REC0290` | Finance lease receivables (excluded from AoB) | 1 | + |
| `REC0295` | Non-current: Operating lease receivables | 1 | + |
| `REC0300` | Non-current: VAT receivable | 1 | + |
| `REC0310` | Non-current: Corporation and other taxes receivable | 1 | + |
| `REC0315` | Non-current: Clinician pension tax provision reimbursement funding from NHSE | 1 | + |
| `REC0320` | Non-current: Other receivables | 1 | + |
| `REC0325` | Non-current: NHS charitable funds: receivables | 1 | + |
| `REC0330` | Total non-current receivables | 1 | + |
| `REC0335` | Total receivables | 1 | + |
| `REC0340` | Of which receivable from NHS and DHSC group bodies: Current | 1 | + |
| `REC0350` | Of which receivable from NHS and DHSC group bodies: Non-current | 1 | + |
| `REC1100` | Allowance for credit losses at 1 April - brought forward | 2 | + |
| `REC1110` | Prior period adjustments | 2 | +/- |
| `REC1120` | Allowance for credit losses at 1 April - restated | 2 | + |
| `REC1130` | At start of period for new FTs | 2 | +/- |
| `REC1140` | Transfer by absorption | 2 | +/- |
| `REC1150` | New allowances arising | 2 | + |
| `REC1160` | Changes in the calculation of existing allowances | 2 | +/- |
| `REC1170` | Reversals of allowances (where receivable is collected in-year) | 2 | - |
| `REC1180` | Utilisation of allowances (where receivable is written off) | 2 | - |
| `REC1190` | Changes arising following modification of contractual cash flows | 2 | +/- |
| `REC1200` | Foreign exchange and other changes | 2 | +/- |
| `REC1210` | Transfer to FT upon authorisation | 2 | +/- |
| `REC1220` | Total allowance for credit losses at 31 March | 2 | + |
| `REC1230` | Loss / (gain) recognised in expenditure | 2 | + |
| `REC0590` | Current: Other assets | 3 | + |
| `REC0591` | Current: Insurance contract assets | 3 | + |
| `REC0592` | Current: Reinsurance contract assets | 3 | + |
| `REC0600` | Short term PFI receivable | 3 | + |
| `REC0610` | Total other current assets | 3 | + |
| `REC0620` | Net defined benefit pension scheme asset | 3 | + |
| `REC0621` | Non-current: Insurance contract assets | 3 | + |
| `REC0622` | Non-current: Reinsurance contract assets | 3 | + |
| `REC0630` | Non-current: Other assets | 3 | + |
| `REC0640` | Total other non-current assets | 3 | + |
| `REC1400` | Undiscounted future lease receipts receivable in: Not later than one year | 4 | + |
| `REC1410` | Undiscounted future lease receipts receivable in: Later than one year and not later than two years | 4 | + |
| `REC1420` | Undiscounted future lease receipts receivable in: Later than two years and not later than three years | 4 | + |
| `REC1430` | Undiscounted future lease receipts receivable in: Later than three years and not later than four years | 4 | + |
| `REC1440` | Undiscounted future lease receipts receivable in: Later than four years and not later than five years | 4 | + |
| `REC1450` | Undiscounted future lease receipts receivable in: Later than five years. | 4 | + |
| `REC1460` | Total future finance lease payments to be received | 4 | + |
| `REC1470` | Estimated value of unguaranteed residual interest | 4 | + |
| `REC1480` | Unearned interest income | 4 | - |
| `REC1490` | Allowance for uncollectable lease payments | 4 | - |
| `REC1500` | Net investment in lease (net lease receivable) | 4 | + |
| `REC1535` | Leased to other NHS providers | 4 | + |
| `REC1540` | Leased to other DHSC group bodies | 4 | + |
| `REC1250` | Finance lease receivables at 1 April 2025 - brought forward | 6 | + |
| `REC1290` | At start of period for New FTs | 6 | + |
| `REC1300` | Transfers by absorption | 6 | + |
| `REC1310` | Additions - new finance leases of assets previously held in PPE | 6 | + |
| `REC1311` | Additions - new finance subleases of previously held RoU assets | 6 | + |
| `REC1312` | Additions - finance subleases granted simultaneously with the headlease | 6 | + |
| `REC1320` | Interest arising (unwinding of discount) | 6 | + |
| `REC1330` | Remeasurements of lease receivables - taken to I&E | 6 | +/- |
| `REC1340` | Remeasurements of lease receivables - arising from movements in head lease liability passed on to sublessee | 6 | +/- |
| `REC1345` | Movement in allowances for uncollectable lease payments (amounts arising or reversed) | 6 | +/- |
| `REC1350` | Lease receipts (cash payments received) | 6 | - |
| `REC1360` | Derecognition due to lease termination | 6 | - |
| `REC1370` | Transfer to FT upon authorisation | 6 | + |
| `REC1380` | Finance lease receivables at 31 March 2026 | 6 | + |
| `REC1260` | Prior period adjustment | 7 (prior year) | +/- |
| `REC1270` | Finance lease receivables at 1 April 2024 - restated | 7 (prior year) | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A18CY01` | Total | 2 |
| `A18CY14A` | Contract receivables and contract assets due from DHSC group bodies | 2 |
| `A18CY14B` | Contract receivables and contract assets due from other bodies | 2 |
| `A18CY15A` | All other receivables due from DHSC group bodies | 2 |
| `A18CY15B` | All other receivables due from other bodies | 2 |

### [TAC19 CCE](financial_statements/5_what_the_trust_owns.md#cash-and-cash-equivalents-tac19-cce): Cash and cash equivalents

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `CCE0010` | At 1 April | 1 | + |
| `CCE0020` | Prior period adjustments | 1 | +/- |
| `CCE0030` | At 1 April (restated) | 1 | + |
| `CCE0040` | At start of period for new FTs | 1 | + |
| `CCE0050` | Transfers by absorption | 1 | + |
| `CCE0060` | Net change in year | 1 | +/- |
| `CCE0070` | Transfers to FT upon authorisation | 1 | +/- |
| `CCE0080` | At 31 March | 1 | + |
| `CCE0090` | Cash at commercial banks and in hand | 2 | + |
| `CCE0100` | Cash with the Government Banking Service | 2 | + |
| `CCE0110` | Deposits with the National Loan Fund | 2 | + |
| `CCE0120` | Other current investments | 2 | + |
| `CCE0130` | Total cash and cash equivalents as in SoFP | 2 | + |
| `CCE0140` | Bank overdrafts (GBS and commercial banks) | 2 | - |
| `CCE0150` | Drawdown in committed facility (non-DHSC) | 2 | - |
| `CCE0160` | Total cash and cash equivalents as in SoCF | 2 | +/- |
| `CCE0170` | Bank balances | 3 | + |
| `CCE0180` | Monies on deposit | 3 | + |
| `CCE0190` | Total third party assets | 3 | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A19CY01` | Cash and cash equivalents | 1 |
| `A19CY02` | Charitable funds: cash and cash equivalents | 1 |
| `A19CY01` | Cash and cash equivalents | 2 |
| `A19CY02` | Charitable funds: cash and cash equivalents | 2 |

## Notes on what the trust owes

### [TAC20 Payables](financial_statements/6_what_the_trust_owes.md#payables-and-other-liabilities-tac20-payables): Payables and other liabilities

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `PAY0010` | Current: Trade payables | 1 | + |
| `PAY0020` | Current: Capital payables (including capital accruals) | 1 | + |
| `PAY0030` | Current: Accruals (revenue costs only) | 1 | + |
| `PAY0035` | Annual leave accrual | 1 | + |
| `PAY0040` | Current: Receipts in advance (including payments on account) | 1 | + |
| `PAY0041` | Current: PFI lifecycle replacement received in advance | 1 | + |
| `PAY0050` | Social security costs | 1 | + |
| `PAY0060` | Current: VAT payables | 1 | + |
| `PAY0070` | Current: Other taxes payable | 1 | + |
| `PAY0080` | PDC dividend payable | 1 | + |
| `PAY0085` | Pension contributions payable | 1 | + |
| `PAY0110` | Current: Other payables | 1 | + |
| `PAY0115` | Current: NHS charitable funds: trade and other payables | 1 | + |
| `PAY0120` | Total current trade and other payables | 1 | + |
| `PAY0130` | Non-Current: Trade payables | 1 | + |
| `PAY0140` | Non-Current: Capital payables (including capital accruals) | 1 | + |
| `PAY0150` | Non-Current: Accruals (revenue costs only) | 1 | + |
| `PAY0160` | Non-Current: Receipts in advance (including payments on account) | 1 | + |
| `PAY0161` | Non-Current: PFI lifecycle replacement received in advance | 1 | + |
| `PAY0170` | Non-Current: VAT payables | 1 | + |
| `PAY0180` | Non-Current: Other taxes payable | 1 | + |
| `PAY0190` | Non-Current: Other payables | 1 | + |
| `PAY0195` | Non-Current: NHS charitable funds: trade and other payables | 1 | + |
| `PAY0200` | Total non-current trade and other payables | 1 | + |
| `PAY0205` | Total trade and other payables | 1 | + |
| `PAY0210` | Of which payable to NHS and DHSC group bodies: Current | 1 | + |
| `PAY0220` | Of which payable to NHS and DHSC group bodies: Non-current | 1 | + |
| `PAY0230` | To buy out the liability for early retirements over 5 years | 2 | + |
| `PAY0240` | Number of cases | 2 | + |
| `PAY0340` | Current: Deferred income: contract liability (IFRS 15) | 4 | + |
| `PAY0345` | Current: Deferred grants | 4 | + |
| `PAY0350` | Current: PFI: deferred income / credits | 4 | + |
| `PAY0360` | Current: Lease incentives (relating to low value / short term leases only) | 4 | + |
| `PAY0362` | Current: Deferred income: other (non-IFRS 15) | 4 | + |
| `PAY0363` | Current: Insurance contract liabilities | 4 | + |
| `PAY0364` | Current: Reinsurance contract liabilities | 4 | + |
| `PAY0365` | Current: NHS charitable funds: other liabilities | 4 | + |
| `PAY0370` | Total other current liabilities | 4 | + |
| `PAY0380` | Non-current: Deferred income: contract liability (IFRS 15) | 4 | + |
| `PAY0385` | Non-current: Deferred grants | 4 | + |
| `PAY0390` | Non-current: PFI: deferred income / credits | 4 | + |
| `PAY0400` | Non-current: Lease incentives (relating to low value / short term leases only) | 4 | + |
| `PAY0405` | Non-current: Deferred income: other (non-IFRS 15) | 4 | + |
| `PAY0407` | Non-current: Insurance contract liabilities | 4 | + |
| `PAY0408` | Non-current: Reinsurance contract liabilities | 4 | + |
| `PAY0415` | Non-current: NHS charitable funds: other liabilities | 4 | + |
| `PAY0410` | Net defined benefit pension scheme liability | 4 | + |
| `PAY0420` | Total other non-current liabilities | 4 | + |
| `PAY0425` | Total other liabilities | 4 | + |
| `PAY0500` | Net balance on insurance contracts at 1 April - brought forward | 5 | + |
| `PAY0510` | Implementation of IFRS 17 at 1 April 2024 transition date | 5 | + |
| `PAY0520` | Net balance on insurance contracts at 1 April - restated | 5 | + |
| `PAY0530` | At start of period for new FTs | 5 | + |
| `PAY0540` | Premiums received | 5 | + |
| `PAY0550` | Claims and other insurance service expenses paid, including repayment of investment components | 5 | - |
| `PAY0560` | Insurance acquisition cash flows | 5 | - |
| `PAY0570` | Insurance revenue recognised | 5 | - |
| `PAY0580` | Incurred claims and other insurance service expenses | 5 | + |
| `PAY0590` | Amortisation of insurance acquisition cash flows | 5 | + |
| `PAY0600` | Losses and reversals of losses on onerous contracts | 5 | +/- |
| `PAY0620` | Net finance expenses from insurance contracts | 5 | +/- |
| `PAY0630` | Transfer by absorption | 5 | +/- |
| `PAY0640` | Investment components becoming repayable | 5 | +/- |
| `PAY0650` | Transfer to FT upon authorisation | 5 | - |
| `PAY0690` | Net balance on insurance contracts at 31 March | 5 | + |
| `PAY0430` | Current: Derivatives and embedded derivatives held at 'fair value through income and expenditure' | 7 | + |
| `PAY0440` | Current: Other financial liabilities | 7 | + |
| `PAY0450` | Current: Total | 7 | + |
| `PAY0460` | Non-current: Derivatives and embedded derivatives held at 'fair value through income and expenditure' | 7 | + |
| `PAY0470` | Non-current: Other financial liabilities | 7 | + |
| `PAY0480` | Non-current: Total | 7 | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A20CY14` | amount | 2 |
| `A20CY15` | amount (number) | 2 |
| `A20CY01` | Total net insurance contract liabilities | 5 |
| `A20CY20` | Liability for remaining coverage (excl loss component) | 5 |
| `A20CY21` | Loss component | 5 |
| `A20CY22` | Liability for incurred claims | 5 |

### [TAC21 Borrowings](financial_statements/6_what_the_trust_owes.md#borrowings-tac21-borrowings): Borrowings

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `SFP0570A` | Bank overdrafts - Government Banking Service | 1 | + |
| `SFP0570B` | Bank overdrafts - Commercial | 1 | + |
| `BOR0010` | NHS charitable funds: bank overdraft | 1 | + |
| `SFP0670C` | Drawdown in committed facility (non-DHSC) | 1 | + |
| `SFP0600` | Loans from the Department of Health and Social Care: Capital loans | 1 | + |
| `SFP0610` | Loans from the Department of Health and Social Care: Revenue support / working capital loans | 1 | + |
| `SFP0630` | Other current borrowings: Other loans (non-DHSC) | 1 | + |
| `SFP0590` | Other current borrowings: Lease liabilities | 1 | + |
| `SFP0580` | Other current borrowings: Obligations under PFI, LIFT or other service concession contracts (excl lifecycle) | 1 | + |
| `BOR0020` | NHS charitable funds: other current borrowings | 1 | + |
| `SFP0640` | Total current borrowings | 1 | + |
| `SFP0670` | Non-current: Loans from the Department of Health and Social Care: Capital loans | 1 | + |
| `SFP0680` | Non-current: Loans from the Department of Health and Social Care: Revenue support / working capital loans | 1 | + |
| `SFP0700` | Other non-current borrowings: Other loans (non-DHSC) | 1 | + |
| `SFP0660` | Other non-current borrowings: Lease liabilities | 1 | + |
| `SFP0650` | Other non-current borrowings: Obligations under PFI, LIFT or other service concession contracts (excl lifecycle) | 1 | + |
| `BOR0030` | NHS charitable funds: other non-current borrowings | 1 | + |
| `SFP0710` | Total non-current borrowings | 1 | + |
| `BOR0302` | Undiscounted future lease payments payable in: Not later than one year | 2 | + |
| `BOR0303` | Undiscounted future lease payments payable in: Later than one year and not later than five years | 2 | + |
| `BOR0304` | Undiscounted future lease payments payable in: Later than five years. | 2 | + |
| `BOR0301` | Total gross future lease payments | 2 | + |
| `BOR0305` | Finance charges allocated to future periods | 2 | - |
| `BOR0310` | Net lease liabilities | 2 | + |
| `BOR0340` | Leased from other NHS providers | 2 | + |
| `BOR0345` | Leased from other DHSC group bodies | 2 | + |
| `BOR0440A` | Carrying value at 1 April 2025 - brought forward | 4 | + |
| `BOR0470` | Financing cash flows - principal | 4 | - |
| `BOR0480` | Financing cash flows - interest | 4 | - |
| `BOR0490` | At start of period for new FTs | 4 | + |
| `BOR0500` | Transfers by absorption | 4 | + |
| `BOR0510A` | Lease additions (recognition of a right of use asset) | 4 | + |
| `BOR0510B` | Lease additions (not recognised as RoU asset due to simultaneous sublease being created) - intra-government subleases | 4 | + |
| `BOR0510C` | Lease additions (not recognised as RoU asset due to simultaneous sublease being created) - external to government subleases | 4 | + |
| `BOR0515A` | Lease liability remeasurements (recognised in right of use asset) | 4 | +/- |
| `BOR0515B` | Lease liability remeasurements (relating to finance subleased asset - recognised in net investment in the sublease: ie sublease receivable) | 4 | +/- |
| `BOR0515C` | Lease liability remeasurements (relating to finance subleased asset - recognised in expenditure) | 4 | +/- |
| `BOR0530` | Interest charge arising in year (application of effective interest rate) | 4 | + |
| `BOR0555` | Termination of lease | 4 | - |
| `BOR0520` | Business combinations (not absorption transfers) | 4 | + |
| `BOR0560` | Transfer to FT upon authorisation | 4 | - |
| `BOR0565` | Remeasurements - retranslation gains / (losses) on foreign operations | 4 | +/- |
| `BOR0566` | Lease liability remeasurements (taken to I&E where NBV of asset is nil) | 4 | - |
| `BOR0570` | Other changes | 4 | +/- |
| `BOR0580` | Lease liabilities as at 31 March 2026 | 4 | + |
| `BOR0450` | Prior period adjustment | 5 (prior year) | +/- |
| `BOR0460` | Carrying value at 1 April 2024 - restated | 5 (prior year) | + |
| `BOR0440` | Carrying value at 1 April 2025 - brought forward | 6 | + |
| `BOR0470` | Financing cash flows - principal | 6 | +/- |
| `BOR0480` | Financing cash flows - interest (for liabilities measured at amortised cost) - excludes contingent rent for PFI | 6 | - |
| `BOR0490` | At start of period for new FTs | 6 | + |
| `BOR0500` | Transfers by absorption | 6 | +/- |
| `BOR0510` | Additions | 6 | + |
| `BOR0515` | Lease liability remeasurements | 6 | +/- |
| `BOR0517` | Remeasurement of PFI / other service concession liability resulting from change in index or rate (taken to financing costs) | 6 | +/- |
| `BOR0520` | Business combinations (not absorption transfers) | 6 | +/- |
| `BOR0530` | Interest charge arising in year (application of effective interest rate) | 6 | + |
| `BOR0540` | Change in effective interest rate | 6 | +/- |
| `BOR0550` | Changes in fair values | 6 | +/- |
| `BOR0555` | Early termination | 6 | - |
| `BOR0560` | Transfer to FT upon authorisation | 6 | - |
| `BOR0570` | Other changes | 6 | +/- |
| `BOR0580` | Carrying value at 31 March 2026 | 6 | + |
| `BOR0450` | Prior period adjustment | 7 (prior year) | +/- |
| `BOR0460` | Carrying value at 1 April 2024 - restated | 7 (prior year) | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A21CY01` | Total liabilities from financing activities | 6 |
| `A21CY14` | DHSC loans | 6 |
| `A21CY15` | Other loans | 6 |
| `A21CY19A` | Lease liabilities | 6 |
| `A21CY20` | PFI, LIFT and other service concession obligations | 6 |

### [TAC22 Provisions](financial_statements/6_what_the_trust_owes.md#provisions-and-contingent-liabilities-tac22-provisions): Provisions and contingent liabilities

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `PRO0010` | Pensions - Early departure costs | 1 | + |
| `PRO0015` | Pensions - Injury benefits | 1 | + |
| `PRO0020` | Legal claims | 1 | + |
| `PRO0030` | Restructuring | 1 | + |
| `PRO0050` | Pay-related claims (including agenda for change) | 1 | + |
| `PRO0060` | Redundancy | 1 | + |
| `PRO0066` | Capitalised lease dilapidations - Cost capitalised under IFRS 16 | 1 | + |
| `PRO0016` | 2019/20 clinicians' pension reimbursement | 1 | + |
| `PRO0070` | Other (Includes lease dilapidations previously charged to revenue) | 1 | + |
| `PRO0075` | Charitable fund provisions | 1 | + |
| `PRO0080` | Total | 1 | + |
| `SCI1350` | At 1 April 2025 - brought forward | 2 | + |
| `PRO0110` | At start of period for new FTs | 2 | + |
| `SCI1360` | Transfers by absorption | 2 | +/- |
| `SCI1370` | Change in discount rate | 2 | +/- |
| `SCI1380` | Arising during the year | 2 | + |
| `SCI1380A` | Arising during the year (relating to RoU assets derecognised under finance subleases only) | 2 | + |
| `SCI1390A` | Utilised during the year - accruals | 2 | - |
| `SCI1390B` | Utilised during the year - cash | 2 | - |
| `SCI1395` | Reclassified to liabilities held in disposal groups | 2 | - |
| `SCI1399` | Reversed unused - capital | 2 | - |
| `SCI1400` | Reversed unused - revenue | 2 | - |
| `SCI1410` | Unwinding of discount | 2 | +/- |
| `PRO0115` | Movement in charitable fund provisions | 2 | +/- |
| `PRO0120` | Transfer to FT upon authorisation | 2 | - |
| `SCI1420` | At 31 March 2026 | 2 | + |
| `PRO0130` | Expected timing of cash flows: Not later than one year | 2 | + |
| `PRO0140` | Expected timing of cash flows: Later than one year and not later than five years | 2 | + |
| `PRO0150` | Expected timing of cash flows: Later than five years | 2 | + |
| `PRO0160` | Amount included in provisions of the NHS Resolution in respect of clinical negligence liabilities of the trust | 6 |  |
| `PRO0170` | NHS Resolution legal claims | 7 | - |
| `PRO0180` | Employment tribunal and other employee related litigation | 7 | - |
| `PRO0190` | Redundancy | 7 | - |
| `PRO0200` | Other | 7 | - |
| `PRO0210` | Gross value of contingent liabilities | 7 | - |
| `PRO0220` | Amounts recoverable against liabilities | 7 | + |
| `PRO0230` | Net value of contingent liabilities | 7 | - |
| `PRO0240` | Net value of contingent assets | 7 | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A22CY10` | Current | 1 |
| `A22CY11` | Non-current | 1 |
| `A22CY01` | Total | 2 |
| `A22CY02` | Pensions Early departure costs | 2 |
| `A22CY02A` | Pensions Injury benefits | 2 |
| `A22CY03` | Legal claims | 2 |
| `A22CY04` | Restructuring | 2 |
| `A22CY06` | Pay-related claims (including agenda for change) | 2 |
| `A22CY07` | Redundancy | 2 |
| `A22CY10B` | Capitalised lease dilapidations Cost capitalised under IFRS 16 | 2 |
| `A22CY08A` | 2019/20 clinicians' pension reimbursement | 2 |
| `A22CY08` | Other (Includes lease dilapidations previously charged to revenue) | 2 |
| `A22CY09` | Charitable fund provisions | 2 |

## Notes on private finance, pensions and financial instruments

### [TAC24 On-SoFP PFI](financial_statements/7_private_finance_pensions_and_financial_instruments.md#private-finance-schemes-on-the-balance-sheet-tac24-on-sofp-pfi): Private finance schemes on the balance sheet

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `PFI0010` | Gross PFI, LIFT or other service concession SoFP obligation | 1 | + |
| `PFI0020` | Of which liabilities are due: Not later than one year | 1 | + |
| `PFI0030` | Of which liabilities are due: Later than one year and not later than five years | 1 | + |
| `PFI0040` | Of which liabilities are due: Later than five years. | 1 | + |
| `PFI0050` | Finance charges allocated to future periods | 1 | - |
| `PFI0060` | Net PFI, LIFT or other service concession SoFP obligation | 1 | + |
| `PFI0070` | Not later than one year | 1 | + |
| `PFI0080` | Later than one year and not later than five years | 1 | + |
| `PFI0090` | Later than five years. | 1 | + |
| `PFI0100` | Total future payments committed in respect of PFI, LIFT or other service concession arrangements | 2 | + |
| `PFI0110` | Of which due: Not later than one year | 2 | + |
| `PFI0120` | Of which due: Later than one year and not later than five years | 2 | + |
| `PFI0130` | Of which due: Later than five years. | 2 | + |
| `CAP2530` | Number of schemes that the trust has (accounted for on-SoFP) as at 31 March 2026 | 4 | + |
| `CAP2660` | Unitary payment payable to service concession operator (total of all schemes) | 5 | + |
| `CAP2610` | Interest charge | 5 | + |
| `CAP2600` | Repayment of balance sheet obligation | 5 | + |
| `CAP2590` | Service element (and other charges to operating expenditure excluding revenue lifecycle) | 5 | + |
| `CAP2620` | Capital lifecycle maintenance | 5 | + |
| `CAP2630` | Revenue lifecycle maintenance | 5 | + |
| `CAP2640` | Contingent rent (should be nil on an IFRS 16 basis) | 5 | + |
| `CAP2646` | Addition to lifecycle prepayment - capital | 5 | + |
| `CAP2647` | Addition to lifecycle prepayment - revenue | 5 | + |
| `CAP2680` | Amounts charged to revenue | 5 | + |
| `CAP2690` | Amounts capitalised | 5 | + |
| `CAP2700` | Total amount paid to service concession operator | 5 | + |
| `PFI0190` | PFI support income recognised in other operating income | 5 | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A24CY01` | Total | 1 |
| `A24CY02` | PFI schemes | 1 |
| `A24CY03` | LIFT schemes | 1 |
| `A24CY04` | Other service concessions | 1 |
| `A24CY01` | Total | 2 |
| `A24CY02` | PFI schemes | 2 |
| `A24CY03` | LIFT schemes | 2 |
| `A24CY04` | Other service concessions | 2 |
| `A24CY01` | Total (number) | 4 |
| `A24CY02` | PFI schemes (number) | 4 |
| `A24CY03` | LIFT schemes (number) | 4 |
| `A24CY04` | Other service concessions (number) | 4 |
| `A24CY01` | Total | 5 |
| `A24CY02` | PFI schemes | 5 |
| `A24CY03` | LIFT schemes | 5 |
| `A24CY04` | Other service concessions | 5 |

### [TAC25 Off-SoFP PFI](financial_statements/7_private_finance_pensions_and_financial_instruments.md#private-finance-schemes-off-the-balance-sheet-tac25-off-sofp-pfi): Private finance schemes off the balance sheet

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `PFI1000` | Not later than one year | 1 | + |
| `PFI1010` | Later than one year and not later than five years | 1 | + |
| `PFI1020` | Later than five years. | 1 | + |
| `PFI1030` | Total | 1 | + |
| `PFI1040` | Total charge to operating expenditure for off-SoFP schemes | 1 | + |
| `PFI1050` | Number of schemes that the trust has (accounted for off-SoFP) as at 31 March 2026 | 2 | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A25CY01` | Total | 1 |
| `A25CY02` | PFI schemes | 1 |
| `A25CY03` | LIFT schemes | 1 |
| `A25CY01` | Total (number) | 2 |
| `A25CY02` | PFI schemes (number) | 2 |
| `A25CY03` | LIFT schemes (number) | 2 |

### [TAC26 Pension](financial_statements/7_private_finance_pensions_and_financial_instruments.md#defined-benefit-pension-schemes-tac26-pension): Defined benefit pension schemes

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `PEN0010` | Present value of the defined benefit obligation at 1 April | 1 | - |
| `PEN0020` | Prior period adjustment | 1 | +/- |
| `PEN0030` | Present value of the defined benefit obligation at 1 April | 1 | - |
| `PEN0040` | At start of period for new FTs | 1 | - |
| `PEN0050` | Transfers by absorption | 1 | +/- |
| `PEN0060` | Current service cost | 1 | - |
| `PEN0070` | Interest cost | 1 | - |
| `PEN0080` | Contribution by plan participants | 1 | - |
| `PEN0090` | Remeasurement of the net defined benefit (liability) / asset: Actuarial gains/(losses) | 1 | +/- |
| `PEN0100` | Benefits paid | 1 | + |
| `PEN0110` | Past service costs | 1 |  |
| `PEN0120` | Business combinations (transfers in/out) | 1 | +/- |
| `PEN0130` | Curtailments and settlements | 1 | + |
| `PEN0140` | Transferred to NHS foundation trust upon authorisation as FT | 1 | + |
| `PEN0150` | Present value of the defined benefit obligation at 31 March | 1 | - |
| `PEN0160` | Plan assets at fair value at 1 April | 1 | + |
| `PEN0170` | Prior period adjustment | 1 | +/- |
| `PEN0180` | Present value of plan assets at 1 April | 1 | + |
| `PEN0190` | At start of period for new FTs | 1 | + |
| `PEN0200` | Transfers by absorption | 1 | +/- |
| `PEN0210` | Interest income | 1 | + |
| `PEN0220` | Return on plan assets (excludes any amounts already included in interest income above) | 1 | + |
| `PEN0230` | Remeasurement of the net defined benefit (liability) / asset: Actuarial gains/(losses) | 1 | +/- |
| `PEN0240` | Changes in the effect of limiting a net defined benefit asset to the asset ceiling (excluding amounts included in interest income/expense) | 1 | +/- |
| `PEN0250` | Contributions by the employer | 1 | + |
| `PEN0260` | Contributions by the plan participants | 1 | + |
| `PEN0270` | Benefits paid | 1 | - |
| `PEN0280` | Business combinations (transfers in/out) | 1 | +/- |
| `PEN0290` | Settlements | 1 | - |
| `PEN0300` | Transferred to NHS foundation trust upon authorisation as FT | 1 | - |
| `PEN0310` | Plan assets at fair value at 31 March | 1 | + |
| `PEN0320` | Plan surplus/(deficit) at 31 March | 1 | +/- |
| `PEN0330` | Present value of the defined benefit obligation | 2 | - |
| `PEN0340` | Plan assets at fair value | 2 | + |
| `PEN0370` | Net defined benefit (obligation)/asset recognised in the SoFP at 31 March | 2 | +/- |
| `PEN0372` | Fair value of any reimbursement right recognised as a separate asset on the SoFP | 2 | + |
| `PEN0375` | Total net (liability)/asset after the impact of reimbursement rights as at 31 March | 2 |  |
| `PEN0380` | Current service cost | 3 | +/- |
| `PEN0390` | Interest expense / income | 3 | +/- |
| `PEN0400` | Past service cost | 3 | +/- |
| `PEN0410` | Gains / (losses) on curtailment and settlement | 3 | +/- |
| `PEN0420` | Total net (charge)/gain recognised in SoCI | 3 |  |

### [TAC27 Fin Inst](financial_statements/7_private_finance_pensions_and_financial_instruments.md#financial-instruments-tac27-fin-inst): Financial instruments

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `FI0020` | Receivables (excluding non financial assets) - with DHSC group bodies | 1 | + |
| `FI0030` | Receivables (excluding non financial assets) - with other bodies | 1 | + |
| `FI0040` | Other investments / financial assets | 1 | + |
| `FI0050` | Cash and cash equivalents | 1 | + |
| `FI0055` | Consolidated NHS Charitable fund financial assets | 1 | + |
| `FI0060` | Total as at 31 March 2026 | 1 | + |
| `FI0081` | DHSC loans | 3 | + |
| `FI0082` | Other borrowings excluding lease and PFI liabilities | 3 | + |
| `FI0090` | Obligations under leases | 3 | + |
| `FI0100` | Obligations under PFI, LIFT and other service concession contracts | 3 | + |
| `FI0110` | Trade and other payables (excluding non financial liabilities) - with DHSC group bodies | 3 | + |
| `FI0120` | Trade and other payables (excluding non financial liabilities) - with other bodies | 3 | + |
| `FI0130` | Other financial liabilities | 3 | + |
| `FI0140` | IAS 37 provisions which are financial liabilities | 3 | + |
| `FI0145` | Consolidated NHS charitable fund financial liabilities | 3 | + |
| `FI0150` | Total as at 31 March 2026 | 3 | + |
| `FI0160` | Financial liabilities fall due in: In one year or less | 5 | + |
| `FI0170` | Financial liabilities fall due in: In more than one year but not more than five years | 5 | + |
| `FI0190` | Financial liabilities fall due in: In more than five years | 5 | + |
| `FI0200` | Total financial liabilities | 5 | + |
| `FI0220` | Receivables (excluding non financial assets) - with NHS and DHSC bodies | 6 | + |
| `FI0230` | Receivables (excluding non financial assets) - with other bodies | 6 | + |
| `FI0240` | Other investments / financial assets | 6 | + |
| `FI0250` | Cash and cash equivalents | 6 | + |
| `FI0255` | Consolidated NHS Charitable fund financial assets | 6 | + |
| `FI0260` | Total assets | 6 | + |
| `FI0275` | DHSC loans | 6 | + |
| `FI0280` | Other borrowings excluding lease and PFI liabilities | 6 | + |
| `FI0290` | Obligations under leases | 6 | + |
| `FI0300` | Obligations under PFI, LIFT and other service concession contracts | 6 | + |
| `FI0310` | Trade and other payables (excluding non financial liabilities) - with NHS and DHSC bodies | 6 | + |
| `FI0320` | Trade and other payables (excluding non financial liabilities) - with other bodies | 6 | + |
| `FI0330` | Other financial liabilities | 6 | + |
| `FI0340` | IAS 37 provisions which are financial liabilities | 6 | + |
| `FI0345` | Consolidated NHS charitable fund financial liabilities | 6 | + |
| `FI0350` | Total liabilities | 6 | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A27CY01` | Total carrying value | 1 |
| `A27CY01A` | Financial assets at amortised cost | 1 |
| `A27CY01B` | Financial assets at fair value through I&E | 1 |
| `A27CY01D` | Financial assets at fair value through OCI | 1 |
| `A27CY01` | Total | 3 |
| `A27CY01F` | Financial liabilities at amortised cost | 3 |
| `A27CY01G` | Financial liabilities at fair value through I&E | 3 |
| `A27CY14` | Book value | 6 |
| `A27CY15` | Fair value | 6 |

## Other disclosures

### [TAC28 Disclosures](financial_statements/8_other_disclosures.md#commitments-related-parties-and-breakeven-duty-tac28-disclosures): Commitments, related parties and breakeven duty

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `OTD0010` | Property, plant and equipment | 1 | + |
| `OTD0020` | Intangible assets | 1 | + |
| `OTD0030` | Total | 1 | + |
| `OTD0031` | Commitments for leases not yet commenced to which the Trust is contractually committed | 2 | + |
| `OTD0032` | Variable lease payments (not dependent on an index or rate) | 2 | + |
| `OTD0033` | Extension options and termination options (not reasonably certain to be exercised) | 2 | + |
| `OTD0034` | Residual value guarantees | 2 | + |
| `OTD0035` | Other | 2 | + |
| `OTD0039` | The Trust is potentially exposed to the following cash outflows which are not included in the measurement of lease liabilities: Total | 2 | + |
| `OTD0040` | Not later than 1 year | 3 | + |
| `OTD0050` | After 1 year and not later than 5 years | 3 | + |
| `OTD0060` | Paid thereafter | 3 | + |
| `OTD0070` | Total | 3 | + |
| `OTD0080` | Value of transactions directly with board members (excluding salaries) | 4 | + |
| `OTD0090` | Value of transactions directly with key staff members (excluding salaries) | 4 | + |
| `OTD0100` | Charitable funds (where not consolidated) | 4 | + |
| `OTD0110` | Non-consolidated subsidiaries and associates / joint ventures | 4 | + |
| `OTD0120` | Other bodies or persons outside of the whole of government accounting boundary | 4 | + |
| `OTD0130` | Total value of transactions with related parties | 4 | + |
| `OTD0140` | Value of balances directly with board members (excluding salaries) | 5 | + |
| `OTD0150` | Value of balances directly with key staff members (excluding salaries) | 5 | + |
| `OTD0160` | Charitable funds (where not consolidated) | 5 | + |
| `OTD0170` | Non-consolidated subsidiaries and associates / joint ventures | 5 | + |
| `OTD0180` | Other bodies or persons outside of the whole of government accounting boundary | 5 | + |
| `OTD0190` | Value of credit loss allowances held against related parties (excludes salaries) | 5 | - |
| `OTD0210` | Total balances with related parties | 5 | + |
| `OTD0200` | Value of balances with related parties written off in year (excludes salaries) | 5 | - |
| `OTD0230` | Adjusted financial performance surplus/(deficit) (control total basis) | 7 | +/- |
| `OTD0240` | Remove impairments scoring to Departmental Expenditure Limit | 7 | +/- |
| `OTD0255` | Add back non-cash element of On-SoFP pension scheme charges | 7 |  |
| `OTD0256` | Remove PPA adjustment | 7 | +/- |
| `OTD0260` | IFRIC 12 breakeven adjustment | 7 | + |
| `OTD0270` | Breakeven duty financial performance surplus/(deficit) | 7 | +/- |
| `OTD0280` | Breakeven duty in-year financial performance | 8 | +/- |
| `OTD0290` | Breakeven duty cumulative position | 8 | +/- |
| `OTD0300` | Operating income (excluding consolidated charitable funds) | 8 | + |
| `OTD0310` | Cumulative breakeven position as a percentage of operating income | 8 |  |
| `OTD0330` | Gross Capital Expenditure: Property, Plant and Equipment | 9 | + |
| `OTD0340` | Gross Capital Expenditure: Intangible assets | 9 | + |
| `OTD0350` | Gross Capital Expenditure: Investment property | 9 | + |
| `OTD0360` | Gross Capital Expenditure: Right of use assets | 9 | + |
| `OTD0370` | Total gross capital expenditure | 9 | + |
| `OTD0380` | Less: Disposals: Property, Plant and Equipment | 9 | - |
| `OTD0390` | Less: Disposals: Intangible assets | 9 | - |
| `OTD0400` | Less: Disposals: Investment property | 9 | - |
| `OTD0410` | Less: Disposals: Right of use assets | 9 | - |
| `OTD0420` | Total disposals | 9 | - |
| `OTD0430` | Less: Donated, granted and peppercorn lease additions | 9 | - |
| `OTD0440` | Plus: Loss on disposal of peppercorn leased assets | 9 | + |
| `OTD0445` | Plus: Loss on disposal for capital grants in kind | 9 | + |
| `OTD0450` | Charge against Capital Resource Limit | 9 | +/- |
| `OTD0460` | Capital Resource Limit | 9 | + |
| `OTD0470` | Under / (over) spend against CRL | 9 | +/- |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A28CY02` | Revenue | 4 |
| `A28CY03` | Expenditure | 4 |
| `A28CY02` | Receivables | 5 |
| `A28CY03` | Payables | 5 |

### [TAC29 Losses+SP](financial_statements/8_other_disclosures.md#losses-and-special-payments-tac29-lossessp): Losses and special payments

| Code | Description | Ledger | Sign |
|---|---|:---:|:---:|
| `LSP0010` | Losses: 1. Losses of cash due to: A. theft, fraud etc | 1 | + |
| `LSP0020` | Losses: 1. Losses of cash due to: B. overpayment of salaries etc. | 1 | + |
| `LSP0030` | Losses: 1. Losses of cash due to: C. other causes | 1 | + |
| `LSP0040` | 2. Fruitless payments and constructive losses | 1 | + |
| `LSP0050` | 3. Bad debts and claims abandoned in relation to: A. private patients | 1 | + |
| `LSP0060` | 3. Bad debts and claims abandoned in relation to: B. overseas visitors | 1 | + |
| `LSP0070` | 3. Bad debts and claims abandoned in relation to: C. other | 1 | + |
| `LSP0080` | 4. Damage to buildings, property etc. (including stores losses) due to: A. theft, fraud etc | 1 | + |
| `LSP0090` | 4. Damage to buildings, property etc. (including stores losses) due to: B. stores losses | 1 | + |
| `LSP0100` | 4. Damage to buildings, property etc. (including stores losses) due to: C. other | 1 | + |
| `LSP0110` | Total losses | 1 | + |
| `LSP0120` | 5. Compensation under court order or legally binding arbitration award | 1 | + |
| `LSP0130` | Special payments: 6. Extra contractual to contractors | 1 | + |
| `LSP0140` | 7. Ex gratia payments in respect of: A. loss of personal effects | 1 | + |
| `LSP0150` | 7. Ex gratia payments in respect of: B. clinical negligence with advice | 1 | + |
| `LSP0160` | 7. Ex gratia payments in respect of: C. personal injury with advice | 1 | + |
| `LSP0170` | 7. Ex gratia payments in respect of: D. other negligence and injury | 1 | + |
| `LSP0180` | 7. Ex gratia payments in respect of: E. other employment payments (should not include special severance payments which are disclosed below) | 1 | + |
| `LSP0190` | 7. Ex gratia payments in respect of: F. patient referrals outside the UK and EEA Guidelines | 1 | + |
| `LSP0200` | 7. Ex gratia payments in respect of: G. other | 1 | + |
| `LSP0210` | 7. Ex gratia payments in respect of: H. maladministration, no financial loss | 1 | + |
| `LSP0220` | 8. Special severance payments | 1 | + |
| `LSP0230` | 9. Extra statutory and regulatory | 1 | + |
| `LSP0240` | Total special payments | 1 | + |
| `LSP0250` | Total losses and special payments | 1 | + |
| `LSP0260` | 1. Losses of cash (including cases of fraud) | 1 | + |
| `LSP0270` | Of which, losses of £300,000 or more: 2. Fruitless payments and constructive losses | 1 | + |
| `LSP0280` | 3. Bad debts and claims abandoned | 1 | + |
| `LSP0290` | 4. Damage to buildings, property etc. | 1 | + |
| `LSP0301` | 5. Compensation under legal obligation | 1 | + |
| `LSP0311` | Of which, special payments of £95,000 or more: 6. Extra contractual to contractors | 1 | + |
| `LSP0321` | 7. Ex gratia payments | 1 | + |
| `LSP0331` | Of which, special payments of £95,000 or more: 8. Special severance payments | 1 | + |
| `LSP0341` | Of which, special payments of £95,000 or more: 9. Extra statutory and regulatory | 1 | + |
| `LSP0360` | Total gifts | 2 | + |
| `LSP0370` | Gift 1 | 2 | + |
| `LSP0380` | Gift 2 | 2 | + |
| `LSP0390` | Gift 3 | 2 | + |
| `LSP0400` | Gift 4 | 2 | + |
| `LSP0410` | Gift 5 | 2 | + |

**Columns.** The MainCode shows which column of the form a figure sits in.

| MainCode | What the column holds | Ledger |
|---|---|:---:|
| `A29CY01` | Total No. of cases (number) | 1 |
| `A29CY02` | Total value of cases | 1 |
| `A29CY01` | Total No. of cases (number) | 2 |
| `A29CY02` | Total value of cases | 2 |
