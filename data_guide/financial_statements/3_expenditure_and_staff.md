# Notes on Expenditure and Staff

The two books behind the operating expenses line on the income statement: what the trust spent, and the staff who make up most of that spending.

## Contents

1. [Operating Expenditure (TAC08 Op Exp)](#operating-expenditure-tac08-op-exp)
2. [Staff Costs and Numbers (TAC09 Staff)](#staff-costs-and-numbers-tac09-staff)

Each book is explained in the same order: what it is, what it contains, the NHS England form and what the figures show. The
[Operating Expenditure](../../financial_insights/notes_to_the_accounts/02_op_exp_operating_expenditure.ipynb) and
[Staff Costs and Numbers](../../financial_insights/notes_to_the_accounts/03_staff_costs_and_numbers.ipynb) notebooks extract them with SQL.

---

# Operating Expenditure (TAC08 Op Exp)

## What TAC08 Op Exp Is

This is the most useful book for cost analysis. It breaks the single operating expenses figure on the income statement into its parts. Staff are by far the largest line (`EXP0130`), followed by drugs and clinical supplies.

Several costs are peculiar to the NHS. The **clinical negligence premium** (`EXP0290A`) is the insurance contribution trusts pay to NHS Resolution, which settles claims from patients. **Purchase of healthcare** is care the trust pays another organisation to provide. **Mental health collaborative** lines appear where one trust holds the budget for a group and pays the others.

**In this project:** the source of `v_expenditure_breakdown`. It adds the staff lines (`EXP0130`, `EXP0140`, `EXP0300`, `EXP0320`, `EXP0350`, `EXP0380D`, `EXP0380H` and `EXP0380L`) to give pay, and treats depreciation, amortisation and impairments (`EXP0240`, `EXP0250`, `EXP0260`) as the charges to add back for EBITDA.

## What TAC08 Op Exp Contains

Three ledgers, 74 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| Ledger 1: Operating expenditure | The full list of running costs, from staff and drugs to depreciation and clinical negligence. This is the main ledger for cost analysis. | 64 | `EXP`, `OPX` |
| Ledger 2: Other auditor remuneration | Shows what the auditor was paid for work other than the audit itself, because too much of it could affect their independence. | 9 | `OPX` |
| Ledger 3: Limitation on auditor's liability | A single figure: the most the auditor would have to pay if it were found at fault. | 1 | `OPX` |

## The TAC08 Op Exp Form

![TAC08 Op Exp in the NHS England guide](../../project_guide/images/tac08_op_exp_guide.png)

*The TAC08 Op Exp sheet in NHS England's 2025/26 guide.*

![TAC08 auditor ledgers in the NHS England guide](../../project_guide/images/tac08_auditor_guide.png)

*Ledgers 2 and 3 of the TAC08 Op Exp sheet in NHS England's 2025/26 guide.*

## What the TAC08 Op Exp Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The main ledger lists every running cost and ends with **total operating expenditure** (`EXP0390`). Costs are positive here and negative on the [income statement](1_main_financial_statements.md#statement-of-comprehensive-income-tac02-soci). The part that belongs to continuing operations (`OPX0030`) equals `SCI0125A` there.

**Staff costs.** Staff and executive directors (`EXP0130`) is the largest line, at almost two thirds of the total in 2025/26. It is not the whole pay bill. Staff costs also sit on these lines:

- research and development (`EXP0300`)
- education and training (`EXP0320`)
- redundancy (`EXP0350`)
- internal audit, early retirements, and losses and special payments (`EXP0380D`, `EXP0380H` and `EXP0380L`)

Together they agree with the pay bill in [TAC09](#staff-costs-and-numbers-tac09-staff) (`STA0366`). Non-executive directors (`EXP0140`) are listed separately and are not part of it.

**Drugs and supplies.** These are the costs that move most closely with patient care:

- Drugs (`EXP0170`) is the second largest line in the book.
- Clinical supplies (`EXP0150`) covers items such as dressings, implants and laboratory materials.
- General supplies (`EXP0160`) covers non-clinical items such as cleaning and catering.

**Purchase of healthcare.** This is care the trust pays another organisation to provide:

- `EXP0100` is bought from NHS bodies and `EXP0110` from providers outside the NHS.
- `EXP0102` and `EXP0112` are the same two groups for mental health collaboratives, where one trust holds the budget and pays the others.

Most of this money went outside the NHS in 2025/26.

**Buildings.** Three lines cover the cost of running the estate:

- Other premises costs (`EXP0220`) include energy, repairs and maintenance.
- Business rates (`EXP0210`) are the tax on property.
- PFI and LIFT charges (`EXP0370`) are the service part of private finance payments. The interest is a finance cost and the debt is on the balance sheet.

**Non-cash costs.** Three lines use no cash this year, and all three are added back to reach EBITDA:

- Depreciation (`EXP0240`) spreads the cost of buildings and equipment over their useful lives.
- Amortisation (`EXP0250`) does the same for software and other intangible assets.
- Impairments (`EXP0260`) are falls in asset value, less any reversals.

**Clinical negligence.** The premium (`EXP0290A`) is the trust's yearly contribution to NHS Resolution, which settles claims from patients. It is not the value of claims against the trust.

**Work by the auditor.** The statutory audit fee is `EXP0280A` in ledger 1. Ledger 2 lists any other work the auditor did, and its total (`OPX0130`) is carried to `EXP0280B` in ledger 1, so do not add it again. Ledger 3 is the limit on the auditor's liability (`OPX0140`). It is a cap on a possible claim, not a cost.

**Account codes:** [TAC08 Op Exp in the account codes list](../account_codes.md#tac08-op-exp-operating-expenditure)

[Back to contents](#contents)

---

# Staff Costs and Numbers (TAC09 Staff)

## What TAC09 Staff Is

This book explains the largest cost in the NHS. Ledger 2 analyses the pay bill and ledger 3 counts the staff. Numbers are given as **whole-time equivalents**, so two people each working half a week count as one.

**Bank** staff are workers the trust can call on for extra shifts. **Agency** staff come from an outside company and usually cost more, so agency spending is watched closely.

Each line appears for the total, permanent staff and other staff. The 2025/26 files also repeat the total under `A09CY01A`. Use **only `A09CY01`** or you will count staff more than once.

**In this project:** the source of `v_workforce`: total staff `STA0490` and pay bill `STA0366`.

## What TAC09 Staff Contains

Six ledgers, 51 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| Ledger 2: Employee expenses (Group after consolidation of charity) | Breaks staff cost into salaries, social security, pensions, bank and agency staff. | 18 | `STA` |
| Ledger 3: Average number of employees (WTE basis) | Gives average whole-time equivalents for each staff group, such as doctors, nurses and administrators. Divide the pay bill by its total to get cost per person. | 12 | `STA` |
| Ledger 5: Early retirements due to ill health | The number of cases and their cost. | 2 | `STA` |
| Ledger 6: Staff sickness absence | Days lost and the average for each member of staff. It covers the calendar year, not the financial year. Measured in numbers, not pounds. | 3 | `STA` |
| Ledger 7: Reporting of other compensation schemes - exit packages | Counts redundancy and other departure payments in bands, from under £10,000 to over £200,000. | 8 | `STA` |
| Ledger 9: Exit packages: other (non-compulsory) departure payment | Explains the departures that were not compulsory, such as voluntary redundancy and agreed resignations. | 8 | `STA` |

## The TAC09 Staff Form

![Ledgers 2 and 3 of the TAC09 Staff sheet in NHS England's 2025/26 guide, showing the pay bill and staff numbers.](../../project_guide/images/tac09_staff_guide.png)

*Ledgers 2 and 3 of the TAC09 Staff sheet in NHS England's 2025/26 guide: the pay bill, then the staff numbers. The chequered cells are blocked, because bank and agency staff cannot be permanent.*

![Ledgers 5, 6 and 7 of the TAC09 Staff sheet in NHS England's 2025/26 guide, showing ill health retirements, sickness absence and exit packages.](../../project_guide/images/tac09_sickness_and_exits_guide.png)

*Ledgers 5, 6 and 7: ill health retirements, sickness absence and exit packages.*

![Ledger 9 of the TAC09 Staff sheet in NHS England's 2025/26 guide, showing non-compulsory departure payments.](../../project_guide/images/tac09_departures_guide.png)

*Ledger 9 of the TAC09 Staff sheet in NHS England's 2025/26 guide.*

## What the TAC09 Staff Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The book answers three questions: what staff cost, how many there are, and what was paid to those who left.

**Gross staff costs.** Ledger 2 lists what makes up the pay bill:

- Salaries and wages (`STA0230`) are almost three quarters of it.
- Pension contributions (`STA0250` and `STA0250A`) are the second largest cost. `STA0250A` is the part NHS England pays on the trust's behalf, which is matched by income in [TAC06](2_income.md#operating-income-from-patient-care-tac06-op-inc-1) (`INC0333`).
- Social security costs (`STA0240`) are the employer's national insurance.
- External bank staff (`STA0300`) and agency staff (`STA0310`) are bought-in temporary cover.

The total is gross staff costs (`STA0330`).

**From gross cost to the pay bill.** Two adjustments follow:

- Recoveries (`STA0340` and `STA0350`) are amounts other bodies paid for staff they shared. Taking them off gives total staff costs (`STA0360`).
- Capitalised costs (`STA0365`) are the pay of staff working on buildings and systems, which is added to the cost of those assets.

What is left is the pay charged to the year (`STA0366`). This is the figure to use as the pay bill.

**Staff numbers.** Ledger 3 gives the average number of whole-time equivalents (`STA0490`), split by staff group:

- Nurses, midwives and health visitors (`STA0410`) are the largest group.
- Administration and estates (`STA0390`) is second.
- Healthcare assistants and other support staff (`STA0400`) are third.
- Scientific, therapeutic and technical staff (`STA0430`) and doctors and dentists (`STA0370`) follow.

Dividing the pay bill by total staff numbers gives the cost of one whole-time equivalent. It is the full cost to the employer, including pension and social security, not average salary.

**Ill health retirements.** Ledger 5 gives the number of cases (`STA0510`) and their value (`STA0520`).

**Sickness absence.** Ledger 6 gives the days lost (`STA0530`), average staff numbers (`STA0540`) and the average days lost for each whole-time equivalent (`STA0550`). It covers the calendar year. **Do not add it up across trusts:** some left it blank and a few entered figures that cannot be right.

**Leaving payments.** Ledger 7 counts exit packages by size, from under £10,000 (`STA0560`) to over £200,000 (`STA0620`), and separates compulsory redundancies from other departures. Ledger 9 explains the other departures. Mutually agreed resignations (`STA0730`) were the largest part of them in 2025/26.

**Account codes:** [TAC09 Staff in the account codes list](../account_codes.md#tac09-staff-staff-costs-and-numbers)

[Back to contents](#contents)

---

Previous: [Notes on Income](2_income.md) | [Data guide](../README.md) | [Account Codes](../account_codes.md) | Next: [Notes on Finance Costs, Gains and Impairments](4_finance_costs_gains_and_impairments.md)
