# Financial Insights: What the Accounts Show

## Purpose of This Page

Everything the project found is in this folder. Start with the research question for the answer. Then open the financial statements to see the accounts themselves, open the
notes for the detail behind income, costs, staff and impairments, then move to financial performance to see what it all means. Each notebook shows the SQL and its result together, so nothing needs to
be installed to read it.

## Contents

1. [The Research Question](#the-research-question)
2. [The Financial Statements](#the-financial-statements)
3. [Notes to the Accounts](#notes-to-the-accounts)
4. [Financial Performance](#financial-performance)
5. [Ratios](#ratios)
6. [Reports](#reports)
7. [Key Findings](#key-findings)
8. [SQL Techniques Shown](#sql-techniques-shown)
9. [How the Queries Are Organised](#how-the-queries-are-organised)
10. [Run the Notebooks](#run-the-notebooks)
11. [Reading the Results](#reading-the-results)

---

## The Research Question

**What is driving NHS trusts in England into deficit, and which trusts are most affected?**

- **[Hypotheses Tested](research_question/01_hypotheses_tested.ipynb):** the question broken into six hypotheses, each tested against five years of accounts and marked as supported, partly supported or not supported. [SQL](../data_pipeline/sql/research_question/01_hypotheses_tested.sql)

## The Financial Statements

Four notebooks extract the main statements from the NHS data. Each gives the full statement, five years of its totals, the
statement for one trust and checks on the totals.

- **[Statement of Comprehensive Income](financial_statements/01_soci_comprehensive_income.ipynb):** income, costs and the surplus or deficit. [SQL](../data_pipeline/sql/financial_statements/01_soci_comprehensive_income.sql)
- **[Statement of Financial Position](financial_statements/02_sofp_financial_position.ipynb):** what trusts own, what they owe and how it is financed. [SQL](../data_pipeline/sql/financial_statements/02_sofp_financial_position.sql)
- **[Statement of Changes in Equity](financial_statements/03_socie_changes_in_equity.ipynb):** why the reserves moved during the year. [SQL](../data_pipeline/sql/financial_statements/03_socie_changes_in_equity.sql)
- **[Statement of Cash Flows](financial_statements/04_socf_cash_flows.ipynb):** where cash came from and where it went. [SQL](../data_pipeline/sql/financial_statements/04_socf_cash_flows.sql)

All four read one view, `nhs_gold.v_financial_statements`. It joins the TAC data to a small table,
`nhs_silver.dim_statement_line`, that holds the print order, the heading and the total each line feeds. The TAC
files contain none of these. To change a line's name or position, edit
[`create_statement_lines.sql`](../data_pipeline/sql/schema/create_statement_lines.sql); the queries do not change.

When using the view elsewhere, filter on one `statement`, and never add a line with `is_total = 1` to the lines
above it.

## Notes to the Accounts

The income statement shows income in two lines and running costs in one. Five notebooks open those lines up. Each gives the full note for
all trusts, five years of its headings, the same note for one trust, and checks that it agrees with the income statement.

- **[Operating Income](notes_to_the_accounts/01_op_inc_operating_income.ipynb):** what services trusts are paid for, who pays and what else they earn. [SQL](../data_pipeline/sql/notes_to_the_accounts/01_op_inc_operating_income.sql)
- **[Operating Expenditure](notes_to_the_accounts/02_op_exp_operating_expenditure.ipynb):** where the money goes, what drove the increase and how one trust compares with its peers. [SQL](../data_pipeline/sql/notes_to_the_accounts/02_op_exp_operating_expenditure.sql)
- **[Staff Costs and Numbers](notes_to_the_accounts/03_staff_costs_and_numbers.ipynb):** the pay bill, staff numbers, agency spending and exit packages. [SQL](../data_pipeline/sql/notes_to_the_accounts/03_staff_costs_and_numbers.sql)
- **[Finance Costs and Gains](notes_to_the_accounts/04_fin_finance_costs_and_gains.ipynb):** interest earned, the cost of private finance schemes, loans and leases, and gains or losses on assets. [SQL](../data_pipeline/sql/notes_to_the_accounts/04_fin_finance_costs_and_gains.sql)
- **[Impairments](notes_to_the_accounts/05_imp_impairments.ipynb):** why assets lost value and how much of the deficit it explains. [SQL](../data_pipeline/sql/notes_to_the_accounts/05_imp_impairments.sql)

All five read `nhs_gold.v_notes_to_the_accounts`, which takes its headings, line names and print order from
[`create_note_lines.sql`](../data_pipeline/sql/schema/create_note_lines.sql). When using the view elsewhere, filter on one
`note`, and never add a line with `is_total = 1` to the lines above it. Costs are positive here, as they are in the notes, and
negative in the financial statements.

## Financial Performance

Five notebooks answer the questions a trust board or finance director asks of the accounts. The answers are written in
**SQL**. Python does no analysis here: it only connects to the database and runs the queries.

- **[Financial Pressure](financial_performance/01_financial_pressure.ipynb):** where the pressure sits and whether it is getting worse. [SQL](../data_pipeline/sql/financial_performance/01_financial_pressure.sql)
- **[Cost Drivers](financial_performance/02_cost_drivers.ipynb):** whether income has kept up with costs, and which costs grew fastest. [SQL](../data_pipeline/sql/financial_performance/02_cost_drivers.sql)
- **[Peer Benchmarking](financial_performance/03_peer_benchmarking.ipynb):** how one trust compares with similar trusts. [SQL](../data_pipeline/sql/financial_performance/03_peer_benchmarking.sql)
- **[Sector Trends](financial_performance/04_sector_trends.ipynb):** how finances have moved nationally, by sector and by region. [SQL](../data_pipeline/sql/financial_performance/04_sector_trends.sql)
- **[Benchmarking](financial_performance/05_benchmarking.ipynb):** which kinds of trust do better, and which stand out. [SQL](../data_pipeline/sql/financial_performance/05_benchmarking.sql)

## Ratios

- [Key Ratios](measures/key_ratios.md): ratios from each financial statement, such as the current ratio, days of cash held and
  agency share of staff cost, with the SQL that calculates them.
- [KPI Definitions](measures/kpi_definitions.md): the four KPIs the project reports, their formulas and red, amber and green bands.

The accounts behind them are explained in the [Data Guide](../data_guide/README.md).

## Reports

- [2025/26 Financial Review](reports/nhs_sector_financial_review_2526.md): the year in summary, written for a finance reader.
- [Financial Reconciliation](reports/nhs_financial_reconciliation.md): the project's figures compared with NHS England's official accounts.

## Key Findings

From the 2021/22 to 2025/26 TAC returns. Each notebook ends with its full findings, kept in
[`written_findings/`](written_findings/financial_performance/); these are the headlines. Deficits here are the TAC operating result (`SCI0140A`),
not NHS England's before-impairments-and-transfers balance, so the counts differ from the official ones.

**[01 Financial pressure](financial_performance/01_financial_pressure.ipynb)**

- Trusts in operating deficit peaked at 124 of 206 (60.2%) in 2023/24 and eased to 103 of 200 (51.5%) in
  2025/26. Acute trusts have not recovered: 63.5% were in deficit, losing £1,271m between them.
- Before non-cash impairments, trusts in deficit fell from 72 in 2023/24 to 42 in 2025/26.

**[02 Cost drivers](financial_performance/02_cost_drivers.ipynb)**

- Income rose £30.2bn over four years and staff costs rose £22.9bn, 69% of the total cost increase. The bridge
  from a £1,690m surplus to a £1,308m deficit reconciles exactly.
- The median acute trust's cost per whole-time equivalent rose from £52.6k to £65.5k.

**[03 Peer benchmarking](financial_performance/03_peer_benchmarking.ipynb)** (default trust: Airedale)

- The lowest operating margin of 115 acute trusts (−15.5%, against a median of −0.9%). Impairments explain
  about two thirds of it, but its EBITDA margin is also negative and pay takes 74.2% of income.

**[04 Sector trends](financial_performance/04_sector_trends.ipynb)**

- The operating deficit held at £1.3bn in 2025/26. The EBITDA margin has recovered just under half of what it lost
  (4.70% to 3.71%, now 4.15%).
- Like for like, across the 197 trusts present in all five years, income and costs both grew 5.5% in 2025/26.
- Acute trusts account for 88% of the money lost by trusts in deficit.

**[05 Benchmarking](financial_performance/05_benchmarking.ipynb)**

- NHS trusts out-performed foundation trusts in all five years on EBITDA margin and share in deficit.
- The North West is under the most strain (66.7% in deficit); London is the only region in surplus.

## SQL Techniques Shown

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
| Significance tests written in SQL: Mann-Whitney, two shares and rank correlation | `01_hypotheses_tested.sql` |
| `LAG()` over a median | `cost_per_wte_by_sector` |

No query names a year or a trust. Years come from `MIN`/`MAX(financial_year)` in the data, and the trust is
the `@org_code` parameter, so the files keep working when a new year is loaded.

## How the Queries Are Organised

Each query in a file starts with a `-- name:` line, followed by comments saying what it answers and which
technique it uses. That gives two ways to run them:

```bash
# Whole file, top to bottom, in any MySQL client
mysql -u root -p nhs_gold < data_pipeline/sql/financial_performance/01_financial_pressure.sql

# One trust for the benchmarking file
mysql --commands -u root -p nhs_gold -e "SET @org_code = 'RGR'; SOURCE data_pipeline/sql/financial_performance/03_peer_benchmarking.sql;"
```

The notebooks are generated from these files by [`build_notebooks.py`](../data_pipeline/python/reporting/build_notebooks.py): each named
query becomes one question, with its comments as the objective and technique and its SQL in a code cell.
The only Python is one setup cell that connects to MySQL and defines `execute_query()`, so the SQL is what
you read. Never edit a notebook by hand; change the `.sql` file and rebuild. The research question, statement and notes notebooks are built the same way.
Each notebook ends with **Key findings**, written from the results in [`written_findings/`](written_findings/financial_performance/). The
findings quote figures from the loaded years, so rewrite them after loading a new year.

Each query reads `v_kpis` at most once, and takes the year range from the indexed `nhs_silver.fct_tac`.
`v_trust_annual_scorecard` gives the same rows but rebuilds a join over the whole fact table every time it
is referenced, which made the queries several times slower.

## Run the Notebooks

From the repository root, after the pipeline has loaded the warehouse:

```bash
pip install -r requirements.txt
export DB_PASSWORD='...'
python data_pipeline/python/reporting/build_notebooks.py
jupyter nbconvert --to notebook --execute --inplace financial_insights/research_question/*.ipynb financial_insights/financial_statements/*.ipynb financial_insights/notes_to_the_accounts/*.ipynb financial_insights/financial_performance/*.ipynb
```

Notebook 03 benchmarks the trust with the lowest operating margin in the latest year. To benchmark
another, run `execute_query("SET @org_code = 'XXX'")` with its ODS code before the first query.

The notebooks are committed with their outputs so the queries and results show on GitHub. Re-run them
after every data load so the results never go stale.

## Reading the Results

- **Annual, actuals only.** TAC is an annual return, so there is no monthly, budget or forecast analysis.
- **Operating surplus** is the SoCI line `SCI0140A` as each trust reported it. It includes impairments,
  which are non-cash write-downs of buildings and equipment. NHS England's own performance measure
  excludes them, so several queries show the result before impairments alongside. The reconciliation to
  NHS England's figures is in the [financial reconciliation workpaper](reports/nhs_financial_reconciliation.md).
- **The set of trusts changes each year.** Trusts merge, and those without adopted accounts are left out of
  that year's file. Use the `like_for_like_trend` query, not raw totals, to judge growth.
- **Cost per WTE is quoted as a median.** Trusts that merged part-way through a year report a part-year pay
  bill against average staff numbers, so their own ratio is not meaningful.
