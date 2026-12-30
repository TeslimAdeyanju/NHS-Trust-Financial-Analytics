# SQL: Organising and Analysing the Data

## Purpose of This Page

SQL turns millions of coded rows into financial statements and performance measures. This page explains how the database is
arranged and which file produces each result. The full technical explanation is in the
[SQL database guide](../../project_guide/stages/sql_database_guide/README.md).

## Contents

1. [The Database](#1-the-database)
2. [The Reporting Views](#2-the-reporting-views)
3. [The Financial Statements](#3-the-financial-statements)
4. [Notes to the Accounts](#4-notes-to-the-accounts)
5. [Financial Performance](#5-financial-performance)
6. [The Research Question](#6-the-research-question)

---

## 1. The Database

The data passes through three layers, each cleaner than the one before:

- **Bronze:** the records as NHS England published them. This is the audit trail.
- **Silver:** the clean ledger. One table holds every amount, with separate lists of trusts, years and account codes.
- **Gold:** views ready for reporting.

**[create_tables_mysql.sql](schema/create_tables_mysql.sql)** builds all three.
**[add_subcode_labels.sql](schema/add_subcode_labels.sql)** completes the names in the chart of accounts, and
**[create_statement_lines.sql](schema/create_statement_lines.sql)** holds the layout of the four main statements: the order of
the lines, their headings and the total each one adds into. **[create_note_lines.sql](schema/create_note_lines.sql)** does the same for the
income, expenditure, staff, finance and impairment notes.

**[create_column_names.sql](schema/create_column_names.sql)** names every column of the NHS forms, such as permanent and other
staff, or land and buildings. An account code gives the line of a form and the column code gives the column, so an amount needs
both. The names are held for each year, because NHS England sometimes gives an old code a new meaning.

---

## 2. The Reporting Views

A view is a saved query that works like a standing report.

**The financial statements**

- [v_financial_statements](views/v_financial_statements.sql): every line of all four main statements, in printed order.
- [v_notes_to_the_accounts](views/v_notes_to_the_accounts.sql): every line of the income, expenditure, staff, finance and impairment notes.
- [v_profit_and_loss](views/v_profit_and_loss.sql): the full Statement of Comprehensive Income, one row for each trust and year.
- [v_balance_sheet](views/v_balance_sheet.sql): the full Statement of Financial Position.
- [v_cash_flow](views/v_cash_flow.sql): operating, investing and financing cash flows.

**The performance measures**

- [v_income_expenditure](views/v_income_expenditure.sql): the summary of income, cost and result.
- [v_expenditure_breakdown](views/v_expenditure_breakdown.sql): cost split into pay, drugs, clinical negligence, depreciation and other.
- [v_workforce](views/v_workforce.sql): staff cost and staff numbers.
- [v_kpis](views/v_kpis.sql): the margins, ratios and red, amber and green ratings.
- [v_trust_annual_scorecard](views/v_trust_annual_scorecard.sql): all of these in one row for each trust and year.

**The controls**

- [v_statement_reconciliation](views/v_statement_reconciliation.sql): shows whether the statements agree with each other.
- [v_validation_checks](views/v_validation_checks.sql): queries to run by hand after a load.

---

## 3. The Financial Statements

Each file extracts one statement, summarises five years, shows a single trust and re-adds the totals.

- **Statement of Comprehensive Income:** [SQL](financial_statements/01_soci_comprehensive_income.sql) | [Notebook with results](../../financial_insights/financial_statements/01_soci_comprehensive_income.ipynb)
- **Statement of Financial Position:** [SQL](financial_statements/02_sofp_financial_position.sql) | [Notebook with results](../../financial_insights/financial_statements/02_sofp_financial_position.ipynb)
- **Statement of Changes in Equity:** [SQL](financial_statements/03_socie_changes_in_equity.sql) | [Notebook with results](../../financial_insights/financial_statements/03_socie_changes_in_equity.ipynb)
- **Statement of Cash Flows:** [SQL](financial_statements/04_socf_cash_flows.sql) | [Notebook with results](../../financial_insights/financial_statements/04_socf_cash_flows.ipynb)

---

## 4. Notes to the Accounts

Each file opens up one part of the income statement, summarises five years, shows a single trust and agrees the note back to the
statement.

- **Operating Income:** [SQL](notes_to_the_accounts/01_op_inc_operating_income.sql) | [Notebook with results](../../financial_insights/notes_to_the_accounts/01_op_inc_operating_income.ipynb)
- **Operating Expenditure:** [SQL](notes_to_the_accounts/02_op_exp_operating_expenditure.sql) | [Notebook with results](../../financial_insights/notes_to_the_accounts/02_op_exp_operating_expenditure.ipynb)
- **Staff Costs and Numbers:** [SQL](notes_to_the_accounts/03_staff_costs_and_numbers.sql) | [Notebook with results](../../financial_insights/notes_to_the_accounts/03_staff_costs_and_numbers.ipynb)
- **Finance Costs and Gains:** [SQL](notes_to_the_accounts/04_fin_finance_costs_and_gains.sql) | [Notebook with results](../../financial_insights/notes_to_the_accounts/04_fin_finance_costs_and_gains.ipynb)
- **Impairments:** [SQL](notes_to_the_accounts/05_imp_impairments.sql) | [Notebook with results](../../financial_insights/notes_to_the_accounts/05_imp_impairments.ipynb)

---

## 5. Financial Performance

Each file takes one subject and answers it with several queries.

- **Financial Pressure,** which trusts are in deficit: [SQL](financial_performance/01_financial_pressure.sql) | [Notebook with results](../../financial_insights/financial_performance/01_financial_pressure.ipynb)
- **Cost Drivers,** which costs grew fastest: [SQL](financial_performance/02_cost_drivers.sql) | [Notebook with results](../../financial_insights/financial_performance/02_cost_drivers.ipynb)
- **Peer Benchmarking,** one trust against similar trusts: [SQL](financial_performance/03_peer_benchmarking.sql) | [Notebook with results](../../financial_insights/financial_performance/03_peer_benchmarking.ipynb)
- **Sector Trends,** how finances moved over five years: [SQL](financial_performance/04_sector_trends.sql) | [Notebook with results](../../financial_insights/financial_performance/04_sector_trends.ipynb)
- **Benchmarking,** which kinds of trust do better: [SQL](financial_performance/05_benchmarking.sql) | [Notebook with results](../../financial_insights/financial_performance/05_benchmarking.ipynb)

---

## 6. The Research Question

One file tests the six hypotheses behind the project's question: what is driving NHS trusts into deficit, and which trusts are most
affected? It also calculates the significance scores, so every figure in the notebook comes from SQL.

- **Hypotheses Tested:** [SQL](research_question/01_hypotheses_tested.sql) | [Notebook with results](../../financial_insights/research_question/01_hypotheses_tested.ipynb)
