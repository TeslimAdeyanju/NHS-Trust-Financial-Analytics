# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this project is

An end-to-end financial analytics pipeline built on **real NHS England Trust Accounts Consolidation (TAC)
data**: 10 Excel source files → MySQL → SQL analytical views → CSV export for Power BI. It covers 200 to 215 NHS
Trusts/Foundation Trusts a year (mergers, plus trusts left out because their accounts were not adopted) across
financial years 2021/22 to 2025/26. See [README.md](README.md) for headline
findings and [project_guide/project_documentation.md](project_guide/project_documentation.md) for the full domain/data walkthrough
(NHS background, TAC file format, KPI methodology, glossary).

## Where things live

- `financial_insights/`: findings for the reader. Notebooks (`research_question/`, `financial_statements/`, `financial_performance/`), `reports/`, `measures/`, and
  `written_findings/`, the hand-written text that `build_notebooks.py` puts inside the notebooks.
- `data_guide/`: what the source data means, plus the official accounts PDF in `official_accounts/`.
- `data_pipeline/`: the tools. `sql/`, `python/` (with its `tests/`) and `power_bi/`.
- `project_guide/`: project documentation, the six stage guides and images.
- `data/`: local only, git-ignored.

Naming: a statement file is number, short form, plain name (`01_soci_comprehensive_income`), the same in SQL, notebook and
written findings. Headlines use proper case; `proper_case()` in `build_notebooks.py` does this for the notebooks. Landing pages
(`README.md` in each folder) are written as short descriptions with links, not tables.

## Architecture (read this before touching the pipeline)

**Three-database MySQL medallion pattern**, built by `data_pipeline/sql/schema/create_tables_mysql.sql`:

- `nhs_bronze` — raw landing: `stg_tac_raw` (CY and PY rows, including blank amounts),
  `stg_provider_list` (normalised trust-name → ODS lookup), and `import_batch` (SHA-256 and load audit).
  Reloaded per file with scoped DELETE+INSERT.
- `nhs_silver` — conformed: dims `dim_trust`, `dim_financial_year`, `dim_worksheet`, `dim_subcode`,
  `dim_maincode`; one fact table `fct_tac`.
- `nhs_gold` — curated: eleven `v_*` analytical views (see below), each referencing `nhs_silver.*` tables
  via fully-qualified cross-database names (MySQL views can query another database on the same server
  without qualification tricks — `FROM nhs_silver.fct_tac`, etc.).

This is a real three-database split, not just a naming convention: `nhs_bronze`/`nhs_silver` hold tables,
`nhs_gold` holds only views, and every Python script now points its engine at whichever layer it primarily
reads and fully-qualifies the other layer's tables/views in its SQL (e.g. `export_for_powerbi.py` connects
to `nhs_gold` but writes `FROM nhs_silver.dim_trust` for the two dimension exports).

**The fact table is long/narrow (EAV-style), not wide.** `fct_tac` has one row per
`(org_code, financial_year, main_code, sub_code)` — e.g. one row for "patient care income", another for
"total pay costs", etc. — because that's the shape NHS England publishes TAC data in. There is no
pre-pivoted income-statement table. Getting a trust's income/expenditure requires pivoting on `sub_code`
(e.g. `SCI0100A` = patient care income, `SCI0140A` = operating surplus, `EXP0130` = staff costs, `BAL1500`
= total equity) — this is exactly what the SQL views do. `promote_to_fact()` in `load_tac_data.py` loads
**every** worksheet indiscriminately (no worksheet filter), so all 30 TAC worksheets present in the source
files — not just the handful with a dedicated view — already flow into `fct_tac` (`dim_worksheet` seeds 28). See `data_guide/account_codes.md` for the
SubCode reference and `project_guide/stages/04_data_modelling_and_analytics/README.md`, section 4.6, for the star-schema diagram.

**Pipeline flow** (each stage reads what the last stage wrote — run them in order):

```
data/raw/*.xlsx  →  data_pipeline/python/ingestion/load_tac_data.py       →  nhs_bronze.* , nhs_silver.dim_trust / fct_tac
                 →  data_pipeline/sql/views/*.sql (or create_tables_mysql.sql)  →  nhs_gold.v_*
                 →  data_pipeline/python/transformation/transform_tac_data.py   →  data/processed/transformed/*.csv
                 →  data_pipeline/python/transformation/validate_tac_data.py    →  data/processed/validation_report.csv
                 →  data_pipeline/python/reporting/export_for_powerbi.py        →  data/processed/powerbi_export/*.csv
                 →  data_pipeline/sql/research_question/01_*.sql (via notebooks in financial_insights/)  →  the research question, tested as six hypotheses
                 →  data_pipeline/sql/financial_statements/0[1-4]_*.sql (via notebooks in financial_insights/)  →  the four main financial statements
                 →  data_pipeline/sql/notes_to_the_accounts/0[1-5]_*.sql (via notebooks in financial_insights/)  →  the income, expenditure, staff, finance and impairment notes
                 →  data_pipeline/sql/financial_performance/0[1-5]_*.sql (via notebooks in financial_insights/)  →  financial performance results
```

The analysis layer is **SQL-first**: `data_pipeline/sql/financial_performance/01_financial_pressure.sql` through `05_benchmarking.sql`
hold the analysis, split into queries by `-- name:` marker lines. `data_pipeline/python/reporting/build_notebooks.py` generates
the notebooks from them (one "Question" per named query: comments become the objective and technique, the
SQL goes into a code cell run by a one-cell `execute_query()` helper), so never hand-edit a notebook —
change the `.sql` file and rebuild. Each notebook's "Key findings" section comes from
`financial_insights/written_findings/financial_performance/<file>.md`, hand-written from the results — rewrite it whenever the results change. Keep the logic in the `.sql` files, not in pandas. Queries read `v_kpis` once each (not `v_trust_annual_scorecard`, which is several
times slower) and never hardcode a year or ODS code. The notebooks are committed **with outputs** so the
queries and results show on GitHub — re-execute them after any data change. The project's question (what is driving
trusts into deficit, and which are most affected) and its answer appear in the README, `project_documentation.md` section 1.1.2 and
`written_findings/research_question/`: keep the three in step. Quote cost per
WTE as a median: trusts that merged mid-year report part-year pay against average staff numbers.

Each Excel file drives one `financial_year` × `trust_type` (`NHS_TRUST` or `FOUNDATION_TRUST`) load. Each
annual file contains both Current Year (CY) and Prior Year (PY) rows for comparison. Bronze preserves both;
Silver promotion keeps **CY only** (`year_type = 'CY'`) to avoid double-counting across years. Amounts are
`DECIMAL(18,5)` — TAC has genuine fractional £000 values, so never round or `CAST(... AS SIGNED)` them.

Things that span several files and are easy to break:

- **Load order is filename order, not chronological** (all Foundation Trust years, then all NHS Trust
  years). `populate_dim_trust()` is written to be order-independent — `first_year_seen`/`last_year_seen`
  only widen, and name/type/sector/region come from the latest year seen. Keep it that way.
- **Trust names join on a normalised key**, not the raw name (`provider_name_key()` in
  `data_pipeline/python/ingestion/source_integrity.py`). A name that can't be matched to the provider list is a
  *critical* validation failure that stops the load. When NHS England publishes a trust under two
  spellings, add a reviewed entry to `PROVIDER_NAME_ALIASES_RAW` there rather than loosening the match.
- **Every load is logged** in `nhs_bronze.import_batch` (file SHA-256, row counts, status
  `STARTED`/`VALIDATED`/`LOADED`/`FAILED`), and each fact row carries its file's `source_sha256`.

**View layer** (`nhs_gold.v_*`). The standalone files under `data_pipeline/sql/views/` are canonical.
`create_tables_mysql.sql` still embeds older copies of seven of them, but its last line `SOURCE`s
`data_pipeline/sql/schema/deploy_gold_views.sql`, which recreates all eleven in dependency order and overwrites those
copies. `v_cash_flow` and `v_statement_reconciliation` exist only as standalone files:

- `v_income_expenditure` — pivots the 5 core TAC02 SoCI SubCodes into I&E summary per trust/year; feeds
  `v_kpis`/`v_trust_annual_scorecard` — kept summary-only so those dependents don't change shape
- `v_profit_and_loss` — full statutory Profit & Loss: all ~27 real TAC02 SoCI/SOC lines (operating result,
  finance costs, other comprehensive income), down to `total_comprehensive_income_000s`
- `v_expenditure_breakdown` — pivots TAC08 into pay/non-pay/depreciation/drugs/clinical-negligence
- `v_workforce` — pivots TAC09 into staff costs and WTE. Total WTE is `STA0490` and the pay bill `STA0366`,
  read only from main code `A09CY01` (other main codes repeat or split the same lines)
- `v_balance_sheet` — full statutory Balance Sheet: all 40 real TAC03 SoFP `BAL*` lines, non-current/
  current assets and liabilities down to `total_equity_000s`. Unlike SoCI/EXP, this schedule already
  stores correctly signed values in the raw data (liabilities negative) — no sign-flipping in the pivot
- `v_cash_flow` — TAC05 SoCF operating, investing and financing flows, net cash movement and closing cash
- `v_statement_reconciliation` — statement coverage flags and explicit SoCI, SoFP, SoCF and cross-statement
  residuals; missing inputs remain null rather than being treated as passing checks. The closing-cash residual
  adds bank overdrafts back (`TAC19 CCE` `CCE0140`/`CCE0150`, exposed as `cash_overdrafts_000s`) because the
  SoFP reports cash gross and the SoCF net. `TAC19 CCE` has two value columns (`A19CY01`/`A19CY02`) that
  must always be summed
- `v_financial_statements` — long format: one row per trust, year and printed line for all four main statements (one
  row per reserve too for Changes in Equity). Reads its layout from `nhs_silver.dim_statement_line`, seeded by
  `data_pipeline/sql/schema/create_statement_lines.sql`. Always filter on `statement` and never sum `is_total = 1` rows with their
  lines. Relies on the covering index `idx_fct_statement`; without it a statement takes about 9 seconds, not 0.1.
  A new SubCode in TAC02 to TAC05 needs a row in that seed, or the "check the totals" query stops agreeing
- `v_notes_to_the_accounts` — the same long format for the income, expenditure, staff, finance and impairment notes (TAC06 to TAC09, TAC11, TAC12), with its layout in
  `nhs_silver.dim_note_line` (`create_note_lines.sql`). Filter on `note`. Costs are positive here, but a loss in 'Other Gains and Losses' is negative. Impairments read the net column
  `A12CY01`; gross losses and reversals are `A12CY02` and `A12CY03`. The 'Staff' section of
  Operating Expenditure equals the pay bill `STA0366`; `v_expenditure_breakdown` defines pay more narrowly. Sickness
  days (`STA0530` to `STA0550`) are left out because some trusts return impossible figures
- `v_kpis` — joins income/expenditure/workforce views and computes EBITDA margin, pay % of income, cost
  per WTE, net surplus margin, plus RAG flags
- `v_trust_annual_scorecard` — wide view combining everything, built for DirectQuery and ad-hoc SQL; used
  by `transform_tac_data.py` and `validate_tac_data.py` (the `data_pipeline/sql/financial_performance/` queries use the faster `v_kpis`). **Not** what
  `export_for_powerbi.py` queries for its core exports — the CSV export reads the individual views
  (including `v_profit_and_loss`/`v_balance_sheet`) separately instead

**SubCode labels**: `dim_subcode` must hold a row for every SubCode in `fct_tac`, because an unlabelled code
silently drops out of every inner join (the note lines then stop adding up to their totals). The main schema script seeds
about 1,000; `data_pipeline/sql/schema/add_subcode_labels.sql` adds the rest, including codes withdrawn since 2021/22, from NHS England's
illustrative forms. The schema script `SOURCE`s it, and it can be run alone on a loaded warehouse. When NHS England adds codes
in a new year, add them there. `validate_tac_data.py` fails if a code has no label or if the TAC06, TAC07 or TAC08 lines do
not add up to the reported total. `is_subtotal = 1` marks totals **and** memorandum lines; never sum those.
**MainCode names**: `dim_maincode` names every form column, one row per (`financial_year`, `worksheet_name`, `table_id`,
`main_code`). Join on all four: codes are reused with a different meaning or unit between ledgers and years. The file
`create_column_names.sql` is generated by `build_column_reference.py`; never edit it by hand. In 2025/26 `A09CY01A` (TAC09
ledger 4) repeats the staff numbers in `A09CY01`, so never add the two.
TAC06 lists patient income twice, by nature (`INC0…`) and by source (`INC1100`–`INC1200`): sum one list only.

### Power BI report (PBIP)

The report is committed as a Power BI Project (`data_pipeline/power_bi/nhs_financial_analytics.pbip`): the
`.SemanticModel/definition/` folder holds TMDL (tables, `relationships.tmdl`, `tables/_Measures.tmdl`) and
`.Report/definition/pages/<id>/visuals/<id>/visual.json` holds each page and visual as JSON. Recent work edits
these files directly; Power BI Desktop must be reopened to see the changes.

- **The model does not read the export folder.** The model's Power Query reads `data_pipeline/power_bi/data/fact_*.csv` (and
  `dim_*.csv`) through **absolute** `X:\...` paths in each table's `.tmdl` partition. That folder is
  git-ignored and no script fills it: `export_for_powerbi.py` writes `data/processed/powerbi_export/` with
  different names (`kpis.csv`, not `fact_kpis.csv`), so after a re-export you must copy and rename the files by hand.
- **Measures live in more than one place.** `SemanticModel/definition/tables/_Measures.tmdl` is the one the
  report actually loads, and it is ahead of `data_pipeline/power_bi/dax/_Measures.tmdl` (an older Desktop export). When you add or change a measure, edit
  the SemanticModel copy and keep `data_pipeline/power_bi/dax_measures.md` (the prose catalogue) in step.
- Visuals reference measures and columns by name, so renaming a measure or column means updating every
  `visual.json` that uses it (grep the `.Report` folder).

### The `data_guide/` folder

`data_guide/` (formerly `reference/`, before that `agent_docs/`) explains the source data:

- `README.md`: a descriptive guide for readers new to the NHS. It explains the two source sheets, then
  WorkSheetName as books of account, TableID as ledgers and SubCode as account lines, worded as in NHS England's
  2025/26 illustrative workbook. The codes themselves are on eight pages in `data_guide/financial_statements/`, one
  for each heading in its section 4 (every book in the same order: what it is, what it contains, the form, what the
  figures show, block by block: a bold heading for each block of the form, its lines as bullets with their codes, then a
  short conclusion, with no £ amounts; books with no form image yet list their codes instead of the form; each page's Contents lists the book titles
  only, and ratios belong in `financial_insights/`, not here), and `data_guide/account_codes.md` lists every code on one page.
- `nhs_reporting_calendar.md`: a generic NHS monthly and quarterly reporting calendar. **Background only.** This
  pipeline is annual and actuals-only, and the scripts it names (`load_workforce.py`, `load_eric.py`) do not exist.

Ratios live in `financial_insights/measures/`: `key_ratios.md` (ratios by statement, each with its SQL) and `kpi_definitions.md` (the four
KPIs implemented in `v_kpis`; change it whenever the view changes, and if they disagree, trust the view).

Points that are easy to get wrong:

- `dim_trust.trust_type` is `NHS_TRUST` | `FOUNDATION_TRUST`. The sector (`Acute`, `Mental Health`, `Community`,
  `Ambulance`, `Specialist`) lives in `dim_trust.sector`, sourced from NHS England's own labels.
- There is no `icb_code`, `period_key`, `data_type` or `subjective_code`, and no budget, forecast or savings
  plan data anywhere in the schema. CIP Achievement %, Budget Variance % and Capital Spend % of Plan are out of scope.
- The per-folder `data_pipeline/python/CLAUDE.md`, `data_pipeline/sql/CLAUDE.md`, `data_pipeline/power_bi/CLAUDE.md` and `financial_insights/reports/CLAUDE.md` describe only
  what is implemented.

## Commands

The project has a small `unittest` regression suite (pure pandas, no database needed) and a
`requirements.txt`; no linter is configured. Run everything from the repository root: the scripts use
relative `data/` paths, and the schema's `SOURCE` lines resolve relative to the current directory.

```bash
# Dependencies
pip install -r requirements.txt

# Focused regression tests (single test: add -k SourceValidationTests)
python -m unittest discover -s data_pipeline/python/tests -v

# 1. Build schema (databases, tables, seed dimensions, views). DROPs and recreates every table.
#    --commands is required on MySQL 9+, otherwise the trailing SOURCE of the Gold views is skipped.
mysql --commands -u root -p < data_pipeline/sql/schema/create_tables_mysql.sql
# Redeploy only the eleven Gold views (safe; touches no data):
mysql --commands -u root -p < data_pipeline/sql/schema/deploy_gold_views.sql

# 2. Ingest all 10 TAC files found in data/raw/ (~15-20 min)
python data_pipeline/python/ingestion/load_tac_data.py

# Add the remaining account labels to a warehouse that is already loaded (drops nothing, safe to rerun)
mysql -u root -p < data_pipeline/sql/schema/add_subcode_labels.sql

# Rebuild the column names after adding a year's illustrative form (safe; touches no financial data)
python data_pipeline/python/ingestion/build_column_reference.py
mysql -u root -p < data_pipeline/sql/schema/create_column_names.sql

# Existing warehouse built before 2024/25 was added: run this once instead of the DROP/CREATE script,
# then redeploy the Gold views. It drops nothing.
mysql --commands -u root -p < data_pipeline/sql/schema/migrate_tac_2024_25_2025_26.sql

# 3. Validate the load — writes data/processed/validation_report.csv
python data_pipeline/python/transformation/validate_tac_data.py
# or run the ad-hoc checks directly:
mysql -u root -p nhs_silver < data_pipeline/sql/views/v_validation_checks.sql

# 4. Enrichment/benchmarking transforms
python data_pipeline/python/transformation/transform_tac_data.py

# 5. Export CSVs for Power BI → data/processed/powerbi_export/
python data_pipeline/python/reporting/export_for_powerbi.py

# 6. SQL analysis (optional) — see financial_insights/README.md
python data_pipeline/python/reporting/build_notebooks.py                                              # notebooks from the .sql files
jupyter nbconvert --to notebook --execute --inplace financial_insights/research_question/*.ipynb financial_insights/financial_statements/*.ipynb financial_insights/notes_to_the_accounts/*.ipynb financial_insights/financial_performance/*.ipynb   # run them, saving outputs
```

All database scripts read `DB_PASSWORD` from the environment (no default — they raise `RuntimeError` if
it's unset; `export DB_PASSWORD='...'` first); `DB_USER`, `DB_HOST`, and `DB_PORT` also support
environment overrides and default to `root`, `127.0.0.1`, and `3306`.

`data/raw/` (source Excel, ~290MB) and `data/processed/` (generated) are git-ignored — regenerate rather
than expecting them to be present after a fresh clone.

## NHS domain conventions

- Financial year: 1 April–31 March, labelled `YYYY/YY` (e.g. `2025/26`). Filter by `financial_year`, never
  calendar month.
- Currency: all monetary columns are **£000s**; suffix them `_000s`. Never mix £000s and £m in one
  table/visual. In narrative report text (`financial_insights/reports/`), spell out thousands/millions instead of using
  `_000s` notation.
- Org identifiers: `org_code` is the ODS code: 3 characters (e.g. `R1H` = Barts Health NHS Trust), or 5 for
  North London NHS Foundation Trust (`G6V2S`).
- `data/raw/` — source files from NHS England, do not modify. `data/processed/` — pipeline output, always
  regenerable.

## Naming conventions

| Layer       | Convention        | Example                |
|-------------|-------------------|-------------------------|
| SQL table   | `snake_case`      | `stg_provider_finance` |
| SQL view    | `v_` prefix       | `v_income_expenditure` |
| Python fn   | `snake_case`      | `promote_to_fact()`    |
| DAX measure | PascalCase + `[]` | `[EBITDA Margin %]`    |
| File        | `snake_case`      | `load_tac_data.py`     |

## Do not

- Do not hardcode trust ODS codes in queries or scripts — parameterise.
- Do not commit `data/raw/` or `data/processed/` (already git-ignored).
- Do not use calendar-year grouping — always `financial_year`.
- Do not present forecast/plan figures as actuals in `financial_insights/reports/` output — this dataset is actuals-only, so
  any forecast/budget figure is necessarily sourced from outside this pipeline and must be labelled.
- Do not add dated "Verified run" or "reproduced on" sections, or hardcoded row counts and per-workbook load
  tables, to the stage READMEs or other docs. The pipeline changes often, so those figures go stale. Point to
  `nhs_bronze.import_batch` and the validation report as the source of truth instead.
