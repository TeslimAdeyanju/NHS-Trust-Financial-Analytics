# Key ratios

[Back to the analysis](../README.md)

The ratios calculated from the trusts' accounts, grouped by the statement or note they come from, each with the SQL
that produces one row for each trust and year. The [Data Guide](../../data_guide/README.md) explains the statements themselves.

## Contents

1. [Income statement ratios (TAC02)](#income-statement-ratios-tac02)
2. [Balance sheet ratios (TAC03)](#balance-sheet-ratios-tac03)
3. [Cash flow ratios (TAC05)](#cash-flow-ratios-tac05)
4. [Patient care income ratios (TAC06)](#patient-care-income-ratios-tac06)
5. [Other operating income ratios (TAC07)](#other-operating-income-ratios-tac07)
6. [Operating cost ratios (TAC08)](#operating-cost-ratios-tac08)
7. [Staff ratios (TAC09)](#staff-ratios-tac09)

**How the results are shown.** All results are for 2025/26. "All trusts" adds every trust together and then divides.
"Middle trust" is the median trust. Amounts are read from `nhs_silver.fct_tac` in £000s.

The four KPIs the project reports, with their red, amber and green bands, are on the [KPI definitions](kpi_definitions.md) page.

---

## Income statement ratios (TAC02)

Source: [Statement of Comprehensive Income](../../data_guide/financial_statements/1_main_financial_statements.md#statement-of-comprehensive-income-tac02-soci).

| Ratio | Formula | All trusts | Middle trust |
|---|---|:---:|:---:|
| **Operating margin** | `SCI0140A` ÷ income | -0.9% | -0.1% |
| **EBITDA margin** | (`SCI0140A` + `EXP0240` + `EXP0250` + `EXP0260`) ÷ income | 4.2% | 4.4% |
| **Net finance cost share** | -`SCI0180` ÷ income | 1.3% | 0.9% |
| **Net surplus margin** | `SCI0240` ÷ income | -2.2% | -1.2% |

- **Operating margin:** What is left from each £100 of income after running costs. Below zero means running costs were higher than income.
- **EBITDA margin:** The same result before depreciation, amortisation and impairments. It is a fairer comparison between trusts with old and new buildings.
- **Net finance cost share:** How much income goes on interest and the dividend to the government. Trusts with private finance hospitals run higher.
- **Net surplus margin:** The final result as a share of income, after everything.

Income is `SCI0100A` + `SCI0110A`. The three `EXP` codes come from [TAC08](../../data_guide/financial_statements/3_expenditure_and_staff.md#operating-expenditure-tac08-op-exp). EBITDA margin and net surplus margin are already calculated in `v_kpis`.

```sql
WITH amounts AS (
    -- turn the code rows into one column per amount, in £000s
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code IN ('SCI0100A', 'SCI0110A') THEN total_000s END) AS income,
        SUM(CASE WHEN sub_code = 'SCI0140A' THEN total_000s END) AS operating_surplus,
        SUM(CASE WHEN sub_code IN ('EXP0240', 'EXP0250', 'EXP0260') THEN total_000s END) AS non_cash_charges,
        SUM(CASE WHEN sub_code = 'SCI0180' THEN total_000s END) AS net_finance_costs,
        SUM(CASE WHEN sub_code = 'SCI0240' THEN total_000s END) AS net_surplus
    FROM nhs_silver.fct_tac
    WHERE main_code IN ('A02CY01', 'A08CY01')
    GROUP BY org_code, financial_year
)
SELECT
    org_code,
    financial_year,
    ROUND(100 * operating_surplus / NULLIF(income, 0), 1) AS operating_margin_pct,
    ROUND(100 * (operating_surplus + non_cash_charges) / NULLIF(income, 0), 1) AS ebitda_margin_pct,
    ROUND(-100 * net_finance_costs / NULLIF(income, 0), 1) AS finance_cost_pct,
    ROUND(100 * net_surplus / NULLIF(income, 0), 1) AS net_surplus_margin_pct
FROM amounts
ORDER BY financial_year, org_code;
```

[Back to contents](#contents)

---

## Balance sheet ratios (TAC03)

Source: [Statement of Financial Position](../../data_guide/financial_statements/1_main_financial_statements.md#statement-of-financial-position-tac03-sofp).

| Ratio | Formula | All trusts | Middle trust |
|---|---|:---:|:---:|
| **Current ratio** | `BAL1250` ÷ -`BAL1320` | 0.91 | 0.90 |
| **Quick ratio** | (`BAL1250` - `BAL1190`) ÷ -`BAL1320` | 0.83 | 0.82 |
| **Debt to total assets** | -(`BAL1270` + `BAL1350`) ÷ (`BAL1180` + `BAL1250`) | 23.1% | 12.5% |

- **Current ratio:** Whether assets due within a year cover debts due within a year. Below 1 means they do not.
- **Quick ratio:** The same test without inventories, which cannot be turned into cash quickly.
- **Debt to total assets:** How much of what the trust owns is financed by loans, leases and private finance.

Liabilities are stored as negatives on this book, so the formulas turn them positive.

```sql
WITH amounts AS (
    -- turn the code rows into one column per amount, in £000s
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code = 'BAL1180' THEN total_000s END) AS non_current_assets,
        SUM(CASE WHEN sub_code = 'BAL1250' THEN total_000s END) AS current_assets,
        SUM(CASE WHEN sub_code = 'BAL1190' THEN total_000s END) AS inventories,
        SUM(CASE WHEN sub_code = 'BAL1320' THEN total_000s END) AS current_liabilities,
        SUM(CASE WHEN sub_code IN ('BAL1270', 'BAL1350') THEN total_000s END) AS borrowings
    FROM nhs_silver.fct_tac
    WHERE main_code = 'A03CY01'
    GROUP BY org_code, financial_year
)
SELECT
    org_code,
    financial_year,
    ROUND(current_assets / NULLIF(-current_liabilities, 0), 2) AS current_ratio,
    ROUND((current_assets - inventories) / NULLIF(-current_liabilities, 0), 2) AS quick_ratio,
    ROUND(-100 * borrowings / NULLIF(non_current_assets + current_assets, 0), 1) AS debt_to_assets_pct
FROM amounts
ORDER BY financial_year, org_code;
```

[Back to contents](#contents)

---

## Cash flow ratios (TAC05)

Source: [Statement of Cash Flows](../../data_guide/financial_statements/1_main_financial_statements.md#statement-of-cash-flows-tac05-socf).

| Ratio | Formula | All trusts | Middle trust |
|---|---|:---:|:---:|
| **Days of cash held** | `SCF0355` ÷ ((`EXP0390` - `EXP0240` - `EXP0250` - `EXP0260`) ÷ 365) | 26 days | 26 days |
| **Cash conversion** | `SCF0180` ÷ (`SCF0100` + `SCF0105` + `SCF0110`) | 88.6% | 88.5% |
| **Capital spending to depreciation** | -(`SCF0200` + `SCF0210`) ÷ `SCF0105` | 1.74 | 1.57 |

- **Days of cash held:** How many days the trust could pay its running costs from the cash it holds, with nothing coming in.
- **Cash conversion:** How much of EBITDA arrived as cash. It is unreliable for a trust whose EBITDA is close to zero or negative.
- **Capital spending to depreciation:** Above 1 means the trust is investing faster than its assets are wearing out.

The `EXP` codes come from [TAC08](../../data_guide/financial_statements/3_expenditure_and_staff.md#operating-expenditure-tac08-op-exp). They are taken out of cost because they use no cash.

```sql
WITH amounts AS (
    -- turn the code rows into one column per amount, in £000s
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code = 'SCF0355' THEN total_000s END) AS closing_cash,
        SUM(CASE WHEN sub_code = 'SCF0180' THEN total_000s END) AS operating_cash,
        SUM(CASE WHEN sub_code = 'SCF0100' THEN total_000s END) AS operating_surplus,
        SUM(CASE WHEN sub_code = 'SCF0105' THEN total_000s END) AS depreciation,
        SUM(CASE WHEN sub_code = 'SCF0110' THEN total_000s END) AS impairments,
        SUM(CASE WHEN sub_code IN ('SCF0200', 'SCF0210') THEN total_000s END) AS capital_spend,
        SUM(CASE WHEN sub_code = 'EXP0390' THEN total_000s END) AS operating_costs,
        SUM(CASE WHEN sub_code IN ('EXP0240', 'EXP0250', 'EXP0260') THEN total_000s END) AS non_cash_charges
    FROM nhs_silver.fct_tac
    WHERE main_code IN ('A05CY01', 'A08CY01')
    GROUP BY org_code, financial_year
)
SELECT
    org_code,
    financial_year,
    ROUND(closing_cash / NULLIF((operating_costs - non_cash_charges) / 365, 0), 1) AS cash_days,
    ROUND(100 * operating_cash / NULLIF(operating_surplus + depreciation + impairments, 0), 1) AS cash_conversion_pct,
    ROUND(-capital_spend / NULLIF(depreciation, 0), 2) AS capital_to_depreciation
FROM amounts
ORDER BY financial_year, org_code;
```

[Back to contents](#contents)

---

## Patient care income ratios (TAC06)

Source: [Operating income from patient care](../../data_guide/financial_statements/2_income.md#operating-income-from-patient-care-tac06-op-inc-1).

| Ratio | Formula | All trusts | Middle trust |
|---|---|:---:|:---:|
| **Fixed share of the acute contract** | `INC0198` ÷ (`INC0197` + `INC0198`) | 75.9% | 74.2% |
| **Reliance on integrated care boards** | `INC1115` ÷ `INC1220` | 82.3% | 85.6% |
| **Private patient share** | `INC1170` ÷ `INC1220` | 0.6% | 0.0% |

- **Fixed share of the acute contract:** How much of the main acute contract is safe if activity falls. A lower figure means income depends more on patient numbers.
- **Reliance on integrated care boards:** How far the trust depends on local commissioners. Specialist trusts rely less on them and more on NHS England.
- **Private patient share:** How much patient income comes from people who pay privately.

The acute contract ratio leaves out trusts with no acute contract. Use it from 2023/24 only: `INC0197` starts that year, and before it `INC0198` held the whole block contract. Integrated care boards replaced clinical commissioning groups in July 2022, so `INC1115` is empty for 2021/22 and covers only part of 2022/23.

```sql
WITH amounts AS (
    -- turn the code rows into one column per amount, in £000s
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code = 'INC0197' THEN total_000s END) AS api_variable,
        SUM(CASE WHEN sub_code = 'INC0198' THEN total_000s END) AS api_fixed,
        SUM(CASE WHEN sub_code = 'INC1220' THEN total_000s END) AS patient_income,
        SUM(CASE WHEN sub_code = 'INC1115' THEN total_000s END) AS icb_income,
        SUM(CASE WHEN sub_code = 'INC1170' THEN total_000s END) AS private_income
    FROM nhs_silver.fct_tac
    WHERE main_code = 'A06CY01'
    GROUP BY org_code, financial_year
)
SELECT
    org_code,
    financial_year,
    ROUND(100 * api_fixed / NULLIF(api_fixed + api_variable, 0), 1) AS acute_fixed_pct,
    ROUND(100 * icb_income / NULLIF(patient_income, 0), 1) AS icb_share_pct,
    ROUND(100 * private_income / NULLIF(patient_income, 0), 1) AS private_share_pct
FROM amounts
ORDER BY financial_year, org_code;
```

[Back to contents](#contents)

---

## Other operating income ratios (TAC07)

Source: [Other operating income](../../data_guide/financial_statements/2_income.md#other-operating-income-tac07-op-inc-2).

| Ratio | Formula | All trusts | Middle trust |
|---|---|:---:|:---:|
| **Other income share** | `INC1360` ÷ `INC1365` | 8.5% | 6.7% |
| **Education and training share** | (`INC1240A` + `INC1240B`) ÷ `INC1360` | 36.6% | 43.9% |
| **Research share** | (`INC1230A` + `INC1230B`) ÷ `INC1360` | 13.3% | 5.2% |

- **Other income share:** How much of total income does not come from treating patients.
- **Education and training share:** How far other income depends on training contracts.
- **Research share:** How much of other income is research funding.

```sql
WITH amounts AS (
    -- turn the code rows into one column per amount, in £000s
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code = 'INC1360' THEN total_000s END) AS other_income,
        SUM(CASE WHEN sub_code = 'INC1365' THEN total_000s END) AS total_income,
        SUM(CASE WHEN sub_code IN ('INC1240A', 'INC1240B') THEN total_000s END) AS education_income,
        SUM(CASE WHEN sub_code IN ('INC1230A', 'INC1230B') THEN total_000s END) AS research_income
    FROM nhs_silver.fct_tac
    WHERE main_code = 'A07CY01'
    GROUP BY org_code, financial_year
)
SELECT
    org_code,
    financial_year,
    ROUND(100 * other_income / NULLIF(total_income, 0), 1) AS other_income_pct,
    ROUND(100 * education_income / NULLIF(other_income, 0), 1) AS education_share_pct,
    ROUND(100 * research_income / NULLIF(other_income, 0), 1) AS research_share_pct
FROM amounts
ORDER BY financial_year, org_code;
```

[Back to contents](#contents)

---

## Operating cost ratios (TAC08)

Source: [Operating expenditure](../../data_guide/financial_statements/3_expenditure_and_staff.md#operating-expenditure-tac08-op-exp).

| Ratio | Formula | All trusts | Middle trust |
|---|---|:---:|:---:|
| **Pay as a share of income** | pay ÷ income | 65.3% | 67.7% |
| **Drugs share of cost** | `EXP0170` ÷ `EXP0390` | 7.9% | 6.0% |
| **Clinical negligence share of cost** | `EXP0290A` ÷ `EXP0390` | 1.9% | 1.9% |
| **Non-cash share of cost** | (`EXP0240` + `EXP0250` + `EXP0260`) ÷ `EXP0390` | 5.0% | 4.6% |

- **Pay as a share of income:** How much of each £100 earned goes on staff. Mental health, community and ambulance trusts run higher, so compare within a sector.
- **Drugs share of cost:** High in specialist and acute trusts, low in mental health, community and ambulance trusts.
- **Clinical negligence share of cost:** The weight of the insurance premium. The highest, 11%, is a specialist hospital for women.
- **Non-cash share of cost:** How much of the reported cost used no cash this year. A jump usually means a large impairment.

Income is `SCI0100A` + `SCI0110A` from [TAC02](../../data_guide/financial_statements/1_main_financial_statements.md#statement-of-comprehensive-income-tac02-soci). Pay is every staff line on TAC08: `EXP0130`, `EXP0140`, `EXP0300`, `EXP0320`, `EXP0350`, `EXP0380D`, `EXP0380H` and `EXP0380L`. Pay as a share of income is already calculated in `v_kpis`.

```sql
WITH amounts AS (
    -- turn the code rows into one column per amount, in £000s
    SELECT
        org_code,
        financial_year,
        SUM(CASE WHEN sub_code IN ('SCI0100A', 'SCI0110A') THEN total_000s END) AS income,
        SUM(CASE WHEN sub_code = 'EXP0390' THEN total_000s END) AS operating_costs,
        SUM(CASE WHEN sub_code IN ('EXP0130', 'EXP0140', 'EXP0300', 'EXP0320', 'EXP0350',
                                      'EXP0380D', 'EXP0380H', 'EXP0380L') THEN total_000s END) AS pay,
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

[Back to contents](#contents)

---

## Staff ratios (TAC09)

Source: [Staff costs and numbers](../../data_guide/financial_statements/3_expenditure_and_staff.md#staff-costs-and-numbers-tac09-staff).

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

`v_kpis` has a similar measure, `cost_per_wte_000s`, that divides `EXP0130` by `STA0490`. It leaves out research, education and redundancy pay, so it is slightly lower.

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

[Back to contents](#contents)
