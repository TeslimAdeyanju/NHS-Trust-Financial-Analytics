# Power BI Layer — DAX Conventions and Semantic Model Rules

## File

- The report is committed as a Power BI Project: `nhs_financial_analytics.pbip`, with
  `nhs_financial_analytics.SemanticModel/definition/` (TMDL tables, relationships, measures) and
  `nhs_financial_analytics.Report/definition/` (pages and visuals as JSON). No `.pbix` is checked in.
- The model's Power Query reads `data_pipeline/power_bi/data/*.csv` through absolute paths. That folder is git-ignored and
  no script fills it, so after each export copy and rename the files from `data/processed/powerbi_export/`.
- Data source: the thirteen CSVs exported from MySQL (`nhs_gold` views + two `nhs_silver` dimension tables),
  imported via Get Data → Text/CSV. Power BI can alternatively DirectQuery `nhs_gold.v_*` directly — the
  views were designed to support it — but the CSV import is what's actually documented and used here.

## Semantic Model Structure

### Tables (after import, renamed to match the model view)

| Table | Source CSV | Grain |
|-------|-----------|-------|
| `dim_trust` | `dim_trust.csv` | One row per trust |
| `dim_financial_year` | `dim_financial_year.csv` | One row per financial year |
| `fact_ie_summary` | `ie_summary.csv` | One row per trust per year |
| `fact_expenditure_breakdown` | `expenditure_breakdown.csv` | One row per trust per year |
| `fact_workforce` | `workforce.csv` | One row per trust per year |
| `fact_kpis` | `kpis.csv` | One row per trust per year |
| `fact_income_detail` | `income_detail.csv` | One row per trust per year per income SubCode |
| `fact_expenditure_detail` | `expenditure_detail.csv` | One row per trust per year per expenditure SubCode |
| `fact_profit_and_loss` | `profit_and_loss.csv` | One row per trust per year — full statutory P&L |
| `fact_balance_sheet` | `balance_sheet.csv` | One row per trust per year — full statutory Balance Sheet |
| `fact_cash_flow` | `cash_flow.csv` | One row per trust per year — statutory cash-flow summary |
| `fact_statement_reconciliation` | `statement_reconciliation.csv` | One row per trust per year — statement coverage and residuals |
| `fact_sector_benchmarks` | `sector_benchmarks.csv` | One row per financial year per sector per trust type |
| `_Measures` | — (blank calculated table) | Holds every DAX measure; no data columns |

Full column lists for each are in `project_guide/stages/05_data_preparation_for_reporting/README.md`, section 5.5.1.

### Relationships

```text
fact_kpis[org_code]                        → dim_trust[org_code]                 (Many-to-One)
fact_kpis[financial_year]                  → dim_financial_year[financial_year]  (Many-to-One)
fact_ie_summary[org_code]                  → dim_trust[org_code]                 (Many-to-One)
fact_ie_summary[financial_year]            → dim_financial_year[financial_year]  (Many-to-One)
fact_expenditure_breakdown[org_code]       → dim_trust[org_code]                 (Many-to-One)
fact_expenditure_breakdown[financial_year] → dim_financial_year[financial_year]  (Many-to-One)
fact_workforce[org_code]                   → dim_trust[org_code]                 (Many-to-One)
fact_workforce[financial_year]             → dim_financial_year[financial_year]  (Many-to-One)
fact_income_detail[org_code]               → dim_trust[org_code]                 (Many-to-One)
fact_income_detail[financial_year]         → dim_financial_year[financial_year]  (Many-to-One)
fact_expenditure_detail[org_code]          → dim_trust[org_code]                 (Many-to-One)
fact_expenditure_detail[financial_year]    → dim_financial_year[financial_year]  (Many-to-One)
fact_profit_and_loss[org_code]             → dim_trust[org_code]                 (Many-to-One)
fact_profit_and_loss[financial_year]       → dim_financial_year[financial_year]  (Many-to-One)
fact_balance_sheet[org_code]               → dim_trust[org_code]                 (Many-to-One)
fact_balance_sheet[financial_year]         → dim_financial_year[financial_year]  (Many-to-One)
fact_cash_flow[org_code]                   → dim_trust[org_code]                 (Many-to-One)
fact_cash_flow[financial_year]             → dim_financial_year[financial_year]  (Many-to-One)
fact_statement_reconciliation[org_code]    → dim_trust[org_code]                 (Many-to-One)
fact_statement_reconciliation[financial_year] → dim_financial_year[financial_year] (Many-to-One)
fact_sector_benchmarks[financial_year]     → dim_financial_year[financial_year]  (Many-to-One)
```

`fact_sector_benchmarks` has no `org_code` and therefore no relationship to `dim_trust` — it's
pre-aggregated by `sector`/`trust_type` in SQL, not by individual trust. Cross-filter direction: **Single**
on every relationship.

## DAX Conventions

### Measure naming

- Use natural English names with Title Case: `Total Income (£m)`
- KPI measures use a `%` suffix: `EBITDA Margin %`
- YoY measures use a `YoY` marker: `Income YoY Growth %`, `EBITDA Margin YoY pp` (`pp` = percentage points,
  for a difference-of-percentages result, as distinct from a `%` growth rate)
- RAG status measures return the string `"Green"` / `"Amber"` / `"Red"` / `"Grey"`; the matching `... RAG
  Colour` measure maps that string to a hex code for conditional formatting

### Where measures live

Every measure is defined in a single dedicated `_Measures` table, not split across multiple `.dax` files and
not written inside a fact table:

- `data_pipeline/power_bi/nhs_financial_analytics.SemanticModel/definition/tables/_Measures.tmdl`: what the report loads,
  and the source of truth
- `data_pipeline/power_bi/dax_measures.md`: human-readable catalogue; keep it in step with the file above
- `data_pipeline/power_bi/dax/_Measures.tmdl`: an older Desktop export; do not treat it as current

### Standard measure patterns

```dax
-- £000s → £m conversion pattern (used by every base financial measure)
Total Income (£m) =
DIVIDE(SUMX(fact_ie_summary, fact_ie_summary[total_income_000s]), 1000, 0)

-- Percentage measure pattern
EBITDA Margin % =
DIVIDE(
    SUMX(fact_kpis, fact_kpis[ebitda_000s]),
    SUMX(fact_kpis, fact_kpis[total_income_000s]),
    BLANK()
) * 100

-- Year-on-year pattern: resolve the prior year, then re-evaluate a base measure against it
Prior Year Income (£m) =
VAR _py = [Prior Year]
RETURN IF(
    NOT ISBLANK(_py),
    CALCULATE([Total Income (£m)], dim_financial_year[financial_year] = _py),
    BLANK()
)

-- RAG status measure
EBITDA RAG =
VAR _margin = [EBITDA Margin %]
RETURN
    SWITCH(
        TRUE(),
        ISBLANK(_margin), "Grey",
        _margin >= 5,      "Green",
        _margin >= 2,      "Amber",
        "Red"
    )
```

## Report Pages

| Page | Purpose |
|------|---------|
| Executive Summary | KPI cards, income by year and sector, deficit/surplus donut, the four slicers |
| Income & Expenditure | Net surplus waterfall by year, trust-level matrix, EBITDA margin by sector, income by trust |
| Statutory Financial Statements | Surplus, equity, current ratio and gearing; SoCI by year; balance sheet by sector |
| Expenditure Detail | Pay, non-pay and depreciation by year; pay % of income by sector and trust; drugs by sector |
| Benchmarking | EBITDA margin and pay share by sector; trust tables; result before and after impairments |
| Workforce | Staff cost and trend, pay % of income, WTE by sector |

Two open items, explained in `project_guide/stages/06_data_visualisation_and_insights/README.md`, section 6.4.1: the slicers are
on the Executive Summary only, and the sector benchmark measures return the same value for every trust.

## Visual Standards

- Use the verified NHS RAG palette for anything tied to a RAG status — these four values are read
  directly out of the `*RAG Colour` measures, not approximated:
  - Green (sustainable): `#009639`
  - Amber (at risk): `#FFB81C`
  - Red (unsustainable): `#DA291C`
  - Grey (no data): `#E8EDEE`
- General NHS brand colours for non-RAG chart series: NHS Blue `#003087`, NHS Dark Blue `#002060`, NHS
  Bright Blue `#0072CE`, NHS Orange `#ED8B00`
- All charts: remove gridlines, keep axis labels clean
- No 3D visuals

## Do Not

- Do not create measures inside report visuals — all measures go in `_Measures`
- Do not use implicit measures (auto-sum from column drag)
- Do not filter by calendar month — always use `dim_financial_year[financial_year]`; there is no monthly
  period grain anywhere in this project (TAC data is annual only)
- Do not use `SUMX` over `fact_income_detail` or `fact_expenditure_detail` for anything but the drilldown
  visuals they were built for — pre-aggregate in the SQL views (`fact_kpis`, `fact_ie_summary`, etc.)
  instead
- Do not add a `Var vs Budget` / YTD-style measure without checking first — this project has no budget or
  monthly-actuals data source; TAC is actuals-only, annual-only
