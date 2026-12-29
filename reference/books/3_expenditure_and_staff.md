# Notes on expenditure and staff

The two books behind the operating expenses line on the income statement: what the trust spent, and the staff who make up most of that spending.

## Contents

1. [TAC08 Op Exp](#tac08-op-exp): **Operating expenditure**
   - [What it is](#what-tac08-op-exp-is) | [What it contains](#what-tac08-op-exp-contains) | [The form](#the-tac08-op-exp-form) | [What the figures show](#what-the-tac08-op-exp-figures-show)
   - [Account codes](#tac08-op-exp-account-codes)
     - [Ledger 1: Operating expenditure](#ledger-1-operating-expenditure)
     - [Ledger 2: Other auditor remuneration](#ledger-2-other-auditor-remuneration)
     - [Ledger 3: Limitation on auditor's liability](#ledger-3-limitation-on-auditors-liability)
2. [TAC09 Staff](#tac09-staff): **Staff costs and numbers**
   - [What it is](#what-tac09-staff-is) | [What it contains](#what-tac09-staff-contains)
   - [Account codes](#tac09-staff-account-codes)
     - [Ledger 2: Employee expenses (Group after consolidation of charity)](#ledger-2-employee-expenses-group-after-consolidation-of-charity)
     - [Ledger 3: Average number of employees (WTE basis)](#ledger-3-average-number-of-employees-wte-basis)
     - [Ledger 5: Early retirements due to ill health](#ledger-5-early-retirements-due-to-ill-health)
     - [Ledger 6: Staff sickness absence](#ledger-6-staff-sickness-absence)
     - [Ledger 7: Reporting of other compensation schemes - exit packages](#ledger-7-reporting-of-other-compensation-schemes---exit-packages)
     - [Ledger 9: Exit packages: other (non-compulsory) departure payment](#ledger-9-exit-packages-other-non-compulsory-departure-payment)

---

## TAC08 Op Exp

**Operating expenditure**

### What TAC08 Op Exp is

This is the most useful book for cost analysis. It breaks the single operating expenses figure on the income statement into its parts. Staff are by far the largest line (`EXP0130`), followed by drugs and clinical supplies.

Several costs are peculiar to the NHS. The **clinical negligence premium** (`EXP0290A`) is the insurance contribution trusts pay to NHS Resolution, which settles claims from patients. **Purchase of healthcare** is care the trust pays another organisation to provide. **Mental health collaborative** lines appear where one trust holds the budget for a group and pays the others.

NHS England prints this as one long list. The headings in ledger 1 below were added for this page to make it easier to read. They are not NHS England's.

**In this project:** the source of `v_expenditure_breakdown`. It adds `EXP0130`, `EXP0140`, `EXP0300`, `EXP0320` and `EXP0350` to give pay, and treats depreciation, amortisation and impairments (`EXP0240`, `EXP0250`, `EXP0260`) as the charges to add back for EBITDA. Several smaller lines are not yet assigned to pay or non pay.

### What TAC08 Op Exp contains

Three ledgers, 74 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Operating expenditure](#ledger-1-operating-expenditure) | The full list of running costs, from staff and drugs to depreciation and clinical negligence. | 64 | `EXP`, `OPX` |
| [Ledger 2: Other auditor remuneration](#ledger-2-other-auditor-remuneration) | Shows what the auditor was paid for work other than the audit itself, because too much of it could affect their independence. | 9 | `OPX` |
| [Ledger 3: Limitation on auditor's liability](#ledger-3-limitation-on-auditors-liability) | A single figure: the most the auditor would have to pay if it were found at fault. | 1 | `OPX` |

### The TAC08 Op Exp form

![TAC08 Op Exp in the NHS England guide](../../docs/images/tac08_op_exp_guide.png)

*The TAC08 Op Exp sheet in NHS England's 2025/26 guide.*

### What the TAC08 Op Exp figures show

*The figures are 2025/26 totals for all trusts in this project, in £ million and rounded.*

**The total.** Running the trusts cost £147,095 million (`EXP0390`). Of that, £147,089 million belongs to continuing operations
(`OPX0030`) and only £6 million to services being given up (`OPX0040`). The continuing figure is the operating expenses line on
the [income statement](1_main_financial_statements.md#tac02-soci), `SCI0125A`. Costs are positive here and negative there.

**Staff.** Staff and executive directors (`EXP0130`) cost £93,978 million, or 64% of the total. That is not the whole pay bill.
Staff costs also sit in research (`EXP0300`), education (`EXP0320`), redundancy (`EXP0350`) and three small lines (`EXP0380D`,
`EXP0380H` and `EXP0380L`). Together they come to £95,167 million, which agrees with `STA0366` in [TAC09](#tac09-staff) for every
trust.

**Drugs and clinical supplies.** Drugs (`EXP0170`) cost £11,675 million, or 8%, and clinical supplies (`EXP0150`) £10,564 million,
or 7%. With staff, these three lines are 79% of all operating cost.

**Care bought from others.** Trusts paid £5,608 million to other organisations to treat patients. Most of it, £3,539 million, went
to providers outside the NHS (`EXP0110` and `EXP0112`).

**Costs with no cash payment this year.** Depreciation (`EXP0240`), £4,172 million, and amortisation (`EXP0250`), £495 million,
spread the cost of assets over their useful lives. Impairments (`EXP0260`), £2,685 million, are falls in asset value, less any
reversals. All three are added back to reach EBITDA.

**Buildings.** Other premises costs (`EXP0220`) were £4,575 million and business rates (`EXP0210`) £581 million. Private finance
charges (`EXP0370`) were a further £1,239 million, reported by 90 trusts. Those charges are only the part that counts as running
cost. The interest is a finance cost and the debt is on the balance sheet.

**Clinical negligence.** The premium paid to NHS Resolution (`EXP0290A`) was £2,844 million, about 2% of the total. It is an annual
contribution, not the value of claims against the trust.

### TAC08 Op Exp account codes

#### Ledger 1: Operating expenditure

The full list of running costs, from staff and drugs to depreciation and clinical negligence. This is the main ledger for cost analysis.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Buying care from other organisations** | |
| `EXP0100` | Purchase of healthcare from NHS and DHSC group bodies (excl. expenses as a mental health collaborative lead provider) | + |
| `EXP0110` | Purchase of healthcare from non-NHS and non-DHSC group bodies (excl. expenses as a mental health collaborative lead provider) | + |
| `EXP0102` | Mental health collaboratives (lead provider) - purchase of healthcare from NHS bodies | + |
| `EXP0112` | Mental health collaboratives (lead provider) - purchase of healthcare from non-NHS bodies | + |
| `EXP0120` | Purchase of social care | + |
| | **Staff and directors** | |
| `EXP0130` | Staff and executive directors costs | + |
| `EXP0140` | Non-executive directors | + |
| `EXP0380H` | Early retirements - staff costs | + |
| `EXP0380I` | Early retirements - non-staff | + |
| `EXP0350` | Redundancy costs - staff costs | + |
| `EXP0360` | Redundancy costs - non-staff | + |
| | **Supplies, drugs and stock** | |
| `EXP0150` | Supplies and services – clinical (excluding drugs costs) | + |
| `EXP0155` | Supplies and services – clinical: utilisation of consumables donated from DHSC group bodies for COVID response | + |
| `EXP0160` | Supplies and services - general | + |
| `EXP0170` | Drugs costs (drugs inventory consumed and purchase of non-inventory drugs) | + |
| `EXP0380A` | Inventories written down (net including drugs) | + |
| `EXP0379` | Inventories written down (consumables donated from DHSC group bodies for COVID response) | + |
| | **Premises, transport, leases and running costs** | |
| `EXP0200` | Establishment | + |
| `EXP0210` | Premises - business rates collected by local authorities | + |
| `EXP0220` | Premises - other | + |
| `EXP0230A` | Transport (business travel only) | + |
| `EXP0230B` | Transport - other (including patient travel) | + |
| `EXP0340A` | Lease expenditure - short term leases (&lt;= 12 months) | + |
| `EXP0340B` | Lease expenditure - low value assets (&lt;£5k, excluding short term leases) | + |
| `EXP0340C` | Lease expenditure - variable lease payments not included in the liability | + |
| `EXP0340D` | Lease expenditure - irrecoverable VAT (map to premises costs in accounts) | + |
| `EXP0370` | Charges to operating expenditure for on-SoFP IFRIC 12 schemes (e.g. PFI / LIFT) on IFRS basis | + |
| `EXP0375` | Charges to operating expenditure for off-SoFP PFI / LIFT schemes | + |
| `EXP0380J` | Car parking and security | + |
| `EXP0380K` | Hospitality | + |
| | **Depreciation, impairments and movements in provisions** | |
| `EXP0240` | Depreciation | + |
| `EXP0250` | Amortisation | + |
| `EXP0260` | Impairments net of (reversals) | +/- |
| `EXP0270A` | Movement in credit loss allowance: contract receivables/assets | +/- |
| `EXP0270C` | Movement in credit loss allowance: finance lease receivables | +/- |
| `EXP0270B` | Movement in credit loss allowance: all other receivables & investments | +/- |
| `EXP0380B` | Provisions arising / released in year | +/- |
| `EXP0380C` | Change in provisions discount rate | +/- |
| | **Clinical negligence and insurance** | |
| `EXP0290A` | Clinical negligence - amounts payable to NHS Resolution (premium) | + |
| `EXP0290B` | Clinical negligence - excesses payable and premiums due to alternative insurers | + |
| `EXP0380G` | Insurance (premiums paid as a policy holder, excluding reinsurance) | + |
| `EXP0345` | Insurance contracts (IFRS 17) - insurance expenses (excluding financing) | + |
| `EXP0346` | Reinsurance contracts (IFRS 17) - allocation of reinsurance premiums paid | + |
| | **Research, education and training** | |
| `EXP0300` | Research and development - staff costs | + |
| `EXP0310` | Research and development - non-staff | + |
| `EXP0320` | Education and training - staff costs | + |
| `EXP0330A` | Education and training - non-staff | + |
| `EXP0330B` | Education and training - notional expenditure funded from apprenticeship fund | + |
| | **Consultancy, audit and legal fees** | |
| `EXP0190` | Consultancy | + |
| `EXP0280A` | Audit services - statutory audit | + |
| `EXP0280B` | Other auditor remuneration (payable to external auditor only) | + |
| `OPX0010` | Charitable fund audit | + |
| `EXP0380D` | Internal audit - staff costs | + |
| `EXP0380E` | Internal audit - non-staff | + |
| `EXP0380F` | Legal fees | + |
| | **Losses and other costs** | |
| `EXP0380L` | Other losses and special payments - staff costs | + |
| `EXP0380M` | Other losses and special payments - non-staff | + |
| `EXP0380N` | Grossing up consortium arrangements | + |
| `EXP0380O` | Other services (e.g. external payroll) | + |
| `OPX0020` | Other NHS charitable fund resources expended | + |
| `EXP0380Z` | Other | + |
| | **Total** | |
| `EXP0390` | Total operating expenditure | + |
| `OPX0030` | Related to continuing operations | + |
| `OPX0040` | Related to discontinued operations | + |

#### Ledger 2: Other auditor remuneration

Shows what the auditor was paid for work other than the audit itself, because too much of it could affect their independence.

![TAC08 auditor ledgers in the NHS England guide](../../docs/images/tac08_auditor_guide.png)

*Ledgers 2 and 3 of the TAC08 Op Exp sheet in NHS England's 2025/26 guide.*

In 2025/26 the statutory audit cost £50 million (`EXP0280A` in ledger 1). Other work by the same auditors came to only £0.7 million
(`OPX0130`), across 21 trusts. That total is carried to `EXP0280B` in ledger 1, so do not add it again.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Other auditor remuneration paid to the external auditor is analysed as follows** | |
| `OPX0050` | 1. The auditing of accounts of any associate of the Trust | + |
| `OPX0060` | 2. Audit-related assurance services | + |
| `OPX0070` | 3. Taxation compliance services | + |
| `OPX0080` | 4. All taxation advisory services not falling within item 3 above | + |
| `OPX0090` | 5. internal audit services (only those payable to the external auditor) | + |
| `OPX0100` | 6. All assurance services not falling within items 1 to 5 | + |
| `OPX0110` | 7. Corporate finance transaction services not falling within items 1 to 6 above | + |
| `OPX0120` | 8. All other non-audit services not falling within items 2 to 7 above | + |
| `OPX0130` | TOTAL | + |

#### Ledger 3: Limitation on auditor's liability

A single figure: the most the auditor would have to pay if it were found at fault.

The 2025/26 figures add up to £194 million across 138 trusts. This is a cap on a possible claim. It is not a cost and is not part of
operating expenditure.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `OPX0140` | Limitation on auditor's liability | + |

[Back to contents](#contents)

---

## TAC09 Staff

**Staff costs and numbers**

### What TAC09 Staff is

This book explains the largest cost in the NHS. Ledger 2 analyses the pay bill and ledger 3 counts the staff. Numbers are given as **whole-time equivalents**, so two people each working half a week count as one.

**Bank** staff are workers the trust can call on for extra shifts. **Agency** staff come from an outside company and usually cost more, so agency spending is watched closely.

Each line appears for the total, permanent staff and other staff. The 2025/26 files also repeat the total under `A09CY01A`. Use **only `A09CY01`** or you will count staff more than once.

**In this project:** the source of `v_workforce`: total staff `STA0490` and pay bill `STA0366`.

### What TAC09 Staff contains

Six ledgers, 51 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 2: Employee expenses (Group after consolidation of charity)](#ledger-2-employee-expenses-group-after-consolidation-of-charity) | Breaks staff cost into salaries, social security, pensions, bank and agency staff. | 18 | `STA` |
| [Ledger 3: Average number of employees (WTE basis)](#ledger-3-average-number-of-employees-wte-basis) | Gives average whole-time equivalents for each staff group, such as doctors, nurses and administrators. | 12 | `STA` |
| [Ledger 5: Early retirements due to ill health](#ledger-5-early-retirements-due-to-ill-health) | The number of cases and their cost. | 2 | `STA` |
| [Ledger 6: Staff sickness absence](#ledger-6-staff-sickness-absence) | Days lost and the average for each member of staff. | 3 | `STA` |
| [Ledger 7: Reporting of other compensation schemes - exit packages](#ledger-7-reporting-of-other-compensation-schemes---exit-packages) | Counts redundancy and other departure payments in bands, from under £10,000 to over £200,000. | 8 | `STA` |
| [Ledger 9: Exit packages: other (non-compulsory) departure payment](#ledger-9-exit-packages-other-non-compulsory-departure-payment) | Explains the departures that were not compulsory, such as voluntary redundancy and agreed resignations. | 8 | `STA` |

### TAC09 Staff account codes

#### Ledger 2: Employee expenses (Group after consolidation of charity)

Breaks staff cost into salaries, social security, pensions, bank and agency staff.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A09CY01` | Total |
| `A09CY01P` | Permanent |
| `A09CY01O` | Other |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `STA0230` | Salaries and wages | + |
| `STA0240` | Social security costs | + |
| `STA0245` | Apprenticeship levy | + |
| `STA0250` | Pension cost - employer contributions to NHS pension scheme | + |
| `STA0250A` | Pension cost - employer contributions paid by NHSE on provider's behalf | + |
| `STA0260` | Pension cost - other | + |
| `STA0270` | Other post employment benefits | + |
| `STA0280` | Other employment benefits | + |
| `STA0290` | Termination benefits | + |
| `STA0300` | Temporary staff - external bank | + |
| `STA0310` | Temporary staff - agency/contract staff | + |
| `STA0320` | NHS charitable funds staff | + |
| `STA0330` | Total gross staff costs | + |
| `STA0340` | Recoveries from DHSC Group bodies in respect of staff cost netted off expenditure | - |
| `STA0350` | Recoveries from other bodies in respect of staff cost netted off expenditure | - |
| `STA0360` | Total staff costs | + |
| `STA0365` | Costs capitalised as part of assets | + |
| `STA0366` | Total employee benefits excl. capitalised costs | + |

#### Ledger 3: Average number of employees (WTE basis)

Gives average whole-time equivalents for each staff group, such as doctors, nurses and administrators. Divide the pay bill by its total to get cost per person.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A09CY01` | Total (number) |
| `A09CY01P` | Permanent (number) |
| `A09CY01O` | Other (number) |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `STA0370` | Medical and dental | + |
| `STA0380` | Ambulance staff | + |
| `STA0390` | Administration and estates | + |
| `STA0400` | Healthcare assistants and other support staff | + |
| `STA0410` | Nursing, midwifery and health visiting staff | + |
| `STA0420` | Nursing, midwifery and health visiting learners | + |
| `STA0430` | Scientific, therapeutic and technical staff | + |
| `STA0440` | Healthcare science staff | + |
| `STA0450` | Social care staff | + |
| `STA0480` | Other | + |
| `STA0490` | Total average numbers | + |
| | **Of which** | |
| `STA0500` | Number of employees (WTE) engaged on capital projects | + |

#### Ledger 5: Early retirements due to ill health

The number of cases and their cost.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A09CY14` | amount |
| `A09CY15` | amount (number) |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `STA0510` | No of early retirements on the grounds of ill-health | + |
| `STA0520` | Value of early retirements on the grounds of ill-health | + |

#### Ledger 6: Staff sickness absence

Days lost and the average for each member of staff. It covers the calendar year, not the financial year.

Measured in numbers, not pounds.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `STA0530` | Total days lost in calendar year | + |
| `STA0540` | Average WTEs for calendar year | + |
| `STA0550` | Average working days lost (per WTE) | + |

#### Ledger 7: Reporting of other compensation schemes - exit packages

Counts redundancy and other departure payments in bands, from under £10,000 to over £200,000.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A09CY17` | Number of compulsory redundancies (number) |
| `A09CY18` | Cost of compulsory redundancies |
| `A09CY19` | Number of other departures agreed (number) |
| `A09CY20` | Cost of other departures agreed |
| `A09CY21` | Total number of exit packages (number) |
| `A09CY22` | Total cost of exit packages |
| `A09CY23` | Number of departures where special payments have been made (number) |
| `A09CY24` | Cost of special payment element included in exit packages |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Exit package cost band (including any special payment element)** | |
| `STA0560` | &lt;£10,000 | + |
| `STA0570` | £10,000 - £25,000 | + |
| `STA0580` | £25,001 - £50,000 | + |
| `STA0590` | £50,001 - £100,000 | + |
| `STA0600` | £100,001 - £150,000 | + |
| `STA0610` | £150,001 - £200,000 | + |
| `STA0620` | >£200,000 | + |
| `STA0630` | Total | + |

The prior year figures are in ledger 8, with the same lines.

#### Ledger 9: Exit packages: other (non-compulsory) departure payment

Explains the departures that were not compulsory, such as voluntary redundancy and agreed resignations.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A09CY25` | Payments agreed (number) |
| `A09CY26` | Total value of agreements |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `STA0720` | Voluntary redundancies including early retirement contractual costs | + |
| `STA0730` | Mutually agreed resignations (MARS) contractual costs | + |
| `STA0740` | Early retirements in the efficiency of the service contractual costs | + |
| `STA0750` | Contractual payments in lieu of notice | + |
| `STA0760` | Exit payments following employment tribunals or court orders | + |
| `STA0770` | Non-contractual payments requiring HMT / DHSC approval (special severance payments) | + |
| `STA0780` | Total | + |
| | **Of which** | |
| `STA0790` | Non-contractual payments requiring HMT / DHSC approval made to individuals where the payment value was more than 12 months’ of their annual salary | + |

[Back to contents](#contents)

---

Previous: [Notes on income](2_income.md) | [Main data dictionary](../data_dictionary.md) | [All codes](../all_codes.md) | Next: [Notes on finance costs, gains and impairments](4_finance_costs_gains_and_impairments.md)
