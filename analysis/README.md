# Analysis: SQL answers to board questions

This folder answers the questions a trust board or finance director asks of the accounts, and the
answers are written in **SQL**. Each question has one query file in [`sql/analysis/`](../sql/analysis/)
and one notebook here that runs those queries against the MySQL warehouse and shows each query next to
its result. Python does no analysis: it only connects to MySQL and runs the SQL.

| Question | SQL file | Notebook |
| --- | --- | --- |
| Where does the financial pressure sit, and is it getting worse? | [01_financial_pressure.sql](../sql/analysis/01_financial_pressure.sql) | [01 Financial pressure](notebooks/01_financial_pressure.ipynb) |
| Has income kept up with costs, and which cost lines grew fastest? | [02_cost_drivers.sql](../sql/analysis/02_cost_drivers.sql) | [02 Cost drivers](notebooks/02_cost_drivers.ipynb) |
| How does one trust compare with its peers? | [03_peer_benchmarking.sql](../sql/analysis/03_peer_benchmarking.sql) | [03 Peer benchmarking](notebooks/03_peer_benchmarking.ipynb) |
| How have finances moved, nationally, by sector and by region? | [04_sector_trends.sql](../sql/analysis/04_sector_trends.sql) | [04 Sector trends](notebooks/04_sector_trends.ipynb) |
| Which kinds of trust do better, and which stand out from peers? | [05_benchmarking.sql](../sql/analysis/05_benchmarking.sql) | [05 Benchmarking](notebooks/05_benchmarking.ipynb) |

## Key findings

From the 2021/22 to 2023/24 TAC returns. Each notebook ends with its full findings, kept in
[`findings/`](findings/); these are the headlines. Deficits here are the TAC operating result (`SCI0140A`),
not NHS England's before-impairments-and-transfers balance, so the counts differ from the official ones.

**[01 Financial pressure](notebooks/01_financial_pressure.ipynb)**

- Trusts in operating deficit rose from 38 of 215 (17.7%) to 87 (41.0%) and then 124 of 206 (60.2%). Every
  sector got worse; eight of the ten ambulance trusts were in deficit in 2023/24.
- The acute sector swung from a £1,274m surplus to a £1,282m deficit in two years.
- Few trusts recover: between 2022/23 and 2023/24, 58 fell into deficit and only 19 recovered.
- Some of the largest deficits are mostly non-cash. University Hospitals Sussex reported a £153m deficit
  after £164m of impairments.

**[02 Cost drivers](notebooks/02_cost_drivers.ipynb)**

- Costs grew faster than income in every sector.
- Income rose £13.6bn over two years, but staff costs alone rose £10.7bn, 61% of the total cost increase.
  The bridge from a £1,690m surplus to a £1,634m deficit reconciles exactly.
- Impairments grew fastest (+203%), but they are non-cash.

**[03 Peer benchmarking](notebooks/03_peer_benchmarking.ipynb)** (default trust: West Suffolk)

- The lowest operating margin of 118 acute trusts (−22.9%, against a median of −0.8%), yet a near-median
  EBITDA margin: the deficit is almost all an £89.6m impairment.
- Its pay share has risen every year, to 69.7% (79th percentile in its sector).

**[04 Sector trends](notebooks/04_sector_trends.ipynb)**

- Expenditure overtook income in 2023/24 as income growth slowed from 7.7% to 3.8%. The EBITDA margin
  fell every year (4.70% → 4.31% → 3.71%).
- Acute trusts account for 79% of the money lost by trusts in deficit.
- The 20 largest trusts take 28% of national income, and 11 of them were in deficit.
- Net finance costs rose from £1,794m to £2,743m as finance expense more than doubled.

**[05 Benchmarking](notebooks/05_benchmarking.ipynb)**

- NHS trusts out-performed foundation trusts every year on EBITDA margin and share in deficit.
- Larger trusts had stronger margins, partly because of sector mix.
- North East and Yorkshire had the highest share of trusts in deficit (81.3%). 17 of the 25 biggest
  pay-share outliers are in the two northern regions.
- Private patient income is concentrated in London (10 of the top 15). Academic income doesn't predict
  margins.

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
| Data-quality anomaly rule against a group median | `wte_data_quality` |

No query names a year or a trust. Years come from `MIN`/`MAX(financial_year)` in the data, and the trust is
the `@org_code` parameter, so the files keep working when a new year is loaded.

## How the queries are organised

Each query in a file starts with a `-- name:` line, followed by comments saying what it answers and which
technique it uses. That gives two ways to run them:

```bash
# Whole file, top to bottom, in any MySQL client
mysql -u root -p nhs_gold < sql/analysis/01_financial_pressure.sql

# One trust for the benchmarking file
mysql --commands -u root -p nhs_gold -e "SET @org_code = 'RGR'; SOURCE sql/analysis/03_peer_benchmarking.sql;"
```

The notebooks are generated from these files by [`build_notebooks.py`](build_notebooks.py): each named
query becomes one question, with its comments as the objective and technique and its SQL in a code cell.
The only Python is one setup cell that connects to MySQL and defines `execute_query()`, so the SQL is what
you read. Never edit a notebook by hand; change the `.sql` file and rebuild.
Each notebook ends with **Key findings**, written from the results in [`findings/`](findings/). The
findings quote figures from the loaded years, so rewrite them after loading a new year.

Each query reads `v_kpis` at most once, and takes the year range from the indexed `nhs_silver.fct_tac`.
`v_trust_annual_scorecard` gives the same rows but rebuilds a join over the whole fact table every time it
is referenced, which made the queries several times slower.

## Run the notebooks

From the repository root, after the pipeline has loaded the warehouse:

```bash
pip install -r requirements.txt -r requirements-analysis.txt
export DB_PASSWORD='...'
python analysis/build_notebooks.py
jupyter nbconvert --to notebook --execute --inplace analysis/notebooks/*.ipynb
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
  NHS England's figures is in the [financial reconciliation workpaper](../reports/nhs_financial_reconciliation.md).
- **Cost per WTE is not used.** The `wte_data_quality` query shows why: the TAC09 staff numbers are
  incomplete for some trusts.
