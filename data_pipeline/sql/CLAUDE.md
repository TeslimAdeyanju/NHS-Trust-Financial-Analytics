# SQL Layer — Standards and Conventions

This describes the schema actually built by `data_pipeline/sql/schema/create_tables_mysql.sql`. See the top-level
`CLAUDE.md` for why this file (unlike the earlier version of it) is scoped to what's real, not a general
finance-schema template.

## Database Target

- Engine: **MySQL 8.0**, run locally at `127.0.0.1:3306`
- Three databases, medallion-style: `nhs_bronze` (raw landing) → `nhs_silver` (conformed dims/fact) →
  `nhs_gold` (analytical views). Views in `nhs_gold` reference `nhs_silver.*` tables via fully-qualified
  cross-database names (`FROM nhs_silver.fct_tac`) since MySQL views can freely query another database on
  the same server — no linked-server setup needed.
- `data_pipeline/sql/schema/create_tables_mysql.sql` is the only schema file: it builds all three databases (staging
  tables, dimensions, fact table) and then sources `data_pipeline/sql/schema/add_subcode_labels.sql` for the remaining account labels and
  `data_pipeline/sql/schema/deploy_gold_views.sql` for the views.

## Schema Layout

```text
nhs_bronze.stg_tac_raw       # Raw "All data" sheet rows, ~1:1 with source files
nhs_bronze.stg_provider_list # Raw "List of Providers" sheet rows (name → ODS code lookup)
nhs_bronze.import_batch      # Source hash, row counts, integrity results and load status
nhs_silver.dim_*             # dim_trust, dim_financial_year, dim_worksheet, dim_subcode, dim_maincode
nhs_silver.fct_tac           # Single EAV-style fact table — see project_guide/stages/04_…/README.md, section 4.6
nhs_gold.v_*                 # Analytical views built on nhs_silver.fct_tac
```

## Table Naming

| Layer      | Prefix  | Example                 |
|------------|---------|--------------------------|
| Staging    | `stg_`  | `stg_provider_list`     |
| Dimension  | `dim_`  | `dim_trust`              |
| Fact       | `fct_`  | `fct_tac`                |
| View       | `v_`    | `v_income_expenditure`  |

There are no `sp_` procedures anywhere in this project — every transformation is either a Python script or
a `CREATE OR REPLACE VIEW`.

## Core Tables (as actually built)

### `dim_trust`

```text
org_code            VARCHAR(5)    PRIMARY KEY   -- ODS code, e.g. 'R1H' or 'G6V2S'
organisation_name   VARCHAR(300)
trust_type          VARCHAR(20)                 -- NHS_TRUST | FOUNDATION_TRUST (governance, not sector)
sector               VARCHAR(50)                -- Acute | Mental Health | Community | Ambulance | Specialist
region               VARCHAR(100)
is_foundation        TINYINT(1)
first_year_seen      CHAR(7)
last_year_seen       CHAR(7)
```

`trust_type` and `sector` are two different attributes, both real, both populated from NHS England's own
labels — don't conflate them. There is no `icb_code` anywhere in this schema.

### `dim_financial_year`

```text
financial_year      CHAR(7)       PRIMARY KEY   -- '2025/26'
start_date           DATE                        -- 1 April
end_date             DATE                        -- 31 March
year_label_short      CHAR(5)                    -- '23/24'
```

There is no monthly grain (`period_key`, `period_label`, M01–M12) anywhere in this project — TAC is an
**annual** return. Seven years are seeded (2019/20 to 2025/26) even though only five (2021/22 to 2025/26) are
actually loaded with data, which leaves room for two older years. Newer years are **not** seeded: before
loading a 2026/27 or later workbook, add its row here (and to the seed in `create_tables_mysql.sql`), or
`promote_to_fact()` fails on the `fct_tac → dim_financial_year` foreign key.

### `dim_worksheet` and `dim_subcode`

`dim_worksheet` is seeded with all **28** real TAC schedules (TAC02 SoCI through TAC29 Losses+SP,
confirmed against the raw "All data" sheets — every schedule has real rows, e.g. TAC03 SoFP alone has
5,280 rows / 40 distinct SubCodes in a single source file), including the ones this project doesn't
pivot into a dedicated view (cash flow, equity, PPE, receivables, etc.) — seeded for completeness so
labels exist even where no view does. `promote_to_fact()` in `load_tac_data.py` still self-heals
`dim_worksheet` at ingestion time with `INSERT IGNORE` (adding a `category = 'OTHER'` placeholder for any
`worksheet_name` the DDL author didn't happen to pre-seed) — that safety net is now mostly redundant but
kept, since it means the `worksheet_name → dim_worksheet` FK on `fct_tac` can never reject a row.
The other four schedules in the files (`TAC00`, `TAC10`, `TAC10X`, `TAC23`) get their titles from `add_subcode_labels.sql`.

`dim_subcode` labels every SubCode in `fct_tac`. The main script seeds about 1,000: 59 (TAC02, TAC06-09) hand-curated with an
`analytics_category` (`PAY` / `NON_PAY` / `NON_PAY_EXCL_EBITDA`, used by `v_expenditure_breakdown`'s grouping), the rest generated
by `data_pipeline/python/ingestion/build_subcode_reference.py`. `data_pipeline/sql/schema/add_subcode_labels.sql` adds the remainder, with a category on
every TAC06, TAC07 and TAC08 line that can be summed. A code missing from here drops out of any join, so add new codes to
that file. **`TAC03 SoFP`'s `sub_code_prefix` is `'BAL'`**, not `'SFP'`
— the real SubCodes for that schedule are `BAL1100`-`BAL1500`; this was a bug in the original seed data,
now fixed.

### `dim_maincode`

The name and unit of every form column, keyed on (`financial_year`, `worksheet_name`, `table_id`, `main_code`), generated from
the illustrative forms into `create_column_names.sql`. `name_source` says whether the heading was printed, absent or corrected.
There is no foreign key from `fct_tac`; `validate_tac_data.py` fails if a column has no name.

### `fct_tac`

```text
tac_id              BIGINT        PRIMARY KEY AUTO_INCREMENT
org_code            VARCHAR(5)    FK → dim_trust
financial_year      CHAR(7)       FK → dim_financial_year
worksheet_name      VARCHAR(50)   FK → dim_worksheet
table_id            SMALLINT
main_code           VARCHAR(20)
sub_code            VARCHAR(20)   -- unconstrained by design; joins to dim_subcode
total_000s          DECIMAL(18,5)  -- TAC contains genuine fractional £000 values
trust_type          VARCHAR(20)
source_file         VARCHAR(200)
source_sha256       CHAR(64)       -- content lineage back to the exact workbook bytes
UNIQUE KEY uq_tac (org_code, financial_year, main_code, sub_code)
```

One row per line item per trust per year — **not** one row per trust. Full rationale for the EAV shape, the
UPSERT pattern, and why `sub_code` stays unconstrained is in
`project_guide/stages/04_data_modelling_and_analytics/README.md`, sections 4.5 and 4.6.

## View Standards

- Every view is `USE nhs_gold;` then `DROP VIEW IF EXISTS ...; CREATE VIEW ... AS`, with `FROM`/`JOIN`
  qualifying `nhs_silver.*` for every base table (views live in `nhs_gold`, their source tables live in
  `nhs_silver`, a different database). The file under `data_pipeline/sql/views/` is canonical;
  `create_tables_mysql.sql` still embeds older copies of seven views, which its final `SOURCE` overwrites. Views that only
  reference other `nhs_gold` views (`v_kpis`, `v_trust_annual_scorecard`) leave those refs unqualified.
- `data_pipeline/sql/schema/deploy_gold_views.sql` is the canonical ordered deployment entrypoint. The main MySQL schema
  sources it at the end, so the standalone definitions always overwrite any older embedded copies. Use
  `mysql --commands` for batch execution because MySQL 9 disables `SOURCE` processing by default.
- Every view carries `org_code` and `financial_year` (or is explicitly aggregated past trust grain, like
  `v_kpis`'s sector-benchmark rollup)
- All monetary columns stay in £000s inside SQL — conversion to £m happens only in DAX on import
- Percentages are `ROUND(..., 1)` and guarded with `NULLIF()`/`COALESCE()` against divide-by-zero, not bare
  division

## Query Style

- CTEs (`WITH`) for multi-step logic
- `MAX(CASE WHEN sub_code = '...' THEN total_000s END)` is the standard pivot idiom — see
  `v_income_expenditure.sql` and `v_expenditure_breakdown.sql` (and the full-statement versions,
  `v_profit_and_loss.sql` and `v_balance_sheet.sql`)
- Always alias table names in joins: `fct_tac r JOIN dim_trust t ON ...`
- `CAST(... AS DOUBLE)` on numeric columns destined for CSV export, so pandas receives numeric values
  without truncating the source's five-decimal £000 precision

## Example View Pattern (real, from `v_income_expenditure.sql`)

```sql
USE nhs_gold;
DROP VIEW IF EXISTS v_income_expenditure;
CREATE VIEW v_income_expenditure AS
SELECT
    org_code,
    financial_year,
    MAX(CASE WHEN sub_code = 'SCI0100A' THEN total_000s END) AS patient_care_income_000s,
    MAX(CASE WHEN sub_code = 'SCI0110A' THEN total_000s END) AS other_income_000s,
    MAX(CASE WHEN sub_code = 'SCI0140A' THEN total_000s END) AS operating_surplus_000s,
    MAX(CASE WHEN sub_code = 'SCI0240'  THEN total_000s END) AS net_surplus_000s
FROM nhs_silver.fct_tac
WHERE worksheet_name = 'TAC02 SoCI'
GROUP BY org_code, financial_year;
```

## Do Not

- Do not add a `budget_000s`, `data_type`, or `variance_pct` column anywhere — there is no budget/forecast
  data source in this project; TAC is actuals-only (see top-level `CLAUDE.md`)
- Do not TRUNCATE `fct_tac` or `dim_trust`. Ingestion atomically replaces only the current
  `(financial_year, trust_type)` staging and fact scope, leaving the other source scopes intact.
- Do not add a direct `sub_code` FK on `fct_tac` — the published files contain codes that are not in
  `dim_subcode`, so it would reject real figures; see section 4.6 of
  `project_guide/stages/04_data_modelling_and_analytics/README.md`
- Do not use `SELECT *` in a view definition
