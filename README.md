# NHS Trust Financial Analytics

This project was motivated by a need to understand the growing financial pressures facing NHS Trusts in England and identify what the published accounts reveal about their sustainability. I used NHS England's Trust Accounts Consolidation data, alongside Python, MySQL and financial analytics techniques, to investigate how financial performance changed across five reporting years.

## The Research Question

> **How is the financial health of NHS Trusts in England changing over time, and which parts of the health system are under the most pressure?**

**What the published accounts show:** In 2025/26, the latest year, NHS England reported a £501 million deficit before impairments and transfers, with 72 of 205 providers (35.1%) in deficit. Four years earlier the sector had a £562 million surplus. It moved to a £457 million deficit in 2022/23 and a £2.312 billion deficit in 2023/24, then narrowed to £553 million in 2024/25. The share of providers in deficit rose from 34.4% to 64.5% over the same period before falling back. These figures show a sharp decline followed by a partial recovery, but do not, on their own, identify the cause.

**How I investigated it:** I used NHS England's published Trust Accounts Consolidation data for five financial years, 2021/22 to 2025/26, processed and standardised the source records with Python, and developed MySQL analytical views and financial measures for cross-year and trust-level comparison. The project also includes a Power BI reporting model; the dashboard itself is pending publication.

[Explore the full project methodology and documentation](project_guide/project_documentation.md) | [Understand the data: the Data Guide](data_guide/README.md) | [Read the official 2025/26 accounts (PDF)](data_guide/official_accounts/consolidated_nhs_provider_accounts_2025_26.pdf)

## Key Findings

<img src="project_guide/images/nhs_official_findings_table.svg" alt="Official NHS provider measures for each year from 2021/22 to 2025/26: surplus or deficit, number of deficit providers and share in deficit." width="100%" />

<details>
<summary>View the findings as a text table</summary>

<table width="100%">
  <thead><tr><th align="left" width="40%">Official NHS provider measure</th><th align="right" width="12%">2021/22</th><th align="right" width="12%">2022/23</th><th align="right" width="12%">2023/24</th><th align="right" width="12%">2024/25</th><th align="right" width="12%">2025/26</th></tr></thead>
  <tbody>
    <tr><td>Surplus / (deficit) before impairments and transfers</td><td align="right">+£562m</td><td align="right">−£457m</td><td align="right">−£2,312m</td><td align="right">−£553m</td><td align="right"><strong>−£501m</strong></td></tr>
    <tr><td>Providers reporting a deficit</td><td align="right">74 of 215</td><td align="right">105 of 212</td><td align="right">136 of 211</td><td align="right">112 of 210</td><td align="right"><strong>72 of 205</strong></td></tr>
    <tr><td>Share of providers in deficit</td><td align="right">34.4%</td><td align="right">49.5%</td><td align="right">64.5%</td><td align="right">53.3%</td><td align="right"><strong>35.1%</strong></td></tr>
  </tbody>
</table>

</details>

**Why it matters:** The headline deficit is now less than a quarter of its 2023/24 level, but the sector still spends more than it earns and a third of providers remain in deficit. That makes it important to investigate which providers and spending categories face the greatest pressure. The figures do not, by themselves, establish a single cause.

**Basis and limitations:** The figures above come from NHS England's official consolidated provider accounts, not the project's SQL measure. The pipeline checks its source, grain and provider mapping on every load (the quality gate in `load_tac_data.py`), and `validate_tac_data.py` re-checks grain, coverage and the three-statement reconciliation after each load. Rebuilt from the TAC data on the same basis, the official balance agrees to within £22 million in every year, and the 2025/26 deficit count is 71 of the 200 trusts in the data against 72 of 205 ([reconciliation](financial_insights/reports/nhs_financial_reconciliation.md#5-project-figures-against-the-official-accounts)). The operating result (`SCI0140A`) used in the SQL analysis is a different measure: it is after impairments and before finance costs. Six SoFP-to-SoCF closing-cash differences above £1k have been traced to bank overdrafts, which the balance sheet and cash-flow statement treat differently by design; with overdrafts added back, all three statements agree for every trust-year.

The 2023/24 deficit includes a £1.094 billion impact from changes in the accounting treatment of PFI liabilities under IFRS 16, affecting comparability.

**Official accounts:** [2021/22](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2021-to-2022) | [2022/23](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2022-to-2023) | [2023/24](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2023-to-2024) | [2024/25](https://www.england.nhs.uk/long-read/consolidated-nhs-provider-accounts-2024-25/) | [2025/26](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2025-to-2026). The 2025/26 report is the project's reference copy: [report and page finder](data_guide/official_accounts/README.md).

**Coverage:** The project's own figures come from the TAC files, which leave out any trust whose accounts were not final when the data was published. The 2025/26 files hold 200 of the 205 providers; the five missing are Birmingham Women's and Children's, Croydon Health Services, Humber Teaching, Northern Care Alliance and University Hospitals Birmingham, whose audits were not finished. Totals for different years therefore cover slightly different trusts.

See [Project Documentation](project_guide/project_documentation.md) and the [2025/26 Financial Review](financial_insights/reports/nhs_sector_financial_review_2526.md) for the project's own calculations.

[Financial reconciliation workpaper](financial_insights/reports/nhs_financial_reconciliation.md) compares the project's figures with the official accounts, line by line and year by year.

## What Is in This Repository

- **[Financial Insights](financial_insights/README.md):** what I found. The financial statements, financial performance, the ratios and the reports.
- **[Data Guide](data_guide/README.md):** what the data means. Each financial statement explained, every account code and the official accounts.
- **[Data Pipeline](data_pipeline/README.md):** how I built it. Python loads and checks the data, SQL analyses it and Power BI presents it.
- **[Project Guide](project_guide/README.md):** how the project was run. The full documentation and the six stages.

## Power BI Dashboard

**Dashboard publication pending.** The repository includes the full Power BI project ([`nhs_financial_analytics.pbip`](data_pipeline/power_bi/nhs_financial_analytics.pbip)) with six report pages, its data model and DAX measures, but no published report or report-page screenshot is available to link here yet.

The report design covers an executive summary, income and expenditure, cost pressures, trust benchmarking and workforce analysis. A genuine dashboard screenshot and verified report link will be added after publication.

[Power BI setup guide](data_pipeline/power_bi/setup_guide.md) | [DAX measures](data_pipeline/power_bi/dax_measures.md)

## The Financial Statements in SQL

Each of the four main statements is extracted from the TAC data with SQL and shown in a notebook, with the query
and its result side by side:

- [Statement of Comprehensive Income](financial_insights/financial_statements/01_soci_comprehensive_income.ipynb): income, costs and the surplus or deficit
- [Statement of Financial Position](financial_insights/financial_statements/02_sofp_financial_position.ipynb): assets, liabilities and reserves
- [Statement of Changes in Equity](financial_insights/financial_statements/03_socie_changes_in_equity.ipynb): why the reserves moved
- [Statement of Cash Flows](financial_insights/financial_statements/04_socf_cash_flows.ipynb): where cash came from and where it went

Every notebook gives the full statement, five years of its main totals and the statement for one trust. It ends by
re-adding every total and checking that the statements agree with each other.

## Financial Performance in SQL

The [Financial Insights folder](financial_insights/README.md) answers the questions a trust board or finance director asks of
the accounts, in SQL. Five query files in [`data_pipeline/sql/financial_performance/`](data_pipeline/sql/financial_performance/) each take one question: where the
financial pressure sits by sector, which cost lines drive the deficits, how one trust compares with its
peers, how finances have moved nationally and by region, and which kinds of trust do better. The queries use
window functions (`LAG`, `RANK`, `NTILE`, `PERCENT_RANK`, running totals), `WITH ROLLUP`, medians built from
`ROW_NUMBER()`, pivots straight out of the long fact table, and a profit bridge whose steps reconcile
exactly to the change in the result. No query names a year or a trust.

A notebook per question shows each query next to its result, so the SQL can be read on GitHub without a
database.

### What the SQL Analysis Found

These findings use the TAC operating result (`SCI0140A`), not the official before-impairments-and-transfers
balance above, so the deficit counts differ from NHS England's.

- **Reported deficits peaked in 2023/24.** Trusts in operating deficit rose from 38 of 215 (17.7%) in 2021/22
  to 124 of 206 (60.2%) in 2023/24, then eased to 103 of 200 (51.5%) in 2025/26. Acute trusts have not
  recovered: their combined deficit was £1,271m. ([01](financial_insights/financial_performance/01_financial_pressure.ipynb))
- **The underlying position is better than it looks.** Impairments, which are non-cash, reached £2.7bn in
  2025/26. Before them, only 42 trusts were in deficit, down from 72 in 2023/24.
  ([01](financial_insights/financial_performance/01_financial_pressure.ipynb))
- **Pay absorbed most of the extra income.** Income rose £30.2bn over four years, and staff costs alone rose
  £22.9bn, 69% of the whole cost increase. The median acute trust now spends £65.5k per whole-time
  equivalent, up from £52.6k. ([02](financial_insights/financial_performance/02_cost_drivers.ipynb))
- **The sector has stabilised, not recovered.** For the 197 trusts that reported in all five years, income and
  costs both grew 5.5% in 2025/26. The EBITDA margin fell from 4.70% to 3.71% by 2023/24 and is now 4.15%.
  ([04](financial_insights/financial_performance/04_sector_trends.ipynb))
- **Region and status matter more than size.** Two thirds of North West trusts were in deficit, against 23% in
  London, the only region in surplus. NHS trusts out-performed foundation trusts in all five years.
  ([05](financial_insights/financial_performance/05_benchmarking.ipynb))

[Financial Insights](financial_insights/README.md) | [01 Financial pressure](financial_insights/financial_performance/01_financial_pressure.ipynb) | [02 Cost drivers](financial_insights/financial_performance/02_cost_drivers.ipynb) | [03 Peer benchmarking](financial_insights/financial_performance/03_peer_benchmarking.ipynb) | [04 Sector trends](financial_insights/financial_performance/04_sector_trends.ipynb) | [05 Benchmarking](financial_insights/financial_performance/05_benchmarking.ipynb)

## Data Architecture

### Six-Stage Data Analytics Lifecycle

![Six-stage NHS Trust financial analytics lifecycle showing sourcing, ingestion, cleaning, modelling, reporting preparation and visualisation](project_guide/images/nhs_trust_financial_analytics_lifecycle.png)

The diagram connects the six methodological stages to NHS England TAC source data, Bronze raw records, Silver conformed financial records, Gold analytical models and the Power BI reporting layer. The dashboard is not yet published.

Explore the six stages and their implementation notes:

- **[Data Sourcing](project_guide/stages/01_data_sourcing/README.md):** Obtain NHS England TAC workbooks and establish source controls.
- **[Data Ingestion](project_guide/stages/02_data_ingestion/README.md):** Find the TAC workbooks and read their two sheets: the shape of the data before any cleaning.
- **[Data Cleaning &amp; Transformation](project_guide/stages/03_data_cleaning_and_transformation/README.md):** Standardise and validate the records, then land them in the Bronze layer.
- **[Data Modelling &amp; Analytics](project_guide/stages/04_data_modelling_and_analytics/README.md):** Build SQL dimensions, facts and financial KPIs in Silver and Gold.
- **[Data Preparation for Reporting](project_guide/stages/05_data_preparation_for_reporting/README.md):** Create curated datasets and reporting exports.
- **[Data Visualisation &amp; Insights](project_guide/stages/06_data_visualisation_and_insights/README.md):** Develop Power BI reporting and financial insights; dashboard publication is pending.

Alongside the stages, the **[SQL Guide](project_guide/stages/sql_database_guide/README.md)** explains how the MySQL schema script builds the Bronze, Silver and Gold databases, how the Gold views work, and how the analysis queries use them.

The implementation uses MySQL Bronze, Silver and Gold layers. Detailed schemas, data checks, source mappings and design decisions are documented in [Project Documentation](project_guide/project_documentation.md).

## Documentation and Reproducibility

| Resource                                                               | Contents                                                                    |
| ---------------------------------------------------------------------- | --------------------------------------------------------------------------- |
| [Project Documentation](project_guide/project_documentation.md)                       | Business case, source data, methodology, architecture and implementation    |
| [Data Guide](data_guide/README.md) | The source files, each financial statement explained, and every account code |
| [2025/26 Financial Review](financial_insights/reports/nhs_sector_financial_review_2526.md) | Detailed findings and financial interpretation                              |
| [SQL Guide](project_guide/stages/sql_database_guide/README.md)                      | How the MySQL schema builds Bronze, Silver and Gold, the views, and the analysis queries |
| [Financial Insights](financial_insights/README.md)                                      | The financial statements and financial performance in SQL, with notebooks showing each query's result |
| [Power BI Setup Guide](data_pipeline/power_bi/setup_guide.md)                         | Relationships and proposed report pages                                     |
| [DAX Measures](data_pipeline/power_bi/dax_measures.md)                                | Financial reporting calculations                                            |
| [Key Ratios](financial_insights/measures/key_ratios.md) | Ratios from each financial statement, with the SQL that calculates them |
| [KPI Definitions](financial_insights/measures/kpi_definitions.md) | The four implemented KPIs, their formulas and RAG bands |
| [Development Notes](project_guide/stages/)                                          | Stage-by-stage implementation history                                       |

**Source:** [NHS England Trust Accounts Consolidation publications](https://www.england.nhs.uk/financial-accounting-and-reporting/nhs-providers-tac-data-publications/).

To reproduce the pipeline, obtain the ten annual TAC workbooks (two a year, 2021/22 to 2025/26), configure Python 3.11+ and MySQL 8+, and follow the documented ingestion, validation and export steps in [Project Documentation](project_guide/project_documentation.md). Save the workbooks in `data/raw/` named like `tac_nhs_trusts_2025_26.xlsx` and `tac_nhs_foundation_trusts_2025_26.xlsx` (the `TAC_NHS_trusts_2025-26.xlsx` style also works): the loader reads the financial year and trust type from the file name. Run `python -m unittest discover -s data_pipeline/python/tests -v` for the regression tests, which need no database. The underlying source workbooks and generated exports are not committed to this repository.

## Author

**Teslim Adeyanju** | [Portfolio](https://adeyanjuteslim.co.uk) | [LinkedIn](https://www.linkedin.com/in/adeyanjuteslimuthman)
