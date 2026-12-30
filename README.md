# NHS Trust Financial Analytics

### Five Years of Trust Accounts, Rebuilt and Reconciled

**I rebuilt the financial statements of England's NHS trusts from 3.66 million lines of published accounts data, covering five years and at least 200 trusts a year, and reconciled the result to NHS England's official accounts.**

The project answers one question: **what is driving NHS trusts in England into deficit, and which trusts are most affected?**

**The answer:** pay is the main driver, because it has grown faster than income. Falls in the value of buildings and equipment add to it. Acute hospitals are the most affected, especially the smaller ones.

The sector moved from a £562 million surplus in 2021/22 to a £2.3 billion deficit in 2023/24. By 2025/26 the deficit was down to £501 million, but about one provider in three still spent more than it earned.

[See the Findings](financial_insights/README.md) | [Understand the Data](data_guide/README.md) | [See How It Was Built](data_pipeline/README.md) | [Read the Full Documentation](project_guide/project_documentation.md)

## Key Findings

<img src="project_guide/images/nhs_provider_deficit_chart.svg" alt="Column chart of the official NHS provider result. 2021/22: surplus of £562 million, 74 of 215 providers in deficit. 2022/23: deficit of £457 million, 105 of 212. 2023/24: deficit of £2,312 million, 136 of 211. 2024/25: deficit of £553 million, 112 of 210. 2025/26: deficit of £501 million, 72 of 205." width="100%" />

**Overall conclusion:** the sector has stabilised but has not recovered. The deficit is well below its 2023/24 peak, yet trusts still spend more than they earn, and they depend on new government capital to pay for buildings and equipment.

### Research Question and Results

**Research question.** What is driving NHS trusts in England into deficit, and which trusts are most affected?

**Approach.** The question was divided into six hypotheses. The first four concern the cause of the deficits, and the last two concern where they fall. Each was tested against the published accounts of 200 to 215 trusts a year, 2021/22 to 2025/26.

**Method.** Growth was measured on the 197 trusts present in all five years, so that a missing trust could not appear as a change. Groups of trusts were compared year by year with a significance test at the 5% level: if there were no real difference, a gap that large would appear about one time in twenty. The SQL, full results and test scores are in [Hypotheses Tested](financial_insights/research_question/01_hypotheses_tested.ipynb).

#### What Is Driving the Deficits?

**H1. Pay costs have grown faster than income.**<br />
Pay is almost two thirds of operating costs, so even a small gap in growth weakens the result. Between 2021/22 and 2025/26 pay rose by 39.9% and income by 33.9%, and pay grew faster at 170 of the 197 trusts. *Supported.*

**H2. The pay bill has grown mainly because each member of staff costs more.**<br />
A pay bill can rise through more staff or through a higher cost for each. Cost per person rose by 24.8% and staff numbers by 12.4%, so cost explains about two thirds of the growth. *Supported.*

**H3. Falls in asset values push many trusts into deficit.**<br />
An impairment reduces the reported result but uses no cash. In every year, between 33 and 69 trusts were in deficit for the year only because of impairments, which is 20% to 49% of all trusts in deficit. *Supported.*

**H4. Trusts with private finance schemes have weaker results.**<br />
These schemes made up 84% of finance costs in 2025/26, so they were expected to weigh on margins. Across all trusts the difference was significant only in 2023/24, when the accounting rules changed. Among acute trusts in 2025/26, those with a scheme had the stronger margins. *Not supported.*

#### Which Trusts Are Most Affected?

**H5. Acute hospitals are more likely to be in deficit than other trusts.**<br />
In 2021/22 the shares making an operating loss were almost the same, at 17.9% and 17.4%. By 2025/26 they were 63.5% and 35.3%. The difference was significant in three of the five years. *Partly supported.*

**H6. Smaller trusts perform worse than larger ones.**<br />
Smaller trusts have less income over which to spread fixed costs. Across all trusts, size had no significant link with operating margin in any year. Among acute trusts the link was significant in all five years, though weak: in 2025/26, 79.3% of the smallest quarter made an operating loss, against 57.1% of the largest. *Partly supported.*

#### Conclusion

Pay is the main driver of the deficits, and falls in asset values add to it. The pressure has moved towards acute hospitals over the five years and is greatest among the smaller ones. Having a private finance scheme does not, by itself, separate weaker trusts from stronger ones.

**Limitations.** The hypotheses were set after a first review of the data, so the tests check what it suggested and are not predictions made in advance. The accounts show which costs moved the result, but not why those costs rose. Part of the growth in pay is a higher employer pension contribution funded by NHS England, and mergers raise the income, pay and staff numbers of the trusts that took over others.

### What the Financial Statements Show

All four main statements were rebuilt from the published account codes. Read together, they explain how a sector in deficit continues to operate and invest. Figures are for 2025/26 unless stated.

**[Statement of Comprehensive Income](financial_insights/financial_statements/01_soci_comprehensive_income.ipynb): the loss is mostly an accounting one.** Income of £145.8bn did not cover operating costs of £147.1bn. Finance costs took the deficit for the year to £3.2bn. Of that, £2.7bn was impairment, a fall in the value of buildings and equipment that uses no cash. Without it, the deficit was £489m.

**[Statement of Financial Position](financial_insights/financial_statements/02_sofp_financial_position.ipynb): short-term finances have weakened.** Trusts held net assets of £48.5bn, but current liabilities of £20.7bn now exceed current assets of £18.7bn. In 2021/22 the position was the other way round. Cash fell from £15.6bn to £10.0bn over the same period.

**[Statement of Changes in Equity](financial_insights/financial_statements/03_socie_changes_in_equity.ipynb): government funding is holding up the reserves.** Equity rose by £2.2bn despite the deficit, because trusts received £5.8bn of new public dividend capital. Over four years, the accumulated deficit in the income and expenditure reserve grew from £11.5bn to £26.9bn, partly because of a change in the accounting rules for private finance schemes.

**[Statement of Cash Flows](financial_insights/financial_statements/04_socf_cash_flows.ipynb): services generate cash, but not enough to fund investment.** Operations brought in £5.4bn. Trusts spent £8.1bn on property, equipment and intangible assets, and government capital covered the gap.

### What the Notes Explain

The income statement gives running costs in a single line. The notes behind it show what trusts are paid for, what they spend, who they employ and why the final deficit is larger than the operating one.

**[Operating Income](financial_insights/notes_to_the_accounts/01_op_inc_operating_income.ipynb): more of the money is decided locally.** Integrated care boards now pay 82.3% of patient care income, up from 74.2% a year earlier, as they took over buying specialised services from NHS England.

**[Operating Expenditure](financial_insights/notes_to_the_accounts/02_op_exp_operating_expenditure.ipynb): staff cost almost two pounds in every three.** The pay bill was £95.2bn of £147.1bn. The cost of depreciation and impairments almost doubled in four years, to £7.4bn.

**[Staff Costs and Numbers](financial_insights/notes_to_the_accounts/03_staff_costs_and_numbers.ipynb): the pay bill grew mainly through cost per person.** It rose by 32% in four years while staff numbers rose by 6%. Agency spending fell by two thirds from its peak, to £1.2bn.

**[Finance Costs and Gains](financial_insights/notes_to_the_accounts/04_fin_finance_costs_and_gains.ipynb): private finance schemes make up 84% of finance costs.** They cost £1.1bn and fall on 91 of the 200 trusts. Of that, £426m was debt increased by inflation, which used no cash in the year.

**[Impairments](financial_insights/notes_to_the_accounts/05_imp_impairments.ipynb): without them, about half as many trusts would be in deficit.** 141 trusts reported a deficit for the year and 73 did before impairments. Most of the £2.7bn came from revaluing buildings at market prices.

### Where the Pressure Sits

Five studies take the analysis below the national total, to sectors, regions and individual trusts. They use the operating result each trust reported.

**[Financial Pressure](financial_insights/financial_performance/01_financial_pressure.ipynb): the recovery has not reached acute hospitals.** Of 115 acute trusts, 73 made an operating loss, with a combined deficit of £1.27bn. Ambulance, community and specialist trusts were in surplus as groups.

**[Cost Drivers](financial_insights/financial_performance/02_cost_drivers.ipynb): pay absorbed most of the new funding.** Income rose by £30.2bn over four years and staff costs by £22.9bn, which is 69% of the whole cost increase. The cost of each full time equivalent member of staff at the median acute trust rose from £52.6k to £65.5k.

**[Peer Benchmarking](financial_insights/financial_performance/03_peer_benchmarking.ipynb): a weak result needs explaining, not just ranking.** The acute trust with the lowest margin, Airedale, reported −15.5%. Impairments explain about two thirds of its deficit. The rest is a shortfall in running costs, with pay taking 74.2% of income.

**[Sector Trends](financial_insights/financial_performance/04_sector_trends.ipynb): margins have recovered less than half of what they lost.** The EBITDA margin fell from 4.70% to 3.71% by 2023/24 and is now 4.15%. For the 197 trusts present in all five years, income and costs both grew by 5.5% in the latest year.

**[Benchmarking](financial_insights/financial_performance/05_benchmarking.ipynb): location matters, and so does size among hospitals.** Two in three North West trusts made an operating loss, against fewer than one in four in London, the only region in surplus. Across all trusts the smallest and largest had the same margin, but among acute hospitals the smaller ones did worse.

The [2025/26 Financial Review](financial_insights/reports/nhs_sector_financial_review_2526.md) brings these findings together in one report.

## Can the Figures Be Trusted?

I tested the figures the way an auditor would expect:

- **They agree to the official accounts.** Rebuilt on NHS England's own basis, the sector result is within £22 million of the published figure in every year. The number of trusts in deficit matches exactly in two years and is no more than two apart in the others.
- **Every total re-adds.** Each total in the four main statements was recalculated from its lines, for every trust and every year, with no difference.
- **The notes agree with the statements.** Income, expenditure, finance costs and impairments in the notes match the main statements, and the staff note matches the expenditure note, for every trust and year.
- **The statements agree with each other.** The only cash differences, in six cases, are bank overdrafts, which the balance sheet and the cash flow statement show differently by design.
- **Every load is controlled.** The load stops if a trust cannot be matched or a figure is duplicated, and each amount can be traced to its source file.

The working paper is the [Financial Reconciliation](financial_insights/reports/nhs_financial_reconciliation.md), and the reference copy of the [official 2025/26 accounts](data_guide/official_accounts/README.md) is in this repository.

## Explore the Project

- **[Financial Insights](financial_insights/README.md):** what I found. The research question and its answer, the four financial statements, the notes behind them, five performance studies, the ratios and the reports.
- **[Data Guide](data_guide/README.md):** what the data means. It explains the NHS accounts in plain English, so any code can be followed to a line in a trust's accounts.
- **[Data Pipeline](data_pipeline/README.md):** how I built it. The Python, SQL and Power BI, with a page for each.
- **[Project Guide](project_guide/README.md):** how the project was run. The full documentation and the six stages.

**Short of time?** Open the [Statement of Comprehensive Income](financial_insights/financial_statements/01_soci_comprehensive_income.ipynb). It shows each SQL query with its result underneath, and needs nothing installed.

## How It Was Built

<img src="project_guide/images/how_the_project_was_built.svg" alt="Six steps: published NHS England accounts in ten Excel workbooks, loaded and checked by Python, stored in MySQL as Bronze source records, a Silver clean ledger and Gold reporting views, then shown in notebooks and a Power BI report." width="100%" />

- **Python** loads the workbooks, matches every trust and runs the control checks.
- **SQL** holds the ledger, lays out the financial statements and measures performance. No query names a year or a trust, so a new year needs no rewriting.
- **Power BI** presents the results in a six page report, with its data model and [DAX measures](data_pipeline/power_bi/dax_measures.md) in this repository. The report is built and will be published next.

## Skills Shown

- **Financial reporting:** all four main statements rebuilt from account codes: [Comprehensive Income](financial_insights/financial_statements/01_soci_comprehensive_income.ipynb), [Financial Position](financial_insights/financial_statements/02_sofp_financial_position.ipynb), [Changes in Equity](financial_insights/financial_statements/03_socie_changes_in_equity.ipynb) and [Cash Flows](financial_insights/financial_statements/04_socf_cash_flows.ipynb).
- **Reconciliation:** project figures [agreed to the published accounts](financial_insights/reports/nhs_financial_reconciliation.md), with every remaining difference explained or reported.
- **Financial analysis:** a [profit bridge](financial_insights/financial_performance/02_cost_drivers.ipynb), [peer benchmarking](financial_insights/financial_performance/03_peer_benchmarking.ipynb), [trend analysis](financial_insights/financial_performance/04_sector_trends.ipynb) and [key ratios](financial_insights/measures/key_ratios.md).
- **SQL:** window functions, medians, rollups and reusable views. The [techniques are listed](financial_insights/README.md#sql-techniques-shown) with the query that uses each one.
- **Python:** [data loading, validation and tests](data_pipeline/python/README.md).
- **Data modelling:** a [star schema](project_guide/stages/04_data_modelling_and_analytics/README.md) for reporting in MySQL and Power BI.

## Points to Know

- **Two measures of deficit are used.** The chart shows NHS England's official measure, which leaves out falls in asset values and transfers between bodies. The performance notebooks use the operating result each trust reported, which includes falls in asset values but not finance costs. That is why they count 103 trusts in deficit in 2025/26 and the official figure is 72.
- **Some trusts are missing.** The data leaves out trusts whose accounts were not final. In 2025/26 it holds 200 of the 205 providers, and the [missing trusts are listed](financial_insights/reports/nhs_financial_reconciliation.md#53-the-missing-trusts). Totals for different years therefore cover slightly different trusts.
- **2023/24 is not fully comparable.** Its deficit includes £1.094 billion from a change in the accounting for private finance schemes under IFRS 16.
- **The figures are annual and actual.** The data holds no budgets, forecasts or monthly results.

**Data source:** [NHS England Trust Accounts Consolidation data](https://www.england.nhs.uk/financial-accounting-and-reporting/nhs-providers-tac-data-publications/).

**Official accounts:** [2021/22](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2021-to-2022) | [2022/23](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2022-to-2023) | [2023/24](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2023-to-2024) | [2024/25](https://www.england.nhs.uk/long-read/consolidated-nhs-provider-accounts-2024-25/) | [2025/26](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2025-to-2026)

**Run it yourself:** the steps are in the [project documentation](project_guide/project_documentation.md#31-running-the-pipeline). The NHS workbooks are free to download and are not stored here.

This is an independent portfolio project. It is not produced or endorsed by NHS England.

## Author

**Teslim Adeyanju** | [Portfolio](https://adeyanjuteslim.co.uk) | [LinkedIn](https://www.linkedin.com/in/adeyanjuteslimuthman)
