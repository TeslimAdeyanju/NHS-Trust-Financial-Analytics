# Power BI: Presenting the Results

## Purpose of This Page

Power BI is the reporting stage. It takes the figures prepared in [SQL](../sql/README.md) and shows them as pages a finance
director or board member can use. The report is built but not yet published, so there are no screenshots here yet.

## Contents

1. [The Report](#1-the-report)
2. [The Data Model](#2-the-data-model)
3. [The Measures](#3-the-measures)
4. [Opening the Report](#4-opening-the-report)

---

## 1. The Report

The report file is [nhs_financial_analytics.pbip](nhs_financial_analytics.pbip). It has six pages:

- **Executive Summary:** the headline position across all trusts.
- **Income & Expenditure:** where the money comes from and where it goes.
- **Expenditure Detail:** the cost lines behind the total.
- **Statutory Financial Statements:** the statements in the form used in the accounts.
- **Benchmarking:** trusts compared with each other and with their sector.
- **Workforce:** staff cost and staff numbers.

---

## 2. The Data Model

The model is a star: tables of figures in the middle, linked to one list of trusts and one list of financial years. Choosing a
trust or a year therefore filters every page in the same way. The [model diagram](../../project_guide/stages/06_data_visualisation_and_insights/README.md#62-model-relationships)
shows the links.

---

## 3. The Measures

A measure is a calculation that adjusts to whatever the reader has selected, such as the EBITDA margin for one trust in one
year. The [DAX measures](dax_measures.md) page lists them with their formulas. The definitions behind the main ratios are in
[KPI Definitions](../../financial_insights/measures/kpi_definitions.md).

---

## 4. Opening the Report

The [setup guide](setup_guide.md) gives the steps. The data files are not stored in this repository, so the export has to be
run first and the file paths changed to your own computer.
