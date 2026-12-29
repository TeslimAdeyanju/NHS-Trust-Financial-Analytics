# Notes on income

The two books behind the income lines on the income statement: money earned from treating patients, and money earned from everything else.

## Contents

1. [Operating income from patient care (TAC06 Op Inc 1)](#operating-income-from-patient-care-tac06-op-inc-1)
2. [Other operating income (TAC07 Op Inc 2)](#other-operating-income-tac07-op-inc-2)

Each book is explained in the same order: what it is, what it contains, the NHS England form and what the figures show.

---

# Operating income from patient care (TAC06 Op Inc 1)

## What TAC06 Op Inc 1 is

This is the main income book, and it shows the same total twice. Ledger 1 analyses it **by nature**, meaning the kind of service provided. Ledger 2 analyses it **by source**, meaning who paid. Both end on the same figure, so **never add the two together**.

Most of the money comes from **integrated care boards**, the local NHS bodies that plan and pay for care, and from **NHS England**, which pays for specialised services. The words **aligned payment and incentive** describe the main NHS contract: a fixed amount agreed in advance, plus a variable amount that depends on how many patients are treated.

## What TAC06 Op Inc 1 contains

Three ledgers, 38 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| Ledger 1: Income from patient care (by nature) | Splits patient income into acute, mental health, ambulance and community services. Use it to see what the trust was paid to do. | 20 | `INC` |
| Ledger 2: Income from patient care (by source) | Splits the same total between integrated care boards, NHS England, local authorities, private patients and others. Never add it to ledger 1. | 14 | `INC`, `OPP` |
| Ledger 3: Overseas visitors (relating to patients charged directly by the provider) | For patients who must pay for their own care: how much was charged, collected and written off. | 4 | `OPP` |

## The TAC06 Op Inc 1 form

![The TAC06 Op Inc 1 sheet in NHS England's 2025/26 guide, showing patient care income by nature, by source, and from overseas visitors.](../../docs/images/tac06_op_inc_1_guide.png)

*The TAC06 Op Inc 1 sheet in NHS England's 2025/26 guide. The total by nature is `INC0350` and the same total by source is `INC1220`.*

## What the TAC06 Op Inc 1 figures show

*The figures are 2025/26 totals for all trusts in this project, in £ million and rounded.*

**Ledger 1: what the money was for.** The bold headings are kinds of service. In 2025/26 the £133,382 million (`INC0350`) was
made up of:

- acute services, about £94,135 million, or 71%
- mental health services, about £16,780 million, or 13%
- community services, about £10,704 million, or 8%
- ambulance services, about £4,289 million, or 3%
- lines that apply to all trusts, about £7,476 million, or 6%

The form has no subtotals for these headings, so the figures above are the sum of the codes under each one.

**Fixed against variable income.** For acute services, `INC0198` is the fixed part of the main contract, £62,544 million, and
`INC0197` is the part that moves with activity, £19,858 million. Roughly three quarters of that contract income is therefore
fixed, whatever number of patients is treated.

**The pension line.** `INC0333`, £5,293 million, is not cash the trust can spend. NHS England pays part of the employer pension
contribution on the trust's behalf, so the trust shows the same amount as income here and as a cost in
[TAC09](3_expenditure_and_staff.md#staff-costs-and-numbers-tac09-staff), line `STA0250A`.

**Pay award funding.** Pay award central funding (`INC0332`) is blocked out for 2025/26 but open for 2024/25. The code still
exists only so that last year can be shown.

**Ledger 2: who paid.** The same £133,382 million (`INC1220`), split by payer. Integrated care boards (`INC1115`) paid £109,757
million, or 82%, and NHS England (`INC1100`) paid £17,765 million, or 13%. Private patients (`INC1170`) were £829 million, under
1%.

**Ledger 3: overseas visitors.** This follows the money for patients who are charged directly. Trusts recognised £157 million
(`OPP0010`), collected £47 million in cash (`OPP0020`) and wrote off £54 million (`OPP0040`). The cash and write-offs also
cover earlier years' invoices, so the three do not add up to one another.

**Account codes:** [TAC06 Op Inc 1 in the account codes list](../account_codes.md#tac06-op-inc-1-operating-income-from-patient-care)

[Back to contents](#contents)

---

# Other operating income (TAC07 Op Inc 2)

## What TAC07 Op Inc 2 is

This covers income that does not come from treating patients: training doctors and nurses, research, donations, and services sold to other organisations. The split between the first two groups is an accounting one. The first group is income from contracts with customers (IFRS 15). The second falls under other standards, such as grants, donations and leases.

The line to know is `INC1365`, **total operating income**, which adds patient care and other income together.

## What TAC07 Op Inc 2 contains

Three ledgers, 44 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| Ledger 1: Other operating income | Lists income that is not for patient care, such as training, research, donations and services sold to others, and ends with the trust's total operating income. | 29 | `INC`, `OPO` |
| Ledger 3: Fees and charges - aggregate of all schemes that, individually, have a cost exceeding £1m | For large charging schemes only, compares the income with the full cost of running them. | 3 | `OPO` |
| Ledger 4: Operating lease income and future receipts (trust as a lessor) | Shows rent earned this year and rent due in future years, where the trust is the landlord. | 12 | `OPO` |

## The TAC07 Op Inc 2 form

![The TAC07 Op Inc 2 sheet in NHS England's 2025/26 guide, showing other operating income, fees and charges, and operating lease income.](../../docs/images/tac07_op_inc_2_guide.png)

*The TAC07 Op Inc 2 sheet in NHS England's 2025/26 guide. The ledger numbers go 1, 3, 4: there is no ledger 2.*

## What the TAC07 Op Inc 2 figures show

*The figures are 2025/26 totals for all trusts in this project, in £ million and rounded.*

**Ledger 1, first block: contracts.** Four lines here make up most of other operating income in 2025/26:

- education and training (`INC1240A`), £4,359 million, mainly funding to train doctors, nurses and other staff
- other contract income (`INC1350`), £2,692 million
- services to other bodies that are not patient care (`INC1280A`), £2,243 million
- research and development (`INC1230A`), £1,533 million

**Ledger 1, second block: everything else.** These are grants, donations, leases and charity income. They are small in total,
but the capital donations matter. A grant for a new building counts as income in full when it is recognised, which can make one
year look better than it was.

**Paired codes.** Several subjects have two codes, one in each block. Research is `INC1230A` and `INC1230B`, and education is
`INC1240A` and `INC1240B`. The full amount is the two added together.

**The totals.** Other operating income came to £12,408 million (`INC1360`). The form then brings in patient care income
(`INC1364`) and gives total operating income of £145,790 million (`INC1365`). `INC1364` is not extra income: it is the
total carried from TAC06.

**Ledger 3: fees and charges.** This covers only charging schemes that each cost more than £1 million to run, and compares their
income (`OPO0110`) with their full cost (`OPO0120`).

**Ledger 4: the trust as a landlord.** The top half repeats the rent received this year, £160 million (`OPO0320`), which is
already inside ledger 1. The bottom half shows rent due in future years, £1,106 million (`OPO0410`). It is a promise of future
income, not income for this year.

**Account codes:** [TAC07 Op Inc 2 in the account codes list](../account_codes.md#tac07-op-inc-2-other-operating-income)

[Back to contents](#contents)

---

Previous: [The main financial statements](1_main_financial_statements.md) | [Data guide](../README.md) | [Account codes](../account_codes.md) | Next: [Notes on expenditure and staff](3_expenditure_and_staff.md)
