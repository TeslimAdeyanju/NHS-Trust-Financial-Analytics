# Python: Loading and Checking the Data

## Purpose of This Page

Python moves the data and controls its quality. It does not produce the findings: those come from
[SQL](../sql/README.md). This page follows the scripts in the order they run.

## Contents

1. [Loading the Accounts](#1-loading-the-accounts)
2. [Checking the Figures](#2-checking-the-figures)
3. [Adding Comparisons](#3-adding-comparisons)
4. [Preparing the Outputs](#4-preparing-the-outputs)
5. [Testing the Code](#5-testing-the-code)

---

## 1. Loading the Accounts

**[load_tac_data.py](ingestion/load_tac_data.py)** reads the Excel workbooks and loads them into MySQL. It takes the year
and the type of trust from the file name, and records which file each figure came from, so any amount can be traced to its
source.

**[source_integrity.py](ingestion/source_integrity.py)** matches trust names. The same trust is sometimes spelt differently
in two sheets, like a supplier entered twice in a purchase ledger. This script holds the reviewed list of name changes, so no
match is guessed.

**[build_subcode_reference.py](ingestion/build_subcode_reference.py)** takes the wording of each account code from NHS England's
blank forms. It is run once to build the chart of accounts, not with every load.

**[build_column_reference.py](ingestion/build_column_reference.py)** does the same for the columns. It reads the heading printed
under each column code on all five years of forms. It is run again only when a new year is added.

---

## 2. Checking the Figures

**[validate_tac_data.py](transformation/validate_tac_data.py)** is the control check after each load. It confirms that every
year is present, no figure is duplicated and every code has a name. It then checks that income less expenditure gives the
reported result, the balance sheet balances, and the closing cash agrees between the balance sheet and the cash flow
statement. A failed critical check stops the process.

---

## 3. Adding Comparisons

**[transform_tac_data.py](transformation/transform_tac_data.py)** adds the context that a single figure lacks: the change on
the previous year, the mix of income, the average for each type of trust, and flags for high pay cost or a weak margin.

---

## 4. Preparing the Outputs

**[export_for_powerbi.py](reporting/export_for_powerbi.py)** saves the finished SQL views as files that
[Power BI](../power_bi/README.md) can read.

**[build_notebooks.py](reporting/build_notebooks.py)** turns the SQL files into the notebooks in
[insights](../../financial_insights/README.md), so the query and its result can be read together.

---

## 5. Testing the Code

The [tests](tests/) use small made up examples to confirm that the rules still work after a change: that
[trust names and source files](tests/test_load_tac_data.py) are matched and checked correctly, and that the
[flags and ratings](tests/test_transform_tac_data.py) fall in the right band. They need no database.
