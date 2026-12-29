---
markmap:
  initialExpandLevel: 2
  colorFreezeLevel: 2
---

# Stage 6: Data Visualisation & Insights

**Implementation:** Power BI semantic model, DAX measures and a six-page report (not yet published).

> The report is saved in this repository as a Power BI Project: the model, the measures and every page are text
> files, so each change can be reviewed like code. It reads the thirteen CSVs from
> [stage ⑤](../05_data_preparation_for_reporting/README.md). This is the stage a finance director or board would
> use. The report is not yet published, so this page describes what is built and what is still to do.

---

## 6.1 The Project and Its Data

To see the report, open
[`nhs_financial_analytics.pbip`](../../../data_pipeline/power_bi/nhs_financial_analytics.pbip) in Power BI Desktop. It has two parts:

- **`nhs_financial_analytics.SemanticModel/`**: the tables, relationships and measures.
- **`nhs_financial_analytics.Report/`**: the pages and visuals.

**Refreshing the data takes one manual step.** The model reads `data_pipeline/power_bi/data/`, but the export script writes to
`data/processed/powerbi_export/`. After each export, copy the thirteen files across and rename the fact files as
shown below, then refresh in Power BI Desktop. The model stores the full path of each file, so on another
computer the paths must be changed first, in **Transform data → Data source settings**.

| Exported file | Table and file name in the model |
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

One more table, **`_Measures`**, holds no data. It exists only to keep the DAX measures in one place, not
attached to any one fact table.

`fact_income_detail`, `fact_cash_flow` and `fact_statement_reconciliation` are in the model, but no measure or page
uses them yet. They are there for an income breakdown, a cash flow page and for checking the statements. In
`fact_statement_reconciliation`, `cash_cross_statement_residual_000s` already adds bank overdrafts back, because the
balance sheet shows cash gross and the cash flow statement shows it net. `cash_overdrafts_000s` shows that
adjustment.

---

## 6.2 Model Relationships

Ten of the eleven fact tables join to both dimensions: to `dim_trust` on `org_code` and to
`dim_financial_year` on `financial_year`. Every relationship is many-to-one, and filters run one way, from the
dimension to the fact table. Choosing a trust or a year therefore filters all ten at once.

![The Power BI model. Ten fact tables each relate to dim_trust on org_code and dim_financial_year on financial_year. fact_sector_benchmarks relates to dim_financial_year only. _Measures has no relationships.](../../images/powerbi_star_schema.svg)

`fact_sector_benchmarks` is the exception. It is already added up by sector and trust type in
[stage ⑤](../05_data_preparation_for_reporting/README.md#54-one-file-that-breaks-the-000s-convention-on-purpose),
so it has no `org_code` to join on. A sector chosen from `dim_trust` does not filter it, so a measure that compares
a trust with its sector has to pass the sector across itself.

---

## 6.3 DAX Measures

Every measure is in `_Measures`. None is inside a fact table, and no visual adds up a column by itself. They fall
into eight families:

| Family | What it covers |
|--------|----------------|
| Core I&E | Income, expenditure, pay, drugs, surplus, and the result before impairments, in £m |
| KPI | EBITDA margin, pay as a share of income, net surplus margin, number of trusts in deficit |
| Workforce | Staff cost and whole-time equivalents |
| Year-on-year | The prior year, and the change from it |
| RAG status | Red, amber or green against a threshold, with the background and text colours |
| Sector benchmark | A trust compared with its sector |
| Titles and labels | Text that changes with the slicers |
| Statutory statements | Balance sheet totals, finance costs, current ratio and gearing |

Three patterns cover most of them:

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

-- Year-on-year: resolve the prior year from the calendar table, then re-evaluate a base measure against it
Prior Year =
-- Latest year before the selected one. YYYY/YY labels sort in date order, so no list of years to maintain.
-- ALL() removes the slicer on dim_financial_year so earlier years are visible to the FILTER.
VAR _current = SELECTEDVALUE( dim_financial_year[financial_year] )
RETURN
    IF(
        ISBLANK( _current ),
        BLANK(),
        CALCULATE(
            MAX( dim_financial_year[financial_year] ),
            FILTER( ALL( dim_financial_year ), dim_financial_year[financial_year] < _current )
        )
    )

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

**Where to read them.** The report loads
[`_Measures.tmdl`](../../../data_pipeline/power_bi/nhs_financial_analytics.SemanticModel/definition/tables/_Measures.tmdl) in the
semantic model folder, so that file is the correct version if any two disagree.
[`dax_measures.md`](../../../data_pipeline/power_bi/dax_measures.md) lists the same measures by family in a readable layout.
`data_pipeline/power_bi/dax/_Measures.tmdl` is an older export and is not kept up to date.

---

## 6.4 Report Pages

| Page | What it shows |
|------|---------|
| Executive Summary | Cards for total income, operating result, EBITDA margin and trusts in deficit; income by year and by sector; the split between surplus and deficit |
| Income & Expenditure | Income, expenditure and net surplus for each trust by year; net surplus by year as a waterfall; EBITDA margin by sector; income by trust |
| Statutory Financial Statements | Surplus for the year, total equity, current ratio and gearing; the income statement by year; the balance sheet by sector; results by trust |
| Expenditure Detail | Pay, non-pay and depreciation by year; pay as a share of income by sector, and by trust against its sector; drugs cost by sector |
| Benchmarking | EBITDA margin and pay share by sector; trusts by EBITDA margin and by net surplus margin; the operating result before and after impairments |
| Workforce | Total staff cost and its trend; pay as a share of income; whole-time equivalents by sector |

The specification for each visual, and the figures each page should reproduce, are in the
[setup guide](../../../data_pipeline/power_bi/setup_guide.md#4-report-pages).

### 6.4.1 To Fix Before Publishing

**Five pages have no year filter.** The slicers for year, sector, trust type and region are on the Executive
Summary only, and they are not synced to the other pages. Without a year selected, a visual with no year on its
axis combines all five years. A ratio becomes a five-year average. A balance, such as total equity or whole-time
equivalents, is added up across the five years, which has no meaning. Each page needs the slicers, with one year
selected.

**The sector benchmark is the same for every trust.** `Sector Benchmark Pay %` and `Sector Benchmark EBITDA %`
read `fact_sector_benchmarks`, which `dim_trust` does not filter (section 6.2). The Expenditure Detail table
therefore compares each trust with the average of all sectors, not with its own. The measures need to pass the
trust's sector across, for example with `TREATAS`.

## 6.5 The RAG Palette

Read directly out of the `*RAG Colour` measures, not approximated — these four values are the only ones
used for anything tied to a RAG status:

```text
Green (sustainable): #009639     Amber (at risk): #FFB81C
Red (unsustainable):  #DA291C     Grey (no data):  #E8EDEE
```

---

## 6.6 Key Findings

These findings come from the SQL analysis
([stage ④, section 4.8](../04_data_modelling_and_analytics/README.md#48-analysis-layer--financial-performance-in-sql)),
which reads the same Gold views the CSVs are exported from. The table gives the page each finding belongs to, so
the report can be checked against it. Some do not have their own visual yet: the cost bridge from surplus to
deficit, results by region and by trust type, and the median cost per whole-time equivalent.

Deficits here are the TAC operating result (`SCI0140A`), not NHS England's before-impairments-and-transfers
balance, so the counts differ from the official ones until the
[reconciliation](../../../financial_insights/reports/nhs_financial_reconciliation.md) is complete.

| Finding | Report page | Source |
|---------|-------------|--------|
| Trusts in operating deficit peaked at 124 of 206 (60.2%) in 2023/24 and eased to 103 of 200 (51.5%) in 2025/26 | Executive Summary | [01](../../../financial_insights/financial_performance/01_financial_pressure.ipynb) |
| The EBITDA margin fell from 4.70% to 3.71% by 2023/24 and has recovered to 4.15% | Executive Summary | [04](../../../financial_insights/financial_performance/04_sector_trends.ipynb) |
| Acute trusts account for 88% of the money lost by trusts in deficit | Executive Summary | [04](../../../financial_insights/financial_performance/04_sector_trends.ipynb) |
| Income rose £30.2bn over four years and staff costs £22.9bn; the bridge from a £1,690m surplus to a £1,308m deficit reconciles exactly | Income & Expenditure (waterfall) | [02](../../../financial_insights/financial_performance/02_cost_drivers.ipynb) |
| Pay is 69% of the cost increase; drugs add £2.3bn and impairments £2.0bn | Expenditure Detail | [02](../../../financial_insights/financial_performance/02_cost_drivers.ipynb) |
| Before non-cash impairments, trusts in deficit fell from 72 to 42 in two years | Benchmarking | [01](../../../financial_insights/financial_performance/01_financial_pressure.ipynb) |
| NHS trusts out-performed foundation trusts every year; the North West had the highest share in deficit (66.7%) | Benchmarking | [05](../../../financial_insights/financial_performance/05_benchmarking.ipynb) |
| The median acute trust's cost per whole-time equivalent rose from £52.6k to £65.5k | Workforce | [02](../../../financial_insights/financial_performance/02_cost_drivers.ipynb) |

Two findings affect the report design itself:

- **Show the result before impairments next to the reported result.** The Benchmarking page does this. Without
  it, the page would rank trusts like University Hospital Southampton among the worst performers on a mostly non-cash charge.
- **Caveat cost per WTE for merged trusts.** Trusts that merged part-way through a year report a part-year pay
  bill against average staff numbers. The report shows pay as a share of income instead, and any future cost per
  WTE visual should use the sector median.

The full findings for each question are at the end of each [notebook](../../../financial_insights/financial_performance/), and
summarised in the [analysis README](../../../financial_insights/README.md#key-findings).

---

## 6.7 Stage ⑥ Summary

| Concept | Design Decision | Why |
|---------|------------------|-----|
| `_Measures` as a blank table | Not a data table — holds only measures | Measures don't belong to one fact table any more than a KPI does |
| `fact_`/`dim_` rename on import | Matches SQL and DAX naming | One convention across the whole stack, not just inside MySQL |
| `fact_sector_benchmarks` has no `dim_trust` relationship | It's pre-aggregated by sector in SQL | There's no `org_code` column left to join on |
| Saved as a Power BI Project | Model, measures and pages are text files in the repository | Changes can be reviewed and compared, which a `.pbix` file does not allow |
| The semantic model copy of a measure is the correct one | `dax_measures.md` is a readable list kept in step with it | It is the file the report loads |
| RAG colours read from DAX, not approximated | Four fixed hex values | Consistency across every visual using RAG status |

---

## 6.8 Relevant Files

| File | What to Read |
|------|-------------|
| [data_pipeline/power_bi/setup_guide.md](../../../data_pipeline/power_bi/setup_guide.md) | Full import steps, relationship list, page-by-page visual specs |
| [data_pipeline/power_bi/dax_measures.md](../../../data_pipeline/power_bi/dax_measures.md) | Every measure, grouped by family |
| [_Measures.tmdl](../../../data_pipeline/power_bi/nhs_financial_analytics.SemanticModel/definition/tables/_Measures.tmdl) | The measures the report loads |
| [relationships.tmdl](../../../data_pipeline/power_bi/nhs_financial_analytics.SemanticModel/definition/relationships.tmdl) | The model relationships |
| [data_pipeline/power_bi/CLAUDE.md](../../../data_pipeline/power_bi/CLAUDE.md) | Naming conventions, standard measure patterns, visual standards |
| [financial_insights/measures/kpi_definitions.md](../../../financial_insights/measures/kpi_definitions.md) | What each KPI on the report means |
| [financial_insights/financial_performance/](../../../financial_insights/financial_performance/) | The SQL analysis behind the key findings, with each query's result |
| [Project documentation, section 2.7](../../project_documentation.md#27-data-visualisation--insights-stage-6) | The purpose of this stage |

---

*Previous: [Stage ⑤ — Data Preparation for Reporting](../05_data_preparation_for_reporting/README.md)*
