# Data Pipeline: How the Project Was Built

## Purpose of This Page

NHS England publishes trust accounts as very large Excel files, full of codes. This page explains how I turned them into
financial statements, performance measures and a report. That route, from the published
files to the finished report, is the data pipeline. I used three tools along it, and each has one job:

- **Python** brings the data in and checks it.
- **SQL** organises it and does the analysis.
- **Power BI** presents it.

Think of a month end. Python is the import from the source system and the control checks. SQL is the general ledger and the
working papers. Power BI is the management report. Select a tool below to see how it works.

## Contents

1. [Python: Loading and Checking the Data](#1-python-loading-and-checking-the-data)
   - [Python guide](python/README.md)
2. [SQL: Organising and Analysing the Data](#2-sql-organising-and-analysing-the-data)
   - [SQL guide](sql/README.md)
3. [Power BI: Presenting the Results](#3-power-bi-presenting-the-results)
   - [Power BI guide](power_bi/README.md)
4. [How the Three Work Together](#4-how-the-three-work-together)
5. [Where to See the Results](#5-where-to-see-the-results)

---

## 1. Python: Loading and Checking the Data

The accounts arrive as two Excel workbooks a year, one for NHS trusts and one for foundation trusts. Python reads each
workbook, matches every trust name to its permanent NHS code and loads the figures into a MySQL database. It then checks
the load the way a finance team checks a trial balance: nothing duplicated, no account without a name, and every
statement agreeing to its own totals.

Python does not calculate the findings. It prepares the data, exports it for Power BI and builds the notebooks.

**Open the [Python guide](python/README.md)** to see each script and what it does.

---

## 2. SQL: Organising and Analysing the Data

This is where the accounting work happens. SQL stores the figures in three layers: the raw records as published, the clean
ledger, and the finished reporting views. The queries then read those views to lay out the four main financial
statements and the notes behind them, and to measure how trusts are performing.

No query names a year or a trust, so the same files work when a new year of accounts is loaded.

**Open the [SQL guide](sql/README.md)** to see the database, the views and the queries.

---

## 3. Power BI: Presenting the Results

Power BI turns the figures into a report for people who will not read SQL. It has six pages: executive summary, income and
expenditure, expenditure detail, statutory financial statements, benchmarking and workforce. The calculations are written in
DAX, the Power BI formula language.

The report is built but not yet published.

**Open the [Power BI guide](power_bi/README.md)** to see the report file, the measures and the setup steps.

---

## 4. How the Three Work Together

1. **Python** loads the Excel workbooks into MySQL.
2. **SQL** cleans and arranges them into reporting views.
3. **Python** checks that the figures reconcile.
4. **SQL** produces the financial statements and the performance analysis.
5. **Python** shows each query beside its result in a notebook, and exports the views.
6. **Power BI** reports from the exported files.

The commands, in order, are in the
[project documentation](../project_guide/project_documentation.md).

---

## 5. Where to See the Results

- [The Financial Statements](../financial_insights/README.md#the-financial-statements): the four main statements, with the SQL beside each result.
- [Notes to the Accounts](../financial_insights/README.md#notes-to-the-accounts): the detail behind income, costs, staff, finance costs and impairments.
- [Financial Performance](../financial_insights/README.md#financial-performance): financial pressure, cost drivers, peers and trends.
- [Data Guide](../data_guide/README.md): what the codes and figures mean.
