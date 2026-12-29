# Power BI Setup Guide — NHS Finance Analytics

The report is in this repository as a Power BI Project: open
[`nhs_financial_analytics.pbip`](nhs_financial_analytics.pbip) in Power BI Desktop. This guide explains how the
model was built, for anyone rebuilding or checking it, and gives the specification for each page. The data files
are not in the repository. They are produced by `data_pipeline/python/reporting/export_for_powerbi.py`.

The model reads `data_pipeline/power_bi/data/` through full file paths. After an export, copy the files there, rename them as
shown in section 1, and refresh. On another computer, first change the paths in
**Transform data → Data source settings**.

## 1. Connect to CSV Files

After running `python data_pipeline/python/reporting/export_for_powerbi.py`, import these CSVs from
`data/processed/powerbi_export/`. Rename each table on import to match the `fact_`/`dim_` prefix used
throughout this guide and in the DAX measures — this is what Power BI's own model view shows once the
import is done (see the [model diagram](../../project_guide/stages/06_data_visualisation_and_insights/README.md#62-model-relationships)):

| CSV file | Imported as | Description |
|------|------|-------------|
| `dim_trust.csv` | `dim_trust` | Provider master — org_code, sector, region, trust_type |
| `dim_financial_year.csv` | `dim_financial_year` | Calendar, 2019/20 to 2025/26 |
| `kpis.csv` | `fact_kpis` | Pre-built KPIs (1 row per trust per year) |
| `ie_summary.csv` | `fact_ie_summary` | I&E summary (income, expenditure, surplus) |
| `expenditure_breakdown.csv` | `fact_expenditure_breakdown` | Pay / non-pay / drugs split |
| `workforce.csv` | `fact_workforce` | Staff costs and WTE |
| `income_detail.csv` | `fact_income_detail` | Income by line item |
| `expenditure_detail.csv` | `fact_expenditure_detail` | Expenditure by line item |
| `profit_and_loss.csv` | `fact_profit_and_loss` | Full statutory P&L (all real TAC02 SoCI/SOC lines) |
| `balance_sheet.csv` | `fact_balance_sheet` | Full statutory Balance Sheet (all 40 TAC03 SoFP `BAL*` lines) |
| `cash_flow.csv` | `fact_cash_flow` | Statutory cash-flow summary |
| `statement_reconciliation.csv` | `fact_statement_reconciliation` | Statement coverage and reconciliation residuals |
| `sector_benchmarks.csv` | `fact_sector_benchmarks` | Aggregated sector totals |

### Import Steps
1. **Get Data → Text/CSV** → select each file → Load
2. Rename each table in the **Fields** pane to the `fact_`/`dim_` name in the table above
3. On the **Home** tab, use **Transform Data** to verify column types:
   - `financial_year` → Text
   - `_000s` columns → Decimal Number (the source contains genuine fractional £000 values)
   - `_pct` columns → Decimal Number
   - `org_code` → Text

---

## 2. Data Model Relationships

In Model view, create these relationships (all single-directional, many-to-one, into the two dimensions):

```text
fact_kpis[org_code]                     → dim_trust[org_code]
fact_kpis[financial_year]               → dim_financial_year[financial_year]
fact_ie_summary[org_code]               → dim_trust[org_code]
fact_ie_summary[financial_year]         → dim_financial_year[financial_year]
fact_expenditure_breakdown[org_code]    → dim_trust[org_code]
fact_expenditure_breakdown[financial_year] → dim_financial_year[financial_year]
fact_workforce[org_code]                → dim_trust[org_code]
fact_workforce[financial_year]          → dim_financial_year[financial_year]
fact_income_detail[org_code]            → dim_trust[org_code]
fact_income_detail[financial_year]      → dim_financial_year[financial_year]
fact_expenditure_detail[org_code]       → dim_trust[org_code]
fact_expenditure_detail[financial_year] → dim_financial_year[financial_year]
fact_profit_and_loss[org_code]          → dim_trust[org_code]
fact_profit_and_loss[financial_year]    → dim_financial_year[financial_year]
fact_balance_sheet[org_code]            → dim_trust[org_code]
fact_balance_sheet[financial_year]      → dim_financial_year[financial_year]
fact_cash_flow[org_code]                → dim_trust[org_code]
fact_cash_flow[financial_year]          → dim_financial_year[financial_year]
fact_statement_reconciliation[org_code] → dim_trust[org_code]
fact_statement_reconciliation[financial_year] → dim_financial_year[financial_year]
fact_sector_benchmarks[financial_year]  → dim_financial_year[financial_year]
```

`fact_sector_benchmarks` is the one fact table with no relationship to `dim_trust` — it has no `org_code`
column at all, since it's pre-aggregated by `sector`/`trust_type` in the SQL view rather than by
individual trust (see `data_pipeline/sql/schema/create_tables_mysql.sql`, `v_kpis` grouped by sector). Its `sector` and
`trust_type` columns stay unmodelled attributes on the table itself rather than relationships.

`_Measures` (see section 3 below) sits outside this diagram entirely — it's a blank calculated table with no columns
that connect to anything, created purely to hold measures.

---

## 3. DAX Measures

Create a dedicated **`_Measures`** table (Enter Data → blank table named `_Measures`) and add every
measure to it — never to a fact table. They fall into eight families: base £m
conversions, KPI ratios, workforce, year-on-year comparisons, RAG status and colour, sector benchmarking, dynamic
text, and the statutory statements.

The measures are not repeated here:

- **[`_Measures.tmdl`](nhs_financial_analytics.SemanticModel/definition/tables/_Measures.tmdl)** in the semantic
  model folder is what the report loads, so it is the correct version if the two disagree.
- **[`dax_measures.md`](dax_measures.md)** lists every measure by family, in readable DAX.

`data_pipeline/power_bi/dax/_Measures.tmdl` is an older export and is not kept up to date.

---

## 4. Report Pages

### What the Report Should Show

The SQL analysis layer ([`financial_insights/`](../../financial_insights/README.md)) reads the same Gold views these CSVs are
exported from, so its results are the figures the finished report should reproduce. Use them as checks
while building each page: if a visual disagrees, the model or a measure is wrong, not the analysis.

These figures are the TAC operating result (`SCI0140A`), not NHS England's before-impairments-and-transfers
balance, so they won't match the official deficit counts until the
[reconciliation](../../financial_insights/reports/nhs_financial_reconciliation.md) is complete.

| Page | Check | Expected (from the SQL analysis) | Source |
|------|-------|----------------------------------|--------|
| Executive Summary | Trusts in operating deficit | 38 of 215 (2021/22), 87 of 212 (2022/23), 124 of 206 (2023/24), 113 of 207 (2024/25), 103 of 200 (2025/26) | [01](../../financial_insights/financial_performance/01_financial_pressure.ipynb) |
| Executive Summary | Total income | £115.6bn, £124.4bn, £129.2bn, £141.1bn, £145.8bn | [04](../../financial_insights/financial_performance/04_sector_trends.ipynb) |
| Executive Summary | Operating surplus | £1,690m, £211m, −£1,634m, −£1,301m, −£1,302m | [04](../../financial_insights/financial_performance/04_sector_trends.ipynb) |
| Executive Summary | EBITDA margin (income-weighted) | 4.70%, 4.31%, 3.71%, 4.20%, 4.15% | [04](../../financial_insights/financial_performance/04_sector_trends.ipynb) |
| Income & Expenditure | Waterfall, 2021/22 to 2025/26 | Income +£30.2bn, staff costs −£22.9bn, drugs −£2.3bn, impairments −£2.0bn, depreciation and amortisation −£1.6bn, other −£4.4bn; reconciles from £1,690m to −£1,308m | [02](../../financial_insights/financial_performance/02_cost_drivers.ipynb) |
| Expenditure Detail | Median pay % of income, 2025/26 | Acute 65.8%, Ambulance 75.8%, Community 73.0%, Mental Health 74.4%, Specialist 56.0% | [02](../../financial_insights/financial_performance/02_cost_drivers.ipynb) |
| Workforce | Total staff cost and WTE, 2025/26 | £95.2bn and 1,427,913 WTE | `v_workforce` |
| Benchmarking | Trusts in deficit by type, 2025/26 | Foundation trusts 54.7%, NHS trusts 44.3% | [05](../../financial_insights/financial_performance/05_benchmarking.ipynb) |
| Benchmarking | Worst net surplus margin, 2025/26 | Airedale and East Cheshire (both −15.8%) | [04](../../financial_insights/financial_performance/04_sector_trends.ipynb) |

Two findings change the page design below:

- **Impairments distort the rankings.** Several of the largest deficits are mostly non-cash impairments:
  University Hospital Southampton reported a £183m deficit after £150m of impairments. The Benchmarking page
  therefore shows the result before impairments next to the reported result.
- **Cost per WTE needs care for merged trusts.** Trusts that merged part-way through a year report a part-year
  pay bill against average staff numbers. Show the sector median, not a ranking of individual trusts.

The result before impairments uses two measures in [`_Measures.tmdl`](nhs_financial_analytics.SemanticModel/definition/tables/_Measures.tmdl) (Core I&E
family in [`dax_measures.md`](dax_measures.md)). Impairments are SubCode `EXP0260` in
`fact_expenditure_detail`:

```dax
Impairments (£m) =
DIVIDE(
    CALCULATE(
        SUM( fact_expenditure_detail[amount_000s] ),
        fact_expenditure_detail[sub_code] = "EXP0260"
    ),
    1000,
    0
)

Operating Surplus Before Impairments (£m) =
[Operating Surplus (£m)] + [Impairments (£m)]
```

`SCI0140A` already has impairments deducted, so adding them back gives the result before them.

### Page 1 — Executive Summary

| Visual | Fields | Filters |
|--------|---------|---------|
| KPI Card | Total Income (£m) | Financial Year slicer |
| KPI Card | Operating Surplus (£m) | Trust Type slicer |
| KPI Card | EBITDA Margin % | Sector slicer |
| Bar chart | Income by sector (stacked) | — |
| Donut | Deficit vs Surplus count | — |
| Line chart | Total Income trend (5 years) | — |

### Page 2 — Income & Expenditure

| Visual | Fields |
|--------|---------|
| Waterfall | Income → Expenditure → Surplus bridge (as built, it shows net surplus by year) |
| Matrix | Trust / Year / Income / Expenditure / Surplus |
| Bar | EBITDA Margin % by sector (replaces scatter — analytical ranking, not a correlation cloud) |
| Bar | Top 10 trusts by income |

### Page 2a — Statutory Financial Statements

Built from the full statutory statements (`fact_profit_and_loss`, `fact_balance_sheet`) rather than the
summarised `fact_ie_summary`/`fact_kpis` tables used elsewhere — deep financial analysis of the SoCI and
Balance Sheet, with liquidity/gearing ratio interpretation.

| Visual | Fields |
|--------|---------|
| KPI Card | Surplus for Year (£m) |
| KPI Card | Total Equity (£m) |
| KPI Card | Current Ratio, RAG coloured (>=1.0 Green, 0.75–1.0 Amber, <0.75 Red) |
| KPI Card | Gearing Ratio %, RAG coloured (<=20% Green, 20–40% Amber, >40% Red) |
| Column chart | SoCI bridge: Patient Care Income, Other Operating Income, Operating Surplus, Net Finance Costs, Surplus for Year — by year |
| Clustered bar | Balance Sheet structure by sector: Non-Current/Current Assets, Current/Non-Current Liabilities, Total Equity |
| Line chart | Current Ratio trend |
| Line chart | Gearing Ratio % trend |
| Pivot table | Trust-level SoCI summary: Patient Care Income, Operating Surplus, Net Finance Costs, Surplus for Year, Current Ratio |

### Page 3 — Expenditure Detail

| Visual | Fields |
|--------|---------|
| Stacked bar | Pay / Non-pay / D&A by year |
| Bar | Pay % of income by sector |
| Column | Drugs cost by sector |
| Table | Pay % of income by trust, against its sector median (replaces cost per WTE) |

### Page 4 — Benchmarking

| Visual | Fields |
|--------|---------|
| Box plot / Bar | EBITDA margin distribution by sector |
| Clustered bar | Pay % of Income vs EBITDA Margin %, by sector (replaces scatter — shows the trade-off per sector directly) |
| Table | Worst 20 trusts by net surplus margin |
| Table | Best 20 trusts by EBITDA margin |
| Clustered bar | Operating Surplus (£m) against Operating Surplus Before Impairments (£m), worst 20 trusts |

### Page 5 — Workforce

| Visual | Fields |
|--------|---------|
| KPI Card | Total Staff Cost (£bn) |
| KPI Card | Pay % of Income (replaces Avg Cost per WTE) |
| Bar | Pay % of income by sector |
| Bar | WTE by sector, latest year |
| Line | Staff cost trend (5 years) |

---

## 5. NHS Colour Palette

The four RAG colours below are verified against the actual `*RAG Colour` measures in `_Measures` (see
`data_pipeline/power_bi/dax_measures.md`, section 5, RAG Status Measures) — use these exact values for any conditional
formatting or RAG visual, not a close approximation:

```text
RAG Green (sustainable): #009639
RAG Amber (at risk):     #FFB81C
RAG Red (unsustainable): #DA291C
RAG Grey (no data):      #E8EDEE
```

General NHS brand colours for chart series, backgrounds, and text (not tied to a specific measure):

```text
NHS Blue:          #003087
NHS Dark Blue:     #002060
NHS Bright Blue:   #0072CE
NHS Orange:        #ED8B00
```

---

## 6. Slicers (Add to All Pages)

As built, these are on the Executive Summary only. Adding them to the other pages is
[still to do](../../project_guide/stages/06_data_visualisation_and_insights/README.md#641-to-fix-before-publishing).

- `dim_financial_year[financial_year]` — single-select, five years (2021/22 to 2025/26)
- `dim_trust[sector]` — multi-select: Acute, Ambulance, Community, Mental Health, Specialist
- `dim_trust[trust_type]` — NHS Trust / Foundation Trust
- `dim_trust[region]` — NHS England regions
