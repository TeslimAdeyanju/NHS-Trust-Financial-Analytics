# KPI Definitions

[Back to the analysis](../README.md)

The four KPIs this project calculates, as implemented in [`data_pipeline/sql/views/v_kpis.sql`](../../data_pipeline/sql/views/v_kpis.sql):
one row per trust per financial year. If this page and the view ever disagree, the view is right.

Amounts are in £000s and ratios are rounded to one decimal place. The RAG (red, amber, green) bands are
**project bands, not NHS England regulatory ratings**.

| KPI | Column | Formula |
|---|---|---|
| EBITDA margin % | `ebitda_margin_pct` | (Operating surplus + depreciation, amortisation and impairments) ÷ total income × 100 |
| Pay as % of income | `pay_pct_income` | Pay costs ÷ total income × 100 |
| Cost per WTE (£000s) | `cost_per_wte_000s` | Staff costs ÷ average whole-time equivalents |
| Net surplus margin % | `net_surplus_margin_pct` | Surplus or deficit for the year ÷ total income × 100 |

Total income is patient care income (`SCI0100A`) plus other operating income (`SCI0110A`). Trusts with no
positive income are left out of the view.

---

More ratios, such as the current ratio and days of cash held, are on the [Key Ratios](key_ratios.md) page, each
with its SQL.

---

## 1. EBITDA Margin %

**What it shows:** the operating result before non-cash charges, as a share of income.

- Operating surplus: `SCI0140A`
- Added back: depreciation `EXP0240`, amortisation `EXP0250` and impairments net of reversals `EXP0260`

The column that holds the add-back is called `depreciation_amort_000s`, but it **includes impairments**.

| Band (`ebitda_rag`) | EBITDA margin |
|---|---|
| Green | 5% or more |
| Amber | 2% to below 5% |
| Red | Below 2% |
| Not assessed | Income, operating surplus or the add-back is missing |

EBITDA is not cash flow, and a negative margin is not the same as NHS England's official deficit measure.

## 2. Pay as % of Income

**What it shows:** how much of each pound of income goes on staff.

Pay is the sum of the TAC08 lines tagged `PAY`: staff and executive directors `EXP0130`, non-executive
directors `EXP0140`, research and development staff `EXP0300`, education and training staff `EXP0320`,
redundancy `EXP0350`, internal audit staff `EXP0380D`, early retirements `EXP0380H`, and the staff part of losses and
special payments `EXP0380L`.

The view sets no RAG band. The Power BI measure `Pay RAG` uses below 65% green, 65% to below 70% amber and 70%
or more red. Mental health and community trusts naturally run higher than acute trusts, so compare within a sector.

## 3. Cost per WTE

**What it shows:** the average annual cost of one whole-time equivalent member of staff.

- Staff costs: `EXP0130` from TAC08. This is narrower than the pay total in KPI 2.
- Whole-time equivalents: `STA0490` from TAC09, main code `A09CY01`, the average for the year. It includes
  permanent and other staff.

Quote it as a **median** across trusts. A trust that merged during the year reports part-year pay against
average staff numbers, which distorts a mean. There is no RAG band.

## 4. Net Surplus Margin %

**What it shows:** the bottom line after finance costs and impairments, as a share of income. The numerator is
`SCI0240`.

| Band (`surplus_rag`) | Net surplus margin |
|---|---|
| Green | 0% or more |
| Amber | -2% to below 0% |
| Red | Below -2% |

---

## Deficit Flag

`is_deficit` is 1 when the **operating** result (`SCI0140A`) is negative. It is not NHS England's official
measure, which is taken before impairments and after finance costs, so the counts differ. See the
[financial reconciliation](../reports/nhs_financial_reconciliation.md).

## Not Calculated

These common NHS measures need data that the annual TAC return does not provide in this project:

| Measure | What is missing |
|---|---|
| Cost Improvement Programme achievement % | Savings plan and delivery data |
| Budget variance % | Budgets; TAC holds actuals only |
| Capital spend as % of plan | Capital plans |
