# Notes on Income

The two books behind the income lines on the income statement: money earned from treating patients, and money earned from everything else.

## Contents

1. [Operating Income from Patient Care (TAC06 Op Inc 1)](#operating-income-from-patient-care-tac06-op-inc-1)
2. [Other Operating Income (TAC07 Op Inc 2)](#other-operating-income-tac07-op-inc-2)

Each book is explained in the same order: what it is, what it contains, the NHS England form and what the figures show. The
[Operating Income](../../financial_insights/notes_to_the_accounts/01_op_inc_operating_income.ipynb) notebook extracts both with SQL.

---

# Operating Income from Patient Care (TAC06 Op Inc 1)

## What TAC06 Op Inc 1 Is

This is the main income book: everything the trust earns from treating patients.

Most of the money comes from **integrated care boards**, the local NHS bodies that plan and pay for care, and from **NHS England**, which pays for specialised services. The words **aligned payment and incentive** describe the main NHS contract: a fixed amount agreed in advance, plus a variable amount that depends on how many patients are treated.

## What TAC06 Op Inc 1 Contains

Three ledgers, 38 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| Ledger 1: Income from patient care (by nature) | Splits patient income into acute, mental health, ambulance and community services. Use it to see what the trust was paid to do. | 20 | `INC` |
| Ledger 2: Income from patient care (by source) | Splits the same total between integrated care boards, NHS England, local authorities, private patients and others. Never add it to ledger 1. | 14 | `INC`, `OPP` |
| Ledger 3: Overseas visitors (relating to patients charged directly by the provider) | For patients who must pay for their own care: how much was charged, collected and written off. | 4 | `OPP` |

## The TAC06 Op Inc 1 Form

![The TAC06 Op Inc 1 sheet in NHS England's 2025/26 guide, showing patient care income by nature, by source, and from overseas visitors.](../../project_guide/images/tac06_op_inc_1_guide.png)

*The TAC06 Op Inc 1 sheet in NHS England's 2025/26 guide. The total by nature is `INC0350` and the same total by source is `INC1220`.*

## What the TAC06 Op Inc 1 Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The book shows the same total twice, then adds a note. Ledger 1 shows income **by nature**: what the money was for. Ledger 2 shows it **by source**: who paid. Never add the two together.

**Income by nature.** The form groups the lines by type of service and gives no subtotals, so each group is the sum of its codes:

- **Acute services** (`INC0197` to `INC0210`) are by far the largest group.
- **Mental health services** (`INC0231` to `INC0260`) are second.
- **Ambulance services** (`INC0270` to `INC0290`) are earned by a small number of trusts.
- **Community services** (`INC0302` and `INC0310`) include work paid for by local authorities.
- **All services** (`INC0330` to `INC0340`) holds private patients, pension funding and other clinical income.

The total is income from patient care activities (`INC0350`).

**Fixed and variable income.** The main acute contract has a fixed part (`INC0198`) and a part that moves with the number of patients treated (`INC0197`). In 2025/26 about three quarters of it was fixed.

**Pension funding.** Additional pension contribution central funding (`INC0333`) is not cash the trust can spend. NHS England pays part of the employer pension contribution on the trust's behalf. The trust shows the same amount here as income and in [TAC09](3_expenditure_and_staff.md#staff-costs-and-numbers-tac09-staff) as a cost (`STA0250A`), so the result does not change.

**Income by source.** The same total is split by payer:

- Integrated care boards (`INC1115`) paid more than four fifths of it in 2025/26.
- NHS England (`INC1100`) was the second largest payer, mainly for specialised services.
- Local authorities (`INC1140`) pay for services such as public health.
- Private patients (`INC1170`) were under 1%.

The total (`INC1220`) equals `INC0350`.

**Overseas visitors.** This ledger follows patients who are charged directly:

- Income recognised this year (`OPP0010`) is what was billed.
- Cash payments received (`OPP0020`) were less than a third of that in 2025/26.
- Amounts added to the allowance for impairment (`OPP0030`) are bills the trust doubts it will collect.
- Amounts written off (`OPP0040`) are debts it has given up on.

The cash and write-offs also cover earlier years' bills, so the lines do not add up to one another.

**Account codes:** [TAC06 Op Inc 1 in the account codes list](../account_codes.md#tac06-op-inc-1-operating-income-from-patient-care)

[Back to contents](#contents)

---

# Other Operating Income (TAC07 Op Inc 2)

## What TAC07 Op Inc 2 Is

This covers income that does not come from treating patients: training doctors and nurses, research, donations, and services sold to other organisations. The split between the first two groups is an accounting one. The first group is income from contracts with customers (IFRS 15). The second falls under other standards, such as grants, donations and leases.

The line to know is `INC1365`, **total operating income**, which adds patient care and other income together.

## What TAC07 Op Inc 2 Contains

Three ledgers, 44 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| Ledger 1: Other operating income | Lists income that is not for patient care, such as training, research, donations and services sold to others, and ends with the trust's total operating income. | 29 | `INC`, `OPO` |
| Ledger 3: Fees and charges - aggregate of all schemes that, individually, have a cost exceeding £1m | For large charging schemes only, compares the income with the full cost of running them. | 3 | `OPO` |
| Ledger 4: Operating lease income and future receipts (trust as a lessor) | Shows rent earned this year and rent due in future years, where the trust is the landlord. | 12 | `OPO` |

## The TAC07 Op Inc 2 Form

![The TAC07 Op Inc 2 sheet in NHS England's 2025/26 guide, showing other operating income, fees and charges, and operating lease income.](../../project_guide/images/tac07_op_inc_2_guide.png)

*The TAC07 Op Inc 2 sheet in NHS England's 2025/26 guide. The ledger numbers go 1, 3, 4: there is no ledger 2.*

## What the TAC07 Op Inc 2 Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The book builds up to **total operating income**. It starts with other operating income in two groups, contracts and everything else, then brings in patient care income.

**Income from contracts.** These lines are earned by providing a service (IFRS 15), and make up most of the total:

- Education and training (`INC1240A`) is the largest. It mainly funds the training of doctors, nurses and other staff.
- Other contract income (`INC1350`) collects everything with no line of its own.
- Non-patient care services to other bodies (`INC1280A`) are services such as pathology or payroll sold to other organisations.
- Research and development (`INC1230A`) is funding for studies and trials.

**Other income.** These are grants, donations, leases and charity income, which fall under other accounting standards:

- Cash donations and grants for capital assets (`INC1260A`, `INC1260B` and `INC1260C`) pay for buildings and equipment. They count as income in full when recognised, which can make one year look better than it was.
- Contributions to expenditure (`INC1270A` and `INC1270B`) help with running costs.
- Operating lease income (`INC1340A` and `INC1340B`) is rent.
- Charitable fund income (`OPO0010`) belongs to the charities a trust consolidates.

Research and education also have a second code in this group (`INC1230B` and `INC1240B`). Add both codes to get the full amount.

**The totals.** Total other operating income is `INC1360`. The form then brings in patient care income (`INC1364`) and gives total operating income (`INC1365`). `INC1364` is not extra income: it is the total carried from [TAC06](#operating-income-from-patient-care-tac06-op-inc-1).

**Fees and charges.** Ledger 3 covers only charging schemes that each cost more than £1 million to run. It compares their income (`OPO0110`) with their full cost (`OPO0120`). In 2025/26 the two were almost equal.

**The trust as a landlord.** Ledger 4 has two parts. The first repeats the rent received this year (`OPO0320`), which is already inside ledger 1. The second shows rent due in future years (`OPO0410`), most of it after more than five years. It is a promise of future income, not income for this year.

**Account codes:** [TAC07 Op Inc 2 in the account codes list](../account_codes.md#tac07-op-inc-2-other-operating-income)

[Back to contents](#contents)

---

Previous: [The Main Financial Statements](1_main_financial_statements.md) | [Data guide](../README.md) | [Account Codes](../account_codes.md) | Next: [Notes on Expenditure and Staff](3_expenditure_and_staff.md)
