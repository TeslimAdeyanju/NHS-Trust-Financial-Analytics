---
markmap:
  initialExpandLevel: 2
  colorFreezeLevel: 2
---

# NHS Trust Financial Analytics — Project Documentation

**Research-led financial analytics | NHS England provider accounts | 2021/22 to 2025/26**

This document explains the business question, NHS accounting context, implemented data architecture, six-stage processing lifecycle, analytical measures, published-account reconciliation and outstanding validation work.   

It is written for readers who want to understand **what the project does, why each design choice matters, how to reproduce it and which conclusions remain provisional**.

**Project status:** The source-to-report pipeline is implemented across all ten TAC workbooks. The final interactive Power BI dashboard has **not been published**, while the project's figures **agree with NHS England's published balance** to within £22 million in every year once put on the same basis ([workpaper](../financial_insights/reports/nhs_financial_reconciliation.md#5-project-figures-against-the-official-accounts)).

## Contents

**[1.0 Part I — Background and Research Context](#10-part-i--background-and-research-context)**

- [1.1 Research Question and Executive Summary](#11-research-question-and-executive-summary)
- [1.2 NHS Financial Reporting and Sustainability](#12-nhs-financial-reporting-and-sustainability)
- [1.3 Objectives, Scope and Definitions](#13-objectives-scope-and-definitions)

**[2.0 Part II — Research Methodology](#20-part-ii--research-methodology)**

- [2.1 Methodology: Six-Stage Data Analytics Lifecycle](#21-methodology-six-stage-data-analytics-lifecycle)
- [2.2 Data Sourcing (Stage 1)](#22-data-sourcing-stage-1) — obtain authoritative NHS England TAC data and define source controls.
- [2.3 Data Ingestion (Stage 2)](#23-data-ingestion-stage-2) — capture source workbooks and load raw records to Bronze.
- [2.4 Data Cleaning & Transformation (Stage 3)](#24-data-cleaning--transformation-stage-3) — standardise, validate and conform records in Silver.
- [2.5 Data Modelling & Analytics (Stage 4)](#25-data-modelling--analytics-stage-4) — organise dimensions, facts and financial KPIs in Silver and Gold.
- [2.6 Data Preparation for Reporting (Stage 5)](#26-data-preparation-for-reporting-stage-5) — prepare curated datasets and exports.
- [2.7 Data Visualisation & Insights (Stage 6)](#27-data-visualisation--insights-stage-6) — design and communicate Power BI financial analysis.

**[3.0 Part III — Findings, Validation and Project Outcomes](#30-part-iii--findings-validation-and-project-outcomes)**

- [3.1 Running the Pipeline](#31-running-the-pipeline)
- [3.2 Financial Findings and Reconciliation](#32-financial-findings-and-reconciliation)
- [3.3 Data Quality, Auditability and Limitations](#33-data-quality-auditability-and-limitations)
- [3.4 Reproducibility and Operational Workflow](#34-reproducibility-and-operational-workflow)
- [3.5 Project Deliverables and Next Steps](#35-project-deliverables-and-next-steps)
- [3.6 Glossary and Reference Material](#36-glossary-and-reference-material)

**New to NHS accounts data?** Start with the [Data Guide](../data_guide/README.md). It explains the source files, each financial statement and every account code used in this project.

Detailed implementations remain in the stage-specific technical notes linked from each section; the SQL analysis is in [`financial_insights/`](../financial_insights/README.md).

---

## 1.0 Part I — Background and Research Context

### 1.1 Research Question and Executive Summary

#### 1.1.1 Why I Undertook This Project

NHS providers operate under persistent pressure to deliver safe and effective services while managing finite public resources. NHS England publishes Trust Accounts Consolidation (TAC) information that can help explain changes in provider income, operating expenditure, staffing costs and financial balances. However, the relevant information is spread across annual workbooks and accounting schedules, making systematic, cross-year exploration difficult without a repeatable analytical process.

I developed this project to connect **financial reporting knowledge, data engineering and business intelligence**. The intention is to make published financial data easier to analyse while retaining the accounting definitions and audit trails needed for trustworthy reporting.

#### 1.1.2 Research Question

> **What is driving NHS trusts in England into deficit, and which trusts are most affected?**

The question has two parts, and each is broken into hypotheses that the published accounts can test.

**What is driving the deficits?**

1. Pay costs have grown faster than income.
2. The pay bill has grown mainly because each member of staff costs more.
3. Falls in asset values push many trusts into deficit, even though no cash is lost.
4. Trusts with private finance schemes have weaker results.

**Which trusts are most affected?**

5. Acute hospitals are more likely to be in deficit than other trusts.
6. Smaller trusts perform worse than larger ones.

**How they are tested.** Each hypothesis is checked against all five years. Growth is measured on the trusts present in every year. Where two groups are compared, a test score shows whether the gap is larger than chance would explain. Each result is reported as supported, partly supported or not supported.

**The answer.** Pay is the main driver, and falls in asset values add to it. Acute hospitals are the most affected, especially the smaller ones. Hypotheses 1 to 3 are supported, 5 and 6 are partly supported, and 4 is not supported. The SQL, results and conclusions are in [Hypotheses Tested](../financial_insights/research_question/01_hypotheses_tested.ipynb).

**What this does not show.** The hypotheses were set after a first review of the data. The accounts identify which income and costs moved the result, but not why those costs rose, such as a shortage of staff or a rise in patient demand.

#### 1.1.3 What the External Evidence Currently Shows

NHS England's published consolidated provider accounts report a deficit of **£501 million** for 2025/26, the latest year, with **72 of 205** providers in deficit. The series runs from a surplus of **£562 million** in 2021/22 to a deficit of **£457 million** in 2022/23 and a deficit of **£2.312 billion** in 2023/24, using the **surplus/(deficit) before impairments and transfers** measure. The deficit narrowed to **£553 million** in 2024/25 before reaching the 2025/26 figure. The number of providers reporting a deficit rose from **74 of 215** to **105 of 212** and **136 of 211**, then fell to **112 of 210** and the current **72 of 205**.

These are the **official published figures**. Rebuilt from the project's TAC data on the same basis, they agree to within £22 million in every year. The project also calculates an **operating** surplus/(deficit), which is a different measure and must not be compared directly with the official series. See the [financial reconciliation workpaper](../financial_insights/reports/nhs_financial_reconciliation.md#5-project-figures-against-the-official-accounts).

**Primary sources:** [NHS England, NHS providers TAC data publications](https://www.england.nhs.uk/financial-accounting-and-reporting/nhs-providers-tac-data-publications/) and the [Consolidated NHS Provider Accounts 2025/26](../data_guide/official_accounts/README.md).

---

### 1.2 NHS Financial Reporting and Sustainability

#### 1.2.1 NHS Providers and Their Financial Context

The **National Health Service (NHS) in England** delivers publicly funded healthcare through organisations responsible for commissioning, overseeing and providing services. **NHS Trusts and NHS Foundation Trusts** are provider organisations that deliver care to patients and communities. Their services, patient populations and operational responsibilities differ.

For this project, the main healthcare service categories are:

![The five NHS healthcare service categories used in this project: acute, specialist, mental health, community health and ambulance services, each with a short description.](images/nhs_healthcare_service_categories.png)

- **Acute Services:** Hospital-based care, including emergency treatment, inpatient admissions, surgery and outpatient consultations.
- **Specialist Services:** Highly specialised treatment for complex or less common conditions, including specialist cancer, cardiac and neurological services.
- **Mental Health Services:** Assessment, treatment and ongoing support for mental health conditions in community and inpatient settings.
- **Community Health Services:** Care delivered outside traditional hospital settings, including community nursing, rehabilitation and health visiting.
- **Ambulance Services:** Emergency medical response, urgent assessment and patient transport services.

**These service categories matter for financial analysis because NHS providers have different cost structures, workforce requirements and care delivery models.** Acute hospitals, for example, can have substantial costs for clinical staff, medicines and equipment, whereas mental health and community providers may have different staffing and operating cost profiles.

Accordingly, **financial comparisons must consider the provider's service category, organisational responsibilities and reporting period.** This project uses the sector classifications reported in the TAC source data rather than assigning categories from provider names.

##### 1.2.1.1 NHS Trust Accounts Consolidation (TAC)

The **Trust Accounts Consolidation (TAC)** data published by NHS England provides financial information for NHS Trusts and NHS Foundation Trusts. Relevant financial statements and supporting schedules include:

- **[Statement of Comprehensive Income (SoCI)](../data_guide/financial_statements/1_main_financial_statements.md#statement-of-comprehensive-income-tac02-soci):** Income, expenditure and the financial result for the reporting period.
- **[Statement of Financial Position (Balance Sheet)](../data_guide/financial_statements/1_main_financial_statements.md#statement-of-financial-position-tac03-sofp):** Assets, liabilities and taxpayers' equity at the reporting date.
- **[Statement of Cash Flows (SoCF)](../data_guide/financial_statements/1_main_financial_statements.md#statement-of-cash-flows-tac05-socf):** Cash from operations, investment and financing.
- **[Patient Care Income](../data_guide/financial_statements/2_income.md#operating-income-from-patient-care-tac06-op-inc-1):** Income associated with healthcare services and related funding arrangements.
- **[Operating Expenditure](../data_guide/financial_statements/3_expenditure_and_staff.md#operating-expenditure-tac08-op-exp):** Staffing costs, supplies, services and other operating expenses.
- **[Workforce Information](../data_guide/financial_statements/3_expenditure_and_staff.md#staff-costs-and-numbers-tac09-staff):** Staff costs and whole-time equivalent (WTE) workforce measures.

Each link opens the page of the [Data Guide](../data_guide/README.md) that shows the NHS England form, explains what the figures mean. The ratios calculated from them are in the analysis, on the [Key Ratios](../financial_insights/measures/key_ratios.md) page.

**These financial records are the primary data inputs for this project**, enabling analysis of provider financial performance across **2021/22 to 2025/26**.

However, **financial accounts alone cannot establish the overall quality or effectiveness of healthcare delivery.** Patient outcomes, waiting times, service demand and clinical effectiveness require additional operational or clinical data. This project therefore focuses on **financial sustainability, expenditure patterns, workforce costs and financial performance**, rather than assessing the overall quality of care provided by individual NHS organisations.

**Primary data source:** [NHS England — NHS Providers TAC Data Publications](https://www.england.nhs.uk/financial-accounting-and-reporting/nhs-providers-tac-data-publications/).

#### 1.2.2 What Financial Sustainability Means

For this project, financial sustainability means the capacity to meet obligations, manage resources and maintain safe healthcare delivery over time. **Covering annual costs is important but not sufficient**: liquidity, financial plans, cost pressures, productivity, capital commitments and continuity of patient services also matter.

**Financial statement modelling and analysis:** I developed a financial statement modelling framework using NHS England's Trust Accounts Consolidation (TAC) data, covering the **[Statement of Comprehensive Income (TAC02 SoCI)](../data_guide/financial_statements/1_main_financial_statements.md#statement-of-comprehensive-income-tac02-soci)**, **[Statement of Financial Position (TAC03 SoFP)](../data_guide/financial_statements/1_main_financial_statements.md#statement-of-financial-position-tac03-sofp)** and **[Statement of Cash Flows (TAC05 SoCF)](../data_guide/financial_statements/1_main_financial_statements.md#statement-of-cash-flows-tac05-socf)**.

Using Python and SQL, I structured source records within MySQL Bronze, Silver and Gold layers, retaining accounting codes, signed values and reporting periods for traceability. I created statement-specific Gold SQL views to support analysis of operating results, financial position and cash flows, alongside reconciliation diagnostics for income and expenditure, balance sheet balances, cash movements and agreement of cash balances between statements.   

These are implemented SQL definitions; execution and reconciliation against populated source data are documented separately. Technical implementation is covered in [Stage 3 — cleaning and validation](stages/03_data_cleaning_and_transformation/README.md) and [Stage 4 — financial modelling and reconciliation](stages/04_data_modelling_and_analytics/README.md).

The project evaluates complementary measures:

| Measure | Interpretation | Important qualification |
| --- | --- | --- |
| Operating surplus/(deficit) | Operating income less operating expenses | TAC `SCI0140A` in the current SQL; not the published adjusted balance |
| Before-impairments-and-transfers financial balance | NHS England's published provider financial comparison basis | Requires accounting reconciliation and consolidation adjustments |
| Net surplus/(deficit) | Bottom-line accounting result | Not necessarily the same as NHS England's published performance measure |
| EBITDA margin | Project-calculated operating result plus depreciation, amortisation and impairments, relative to income | Supplementary ratio; not cash flow or a regulatory pass/fail test |
| Pay as a percentage of income | Share of operating income used on workforce costs | Depends on consistent classification of staff and agency costs |
| Cost per WTE | Staff costs divided by average whole-time equivalent employees | Highly sensitive to workforce composition and cost definition |

For the ratios the project reports as KPIs, the formulas, account codes and RAG bands are in the [KPI Definitions](../financial_insights/measures/kpi_definitions.md).

**Regulatory distinction:** There is no substantiated NHS-wide rule in this repository that an EBITDA margin of 2% establishes financial sustainability or that a negative EBITDA margin automatically triggers regulatory intervention. NHS England uses a wider [oversight framework](https://www.england.nhs.uk/nhs-oversight-framework/) covering financial performance and other domains. Any RAG thresholds in this project are **illustrative, project-defined analytical bands** unless a separately cited official rule applies.

#### 1.2.3 Accounting Comparability Across Years

Account balances can change because of service pressures **and** accounting policies. For example, NHS England reports that 2023/24 treatment of PFI and other service-concession liabilities under IFRS 16 increased the reported deficit by approximately **£1.094 billion**. The impact should be explained when discussing trends; it must not be applied automatically to an individual trust's unrelated operating measure.

---

### 1.3 Objectives, Scope and Definitions

The objectives are to:

1. **Source and consolidate data** from published NHS Trust and Foundation Trust TAC workbooks for the five financial years, recording source versions and the actual population by year.
2. **Develop a reusable pipeline** for extraction, loading, data checks and repeatable transformation, with idempotence demonstrated by explicit reload tests rather than assumed.
3. **Calculate consistent financial indicators** and distinguish operating, net and adjusted balances.
4. **Reconcile relevant measures** to NHS England's published accounts, documenting consolidation adjustments and unexplained variances rather than forcing agreement.
5. **Keep calculations auditable** through source file, reporting year, trust identifier, worksheet, SubCode, data checks and transformation rules.
6. **Support financial interpretation and accessible reporting** through analytical SQL and a Power BI model, with dashboard publication as a pending deliverable.

#### 1.3.1 Scope

| Dimension | Definition |
| --- | --- |
| Reporting periods | 2021/22 to 2025/26 (five financial years) |
| Primary source | NHS England TAC workbooks: NHS trusts and foundation trusts for each year |
| Source format | Excel, provider roster and long-form TAC accounting records |
| Analytical grain | Primarily organisation × financial year, with source-level SubCode detail |
| Main technologies | Python, pandas, SQLAlchemy, MySQL, SQL, CSV and Power BI/DAX |
| Exclusions | No causal demonstration of why a trust entered deficit; no published dashboard at present |
| Population note | Do **not** assume a constant population: the files hold 215, 212, 206, 207 and 200 trusts, because of mergers and accounts not adopted in time, and require source-level reconciliation |

The warehouse may contain more organisational identifiers than a year-specific analytical view because of trust changes, merging, source omissions or filtering. An apparent count mismatch must be investigated before making national comparisons.

---

## 2.0 Part II — Research Methodology

### 2.1 Methodology: Six-Stage Data Analytics Lifecycle

#### 2.1.1 Methodology Roadmap

The methodology is organised as six consecutive stages. Select a stage to go directly to its technical explanation:

1. [Data Sourcing](#22-data-sourcing-stage-1) — obtain authoritative NHS England TAC data and define source controls.
2. [Data Ingestion](#23-data-ingestion-stage-2) — capture source workbooks and load raw records to Bronze.
3. [Data Cleaning & Transformation](#24-data-cleaning--transformation-stage-3) — standardise, validate and conform records in Silver.
4. [Data Modelling & Analytics](#25-data-modelling--analytics-stage-4) — organise dimensions, facts and financial KPIs in Silver and Gold.
5. [Data Preparation for Reporting](#26-data-preparation-for-reporting-stage-5) — prepare curated datasets and exports.
6. [Data Visualisation & Insights](#27-data-visualisation--insights-stage-6) — design and communicate Power BI financial analysis.

The project is explained using stages named for **the work performed**, not merely the software or storage location.

![NHS Trust Financial Analytics six-stage lifecycle and Bronze, Silver, Gold and Power BI reporting architecture](images/nhs_trust_financial_analytics_lifecycle.png)

*Figure: The conceptual flow from NHS England TAC workbooks through ingestion, validation, financial modelling and curated reporting to Power BI insights. This represents the project methodology and does not indicate that a dashboard has been published.*

| Stage | Purpose | Main assets / implementation |
| --- | --- | --- |
| **1. Data Sourcing** | Identify authoritative data, accounting definitions and versions | NHS England TAC publications; source registers |
| **2. Data Ingestion** | Preserve source snapshots and land source records | `data/raw/`, Python ingestion, MySQL Bronze |
| **3. Data Cleaning & Transformation** | Standardise, validate and conform accounting data | Python transformation/validation, MySQL Silver |
| **4. Data Modelling & Analytics** | Build analytical relationships, reporting views and KPIs | Silver star schema, Gold views, analytical SQL |
| **5. Data Preparation for Reporting** | Supply curated tables in usable reporting form | CSV exports from Gold/Silver for Power BI |
| **6. Data Visualisation & Insights** | Communicate financial results and explore variations | Power BI model design, DAX definitions; report pending |

**Technical architecture:** `nhs_bronze` is the raw landing area, `nhs_silver` contains conformed provider and TAC records, and `nhs_gold` exposes analytical reporting views. The stages overlap these storage layers: landing into Bronze is ingestion; transformation into Silver follows; Gold views are built for analysis and then exported for reporting.

The [simplified lifecycle diagram](images/pipeline_architecture_stages.svg) is a supporting reference. The [original technical architecture diagram](images/pipeline_architecture.png) is kept as history only: it shows the first three-year design, and its file counts, row counts and database names are out of date. The diagram above separates the main data flow from cross-cutting quality and reconciliation controls.

---

### 2.2 Data Sourcing (Stage 1)

**Purpose.** Establish the source, time frame and accounting basis for the investigation.

I selected NHS England's annual Trust Accounts Consolidation (TAC) releases to investigate the financial position of NHS Trusts and Foundation Trusts from 2021/22 to 2025/26. The source documents represent public financial reporting information, rather than a manually compiled sample. Each year requires separate NHS Trust and Foundation Trust workbooks, giving ten expected input workbooks.

The main decisions at this stage are which reporting years to examine, which accounting schedules to use, and how to record the official publication, version, provider population and monetary units. Documenting these choices allows a later reviewer to distinguish genuine financial changes from differences in source coverage or reporting definitions.

**Output:** Ten identified source workbooks and a documented source/accounting scope.

**Understanding the data:** [Data Guide, section 1](../data_guide/README.md#1-the-source-files) describes the ten files and [section 4](../data_guide/README.md#4-worksheetname-the-books-of-account) introduces each accounting schedule.

**Technical notes:** [Stage 1 — Data Sourcing](stages/01_data_sourcing/README.md), including source detail, publication conventions and file provenance.

---

### 2.3 Data Ingestion (Stage 2)

**Purpose.** Bring the published data into a controlled environment while preserving its origin.

I designed the ingestion process to retain the original Excel files as the fixed source snapshot and use Python to load the relevant financial records and provider lists into the MySQL Bronze layer. Keeping the raw inputs separate from transformed records provides a reference point when discrepancies appear later in the analysis.

The process also captures the financial year, trust type, source filename and SHA-256. This is essential because the project combines several annual releases that do not have identical column naming or organisational coverage.


**Understanding the data:** each workbook has two sheets that matter. The Data Guide explains [the list of providers](../data_guide/README.md#2-the-list-of-providers-sheet-who-the-trusts-are) and [the figures](../data_guide/README.md#3-the-all-data-sheet-the-figures), column by column.

**Technical notes:** [Stage 2 — Data Ingestion](stages/02_data_ingestion/README.md), including workbook structure, raw tables and Python loading procedure.

---

### 2.4 Data Cleaning & Transformation (Stage 3)

**Purpose.** Make financial records consistent and trustworthy enough to combine across reporting years.

I standardise reporting fields, normalise organisation identifiers and distinguish current-year amounts from comparative figures. Bronze preserves both CY and PY, while Silver promotion selects populated CY facts. The amount field uses `DECIMAL(18,5)` because the source contains 131,858 genuine fractional £000 values; converting these to integers would discard source precision. I then apply checks for missing information, source and fact-key duplication, provider mapping, sign conventions and differences in the provider population.

Validated information is organised in the Silver layer, where providers and accounting transactions can be analysed across years. Outstanding issues must remain visible in validation results rather than be silently corrected.


**Understanding the data:** the Data Guide explains [how the MainCode separates current-year from prior-year amounts](../data_guide/README.md#maincode-explained), the [Units and Signs](../data_guide/README.md#units-and-signs) and the [Points to Watch](../data_guide/README.md#6-points-to-watch).

**Technical notes:** [Stage 3 — Data Cleaning & Transformation](stages/03_data_cleaning_and_transformation/README.md), including cleaning routines, Silver promotion and validation checks.

---

### 2.5 Data Modelling & Analytics (Stage 4)

**Purpose.** Transform accounting records into meaningful financial indicators and comparisons.

The model separates provider information from detailed TAC financial records. Eleven Gold views organise the long-form accounting lines into income, expenditure, workforce, profit-and-loss, balance-sheet, cash-flow, KPI, scorecard and reconciliation outputs. This supports year-on-year comparisons, provider benchmarking and analysis of financial pressure without losing the link to the original accounting SubCodes, which are all listed in the [Account Codes](../data_guide/account_codes.md).

I treat **operating surplus**, **net surplus** and NHS England's published **surplus/deficit before impairments and transfers** as distinct measures. That distinction became especially important when the initial portfolio figures did not align with the official published financial balances. EBITDA and other RAG labels are analytical aids, not automatic NHS regulatory ratings.

The SoFP-to-SoCF closing-cash exceptions above £1k are explained by bank overdrafts, which the SoFP excludes from cash and the SoCF nets off ([workpaper, section 4.1](../financial_insights/reports/nhs_financial_reconciliation.md#41-closing-cash-exceptions-explained-by-bank-overdrafts)).

The four main financial statements are extracted line by line in [`data_pipeline/sql/financial_statements/`](../data_pipeline/sql/financial_statements/) and shown in the [statement notebooks](../financial_insights/README.md#the-financial-statements).

On top of the Gold views, I built a SQL analysis layer that answers the questions a trust board or finance director would ask of the accounts. Five query files in [`data_pipeline/sql/financial_performance/`](../data_pipeline/sql/financial_performance/) each take one question: where the financial pressure sits, which cost lines drive the deficits, how one trust compares with its peers, how finances have moved nationally and by region, and which kinds of trust do better. The queries read `v_kpis` and, where a view does not carry a line (impairments, private patient income, research and education income), pivot it directly from the Silver fact table. They rely on window functions (`LAG`, `RANK`, `NTILE`, `PERCENT_RANK`, running totals), `WITH ROLLUP` subtotals and medians built from `ROW_NUMBER()`. No query names a year or a trust: the latest year comes from the data and the trust is a session parameter, so the analysis keeps working when a new year is loaded.

Each file is published as a notebook in [`financial_insights/financial_performance/`](../financial_insights/financial_performance/), generated from the `.sql` file so that the SQL remains the single source. Each query appears with its objective, technique, solution and result, followed by key findings. This makes the analysis readable on GitHub without a database.

**Ratios:** the [KPI Definitions](../financial_insights/measures/kpi_definitions.md) give the formula for each measure in `v_kpis`, and [Key Ratios](../financial_insights/measures/key_ratios.md) adds further ratios with ready-to-run SQL.

**Understanding the data:** the Data Guide explains the statements behind the figures: the [main statements](../data_guide/financial_statements/1_main_financial_statements.md), [income](../data_guide/financial_statements/2_income.md), and [expenditure and staff](../data_guide/financial_statements/3_expenditure_and_staff.md).

**Technical notes:** [Stage 4 — Data Modelling & Analytics](stages/04_data_modelling_and_analytics/README.md), including the star schema, SQL view definitions, KPI logic and diagnostic queries; [SQL Guide, section 7.0](stages/sql_database_guide/README.md#70-analysis-querying-gold) for how the analysis queries are organised and run; and the [analysis README](../financial_insights/README.md) for the financial performance questions and techniques.

---

### 2.6 Data Preparation for Reporting (Stage 5)

**Purpose.** Prepare consistent datasets for a business intelligence report.

I separate reporting preparation from analytical calculation so that Power BI consumes clearly defined financial tables rather than reproducing complex and potentially inconsistent SQL logic. The Gold analytical outputs are prepared as curated CSV exports, including provider information, annual financial summaries, expenditure categories, workforce, all three principal statements and reconciliation diagnostics.

Before loading these files into the reporting model, the exported totals, provider-year grain, relationship keys and units must be checked against the database. This is necessary to avoid inflating amounts when different fact tables are joined or accidentally aggregating percentage measures.

Thirteen canonical files are written to `data/processed/powerbi_export/`. Nine enriched analytical files are written separately to `data/processed/transformed/` so transformation and reporting scripts cannot overwrite one another.

**Technical notes:** [Stage 5 — Data Preparation for Reporting](stages/05_data_preparation_for_reporting/README.md), including export files, grain and Power BI data-model preparation.

---

### 2.7 Data Visualisation & Insights (Stage 6)

**Purpose.** Turn validated financial analysis into information that finance professionals and board members can understand and explore.

The Power BI report is designed to explain changes in provider financial position, income and expenditure, cost pressures, workforce costs and differences across trusts. A useful executive view should show clearly defined financial measures, reporting years and populations, with enough detail for a reader to investigate an unusual figure.

The dashboard is **not yet published**. The reporting design should distinguish official NHS England balances from the project's supplementary operating measures and avoid unsupported conclusions about the causes of financial pressure.

**Output:** a Power BI Project with the data model, the DAX measures and six report pages; publication remains pending.

**Technical notes:** [Stage 6 — Data Visualisation & Insights](stages/06_data_visualisation_and_insights/README.md), including the data model, the report pages, the DAX measures and what remains to be done.

---

## 3.0 Part III — Findings, Validation and Project Outcomes

### 3.1 Running the Pipeline

Build a fresh local MySQL environment, then run the pipeline from source workbook to reporting export. MySQL 9
requires `--commands` when a batch script uses the client-side `SOURCE` command:

```bash
mysql --commands -u root -p < data_pipeline/sql/schema/create_tables_mysql.sql
```

```bash
python data_pipeline/python/ingestion/load_tac_data.py
python data_pipeline/python/transformation/validate_tac_data.py
python data_pipeline/python/transformation/transform_tac_data.py
python data_pipeline/python/reporting/export_for_powerbi.py
```

The SQL analysis runs after the load. The notebooks are rebuilt from the `.sql` files and then executed, which saves each query's result into the notebook:

```bash
pip install -r requirements.txt
python data_pipeline/python/reporting/build_notebooks.py
jupyter nbconvert --to notebook --execute --inplace financial_insights/research_question/*.ipynb financial_insights/financial_statements/*.ipynb financial_insights/notes_to_the_accounts/*.ipynb financial_insights/financial_performance/*.ipynb
```

Load counts, audit results and validation outcomes are recorded by each run in `nhs_bronze.import_batch` and
`data/processed/validation_report.csv`; they are not repeated here because they change with every rebuild.

The SoFP and SoCF closing-cash figures differ by design wherever a trust has a bank overdraft: the SoFP shows
cash gross with overdrafts in borrowings, while the SoCF shows cash net of overdrafts. `v_statement_reconciliation`
adds the [`TAC19 CCE`](../data_guide/financial_statements/5_what_the_trust_owns.md#cash-and-cash-equivalents-tac19-cce) overdraft lines back before comparing, so these are not reported as exceptions. The
trust-level analysis is in the
[reconciliation workpaper, section 4.1](../financial_insights/reports/nhs_financial_reconciliation.md#41-closing-cash-exceptions-explained-by-bank-overdrafts).
The bridge to NHS England's published before-impairments-and-transfers balance is in [section 5 of the workpaper](../financial_insights/reports/nhs_financial_reconciliation.md#5-project-figures-against-the-official-accounts).

### 3.2 Financial Findings and Reconciliation

#### 3.2.1 Published National Benchmarks

The authoritative external benchmarks for this period, based on the NHS England definition **before impairments and transfers**, are:

| Reporting year | Published balance | Official deficit providers | Deficit share |
| --- | ---: | ---: | ---: |
| 2021/22 | +£562m | 74 of 215 | 34.4% |
| 2022/23 | −£457m | 105 of 212 | 49.5% |
| 2023/24 | −£2,312m | 136 of 211 | 64.5% |
| 2024/25 | −£553m | 112 of 210 | 53.3% |
| 2025/26 | −£501m | 72 of 205 | 35.1% |

These are NHS England's published figures. The project reproduces the balance to within £22 million every year, and the deficit counts to within two trusts ([workpaper, section 5](../financial_insights/reports/nhs_financial_reconciliation.md#5-project-figures-against-the-official-accounts)). The trend shows a deterioration to 2023/24 and a partial recovery since, but the accounting-policy changes and below-operating items require care in attributing its causes.

#### 3.2.2 Why the Old Project Headline Does Not Reconcile

Previous versions of the project reported operating results of approximately **+£1.6bn**, **+£148m** and **−£1.6bn** over the same period and counted 37, 85 and 124 trusts in operating deficit. Those figures were not independently reproduced during this documentation review. They reflect a **different measure and potentially a different population** from the published series. Section 5 of the workpaper puts the two on the same basis.

The [financial reconciliation workpaper](../financial_insights/reports/nhs_financial_reconciliation.md) records the published accounting bridges, the official measure rebuilt from TAC data, a line by line comparison for 2025/26 and the SQL behind it.

#### 3.2.3 What Remains on the Reconciliation

- Add the official-basis result and deficit flag to the Gold views, beside the operating measure.
- Obtain the published consolidation adjustments for 2021/22 and 2023/24.
- Refresh the Power BI data so that the report can show both measures.

No number should be changed solely to match an external benchmark. Unresolved differences should remain visible until their accounting or data cause is known.

#### 3.2.4 Findings from the SQL Analysis

The SQL analysis layer measures each trust's **operating result** ([`SCI0140A`](../data_guide/financial_statements/1_main_financial_statements.md#statement-of-comprehensive-income-tac02-soci)) from the TAC returns. That is not NHS England's before-impairments-and-transfers balance in section 3.2.1, so its deficit counts are not comparable with the official ones. On this operating measure, the queries show:

| Area | Finding | Notebook |
| --- | --- | --- |
| Spread of deficits | Trusts in operating deficit rose from 38 of 215 (17.7%) in 2021/22 to 124 of 206 (60.2%) in 2023/24, then eased to 113 of 207 (54.6%) and 103 of 200 (51.5%). Acute trusts have not recovered: a £1,271m deficit in 2025/26. | [01](../financial_insights/financial_performance/01_financial_pressure.ipynb) |
| Non-cash items | Impairments reached £2,685m in 2025/26. Before them, trusts in deficit fell from 72 (2023/24) to 59 and then 42. | [01](../financial_insights/financial_performance/01_financial_pressure.ipynb) |
| Persistence | Between 2024/25 and 2025/26, 34 trusts fell into deficit, 38 recovered and 69 stayed in deficit. | [01](../financial_insights/financial_performance/01_financial_pressure.ipynb) |
| Cost drivers | Income rose £30.2bn over four years; staff costs rose £22.9bn, 69% of the total cost increase. | [02](../financial_insights/financial_performance/02_cost_drivers.ipynb) |
| National trend | The EBITDA margin fell from 4.70% to 3.71% by 2023/24 and recovered to 4.15%. For the 197 trusts present in all five years, income and costs both grew 5.5% in 2025/26. | [04](../financial_insights/financial_performance/04_sector_trends.ipynb) |
| Comparisons | NHS trusts achieved higher EBITDA margins than foundation trusts in every year. The North West had the highest share of trusts in deficit (66.7%); London was the only region in surplus. | [05](../financial_insights/financial_performance/05_benchmarking.ipynb) |

The 2023/24 counts from this layer (124 trusts in deficit) match the earlier project figure in section 3.2.2, and the 2021/22 and 2022/23 counts (38 and 87) are within two of it, which suggests the earlier headline used the same operating measure. The findings are descriptive: they show where pressure sits, not why, and the impairment and IFRS 16 effects still apply. The full findings for each question are at the end of each notebook, written from the results in [`financial_insights/written_findings/financial_performance/`](../financial_insights/written_findings/financial_performance/).

---

### 3.3 Data Quality, Auditability and Limitations

#### 3.3.1 Controls That Make the Project Credible

**Source traceability:** The chain should retain source filename → provider/ODS code → year → worksheet → SubCode → raw amount → transformation → analytical KPI. Store an import identifier, checksum and exceptions alongside the actual results where available.

**Completeness:** Check that both trust types and each annual file are represented. A dimension containing 215 provider IDs does not mean all 215 are active and present in every annual analysis.

**Uniqueness:** Check source keys and annual trust rows separately; careless pivoting with `MAX(CASE ...)` can conceal duplicate source records rather than resolve them.

**Accounting validity:** Validate the sign of expenses, the unit of amounts, below-operating charges, impairments/transfers and consolidation adjustments. Similar-sounding surplus measures are not necessarily comparable.

**Statistical interpretation:** A higher spending percentage or a negative margin can identify areas for investigation but is not proof of inefficiency, poor management or reduced service quality.

#### 3.3.2 Implementation and Security Issues Requiring Follow-Up

| Observation | Impact | Status |
| --- | --- | --- |
| The official-balance measure had not been reconciled to project-generated outputs | Published and model-derived figures could not be compared | Resolved: rebuilt from TAC data to within £22 million in every year |
| Operating-based `is_deficit` differs from official before-impairments-and-transfers classification | Incorrect comparison of deficit counts | Rebuilt on the official basis in the workpaper; not yet a field in the Gold views |
| Provider population may be filtered by positive income or altered by source coverage | Year-on-year denominators may not match NHS England | Resolved: project trusts plus the named missing trusts equal the official number in every year |
| Source duplicates and provider mappings require verification on every load | May mask source duplication or exclude providers | Automated pre-write gate in place; check the audit record on every load |
| Database credentials must not be embedded in scripts | Security exposure | Environment-based configuration implemented; rotate any previously exposed password |
| Fresh populated-database run | Required for reproducibility | Re-run after each change and check `nhs_bronze.import_batch` and the validation report |
| Six SoFP-to-SoCF closing-cash exceptions exceed £1k | Could be misread as unreconciled cash | Resolved: all six are bank overdrafts (SoFP gross, SoCF net). `v_statement_reconciliation` now adds the `TAC19 CCE` overdraft lines back, so the check runs on the correct basis |
| Dashboard is not published | No user-facing interactive report to validate | Open |

**Credential guidance:** all database scripts require an environment-supplied `DB_PASSWORD`; user, host and port also support environment overrides. Never commit real passwords, and rotate any password previously exposed in Git history.

#### 3.3.3 Meaning of Validation in This Project

A *passed automated check* means its specified rule passed during that run. It does **not** independently establish that every accounting field is correct. Agreement with the published accounts is tested separately, in the [reconciliation workpaper](../financial_insights/reports/nhs_financial_reconciliation.md#5-project-figures-against-the-official-accounts).

---

### 3.4 Reproducibility and Operational Workflow

#### 3.4.1 Prerequisites

- Supported Python installation and dependencies from the repository environment/requirements files.
- A locally available MySQL server with sufficient disk capacity for the TAC extracts.
- Source TAC workbooks obtained from NHS England for the specified financial years.
- Appropriate environment-based database credentials.
- Power BI Desktop for the downstream reporting model, if using the planned dashboard workflow.

#### 3.4.2 Intended Sequence

```text
1. Obtain and register source workbooks (Stage 1).
2. Load source sheets into MySQL Bronze (Stage 2).
3. Transform, map and validate Bronze -> Silver (Stage 3).
4. Create Gold views and validate KPI/grain definitions (Stage 4).
5. Export reviewed model tables into reporting CSVs (Stage 5).
6. Import and validate in Power BI; develop final reports (Stage 6).
7. Rebuild and run the SQL analysis notebooks, and review their key findings.
8. Reconcile all published-account comparators before releasing final financial findings.
```

Illustrative entry points:

```bash
# Execute from the repository root after configuring a secure local database.
# Check the SQL schema creation and migration instructions before loading.
python data_pipeline/python/ingestion/load_tac_data.py
python data_pipeline/python/transformation/validate_tac_data.py
python data_pipeline/python/transformation/transform_tac_data.py
python data_pipeline/python/reporting/export_for_powerbi.py
```

Reproduction still requires the ten local source workbooks, MySQL and environment-supplied credentials; rotate exposed historical credentials.

The SQL views under `data_pipeline/sql/views/` and schema scripts under `data_pipeline/sql/schema/` must be applied in dependency order. The extensive `create_tables_mysql.sql` includes database objects and must be reviewed for destructive `DROP` operations before running against any valued database. The project should eventually offer a versioned setup script and automated integration test that confirm schema, ingestion, uniqueness, financial mapping, export consistency and replay behaviour.

#### 3.4.3 Outputs to Retain for an Auditable Run

A reproducible run should archive checksums of ten TAC inputs, schema/script revision, Python environment metadata, row counts, provider/year coverage, validation report, exported reporting tables and a signed-off financial reconciliation summary.

---

### 3.5 Project Deliverables and Next Steps

| Deliverable | Repository evidence | Status |
| --- | --- | --- |
| Source discovery and file conventions | Stage 1–2 notes, ingestion script | Documented; source snapshot not bundled |
| Python data ingestion and transformation | `data_pipeline/python/ingestion/`, `data_pipeline/python/transformation/` | Ten files loaded (2021/22 to 2025/26) and nine enriched outputs generated |
| Bronze/Silver/Gold MySQL architecture | `data_pipeline/sql/schema/`, `data_pipeline/sql/views/` | End-to-end database validation completed; all checks pass |
| Financial analytical SQL and KPIs | `data_pipeline/sql/financial_performance/`, `v_kpis.sql` | Five financial performance files run against the loaded warehouse; accounting sign-off pending |
| SQL analysis notebooks | [`financial_insights/financial_performance/`](../financial_insights/financial_performance/), [`data_pipeline/python/reporting/build_notebooks.py`](../data_pipeline/python/reporting/build_notebooks.py) | Generated from the SQL and committed with results and key findings |
| Financial reconciliation workpaper | [Reconciliation report](../financial_insights/reports/nhs_financial_reconciliation.md) | Official measure rebuilt for all five years; residual of £9 million to £22 million a year |
| Curated export process | [Power BI export script](../data_pipeline/python/reporting/export_for_powerbi.py) | Thirteen canonical exports, including cash flow and statement reconciliation |
| Power BI modelling and DAX design | `data_pipeline/power_bi/` | Design assets provided; published dashboard pending |
| Full reproducible validated case study | Source-to-report run, reconciled results, verified dashboard | Technical source-to-report run complete; published dashboard outstanding |

#### 3.5.1 Recommended Order of Completion

1. ~~Investigate and explain the six SoFP-to-SoCF closing-cash exceptions.~~ Explained as bank overdrafts; `v_statement_reconciliation` now applies the overdraft bridge.
2. ~~Complete the bridge from TAC measures to NHS England's official before-impairments-and-transfers balances.~~ Completed in the [workpaper](../financial_insights/reports/nhs_financial_reconciliation.md#5-project-figures-against-the-official-accounts). Next, add the official-basis result to the Gold views.
3. ~~Recalculate financial analysis and replace the detailed 2023/24 review.~~ Replaced by the [2025/26 review](../financial_insights/reports/nhs_sector_financial_review_2526.md), built from validated figures.
4. Produce and test a genuine Power BI report with reconciled values, then add screenshots and publication details.
5. Update the concise [README](../README.md) with the final independently validated findings.

#### 3.5.2 What the Project Demonstrates

Even in its current state, the repository demonstrates a coherent approach to handling public-sector financial datasets: source identification, repeatable ingestion, dimensional modelling, accounting-coded SQL, analytical SQL that answers financial performance questions, data validation, KPI specification and reporting design. The unfinished reconciliation and reporting work is explicitly disclosed rather than presented as completed impact.

---

### 3.6 Glossary and Reference Material

The Data Guide has a [longer list of abbreviations](../data_guide/README.md#7-abbreviations).

| Term | Meaning |
| --- | --- |
| NHS Trust / Foundation Trust | NHS provider organisations, with different legal/accountability arrangements |
| TAC | Trust Accounts Consolidation, NHS England's annual provider financial reporting dataset |
| SoCI | Statement of Comprehensive Income |
| ODS code | Organisational identifier used to distinguish providers |
| SubCode | TAC accounting line identifier used to interpret an amount |
| CY / PY | Current-year / prior-year comparative fields |
| WTE | Whole-Time Equivalent workforce measure |
| PDC dividend | Public Dividend Capital-related finance charge |
| EBITDA | Earnings before interest, tax, depreciation and amortisation |
| RAG | Red/Amber/Green analytical classification; not automatically an NHS regulatory rating |
| Bronze / Silver / Gold | Raw landing / conformed data / curated analytical presentation layers |
| Reconciliation | Explaining the bridge between defined accounting measures and published statements |

#### 3.6.1 Primary References

- [NHS England TAC publications](https://www.england.nhs.uk/financial-accounting-and-reporting/nhs-providers-tac-data-publications/)
- [NHS provider consolidated accounts 2021/22](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2021-to-2022)
- [NHS provider consolidated accounts 2022/23](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2022-to-2023)
- [NHS provider consolidated accounts 2023/24](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2023-to-2024)
- [NHS provider consolidated accounts 2024/25](https://www.england.nhs.uk/long-read/consolidated-nhs-provider-accounts-2024-25/)
- [NHS provider consolidated accounts 2025/26](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2025-to-2026) ([project copy and page finder](../data_guide/official_accounts/README.md))
- [NHS England Oversight Framework](https://www.england.nhs.uk/nhs-oversight-framework/)

#### 3.6.2 Repository Technical References

- [Financial reconciliation and accounting bridge](../financial_insights/reports/nhs_financial_reconciliation.md)
- [2025/26 financial review](../financial_insights/reports/nhs_sector_financial_review_2526.md)
- [Data Guide](../data_guide/README.md): the source files and the financial statements
- [Account Codes](../data_guide/account_codes.md): every SubCode, with its description, ledger and sign
- [Key Ratios](../financial_insights/measures/key_ratios.md): ratios from each financial statement, with their SQL
- [KPI definitions and project thresholds](../financial_insights/measures/kpi_definitions.md)
- [SQL views](../data_pipeline/sql/views/) and [analysis SQL](../data_pipeline/sql/financial_performance/)
- [SQL analysis README](../financial_insights/README.md) and [notebooks](../financial_insights/financial_performance/)
- [Python ingestion, transformation and export](../data_pipeline/python/)
- [Power BI model guide](../data_pipeline/power_bi/setup_guide.md) and [DAX](../data_pipeline/power_bi/dax_measures.md)

---

*This document is a transparent technical and financial research record. The sector totals have been compared with the published accounts. Findings about individual trusts have not been checked against each trust's own annual report.*
