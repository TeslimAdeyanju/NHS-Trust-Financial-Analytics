# Notes on expenditure and staff

The two books behind the operating expenses line on the income statement: what the trust spent, and the staff who make up most of that spending.

## Contents

1. **[Operating expenditure (TAC08 Op Exp)](#operating-expenditure-tac08-op-exp)**
   - [What it is](#what-tac08-op-exp-is) | [What it contains](#what-tac08-op-exp-contains) | [The form](#the-tac08-op-exp-form) | [What the figures show](#what-the-tac08-op-exp-figures-show) | [Key ratios](#tac08-op-exp-key-ratios) | [Account codes](../account_codes.md#tac08-op-exp-operating-expenditure)
2. **[Staff costs and numbers (TAC09 Staff)](#staff-costs-and-numbers-tac09-staff)**
   - [What it is](#what-tac09-staff-is) | [What it contains](#what-tac09-staff-contains) | [The form](#the-tac09-staff-form) | [What the figures show](#what-the-tac09-staff-figures-show) | [Key ratios](#tac09-staff-key-ratios) | [Account codes](../account_codes.md#tac09-staff-staff-costs-and-numbers)

---

# Operating expenditure (TAC08 Op Exp)

## What TAC08 Op Exp is

This is the most useful book for cost analysis. It breaks the single operating expenses figure on the income statement into its parts. Staff are by far the largest line (`EXP0130`), followed by drugs and clinical supplies.

Several costs are peculiar to the NHS. The **clinical negligence premium** (`EXP0290A`) is the insurance contribution trusts pay to NHS Resolution, which settles claims from patients. **Purchase of healthcare** is care the trust pays another organisation to provide. **Mental health collaborative** lines appear where one trust holds the budget for a group and pays the others.

**In this project:** the source of `v_expenditure_breakdown`. It adds `EXP0130`, `EXP0140`, `EXP0300`, `EXP0320` and `EXP0350` to give pay, and treats depreciation, amortisation and impairments (`EXP0240`, `EXP0250`, `EXP0260`) as the charges to add back for EBITDA. Several smaller lines are not yet assigned to pay or non pay.

## What TAC08 Op Exp contains

Three ledgers, 74 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| Ledger 1: Operating expenditure | The full list of running costs, from staff and drugs to depreciation and clinical negligence. This is the main ledger for cost analysis. | 64 | `EXP`, `OPX` |
| Ledger 2: Other auditor remuneration | Shows what the auditor was paid for work other than the audit itself, because too much of it could affect their independence. | 9 | `OPX` |
| Ledger 3: Limitation on auditor's liability | A single figure: the most the auditor would have to pay if it were found at fault. | 1 | `OPX` |

## The TAC08 Op Exp form

![TAC08 Op Exp in the NHS England guide](../../docs/images/tac08_op_exp_guide.png)

*The TAC08 Op Exp sheet in NHS England's 2025/26 guide.*

![TAC08 auditor ledgers in the NHS England guide](../../docs/images/tac08_auditor_guide.png)

*Ledgers 2 and 3 of the TAC08 Op Exp sheet in NHS England's 2025/26 guide.*

## What the TAC08 Op Exp figures show

*The figures are 2025/26 totals for all trusts in this project, in £ million and rounded.*

**The total.** Running the trusts cost £147,095 million (`EXP0390`). Of that, £147,089 million belongs to continuing operations
(`OPX0030`) and only £6 million to services being given up (`OPX0040`). The continuing figure is the operating expenses line on
the [income statement](1_main_financial_statements.md#statement-of-comprehensive-income-tac02-soci), `SCI0125A`. Costs are positive here and negative there.

**Staff.** Staff and executive directors (`EXP0130`) cost £93,978 million, or 64% of the total. That is not the whole pay bill.
Staff costs also sit in research (`EXP0300`), education (`EXP0320`), redundancy (`EXP0350`) and three small lines (`EXP0380D`,
`EXP0380H` and `EXP0380L`). Together they come to £95,167 million, which agrees with `STA0366` in [TAC09](#staff-costs-and-numbers-tac09-staff) for every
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

**Ledger 2: other work by the auditor.** The statutory audit cost £50 million (`EXP0280A` in ledger 1). Other work by the same
auditors came to only £0.7 million (`OPX0130`), across 21 trusts. That total is carried to `EXP0280B` in ledger 1, so do not add
it again.

**Ledger 3: the auditor's liability.** The limits add up to £194 million across 138 trusts (`OPX0140`). This is a cap on a possible
claim. It is not a cost and is not part of operating expenditure.

## TAC08 Op Exp key ratios

| Ratio | Formula | All trusts | Middle trust |
|---|---|:---:|:---:|
| **Pay as a share of income** | (`EXP0130` + `EXP0140` + `EXP0300` + `EXP0320` + `EXP0350`) ÷ income | 65.3% | 67.7% |
| **Drugs share of cost** | `EXP0170` ÷ `EXP0390` | 7.9% | 6.0% |
| **Clinical negligence share of cost** | `EXP0290A` ÷ `EXP0390` | 1.9% | 1.9% |
| **Non-cash share of cost** | (`EXP0240` + `EXP0250` + `EXP0260`) ÷ `EXP0390` | 5.0% | 4.6% |

- **Pay as a share of income:** How much of each £100 earned goes on staff. Mental health, community and ambulance trusts run higher, so compare within a sector.
- **Drugs share of cost:** High in specialist and acute trusts, low in mental health, community and ambulance trusts.
- **Clinical negligence share of cost:** The weight of the insurance premium. The highest, 11%, is a specialist hospital for women.
- **Non-cash share of cost:** How much of the reported cost used no cash this year. A jump usually means a large impairment.

The results are for 2025/26. "All trusts" adds every trust together and then divides. "Middle trust" is the median. Income is `SCI0100A` + `SCI0110A` from [TAC02](1_main_financial_statements.md#statement-of-comprehensive-income-tac02-soci). Pay as a share of income is already calculated in `v_kpis`.

**SQL.** One row for each trust and year:

```sql
WITH amounts AS (
    -- turn the code rows into one column per amount, in £000s
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code IN ('SCI0100A', 'SCI0110A') THEN total_000s END) AS income,
        SUM(CASE WHEN sub_code = 'EXP0390' THEN total_000s END) AS operating_costs,
        SUM(CASE WHEN sub_code IN ('EXP0130', 'EXP0140', 'EXP0300', 'EXP0320', 'EXP0350') THEN total_000s END) AS pay,
        SUM(CASE WHEN sub_code = 'EXP0170' THEN total_000s END) AS drugs,
        SUM(CASE WHEN sub_code = 'EXP0290A' THEN total_000s END) AS clinical_negligence,
        SUM(CASE WHEN sub_code IN ('EXP0240', 'EXP0250', 'EXP0260') THEN total_000s END) AS non_cash_charges
    FROM nhs_silver.fct_tac
    WHERE main_code IN ('A02CY01', 'A08CY01')
    GROUP BY org_code, financial_year
)
SELECT
    org_code,
    financial_year,
    ROUND(100 * pay / NULLIF(income, 0), 1) AS pay_pct_income,
    ROUND(100 * drugs / NULLIF(operating_costs, 0), 1) AS drugs_pct_cost,
    ROUND(100 * clinical_negligence / NULLIF(operating_costs, 0), 1) AS negligence_pct_cost,
    ROUND(100 * non_cash_charges / NULLIF(operating_costs, 0), 1) AS non_cash_pct_cost
FROM amounts
ORDER BY financial_year, org_code;
```

**Account codes:** [TAC08 Op Exp in the account codes list](../account_codes.md#tac08-op-exp-operating-expenditure)

[Back to contents](#contents)

---

# Staff costs and numbers (TAC09 Staff)

## What TAC09 Staff is

This book explains the largest cost in the NHS. Ledger 2 analyses the pay bill and ledger 3 counts the staff. Numbers are given as **whole-time equivalents**, so two people each working half a week count as one.

**Bank** staff are workers the trust can call on for extra shifts. **Agency** staff come from an outside company and usually cost more, so agency spending is watched closely.

Each line appears for the total, permanent staff and other staff. The 2025/26 files also repeat the total under `A09CY01A`. Use **only `A09CY01`** or you will count staff more than once.

**In this project:** the source of `v_workforce`: total staff `STA0490` and pay bill `STA0366`.

## What TAC09 Staff contains

Six ledgers, 51 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| Ledger 2: Employee expenses (Group after consolidation of charity) | Breaks staff cost into salaries, social security, pensions, bank and agency staff. | 18 | `STA` |
| Ledger 3: Average number of employees (WTE basis) | Gives average whole-time equivalents for each staff group, such as doctors, nurses and administrators. Divide the pay bill by its total to get cost per person. | 12 | `STA` |
| Ledger 5: Early retirements due to ill health | The number of cases and their cost. | 2 | `STA` |
| Ledger 6: Staff sickness absence | Days lost and the average for each member of staff. It covers the calendar year, not the financial year. Measured in numbers, not pounds. | 3 | `STA` |
| Ledger 7: Reporting of other compensation schemes - exit packages | Counts redundancy and other departure payments in bands, from under £10,000 to over £200,000. | 8 | `STA` |
| Ledger 9: Exit packages: other (non-compulsory) departure payment | Explains the departures that were not compulsory, such as voluntary redundancy and agreed resignations. | 8 | `STA` |

## The TAC09 Staff form

![Ledgers 2 and 3 of the TAC09 Staff sheet in NHS England's 2025/26 guide, showing the pay bill and staff numbers.](../../docs/images/tac09_staff_guide.png)

*Ledgers 2 and 3 of the TAC09 Staff sheet in NHS England's 2025/26 guide: the pay bill, then the staff numbers. The chequered cells are blocked, because bank and agency staff cannot be permanent.*

![Ledgers 5, 6 and 7 of the TAC09 Staff sheet in NHS England's 2025/26 guide, showing ill health retirements, sickness absence and exit packages.](../../docs/images/tac09_sickness_and_exits_guide.png)

*Ledgers 5, 6 and 7: ill health retirements, sickness absence and exit packages.*

![Ledger 9 of the TAC09 Staff sheet in NHS England's 2025/26 guide, showing non-compulsory departure payments.](../../docs/images/tac09_departures_guide.png)

*Ledger 9 of the TAC09 Staff sheet in NHS England's 2025/26 guide.*

## What the TAC09 Staff figures show

*The figures are 2025/26 totals for all trusts in this project, in £ million and rounded.*

**Ledger 2: what makes up the pay bill.** Gross staff costs were £95,753 million (`STA0330`):

- salaries and wages (`STA0230`), £70,061 million, or 73%
- pension contributions to the NHS scheme (`STA0250` and `STA0250A`), £13,400 million, or 14%
- social security costs (`STA0240`), £8,977 million, or 9%
- external bank staff (`STA0300`), £1,678 million, or 2%
- agency and contract staff (`STA0310`), £1,179 million, or 1%
- all other lines, £459 million

**From gross cost to the pay bill.** Trusts recovered £170 million from other bodies for staff they shared (`STA0340` and
`STA0350`), which leaves total staff costs of £95,583 million (`STA0360`). A further £416 million (`STA0365`) was for staff
working on buildings and systems, so it was added to the cost of those assets. The rest, £95,167 million (`STA0366`), is the pay
charged to the year.

**The pension line paid by NHS England.** `STA0250A`, £5,293 million, is paid on the trusts' behalf. The same amount appears as
income in [TAC06](2_income.md#operating-income-from-patient-care-tac06-op-inc-1), line `INC0333`, so it does not change the surplus or deficit.

**Ledger 3: who the staff are.** Trusts employed an average of 1,427,914 whole-time equivalents (`STA0490`), of whom 92% were
permanent. Nurses, midwives and health visitors (`STA0410`) were 30%, administration and estates (`STA0390`) 21%, healthcare
assistants and other support staff (`STA0400`) 20%, scientific, therapeutic and technical staff (`STA0430`) 12% and doctors and
dentists (`STA0370`) 11%.

**Cost per person.** The pay bill divided by staff numbers gives about £66,600 for each whole-time equivalent. This is the full
cost to the employer, including pension and social security, not average salary.

**Ledger 5: ill health retirements.** There were 1,137 cases (`STA0510`) valued at £96 million (`STA0520`).

**Ledger 6: sickness absence.** The middle trust lost 12 working days for each whole-time equivalent (`STA0550`). **Do not add this
ledger up across trusts.** Only 136 of the 200 filled it in, and a few entered figures that cannot be right, such as a workforce of
12 people at a trust that employs thousands.

**Ledgers 7 and 9: leaving payments.** Trusts agreed 9,417 exit packages costing £218 million (`STA0630`). Compulsory redundancies
were 1,805 of these and cost £83 million, about £45,700 each. The other 7,612 cost £136 million, about £17,800 each. Ledger 9
explains that second group: mutually agreed resignations (`STA0730`) were the largest part, at £83 million.

## TAC09 Staff key ratios

| Ratio | Formula | All trusts | Middle trust |
|---|---|:---:|:---:|
| **Pay bill per whole-time equivalent** | `STA0366` ÷ `STA0490` | £66,600 | £65,300 |
| **Agency share of staff cost** | `STA0310` ÷ `STA0330` | 1.2% | 1.1% |
| **Agency and external bank share** | (`STA0300` + `STA0310`) ÷ `STA0330` | 3.0% | 1.6% |
| **Administration and estates share of staff** | `STA0390` ÷ `STA0490` | 21.1% | 22.3% |

- **Pay bill per whole-time equivalent:** The yearly cost of one full-time member of staff, including pension and social security. Use the middle trust, because trusts that merged during the year distort the total.
- **Agency share of staff cost:** How far the trust relies on outside agencies, usually the most expensive way to cover a shift.
- **Agency and external bank share:** All bought-in temporary cover. Many trusts run their own bank and record it in salaries, so this is a minimum.
- **Administration and estates share of staff:** How much of the workforce is in support roles instead of direct care.

The results are for 2025/26. "All trusts" adds every trust together and then divides. "Middle trust" is the median. `v_kpis` has a similar measure, `cost_per_wte_000s`, that divides `EXP0130` by `STA0490`. It leaves out research, education and redundancy pay, so it is slightly lower.

**SQL.** One row for each trust and year:

```sql
WITH amounts AS (
    -- turn the code rows into one column per amount, in £000s
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code = 'STA0366' THEN total_000s END) AS pay_bill,
        SUM(CASE WHEN sub_code = 'STA0330' THEN total_000s END) AS gross_staff_cost,
        SUM(CASE WHEN sub_code = 'STA0310' THEN total_000s END) AS agency,
        SUM(CASE WHEN sub_code = 'STA0300' THEN total_000s END) AS external_bank,
        SUM(CASE WHEN sub_code = 'STA0490' THEN total_000s END) AS total_wte,
        SUM(CASE WHEN sub_code = 'STA0390' THEN total_000s END) AS admin_wte
    FROM nhs_silver.fct_tac
    WHERE main_code = 'A09CY01'
    GROUP BY org_code, financial_year
)
SELECT
    org_code,
    financial_year,
    ROUND(1000 * pay_bill / NULLIF(total_wte, 0), 0) AS pay_bill_per_wte,
    ROUND(100 * agency / NULLIF(gross_staff_cost, 0), 1) AS agency_pct,
    ROUND(100 * (agency + external_bank) / NULLIF(gross_staff_cost, 0), 1) AS temporary_pct,
    ROUND(100 * admin_wte / NULLIF(total_wte, 0), 1) AS admin_wte_pct
FROM amounts
ORDER BY financial_year, org_code;
```

**Account codes:** [TAC09 Staff in the account codes list](../account_codes.md#tac09-staff-staff-costs-and-numbers)

[Back to contents](#contents)

---

Previous: [Notes on income](2_income.md) | [Data guide](../README.md) | [Account codes](../account_codes.md) | Next: [Notes on finance costs, gains and impairments](4_finance_costs_gains_and_impairments.md)
