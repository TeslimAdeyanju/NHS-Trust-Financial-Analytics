# The main financial statements

The four statements at the front of every set of accounts: the income statement, the balance sheet, the movements in equity and the cash flow. Every other book explains a line in one of these.

## Contents

1. **[Statement of Comprehensive Income (TAC02 SoCI)](#statement-of-comprehensive-income-tac02-soci)**
   - [What it is](#what-tac02-soci-is) | [What it contains](#what-tac02-soci-contains) | [The form](#the-tac02-soci-form) | [What the figures show](#what-the-tac02-soci-figures-show) | [Key ratios](#tac02-soci-key-ratios) | [Account codes](../account_codes.md#tac02-soci-statement-of-comprehensive-income)
2. **[Statement of Financial Position (TAC03 SoFP)](#statement-of-financial-position-tac03-sofp)**
   - [What it is](#what-tac03-sofp-is) | [What it contains](#what-tac03-sofp-contains) | [The form](#the-tac03-sofp-form) | [What the figures show](#what-the-tac03-sofp-figures-show) | [Key ratios](#tac03-sofp-key-ratios) | [Account codes](../account_codes.md#tac03-sofp-statement-of-financial-position)
3. **[Statement of Changes in Equity (TAC04 SOCIE)](#statement-of-changes-in-equity-tac04-socie)**
   - [What it is](#what-tac04-socie-is) | [What it contains](#what-tac04-socie-contains) | [The form](#the-tac04-socie-form) | [What the figures show](#what-the-tac04-socie-figures-show) | [Account codes](../account_codes.md#tac04-socie-statement-of-changes-in-equity)
4. **[Statement of Cash Flows (TAC05 SoCF)](#statement-of-cash-flows-tac05-socf)**
   - [What it is](#what-tac05-socf-is) | [What it contains](#what-tac05-socf-contains) | [The form](#the-tac05-socf-form) | [What the figures show](#what-the-tac05-socf-figures-show) | [Key ratios](#tac05-socf-key-ratios) | [Account codes](../account_codes.md#tac05-socf-statement-of-cash-flows)

---

# Statement of Comprehensive Income (TAC02 SoCI)

## What TAC02 SoCI is

This is the profit and loss account. NHS bodies do not aim to make a profit, so it speaks of a **surplus** or a **deficit** instead. It has three levels, and it matters which one you quote. The **operating surplus** (`SCI0140A`) is income less running costs. The **surplus for the year** (`SCI0240`) also takes off finance costs and the dividend paid to the government. **Total comprehensive income** (`SOC0190`) then adds changes in asset values that bypass the income statement.

Two lines are peculiar to the NHS. The **PDC dividend** (`SCI0170`) is a charge trusts pay the Department of Health and Social Care for the capital it has invested in them. **Transfers by absorption** (`SCI0210`) are the assets and liabilities that move when NHS bodies merge or hand over services: they can produce a large one-off gain or loss that says nothing about performance.

**In this project:** the source of the income, operating result and net result, through `v_income_expenditure` and `v_profit_and_loss`.

## What TAC02 SoCI contains

Two ledgers, 32 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| Ledger 1: Statement of comprehensive income | Runs from income, through costs and the surplus or deficit for the year, down to total comprehensive income. This is where most analysis starts. | 26 | `SCI`, `SOC` |
| Ledger 2: Allocation of surplus/ (deficit) for the period | Splits the same surplus or deficit between the trust and any outside owners of its subsidiaries. It adds no new income or cost. | 6 | `SOC` |

## The TAC02 SoCI form

![The TAC02 SoCI sheet in NHS England's 2025/26 guide, showing ledger 1, the Statement of Comprehensive Income, and ledger 2, the allocation of the surplus or deficit.](../../docs/images/tac02_soci_guide.png)

*The TAC02 SoCI sheet in NHS England's 2025/26 guide. It is a blank form, so the figures are zero.*

## What the TAC02 SoCI figures show

*The figures are 2025/26 totals for all trusts in this project, in £ million and rounded.*

**Top block: the operating result.** Three lines and a total. In 2025/26 trusts together earned £133,381 million from patient
care (`SCI0100A`) and £12,406 million from other sources (`SCI0110A`), and spent £147,089 million (`SCI0125A`). That left an
operating deficit of £1,302 million (`SCI0140A`). Operating expenses are stored as a negative, so the
three lines add up to the result.

**Finance costs block.** This is the cost of funding the trust. Interest received (`SCI0150`) was £511 million, interest and
similar costs (`SCI0160`) were £1,328 million, and the dividend to the government (`SCI0170`) was £1,096 million. The net cost
was £1,913 million (`SCI0180`), which is larger than the operating deficit itself.

**Down to the surplus or deficit for the year.** A few smaller lines follow, then the result most people quote: `SCI0240`, a
deficit of £3,174 million. This is the accounting result. NHS England judges trusts on an **adjusted** figure, which removes
items such as impairments, so the two will not match.

**Other comprehensive income.** These are changes in value that skip the income statement, mostly on buildings. Impairments
(`SOC0100`) took off £1,358 million and upward revaluations (`SOC0110`) added £1,056 million. The final line, `SOC0190`, was a
loss of £3,484 million.

**Ownership of the result.** Ledger 2 is not extra income. It splits the same results between the trust and any outside owners of
its subsidiaries.

**Where the lines come from.** Most lines are totals carried from other books. Patient income comes from
[TAC06](2_income.md#operating-income-from-patient-care-tac06-op-inc-1), other income from [TAC07](2_income.md#other-operating-income-tac07-op-inc-2), expenses from
[TAC08](3_expenditure_and_staff.md#operating-expenditure-tac08-op-exp) and finance costs from [TAC11](4_finance_costs_gains_and_impairments.md#finance-income-finance-costs-other-gains-and-losses-tac11-finance--other).

## TAC02 SoCI key ratios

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

The results are for 2025/26. "All trusts" adds every trust together and then divides. "Middle trust" is the median. Income is `SCI0100A` + `SCI0110A`. The three `EXP` codes come from [TAC08](3_expenditure_and_staff.md#operating-expenditure-tac08-op-exp). EBITDA margin and net surplus margin are already calculated in `v_kpis`.

**SQL.** One row for each trust and year:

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

**Account codes:** [TAC02 SoCI in the account codes list](../account_codes.md#tac02-soci-statement-of-comprehensive-income)

[Back to contents](#contents)

---

# Statement of Financial Position (TAC03 SoFP)

## What TAC03 SoFP is

This is the balance sheet: what the trust owns, what it owes and how it is financed. The layout is the usual one, except for the last part. A trust has no shareholders, so its equity is called **taxpayers' equity**. The largest item is normally **public dividend capital** (`BAL1410`), the government's long-term stake in the trust, which works much like share capital.

Liabilities are stored as negative figures here, so the sections can simply be added together.

**In this project:** the source of `v_balance_sheet`.

## What TAC03 SoFP contains

One ledger, 40 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| Ledger 1: Statement of financial position | Lists assets, liabilities and equity at 31 March. It is the only ledger in this book. | 40 | `BAL` |

## The TAC03 SoFP form

![The TAC03 SoFP sheet in NHS England's 2025/26 guide, showing the Statement of Financial Position with its account codes.](../../docs/images/tac03_sofp_guide.png)

*The TAC03 SoFP sheet in NHS England's 2025/26 guide. The liability lines have a minus sign in the Expected sign column.*

## What the TAC03 SoFP figures show

*The figures are 2025/26 totals for all trusts in this project, in £ million and rounded.*

**The date.** A balance sheet is a picture of one day, which is 31 March 2026 for this year.

**Non-current assets.** Property, plant and equipment (`BAL1110`) dominates: £60,679 million of the £70,283 million total
(`BAL1180`) in 2025/26. Leased assets sit on their own line, right of use assets (`BAL1115`), at £5,594 million.

**Current assets.** The two lines that matter are cash (`BAL1240`), £9,987 million, and receivables (`BAL1200`), £7,076 million.
The total was £18,736 million (`BAL1250`).

**Current liabilities.** Payables (`BAL1260`) were £16,653 million of the £20,701 million total (`BAL1320`). Trusts
together owed £1,965 million more in the short term than they held.

**Non-current liabilities.** Nearly all of it is borrowings (`BAL1350`), £18,859 million, which includes leases and private
finance schemes as well as loans.

**Total assets employed.** `BAL1400` is everything above added together, liabilities being negative. It was £48,545 million.

**Financed by.** The bottom block explains who funded that amount. Public dividend capital (`BAL1410`) was £64,375 million and
the revaluation reserve (`BAL1420`) £10,658 million. The income and expenditure reserve (`BAL1460`) was **minus** £26,853
million: over the years, more has been charged to it than credited. The block totals £48,545 million (`BAL1500`).

**Agreement.** `BAL1400` equals `BAL1500`: what the trust employs is always equal to how it is financed.

**Current and non-current.** Receivables, payables, borrowings and provisions each appear twice, once as current and once as
non-current, under different codes. Total borrowings are `BAL1270` plus `BAL1350`.

## TAC03 SoFP key ratios

| Ratio | Formula | All trusts | Middle trust |
|---|---|:---:|:---:|
| **Current ratio** | `BAL1250` ÷ -`BAL1320` | 0.91 | 0.90 |
| **Quick ratio** | (`BAL1250` - `BAL1190`) ÷ -`BAL1320` | 0.83 | 0.82 |
| **Debt to total assets** | -(`BAL1270` + `BAL1350`) ÷ (`BAL1180` + `BAL1250`) | 23.1% | 12.5% |

- **Current ratio:** Whether assets due within a year cover debts due within a year. Below 1 means they do not.
- **Quick ratio:** The same test without inventories, which cannot be turned into cash quickly.
- **Debt to total assets:** How much of what the trust owns is financed by loans, leases and private finance.

The results are for 2025/26. "All trusts" adds every trust together and then divides. "Middle trust" is the median. Liabilities are stored as negatives on this book, so the formulas turn them positive.

**SQL.** One row for each trust and year:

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

**Account codes:** [TAC03 SoFP in the account codes list](../account_codes.md#tac03-sofp-statement-of-financial-position)

[Back to contents](#contents)

---

# Statement of Changes in Equity (TAC04 SOCIE)

## What TAC04 SOCIE is

This book explains why taxpayers' equity changed during the year. The rows are the reasons, such as the surplus for the year, revaluations and new public dividend capital. The columns are the reserves, so every line can appear up to nine times, once for each reserve and once for the total.

## What TAC04 SOCIE contains

One ledger, 30 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| Ledger 1: Statement of changes in equity | Shows what changed each reserve during the year, with one column for each reserve. | 30 | `SCE` |

## The TAC04 SOCIE form

![Ledger 1 of the TAC04 SOCIE sheet in NHS England's 2025/26 guide, with one column for the total and one for each reserve.](../../docs/images/tac04_socie_guide.png)

*Ledger 1 of the TAC04 SOCIE sheet in NHS England's 2025/26 guide.*

![Ledger 2 of the TAC04 SOCIE sheet in NHS England's 2025/26 guide, showing the prior year with the same reserve columns.](../../docs/images/tac04_socie_prior_year_guide.png)

*Ledger 2, the prior year. Its MainCodes contain `PY`, so the project keeps these rows only in the raw layer and leaves them out of the analysis.*

## What the TAC04 SOCIE figures show

*The figures are 2025/26 totals for all trusts in this project, in £ million and rounded.*

**The layout.** The rows are the reasons equity changed and the columns are the reserves. The first column, `A04CY01`, is the total of the eight
reserves to its right. The hatched cells are combinations that cannot happen. New public dividend capital, for example, can
only go in the Public Dividend Capital column.

**Opening line.** `SCE0010` is equity at 1 April 2025, £46,304 million in total.

**What changed it in 2025/26.** The main movements in the total column were:

- the deficit for the year (`SCE0050`), minus £3,174 million. This is the same figure as `SCI0240` on the income statement
- impairments (`SCE0090`), minus £1,358 million
- revaluations of property (`SCE0100`), plus £1,034 million
- new public dividend capital from the government (`SCE0200`), plus £5,810 million

**Closing line.** `SCE0270` is equity at 31 March 2026, £48,545 million, the same as `BAL1500` on the balance sheet. So equity
rose even though trusts made a deficit, because the government put in new capital.

**Lines marked `NIL`.** These move money from one reserve to another, so the total should be zero. Public dividend capital
written off is one of them: it leaves one reserve and is charged to another.

**The same amount appears more than once.** The £5,810 million of new capital is in `A04CY01` **and** in `A04CY04`.
Adding up every row for `SCE0200` gives twice the real figure. The total movement is in `A04CY01` only.

**Account codes:** [TAC04 SOCIE in the account codes list](../account_codes.md#tac04-socie-statement-of-changes-in-equity)

[Back to contents](#contents)

---

# Statement of Cash Flows (TAC05 SoCF)

## What TAC05 SoCF is

This is a standard indirect cash flow statement. It starts with the operating surplus, removes items that involve no cash such as depreciation, and then shows cash from operations, investment and financing. A trust can report a surplus and still run short of cash, so it is worth reading beside the income statement.

Closing cash here is shown **after** bank overdrafts, while the balance sheet shows cash before them. The small difference is explained in the cash book, `TAC19 CCE`.

**In this project:** the source of `v_cash_flow`.

## What TAC05 SoCF contains

One ledger, 64 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| Ledger 1: Statement of cash flows | Shows cash from operations, investing and financing, and agrees opening cash to closing cash. | 64 | `SCF`, `CFS` |

## The TAC05 SoCF form

![The TAC05 SoCF sheet in NHS England's 2025/26 guide, showing operating, investing and financing cash flows.](../../docs/images/tac05_socf_guide.png)

*The TAC05 SoCF sheet in NHS England's 2025/26 guide. The three totals to look for are `SCF0180` for operations, `SCF0240` for investing and `SCF0315` for financing.*

## What the TAC05 SoCF figures show

*The figures are 2025/26 totals for all trusts in this project, in £ million and rounded.*

**Operating activities.** The form starts from the operating deficit, minus £1,305 million in 2025/26 (`SCF0100`), and turns it
into cash. Depreciation and amortisation (`SCF0105`, £4,667 million) and impairments (`SCF0110`, £2,685 million) are added back,
because they are costs that use no cash. The lines from `SCF0135` to `SCF0165` are working capital: receivables, stock and
payables. The result was £5,357 million of cash **generated** (`SCF0180`), despite the deficit.

**Investing activities.** Buying property and equipment (`SCF0210`) used £7,322 million, and the block as a whole used £7,008
million (`SCF0240`).

**Financing activities.** The government provided £5,810 million of public dividend capital (`SCF0245`). Going the other way
were lease and private finance repayments (`SCF0280` and `SCF0285`), interest, and the dividend paid back to the government
(`SCF0305`, £1,103 million). The block brought in £2,096 million (`SCF0315`).

**The bottom block.** Cash rose by £446 million (`SCF0320`), from £9,541 million at the start of the year (`SCF0325`) to £9,987
million at the end (`SCF0355`).

**The overall picture.** Cash from operations did not cover the building and equipment programme. New
government capital filled the gap.

**The signs.** Money in is positive and money out is negative. For working capital, a rise in receivables is negative because
the cash has not arrived yet, which is why the form writes it as (Increase)/decrease.

## TAC05 SoCF key ratios

| Ratio | Formula | All trusts | Middle trust |
|---|---|:---:|:---:|
| **Days of cash held** | `SCF0355` ÷ ((`EXP0390` - `EXP0240` - `EXP0250` - `EXP0260`) ÷ 365) | 26 days | 26 days |
| **Cash conversion** | `SCF0180` ÷ (`SCF0100` + `SCF0105` + `SCF0110`) | 88.6% | 88.5% |
| **Capital spending to depreciation** | -(`SCF0200` + `SCF0210`) ÷ `SCF0105` | 1.74 | 1.57 |

- **Days of cash held:** How many days the trust could pay its running costs from the cash it holds, with nothing coming in.
- **Cash conversion:** How much of EBITDA arrived as cash. It is unreliable for a trust whose EBITDA is close to zero or negative.
- **Capital spending to depreciation:** Above 1 means the trust is investing faster than its assets are wearing out.

The results are for 2025/26. "All trusts" adds every trust together and then divides. "Middle trust" is the median. The `EXP` codes come from [TAC08](3_expenditure_and_staff.md#operating-expenditure-tac08-op-exp). They are taken out of cost because they use no cash.

**SQL.** One row for each trust and year:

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

**Account codes:** [TAC05 SoCF in the account codes list](../account_codes.md#tac05-socf-statement-of-cash-flows)

[Back to contents](#contents)

---

[Data guide](../README.md) | [Account codes](../account_codes.md) | Next: [Notes on income](2_income.md)
