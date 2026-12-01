---
markmap:
  initialExpandLevel: 2
  colorFreezeLevel: 2
---

# Stage 6: Data Visualisation & Insights

**Implementation:** Power BI semantic model, DAX and proposed report pages (publication pending).

> Imports the thirteen CSVs from [stage ⑤](../05_data_preparation_for_reporting/README.md) (or connects directly to
> [stage ④](../04_data_modelling_and_analytics/README.md) via DirectQuery), builds the model relationships and DAX
> measures below, and is specified to render five report pages. This is the only stage a non-technical end
> user — a finance director, a board — actually interacts with; there is no code to run here, only a model
> to build inside Power BI Desktop, which is why this stage's "code" lives in `.md`/`.tmdl` files rather
> than a script. No `.pbix` is checked in and the report is not yet published, so the pages below are a
> specification, not screenshots of a finished report.

---

## 6.1 Import and Rename

Each CSV is imported via **Get Data → Text/CSV** and renamed on import to the `fact_`/`dim_` prefix
convention Power BI's own model view then displays:

| CSV | Imported as |
|-----|---------------|
| `dim_trust.csv` | `dim_trust` |
| `dim_financial_year.csv` | `dim_financial_year` |
| `ie_summary.csv` | `fact_ie_summary` |
| `expenditure_breakdown.csv` | `fact_expenditure_breakdown` |
| `workforce.csv` | `fact_workforce` |
| `kpis.csv` | `fact_kpis` |
| `income_detail.csv` | `fact_income_detail` |
| `expenditure_detail.csv` | `fact_expenditure_detail` |
| `profit_and_loss.csv` | `fact_profit_and_loss` |
| `balance_sheet.csv` | `fact_balance_sheet` |
| `cash_flow.csv` | `fact_cash_flow` |
| `statement_reconciliation.csv` | `fact_statement_reconciliation` |
| `sector_benchmarks.csv` | `fact_sector_benchmarks` |

Plus one table that isn't a CSV at all: **`_Measures`**, created via *Enter Data → blank table*, holding
none of the data — only DAX measures, so they have a home not tied to any one fact table.

`fact_profit_and_loss`, `fact_balance_sheet` and `fact_cash_flow` expose the three principal statements.
`fact_statement_reconciliation` supplies statement-coverage flags and diagnostic residuals. No published
report page consumes these newer tables yet; until that work is completed they are available for ad-hoc
visuals, reconciliation review and drillthrough. `cash_cross_statement_residual_000s` already adds bank
overdrafts back (the balance sheet shows cash gross, the cash-flow statement net);
`cash_overdrafts_000s` shows that adjustment for any trust-year with an overdraft.

---

## 6.2 Model Relationships

Every fact table joins to the two dimensions on `org_code` and/or `financial_year`, single-direction,
many-to-one — with one deliberate exception:

```text
fact_ie_summary[org_code / financial_year]              → dim_trust / dim_financial_year
fact_expenditure_breakdown[org_code / financial_year]    → dim_trust / dim_financial_year
fact_workforce[org_code / financial_year]                → dim_trust / dim_financial_year
fact_kpis[org_code / financial_year]                     → dim_trust / dim_financial_year
fact_income_detail[org_code / financial_year]            → dim_trust / dim_financial_year
fact_expenditure_detail[org_code / financial_year]       → dim_trust / dim_financial_year
fact_profit_and_loss[org_code / financial_year]          → dim_trust / dim_financial_year
fact_balance_sheet[org_code / financial_year]            → dim_trust / dim_financial_year
fact_cash_flow[org_code / financial_year]                 → dim_trust / dim_financial_year
fact_statement_reconciliation[org_code / financial_year] → dim_trust / dim_financial_year
fact_sector_benchmarks[financial_year]                   → dim_financial_year   (no dim_trust — see below)
```

`fact_sector_benchmarks` has no relationship to `dim_trust`: it was built pre-aggregated by
`(sector, trust_type)` in [stage ⑤](../05_data_preparation_for_reporting/README.md)'s SQL, so it has no `org_code` column to join
on — `sector` and `trust_type` stay unmodelled attributes on the table itself. The resulting eleven-fact star
diagram, re-exported from Power BI's own model view, is in `project_documentation.md`, stage ⑤.

---

## 6.3 DAX Measures — 51 in One Table

Every measure — all 51 — lives in `_Measures`, never inside a fact table, and never as an implicit
measure dragged straight off a column. Three real patterns cover almost all of them:

```dax
-- £000s → £m conversion (every base financial measure)
Total Income (£m) =
DIVIDE(SUMX(fact_ie_summary, fact_ie_summary[total_income_000s]), 1000, 0)

-- Ratio / percentage measure
EBITDA Margin % =
DIVIDE(
    SUMX(fact_kpis, fact_kpis[ebitda_000s]),
    SUMX(fact_kpis, fact_kpis[total_income_000s]),
    BLANK()
) * 100

-- Year-on-year: resolve the prior year via a lookup SWITCH, then re-evaluate a base measure against it
Prior Year =
VAR _current = SELECTEDVALUE(dim_financial_year[financial_year])
RETURN SWITCH(_current, "2023/24", "2022/23", "2022/23", "2021/22", "2021/22", "2020/21", BLANK())

Prior Year Income (£m) =
VAR _py = [Prior Year]
RETURN IF(NOT ISBLANK(_py), CALCULATE([Total Income (£m)], dim_financial_year[financial_year] = _py), BLANK())
```

RAG status measures return a string (`"Green"` / `"Amber"` / `"Red"` / `"Grey"`), and a matching
`... RAG Colour` measure maps that string to a verified hex code for conditional formatting:

```dax
EBITDA RAG =
VAR _margin = [EBITDA Margin %]
RETURN SWITCH(TRUE(), ISBLANK(_margin), "Grey", _margin >= 5, "Green", _margin >= 2, "Amber", "Red")

EBITDA RAG Colour =
SWITCH([EBITDA RAG], "Green", "#009639", "Amber", "#FFB81C", "Red", "#DA291C", "#E8EDEE")
```

The 51 measures split into seven families: Core I&E, KPIs, Workforce, Year-on-Year, RAG Status, Sector
Benchmark, and Dynamic Titles/Labels (slicer-aware page titles like `Page Title - I&E`, built with
`SELECTEDVALUE(..., "All Years")` so a page title updates live as filters change).

Two versions of every measure exist, and only one is authoritative if they ever disagree:

- **`power_bi/dax_measures.md`** — human-readable, grouped by family, meant to be read
- **`power_bi/dax/_Measures.tmdl`** — the exact `createOrReplace` export from Power BI Desktop's TMDL
  view, including format strings and lineage tags — **this file wins** on any disagreement

---

## 6.4 Report Pages (specified, publication pending)

Full visual-by-visual specifications are in [power_bi/setup_guide.md](../../../power_bi/setup_guide.md).

| Page | Purpose |
|------|---------|
| Executive Summary | KPI cards, sector breakdown, deficit/surplus donut, 3-year trend lines |
| Income & Expenditure | Waterfall bridge, trust-level matrix, scatter plots |
| Expenditure Detail | Pay vs non-pay breakdown, drugs costs, clinical negligence trend |
| Benchmarking | EBITDA distribution, top/bottom performers, peer comparison table |
| Workforce | WTE trends, cost per WTE (unreliable, see 6.6), staff cost as % of income |

`dim_trust[sector]`, `dim_trust[trust_type]`, `dim_trust[region]`, and `dim_financial_year[financial_year]` are placed as slicers
on every page, filtering all of that page's visuals simultaneously.

## 6.5 The RAG Palette

Read directly out of the `*RAG Colour` measures, not approximated — these four values are the only ones
used for anything tied to a RAG status:

```text
Green (sustainable): #009639     Amber (at risk): #FFB81C
Red (unsustainable):  #DA291C     Grey (no data):  #E8EDEE
```

---

## 6.6 Key Findings

The dashboard isn't published yet, so the insights so far come from the SQL analysis layer
([stage ④, section 4.8](../04_data_modelling_and_analytics/README.md#48-analysis-layer--board-questions-in-sql)),
which runs against the same Gold views the CSVs are exported from. The table lists the headline findings
and the report page specified to show each one, so the finished report can be checked against them.

Deficits here are the TAC operating result (`SCI0140A`), not NHS England's before-impairments-and-transfers
balance, so the counts differ from the official ones until the
[reconciliation](../../../reports/nhs_financial_reconciliation.md) is complete.

| Finding | Report page | Source |
|---------|-------------|--------|
| Trusts in operating deficit rose from 38 of 215 (17.7%) in 2021/22 to 124 of 206 (60.2%) in 2023/24, and every sector got worse | Executive Summary | [01](../../../analysis/notebooks/01_financial_pressure.ipynb) |
| Expenditure overtook income in 2023/24 as income growth slowed from 7.7% to 3.8%; the EBITDA margin fell every year (4.70% → 3.71%) | Executive Summary | [04](../../../analysis/notebooks/04_sector_trends.ipynb) |
| The acute sector swung from a £1,274m surplus to a £1,282m deficit, and accounts for 79% of the money lost by trusts in deficit | Executive Summary | [01](../../../analysis/notebooks/01_financial_pressure.ipynb), [04](../../../analysis/notebooks/04_sector_trends.ipynb) |
| Income rose £13.6bn over two years, but staff costs alone rose £10.7bn; the bridge from a £1,690m surplus to a £1,634m deficit reconciles exactly | Income & Expenditure (waterfall) | [02](../../../analysis/notebooks/02_cost_drivers.ipynb) |
| Pay is 61% of the cost increase; drugs and impairments add £1.4bn each, and net finance costs rose from £1,794m to £2,743m | Expenditure Detail | [02](../../../analysis/notebooks/02_cost_drivers.ipynb), [04](../../../analysis/notebooks/04_sector_trends.ipynb) |
| Some of the largest deficits are mostly non-cash impairments (University Hospitals Sussex: £153m deficit after £164m of impairments) | Benchmarking | [01](../../../analysis/notebooks/01_financial_pressure.ipynb) |
| NHS trusts out-performed foundation trusts every year; North East and Yorkshire had the highest share in deficit (81.3%) | Benchmarking | [05](../../../analysis/notebooks/05_benchmarking.ipynb) |
| 17 of the 25 biggest pay-share outliers against their sector median are in the two northern regions | Workforce | [05](../../../analysis/notebooks/05_benchmarking.ipynb) |

Two findings affect the report design itself:

- **Show the result before impairments next to the reported result.** Without it, the Benchmarking page
  would rank trusts like University Hospitals Sussex among the worst performers on a mostly non-cash charge.
- **Drop or caveat cost per WTE on the Workforce page.** The TAC09 staff numbers are incomplete for some
  trusts (`wte_data_quality` in
  [`02_cost_drivers.sql`](../../../sql/analysis/02_cost_drivers.sql) lists them), so a cost-per-WTE visual
  would show figures many times the sector median. Pay as a percentage of income is the reliable measure.

The full findings for each question are at the end of each [notebook](../../../analysis/notebooks/), and
summarised in the [analysis README](../../../analysis/README.md#key-findings).

---

## 6.7 Stage ⑥ Summary

| Concept | Design Decision | Why |
|---------|------------------|-----|
| `_Measures` as a blank table | Not a data table — holds only measures | Measures don't belong to one fact table any more than a KPI does |
| `fact_`/`dim_` rename on import | Matches SQL and DAX naming | One convention across the whole stack, not just inside MySQL |
| `fact_sector_benchmarks` has no `dim_trust` relationship | It's pre-aggregated by sector in SQL | There's no `org_code` column left to join on |
| `.tmdl` wins over `.md` on disagreement | `.tmdl` is a machine export, `.md` is hand-maintained | The hand-maintained copy is the one that can drift |
| RAG colours read from DAX, not approximated | Four fixed hex values | Consistency across every visual using RAG status |

---

## 6.8 Relevant Files

| File | What to Read |
|------|-------------|
| [power_bi/setup_guide.md](../../../power_bi/setup_guide.md) | Full import steps, relationship list, page-by-page visual specs |
| [power_bi/dax_measures.md](../../../power_bi/dax_measures.md) | All 51 measures, grouped by family, human-readable |
| [power_bi/dax/_Measures.tmdl](../../../power_bi/dax/_Measures.tmdl) | The authoritative, machine-exported measure definitions |
| [power_bi/CLAUDE.md](../../../power_bi/CLAUDE.md) | Naming conventions, standard measure patterns, visual standards |
| [analysis/notebooks/](../../../analysis/notebooks/) | The SQL analysis behind the key findings, with each query's result |
| [project_documentation.md](../../../project_documentation.md), stage ⑥ | The narrative version |

---

*Previous: [Stage ⑤ — Data Preparation for Reporting](../05_data_preparation_for_reporting/README.md)*
