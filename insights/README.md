# Insights: what the accounts show

Everything the project found is in this folder.

| Folder | What it holds |
| --- | --- |
| [financial_statements](financial_statements/) | Four notebooks, one for each main financial statement |
| [board_questions](board_questions/) | Five notebooks that answer questions a trust board would ask |
| [reports](reports/) | The [2025/26 financial review](reports/nhs_sector_financial_review_2526.md) and the [reconciliation to the official accounts](reports/nhs_financial_reconciliation.md) |
| [measures](measures/) | [Key ratios](measures/key_ratios.md) and [KPI definitions](measures/kpi_definitions.md) |
| [written_findings](written_findings/) | The written conclusions shown inside the notebooks |

## The financial statements

| Statement | SQL file | Notebook |
| --- | --- | --- |
| Comprehensive Income | [01_statement_of_comprehensive_income.sql](../analytics/sql/financial_statements/01_statement_of_comprehensive_income.sql) | [Open](financial_statements/01_statement_of_comprehensive_income.ipynb) |
| Financial Position | [02_statement_of_financial_position.sql](../analytics/sql/financial_statements/02_statement_of_financial_position.sql) | [Open](financial_statements/02_statement_of_financial_position.ipynb) |
| Changes in Equity | [03_statement_of_changes_in_equity.sql](../analytics/sql/financial_statements/03_statement_of_changes_in_equity.sql) | [Open](financial_statements/03_statement_of_changes_in_equity.ipynb) |
| Cash Flows | [04_statement_of_cash_flows.sql](../analytics/sql/financial_statements/04_statement_of_cash_flows.sql) | [Open](financial_statements/04_statement_of_cash_flows.ipynb) |

All four read one view, `nhs_gold.v_financial_statements`. It joins the TAC data to a small table,
`nhs_silver.dim_statement_line`, that holds the print order, the heading and the total each line feeds. The TAC
files contain none of these. To change a line's name or position, edit
[`create_statement_lines.sql`](../analytics/sql/schema/create_statement_lines.sql); the queries do not change.

When using the view elsewhere, filter on one `statement`, and never add a line with `is_total = 1` to the lines
above it.

## The board questions

The second set of notebooks answers the questions a trust board or finance director asks of the accounts, and the
answers are written in **SQL**. Each question has one query file in [`analytics/sql/board_questions/`](../analytics/sql/board_questions/)
and one notebook here that runs those queries against the MySQL warehouse and shows each query next to
its result. Python does no analysis: it only connects to MySQL and runs the SQL.

| Question | SQL file | Notebook |
| --- | --- | --- |
| Where does the financial pressure sit, and is it getting worse? | [01_financial_pressure.sql](../analytics/sql/board_questions/01_financial_pressure.sql) | [01 Financial pressure](board_questions/01_financial_pressure.ipynb) |
| Has income kept up with costs, and which cost lines grew fastest? | [02_cost_drivers.sql](../analytics/sql/board_questions/02_cost_drivers.sql) | [02 Cost drivers](board_questions/02_cost_drivers.ipynb) |
| How does one trust compare with its peers? | [03_peer_benchmarking.sql](../analytics/sql/board_questions/03_peer_benchmarking.sql) | [03 Peer benchmarking](board_questions/03_peer_benchmarking.ipynb) |
| How have finances moved, nationally, by sector and by region? | [04_sector_trends.sql](../analytics/sql/board_questions/04_sector_trends.sql) | [04 Sector trends](board_questions/04_sector_trends.ipynb) |
| Which kinds of trust do better, and which stand out from peers? | [05_benchmarking.sql](../analytics/sql/board_questions/05_benchmarking.sql) | [05 Benchmarking](board_questions/05_benchmarking.ipynb) |

## Ratios

- [Key ratios](measures/key_ratios.md): ratios from each financial statement, such as the current ratio, days of cash held and
  agency share of staff cost, with the SQL that calculates them.
- [KPI definitions](measures/kpi_definitions.md): the four KPIs the project reports, their formulas and red, amber and green bands.

The accounts behind them are explained in the [Data Guide](../data_guide/README.md).

## Key findings

From the 2021/22 to 2025/26 TAC returns. Each notebook ends with its full findings, kept in
[`written_findings/`](written_findings/board_questions/); these are the headlines. Deficits here are the TAC operating result (`SCI0140A`),
not NHS England's before-impairments-and-transfers balance, so the counts differ from the official ones.

**[01 Financial pressure](board_questions/01_financial_pressure.ipynb)**

- Trusts in operating deficit peaked at 124 of 206 (60.2%) in 2023/24 and eased to 103 of 200 (51.5%) in
  2025/26. Acute trusts have not recovered: 63.5% were in deficit, losing £1,271m between them.
- Before non-cash impairments, trusts in deficit fell from 72 in 2023/24 to 42 in 2025/26.

**[02 Cost drivers](board_questions/02_cost_drivers.ipynb)**

- Income rose £30.2bn over four years and staff costs rose £22.9bn, 69% of the total cost increase. The bridge
  from a £1,690m surplus to a £1,308m deficit reconciles exactly.
- The median acute trust's cost per whole-time equivalent rose from £52.6k to £65.5k.

**[03 Peer benchmarking](board_questions/03_peer_benchmarking.ipynb)** (default trust: Airedale)

- The lowest operating margin of 115 acute trusts (−15.5%, against a median of −0.9%). Impairments explain
  about two thirds of it, but its EBITDA margin is also negative and pay takes 74.2% of income.

**[04 Sector trends](board_questions/04_sector_trends.ipynb)**

- The operating deficit held at £1.3bn in 2025/26. The EBITDA margin has recovered just under half of what it lost
  (4.70% to 3.71%, now 4.15%).
- Like for like, across the 197 trusts present in all five years, income and costs both grew 5.5% in 2025/26.
- Acute trusts account for 88% of the money lost by trusts in deficit.

**[05 Benchmarking](board_questions/05_benchmarking.ipynb)**

- NHS trusts out-performed foundation trusts in all five years on EBITDA margin and share in deficit.
- The North West is under the most strain (66.7% in deficit); London is the only region in surplus.

## SQL techniques shown

| Technique | Where |
| --- | --- |
| Conditional aggregation and pivots (`SUM(CASE WHEN ...)`) | every file |
| `GROUP BY ... WITH ROLLUP` with `GROUPING()` labels, one and two levels | `deficit_share_by_sector`, `sector_kpis_latest_year` |
| Window functions: `LAG()`, `ROW_NUMBER()`, `RANK()`, `NTILE()`, `PERCENT_RANK()`, `SUM() OVER ()` | every file |
| Named windows (`WINDOW w AS (...)`) | `sector_result_trend`, `peer_position`, `drugs_and_negligence_trend` |
| Median without a `MEDIAN()` function (`ROW_NUMBER()` + `COUNT() OVER`) | files 01, 02, 03 and 05 |
| Top N per group, and best and worst N in one pass | `largest_deficits_with_impairments`, `ebitda_movers` |
| Running totals with an explicit window frame (`ROWS BETWEEN ...`) | `income_concentration_latest_year` |
| Window function over an aggregate (`RANK() OVER (ORDER BY AVG(...))`) | `regional_health_latest_year` |
| Bands computed from the data (`NTILE()` labelled by its own `MIN`/`MAX`; `PERCENT_RANK()` cut-offs per sector) | `size_quartile_kpis`, `pay_outliers_latest_year` |
| Income-weighted margins (`SUM / SUM`) against simple averages | `national_trend` |
| Year-on-year transitions with `LAG()` | `surplus_deficit_transitions` |
| Pivoting SubCodes out of the long (EAV) fact table | `surplus_bridge`, `underlying_result` |
| A profit bridge stacked with `UNION ALL` that reconciles exactly | `surplus_bridge` |
| Unpivoting measures to rows with `UNION ALL` | `peer_position` |
| CTE self-join for nearest-neighbour peer groups | `nearest_peers` |
| Session-variable parameters (`@org_code`) with a `COALESCE` default | `03_peer_benchmarking.sql` |
| Constant cohort with `COUNT(*) OVER` | `like_for_like_trend` |
| `LAG()` over a median | `cost_per_wte_by_sector` |

No query names a year or a trust. Years come from `MIN`/`MAX(financial_year)` in the data, and the trust is
the `@org_code` parameter, so the files keep working when a new year is loaded.

## How the queries are organised

Each query in a file starts with a `-- name:` line, followed by comments saying what it answers and which
technique it uses. That gives two ways to run them:

```bash
# Whole file, top to bottom, in any MySQL client
mysql -u root -p nhs_gold < analytics/sql/board_questions/01_financial_pressure.sql

# One trust for the benchmarking file
mysql --commands -u root -p nhs_gold -e "SET @org_code = 'RGR'; SOURCE analytics/sql/board_questions/03_peer_benchmarking.sql;"
```

The notebooks are generated from these files by [`build_notebooks.py`](../analytics/python/reporting/build_notebooks.py): each named
query becomes one question, with its comments as the objective and technique and its SQL in a code cell.
The only Python is one setup cell that connects to MySQL and defines `execute_query()`, so the SQL is what
you read. Never edit a notebook by hand; change the `.sql` file and rebuild. The statement notebooks are built the same way.
Each notebook ends with **Key findings**, written from the results in [`written_findings/`](written_findings/board_questions/). The
findings quote figures from the loaded years, so rewrite them after loading a new year.

Each query reads `v_kpis` at most once, and takes the year range from the indexed `nhs_silver.fct_tac`.
`v_trust_annual_scorecard` gives the same rows but rebuilds a join over the whole fact table every time it
is referenced, which made the queries several times slower.

## Run the notebooks

From the repository root, after the pipeline has loaded the warehouse:

```bash
pip install -r requirements.txt
export DB_PASSWORD='...'
python analytics/python/reporting/build_notebooks.py
jupyter nbconvert --to notebook --execute --inplace insights/financial_statements/*.ipynb insights/board_questions/*.ipynb
```

Notebook 03 benchmarks the trust with the lowest operating margin in the latest year. To benchmark
another, run `execute_query("SET @org_code = 'XXX'")` with its ODS code before the first query.

The notebooks are committed with their outputs so the queries and results show on GitHub. Re-run them
after every data load so the results never go stale.

## Reading the results

- **Annual, actuals only.** TAC is an annual return, so there is no monthly, budget or forecast analysis.
- **Operating surplus** is the SoCI line `SCI0140A` as each trust reported it. It includes impairments,
  which are non-cash write-downs of buildings and equipment. NHS England's own performance measure
  excludes them, so several queries show the result before impairments alongside. The reconciliation to
  NHS England's figures is in the [financial reconciliation workpaper](reports/nhs_financial_reconciliation.md).
- **The set of trusts changes each year.** Trusts merge, and those without adopted accounts are left out of
  that year's file. Use the `like_for_like_trend` query, not raw totals, to judge growth.
- **Cost per WTE is quoted as a median.** Trusts that merged part-way through a year report a part-year pay
  bill against average staff numbers, so their own ratio is not meaningful.
