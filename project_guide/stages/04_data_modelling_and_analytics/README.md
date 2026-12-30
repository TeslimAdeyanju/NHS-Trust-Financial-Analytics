---
markmap:
  initialExpandLevel: 2
  colorFreezeLevel: 2
---

# Stage 4: Data Modelling & Analytics

**Implementation:** MySQL Silver star schema, Gold SQL reporting views / KPI calculations, and the SQL
analysis queries that measure financial performance from them.

> `nhs_silver` — populated by the same script's `promote_to_fact()` and `populate_dim_trust()`. `nhs_gold`
> — eleven SQL views built on top of it. This is where raw, EAV-shaped staging data becomes a conformed
> star schema, and where KPI-ready output actually gets computed. Silver and Gold are separate databases
> (see [stage ③](../03_data_cleaning_and_transformation/README.md)), so every Gold view fully-qualifies its Silver source tables:
> `FROM nhs_silver.fct_tac`, `JOIN nhs_silver.dim_trust`, etc. On top of Gold, five analysis files in
> `data_pipeline/sql/financial_performance/` turn the KPIs into answers about financial performance.

---

## 4.1 Where SQL and Python Meet in This Stage

The schema script built Silver's tables and Gold's views before any data was loaded. The
**[SQL Guide](../sql_database_guide/README.md)** explains that build step by step: the order the tables are
created in and why, which dimensions SQL seeds itself, and how the views are deployed and run. This stage
covers what fills them:

| Layer | Built by SQL ([SQL Guide](../sql_database_guide/README.md)) | Filled by Python (this stage) | Holds data? |
|-------|--------------|------------------|-------------|
| `nhs_silver` | 4 dimension tables, 3 of them seeded with reference rows, plus the empty `fct_tac` | `dim_trust`, `fct_tac` and any missing `dim_worksheet` rows, once per workbook | Yes |
| `nhs_gold` | 9 views (`CREATE VIEW`) | Nothing. Views are saved queries, calculated when they're read | No |

## 4.2 How Python Fills Silver, Once per Workbook

When `process_file()` reaches steps 11 and 12 of the [stage ③ flow](../03_data_cleaning_and_transformation/README.md#363-the-full-flow-for-one-workbook),
the file's data is already in Bronze. Two functions move it into Silver. Each opens **two** engines,
`get_engine(STG_DB)` to read Bronze and `get_engine(SILVER_DB)` to write Silver, and the data passes
through Python (as a pandas DataFrame) on its way between the two databases:

| # | Python file → function | Reads (SQL on Bronze) | Writes (SQL on Silver) | Why |
|---|----------|-----------------------|------------------------|-----|
| 1 | [`load_tac_data.py`](../../../data_pipeline/python/ingestion/load_tac_data.py) → `populate_dim_trust()` | `SELECT DISTINCT org_code, organisation_name, sector, region, trust_type FROM stg_provider_list` for this file only | `INSERT INTO dim_trust ... ON DUPLICATE KEY UPDATE` | `fct_tac.org_code` has a foreign key to `dim_trust`, so every trust must exist before its facts |
| 2 | [`load_tac_data.py`](../../../data_pipeline/python/ingestion/load_tac_data.py) → `promote_to_fact()` | `SELECT DISTINCT worksheet_name FROM stg_tac_raw` for this file | `INSERT IGNORE INTO dim_worksheet` | `fct_tac.worksheet_name` has a foreign key to `dim_worksheet`, so every schedule must exist first |
| 3 | [`load_tac_data.py`](../../../data_pipeline/python/ingestion/load_tac_data.py) → `promote_to_fact()` | `stg_tac_raw JOIN stg_provider_list` on the name key, current year and non-blank amounts only | — | Attaches the ODS code to every figure |
| 4 | [`load_tac_data.py`](../../../data_pipeline/python/ingestion/load_tac_data.py) → `promote_to_fact()` | — | One transaction: `DELETE FROM fct_tac` for this file's year and type, then `INSERT ... ON DUPLICATE KEY UPDATE` in chunks of 1,000 | Replaces this file's slice of the fact table, and only that slice |

Three SQL patterns do most of the work here:

- **`INSERT ... ON DUPLICATE KEY UPDATE`** (an "upsert") inserts a row, or updates it if a row with the
  same primary or unique key already exists. `dim_trust` uses it because the same trust appears in several
  workbooks and should end up as one row.
- **`INSERT IGNORE`** inserts a row, or does nothing if it already exists. `dim_worksheet` uses it because
  a seeded schedule must keep its proper title.
- **Scoped `DELETE` then `INSERT` inside one transaction** replaces exactly one workbook's facts. If the
  insert fails part-way, the delete is rolled back too, and the previous facts stay in place.

![Bronze to Silver, once per workbook: populate_dim_trust() reads this file's rows from stg_provider_list and upserts dim_trust with INSERT ... ON DUPLICATE KEY UPDATE. promote_to_fact() reads distinct worksheet names from stg_tac_raw and runs INSERT IGNORE into dim_worksheet, then joins stg_tac_raw to stg_provider_list for current-year, non-blank rows and, in one transaction, deletes this file's slice of fct_tac and inserts the new rows in chunks. dim_trust and dim_worksheet are written before fct_tac because fct_tac has foreign keys to both.](../../images/stage4_promote_to_silver_flow.png)

The sections further down show the exact SQL for [`populate_dim_trust()`](#44-populate_dim_trust--slowly-changing-dimension-type-1)
and [`promote_to_fact()`](#45-promote_to_fact--the-critical-join).

---

## 4.3 Three-Statement Financial Model

The analytical model now explicitly distinguishes the three NHS financial statements instead of treating income and expenditure as a complete sustainability assessment.

| Statement | Source worksheet | Gold view | Key measures |
| --- | --- | --- | --- |
| SoCI | `TAC02 SoCI` | [`v_profit_and_loss.sql`](../../../data_pipeline/sql/views/v_profit_and_loss.sql) | Operating surplus, net surplus, finance and comprehensive income |
| SoFP | `TAC03 SoFP` | [`v_balance_sheet.sql`](../../../data_pipeline/sql/views/v_balance_sheet.sql) | Assets, liabilities, cash, reserves and equity |
| SoCF | `TAC05 SoCF` | [`v_cash_flow.sql`](../../../data_pipeline/sql/views/v_cash_flow.sql) | Net operating (`SCF0180`), investing (`SCF0240`), financing (`SCF0315`) cash flows and closing cash (`SCF0355`) |

The Silver `fct_tac` remains long-form and source-code traceable. In the Gold layer, individual accounting statement views pivot the selected statement lines to one trust/year row. This is a pragmatic extension of the existing schema, not a claim that all proposed future dimension tables are implemented.

### 4.3.1 Accounting Reconciliation

[`v_statement_reconciliation.sql`](../../../data_pipeline/sql/views/v_statement_reconciliation.sql) exposes diagnostic residuals for:

- **SoCI:** Patient-care income + other operating income + signed operating expenses − operating surplus.
- **SoFP:** Total assets employed − total equity.
- **SoCF:** Operating + investing + financing net flows − net change in cash.
- **SoFP to SoCF:** Closing SoFP cash + bank overdrafts and committed-facility drawdowns (`TAC19 CCE`) − closing SoCF cash.

A zero residual supports internal agreement **only if all required inputs and reporting definitions are correct**; null means unavailable and must not be silently treated as passing. Additional template-specific movements and accounting adjustments may have to be reconciled for opening/closing cash. These checks do **not** establish reconciliation to NHS England's national before-impairments-and-transfers performance measure.

### 4.3.2 Deployment Order and Review

Run [`data_pipeline/sql/schema/deploy_gold_views.sql`](../../../data_pipeline/sql/schema/deploy_gold_views.sql) from the repository root
with `mysql --commands -u root -p < data_pipeline/sql/schema/deploy_gold_views.sql`. MySQL 9 disables client commands
such as `SOURCE` in batch mode unless `--commands` is supplied. The script applies every canonical view
in dependency order, then builds the statement and note layouts and the two views that read them, `v_financial_statements` and `v_notes_to_the_accounts`. Check trust/year uniqueness and statement coverage before analysing
residuals. Cross-year comparisons and ratios require consistent denominators and confirmed sign
conventions.

Check the reconciliation view after every rebuild. The SoFP-to-SoCF check adds bank overdrafts back before
comparing: the SoFP reports cash gross, with overdrafts in borrowings, while the SoCF reports cash net of
overdrafts (IAS 7). The `TAC19 CCE` cash note bridges the two. `cash_overdrafts_000s` sums `CCE0140` and
`CCE0150` across both of the note's value columns (`A19CY01`, `A19CY02`), and
`cash_cross_statement_residual_000s` adds it back.

**Why the bridge is needed.** Before it was added, every closing-cash exception above £1k was a bank
overdraft, and each residual equalled the trust's overdraft (`CCE0140`) to within rounding:

| Provider/year exception | Closing-cash residual (£000) | Bank overdraft (£000) |
|---|---:|---:|
| Cambridge University Hospitals NHS Foundation Trust — 2021/22 | 134.65240 | −135 |
| Royal Cornwall Hospitals NHS Trust — 2022/23 | 3.00000 | −3 |
| Royal Cornwall Hospitals NHS Trust — 2023/24 | 5.00000 | −5 |
| Tees, Esk and Wear Valleys NHS Foundation Trust — 2023/24 | 269.99410 | −270 |
| Royal Cornwall Hospitals NHS Trust — 2024/25 | 7.00000 | −7 |
| Royal Cornwall Hospitals NHS Trust — 2025/26 | 8.00000 | −8 |

Full analysis, including a trap in the cash note's two value columns:
[financial reconciliation workpaper, section 4.1](../../../financial_insights/reports/nhs_financial_reconciliation.md#41-closing-cash-exceptions-explained-by-bank-overdrafts).

---


## 4.4 `populate_dim_trust()` — Slowly Changing Dimension, Type 1

`populate_dim_trust(financial_year, trust_type)` reads only the providers for the file currently loading,
then upserts them:

```sql
INSERT INTO dim_trust (org_code, organisation_name, trust_type, sector, region, is_foundation,
                        first_year_seen, last_year_seen)
VALUES (...)
ON DUPLICATE KEY UPDATE
    -- descriptive attributes: take the incoming value only if this year is the latest seen
    organisation_name = IF(VALUES(last_year_seen) >= COALESCE(last_year_seen, ''),
                           VALUES(organisation_name), organisation_name),
    trust_type        = IF(... same test ..., VALUES(trust_type), trust_type),
    is_foundation     = IF(... same test ..., VALUES(is_foundation), is_foundation),
    sector            = IF(... same test ..., COALESCE(VALUES(sector), sector), sector),
    region            = IF(... same test ..., COALESCE(VALUES(region), region), region),
    -- year range: only ever widens
    first_year_seen   = LEAST(COALESCE(first_year_seen, VALUES(first_year_seen)), VALUES(first_year_seen)),
    last_year_seen    = GREATEST(COALESCE(last_year_seen, VALUES(last_year_seen)), VALUES(last_year_seen)),
    updated_ts        = CURRENT_TIMESTAMP;
```

This overwrites rather than versions — a Type 1 SCD, not Type 2: one row per ODS code, showing the trust
as it was in the latest year it appears. Three things about it are deliberate:

- **It doesn't depend on load order.** Files load in filename order — all Foundation Trust years, then
  all NHS Trust years — not chronologically. `LEAST`/`GREATEST` mean the year range can only widen, and
  the "is this the latest year?" test means an older file can never overwrite newer details. Loading the
  files in any order gives the same table.
- **Renamed trusts show their current name.** Several trusts were renamed under the same ODS code in this
  period, for example `RW1` Southern Health → Hampshire and Isle of Wight Healthcare, `RAX` Kingston
  Hospital → Kingston and Richmond, `RQX` Homerton University Hospital → Homerton Healthcare, `RH8` Royal Devon and Exeter → Royal
  Devon University Healthcare, `RBN` St Helens and Knowsley → Mersey and West Lancashire. NHS England also
  changes capitalisation between years ("Maidstone And Tunbridge Wells"); the latest spelling wins.
- **Order of assignments matters.** MySQL evaluates the `UPDATE` assignments left to right, and later ones
  see earlier updates, so every "is this the latest year?" test runs before `last_year_seen` itself moves.
  `COALESCE(VALUES(sector), sector)` keeps an existing value if a newer file has a blank.

Trusts that closed keep their final year: The Pennine Acute Hospitals and North West Boroughs end at
2021/22; Yeovil District Hospital and Northern Devon Healthcare end at 2022/23; Southport and Ormskirk Hospital
and Camden and Islington end at 2023/24; Solent, North Middlesex University Hospital, Barnet, Enfield and
Haringey Mental Health, Hounslow and Richmond Community Healthcare, and Dudley Integrated Health and Care
end at 2024/25. North London NHS Foundation Trust first appears in 2024/25.

## 4.5 `promote_to_fact()` — The Critical Join

**Step A — resolve `org_code` by joining staging against the provider list:**

```sql
SELECT p.org_code, r.*
FROM stg_tac_raw r
JOIN stg_provider_list p
    ON  r.provider_name_key = p.provider_name_key
   AND  r.financial_year    = p.financial_year
   AND  r.trust_type        = p.trust_type
WHERE r.financial_year = :fy AND r.trust_type = :tt
  AND r.year_type = 'CY'          -- PY comparison rows stay in Bronze only
  AND r.total IS NOT NULL         -- blank amounts stay in Bronze only; zeros are promoted
```

The deterministic `provider_name_key` normalises case, punctuation and whitespace, then applies two
reviewed historical aliases. It is still constrained to the same year and file type. Before any database
write, `validate()` now fails the file if a populated current-year row is unmatched or if one key maps to
multiple ODS codes, so the promotion join cannot silently lose source facts.

**Step B — a self-healing step most walkthroughs of this pipeline miss:** before the join runs, every
distinct `worksheet_name` present in this file's staging rows is guaranteed to exist in `dim_worksheet`:

```python
for ws_name in stg_sheets["worksheet_name"]:
    conn.execute(text("""
        INSERT IGNORE INTO dim_worksheet (worksheet_name, schedule_title, category)
        VALUES (:ws, :ws, 'OTHER')
    """), {"ws": ws_name})
```

The DDL seeds **28** worksheets with proper titles and categories (the original seeded 19). Four more in
the source files, `TAC00 - IFRS 16 Transition`, `TAC10 Op leases`, `TAC10X IAS 17 comparatives` and `TAC23 Reval Res`,
get their titles from [`add_subcode_labels.sql`](../../../data_pipeline/sql/schema/add_subcode_labels.sql). `TAC10X IAS 17
comparatives` and `TAC14X RoU Assets PY` are comparative-only schedules with no CY rows. Rather than let the `worksheet_name → dim_worksheet` foreign
key on `fct_tac` reject a row the DDL author didn't happen to seed, `promote_to_fact()` self-heals the
dimension first, via `INSERT IGNORE` so it's a no-op if the row already exists. This is a defensive
pattern worth calling out on its own: a dimension table doesn't have to be perfectly pre-seeded to be safe
to enforce a foreign key against, provided the promotion step is prepared to extend it. The self-heal
stays as the safety net for any schedule NHS England adds in a future year.

**Step C — atomically replace the current source scope, then UPSERT in chunks:**

```python
with silver_engine.begin() as conn:   # one transaction for the delete and every chunk
    conn.execute(text("DELETE FROM fct_tac WHERE financial_year = :fy AND trust_type = :tt"),
                 {"fy": financial_year, "tt": trust_type})
    for start in range(0, len(fact_df), 1000):
        chunk = fact_df.iloc[start: start + 1000]
        conn.execute(upsert_sql, chunk.to_dict(orient="records"))
```

```sql
INSERT INTO fct_tac (org_code, financial_year, worksheet_name, table_id,
                      main_code, sub_code, total_000s, trust_type, source_file, source_sha256)
VALUES (...)
ON DUPLICATE KEY UPDATE
    worksheet_name = VALUES(worksheet_name),
    table_id       = VALUES(table_id),
    total_000s     = VALUES(total_000s),
    source_file    = VALUES(source_file),
    source_sha256  = VALUES(source_sha256),
    load_ts        = CURRENT_TIMESTAMP;
```

Chunked because `to_sql()` — used for the simpler staging load — doesn't support
`ON DUPLICATE KEY UPDATE`; this uses parameterised SQL instead.

**Why scoped replacement plus UPSERT?** `fct_tac` accumulates all ten files, so a table-wide truncate would
erase other years and trust types. An UPSERT alone, however, cannot remove stale facts that disappeared
from a corrected workbook. The pipeline therefore opens one transaction, deletes only the current
`(financial_year, trust_type)` scope, and inserts the freshly validated rows. The unique key remains a
second idempotency guard:

```sql
UNIQUE KEY uq_tac (org_code, financial_year, main_code, sub_code)
```

Running the pipeline twice against the same file leaves `fct_tac` and `dim_trust` with identical row
counts, while `source_sha256` records the exact workbook content used.

---

## 4.6 The Star Schema

![The Silver star schema. fct_tac is at the centre, with enforced foreign keys on org_code to dim_trust, financial_year to dim_financial_year and worksheet_name to dim_worksheet. dim_subcode has its own foreign key on worksheet_name to dim_worksheet. fct_tac joins to dim_subcode on sub_code without a foreign key.](../../images/silver_star_schema.svg)

`fct_tac` is the centre: one row per `(org_code, financial_year, main_code, sub_code)`. MySQL enforces three
foreign keys on it: `org_code` to `dim_trust`, `financial_year` to `dim_financial_year`, and `worksheet_name`
to `dim_worksheet`.

`sub_code` has no foreign key, on purpose. `dim_subcode` labels every SubCode in the files loaded so far, but NHS
England can add more each year. A foreign key would reject those figures and stop the load. Without one, every
figure is loaded and the missing label can be added later, in
[`add_subcode_labels.sql`](../../../data_pipeline/sql/schema/add_subcode_labels.sql). The label matters: a code without one drops out
of any query that joins to `dim_subcode`, like a ledger account missing from the chart of accounts.
[`validate_tac_data.py`](../../../data_pipeline/python/transformation/validate_tac_data.py) therefore fails if any code has no label, and
casts the income and expenditure notes to check that the lines add up to the total each trust reported. The schedule is still enforced, because both
`fct_tac` and `dim_subcode` have a foreign key to `dim_worksheet`.

`main_code` is named in `dim_maincode`, which is not in the diagram. It joins on four columns: year, worksheet, ledger and code.
The code alone is not enough, because NHS England reuses codes. `A09CY01` is staff cost in £000 in one ledger and staff numbers
in the next. As with account codes, there is no foreign key, and `validate_tac_data.py` fails if a column has no name.

```sql
CREATE TABLE fct_tac (
    tac_id          BIGINT        AUTO_INCREMENT PRIMARY KEY,
    org_code        VARCHAR(5)    NOT NULL,
    financial_year  CHAR(7)       NOT NULL,
    worksheet_name  VARCHAR(50)   NOT NULL,
    table_id        SMALLINT      NOT NULL,
    main_code       VARCHAR(20)   NOT NULL,
    sub_code        VARCHAR(20)   NOT NULL,
    total_000s      DECIMAL(18,5) NOT NULL,
    trust_type      VARCHAR(20)   NOT NULL,
    source_file     VARCHAR(200)  NOT NULL,
    source_sha256   CHAR(64)      NOT NULL,
    load_ts         TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_tac (org_code, financial_year, main_code, sub_code),
    INDEX idx_fct_org_year  (org_code, financial_year),
    INDEX idx_fct_sub_code  (sub_code),
    INDEX idx_fct_worksheet (worksheet_name),
    INDEX idx_fct_year      (financial_year),
    FOREIGN KEY (org_code)       REFERENCES dim_trust(org_code),
    FOREIGN KEY (financial_year) REFERENCES dim_financial_year(financial_year),
    FOREIGN KEY (worksheet_name) REFERENCES dim_worksheet(worksheet_name)
) ENGINE=InnoDB;
```

**Checking the live table against the script.** During development the live `fct_tac` was missing the
`worksheet_name` foreign key, although the script declared it. I compared the two with `SHOW CREATE TABLE`,
confirmed that no `worksheet_name` lacked a matching row in `dim_worksheet`, and added the constraint:

```sql
SHOW CREATE TABLE fct_tac;          -- lists the constraints that really exist

ALTER TABLE fct_tac
  ADD CONSTRAINT fct_tac_ibfk_3
  FOREIGN KEY (worksheet_name) REFERENCES dim_worksheet(worksheet_name);
```

A schema script shows what should exist. Only the database shows what does, so it is worth checking after any
change to the schema.

### 4.6.1 `dim_subcode` — The Dimension That Drives Every View

```sql
CREATE TABLE dim_subcode (
    sub_code            VARCHAR(20)  PRIMARY KEY,
    worksheet_name      VARCHAR(50)  NOT NULL,
    description         VARCHAR(300) NOT NULL,
    expected_sign       CHAR(3),
    unit                VARCHAR(10)  DEFAULT '£000',
    is_subtotal         TINYINT(1)   NOT NULL DEFAULT 0,
    analytics_category  VARCHAR(30),   -- PAY | NON_PAY | NON_PAY_EXCL_EBITDA | ...
    FOREIGN KEY (worksheet_name) REFERENCES dim_worksheet(worksheet_name)
) ENGINE=InnoDB;
```

`analytics_category` is what lets `v_expenditure_breakdown` (below) sum by category without hardcoding a
SubCode list — tag once in the dimension, every view benefits. `is_subtotal` flags summary rows (e.g. a
"total patient care income" line) so detail exports can exclude them and avoid double-counting.

---

## 4.7 Analytics Layer — The Ten SQL Views

`fct_tac` is correct once loaded, but it still contains millions of individual SubCode rows — not something a
dashboard can chart. Nine `nhs_gold` views pivot it into trust-level, year-level tables. The tenth,
`v_financial_statements`, keeps one row per printed line, in the order of the accounts, so a full statement can be laid out.
Every view fully-qualifies its `nhs_silver` source tables, since Gold and Silver are separate databases.
How the views are deployed, their order, and what MySQL does when one is read are covered in the
[SQL Guide, Gold](../sql_database_guide/README.md#60-gold-the-views).

**`v_income_expenditure`** — pivots TAC02 SoCI SubCodes into an I&E summary row per trust per year:

```sql
SELECT
    org_code, financial_year,
    MAX(CASE WHEN sub_code = 'SCI0100A' THEN total_000s END) AS patient_care_income_000s,
    MAX(CASE WHEN sub_code = 'SCI0140A' THEN total_000s END) AS operating_surplus_000s,
    MAX(CASE WHEN sub_code = 'SCI0240'  THEN total_000s END) AS net_surplus_000s
FROM fct_tac
WHERE worksheet_name = 'TAC02 SoCI'
GROUP BY org_code, financial_year;
```

**`v_expenditure_breakdown`** — pivots TAC08 using `dim_subcode.analytics_category`, not a hardcoded list:

```sql
SUM(CASE WHEN sc.analytics_category = 'PAY'     THEN f.total_000s END) AS pay_000s,
SUM(CASE WHEN sc.analytics_category = 'NON_PAY' THEN f.total_000s END) AS non_pay_000s
```

**`v_workforce`** — pivots TAC09 into staff cost and WTE columns.

**`v_kpis`** — joins the three views above, computes the derived metrics:

```sql
operating_surplus_000s + COALESCE(depreciation_amort_000s, 0)     AS ebitda_000s
ROUND(ebitda_000s / NULLIF(total_income_000s, 0) * 100, 1)        AS ebitda_margin_pct
ROUND(pay_000s / NULLIF(total_income_000s, 0) * 100, 1)           AS pay_pct_income
ROUND(staff_cost_000s / NULLIF(total_wte, 0), 1)                  AS cost_per_wte_000s
```

**`v_profit_and_loss`** — the full statutory Profit & Loss, additive to `v_income_expenditure` rather than
a replacement for it: all ~27 real TAC02 SoCI/SOC lines (operating result, finance income/costs, PDC
dividend, other comprehensive income), down to `total_comprehensive_income_000s`. Kept as a separate view
so `v_kpis` and `v_trust_annual_scorecard` — both built against `v_income_expenditure`'s narrower shape —
don't change shape underneath their existing dependents.

**`v_balance_sheet`** — the full statutory Balance Sheet: all 40 real TAC03 SoFP `BAL*` lines,
non-current/current assets and liabilities down to `total_equity_000s`. Unlike SoCI/EXP, TAC03 already
stores correctly-signed values in the raw data (liabilities negative), so the pivot needs no sign-flipping
— just `MAX(CASE WHEN sub_code = '...' THEN total_000s END)` as-is. TAC03 rows have always been sitting in
`fct_tac` (`promote_to_fact()` never filtered by worksheet), so this view is a pure additive job — no
ingestion change was needed to build it.

**`v_cash_flow`** — the statutory TAC05 SoCF summary: operating, investing and financing cash flows,
reported net cash movement, opening cash, closing cash and relevant transfer lines.

**`v_statement_reconciliation`** — a union-spine diagnostic view that retains a trust/year even if one
statement is absent. It exposes `has_soci`, `has_sofp`, `has_socf` and four nullable residuals; missing
inputs never become false zero passes.

**`v_trust_annual_scorecard`** — a wide, one-row-per-trust-per-year view combining `v_income_expenditure`,
`v_expenditure_breakdown`, `v_workforce`, and `v_kpis`, built for DirectQuery and ad-hoc SQL, not the
CSV export — the export in [stage ⑤](../05_data_preparation_for_reporting/README.md) queries the
narrower views (including `v_profit_and_loss`/`v_balance_sheet`) separately instead.

---

## 4.8 Analysis Layer — Financial Performance in SQL

The views produce the numbers. The analysis layer uses them to answer the questions a trust board or finance
director asks: it is plain SQL over Gold, so it builds and stores nothing. Each file in
[`data_pipeline/sql/financial_performance/`](../../../data_pipeline/sql/financial_performance/) takes one question and holds several named queries:

| File | Question | Main sources |
|------|----------------|--------------|
| [`01_financial_pressure.sql`](../../../data_pipeline/sql/financial_performance/01_financial_pressure.sql) | Where does the financial pressure sit, and is it getting worse? | `v_kpis`, plus impairments (`EXP0260`) from `fct_tac` |
| [`02_cost_drivers.sql`](../../../data_pipeline/sql/financial_performance/02_cost_drivers.sql) | Which cost lines drive the deficits? | `v_kpis`, `fct_tac` (`TAC02`, `TAC08`) + `dim_subcode` labels |
| [`03_peer_benchmarking.sql`](../../../data_pipeline/sql/financial_performance/03_peer_benchmarking.sql) | How does one trust compare with its peers? | `v_kpis`, `dim_trust`, `fct_tac` |
| [`04_sector_trends.sql`](../../../data_pipeline/sql/financial_performance/04_sector_trends.sql) | How have finances moved nationally, by sector and by region? | `v_kpis`, finance costs (`SCI0150`–`SCI0170`) from `fct_tac` |
| [`05_benchmarking.sql`](../../../data_pipeline/sql/financial_performance/05_benchmarking.sql) | Which kinds of trust do better, and which stand out? | `v_kpis`, income lines (`INC0330`, `INC1230A`, `INC1240A`) from `fct_tac` |

### 4.8.1 Why Some Queries Go Back to the Fact Table

`v_kpis` carries only the summary lines its KPIs need. When a question needs a line it doesn't carry, the
query pivots it straight out of `fct_tac` with the same `CASE WHEN sub_code = ...` idiom the views use
(section 4.7). This is the EAV design paying off: any SubCode is one `WHERE` clause away,
with no new view or load. For example, the trust's result before impairments in
`03_peer_benchmarking.sql`:

```sql
SELECT
    f.financial_year,
    ROUND(SUM(CASE WHEN f.sub_code IN ('SCI0100A', 'SCI0110A') THEN f.total_000s END) / 1000, 1) AS income_m,
    ROUND(SUM(CASE WHEN f.sub_code = 'SCI0140A' THEN f.total_000s END) / 1000, 1)               AS operating_result_m,
    ROUND(SUM(CASE WHEN f.sub_code = 'EXP0260'  THEN f.total_000s END) / 1000, 1)               AS impairments_m,
    ...
FROM nhs_silver.fct_tac f
WHERE f.org_code = @org_code
  AND f.sub_code IN ('SCI0100A', 'SCI0110A', 'SCI0140A', 'EXP0260')
GROUP BY f.financial_year
ORDER BY f.financial_year;
```

`SCI0140A` already has impairments deducted, so adding `EXP0260` back gives the result before them. In
2025/26, impairments made up more than half of the deficit at eight of the ten trusts with the largest ones.

### 4.8.2 Design Rules

- **No year or trust is typed in.** The latest year is `(SELECT MAX(financial_year) FROM nhs_silver.fct_tac)`
  and the trust is the `@org_code` session variable, so the files keep working when a new year is loaded.
- **`v_kpis`, not `v_trust_annual_scorecard`.** Both return the same trust-year rows, but the scorecard
  rebuilds a join over the whole fact table each time it is referenced, so it is several times slower.
- **Margins are income-weighted** (`SUM(surplus) / SUM(income)`), so a £2bn trust counts for more than a
  £50m one; a simple average across trusts is labelled as such.
- **Cost per WTE is a median.** Trusts that merged part-way through a year report part-year pay against
  average staff numbers, so `cost_per_wte_by_sector` compares sector medians.

### 4.8.3 Where to Read the Results

Each file is published as a notebook in [`financial_insights/financial_performance/`](../../../financial_insights/financial_performance/), generated
from the `.sql` file by [`data_pipeline/python/reporting/build_notebooks.py`](../../../data_pipeline/python/reporting/build_notebooks.py). Each query
appears as a question with its objective, technique, SQL and result, and each notebook ends with key
findings. How the files are organised and run is in the
[SQL Guide, section 7.0](../sql_database_guide/README.md#70-analysis-querying-gold); the techniques per
question are in the [analysis README](../../../financial_insights/README.md).

---

## 4.9 Stage ④ Summary

| Concept | Design Decision | Why |
|---------|------------------|-----|
| Scoped fact replacement plus UPSERT | Delete only the current `(financial_year, trust_type)` inside one transaction | Removes stale facts without touching the other source scopes |
| Order-independent `dim_trust` upsert | Year range widens with `LEAST`/`GREATEST`; attributes from the latest year | Files don't load chronologically; renamed trusts show their current name |
| Self-healing `dim_worksheet` | `INSERT IGNORE` before the join | The FK must never block a row for an under-seeded dimension — now a safety net, not a crutch |
| No FK from `fct_tac` to `dim_subcode` | A new or unlabelled SubCode is loaded, not rejected | NHS England can add codes each year; the schedule is still enforced through `dim_worksheet` |
| `MAX(CASE WHEN sub_code = ... )` pivot idiom | Every `v_*` view, including `v_profit_and_loss`/`v_balance_sheet` | Turns EAV rows into named columns without changing the fact table |
| `analytics_category` on `dim_subcode` | Tag once, every view benefits | Avoids hardcoded SubCode lists inside view SQL |
| Gold views fully-qualify Silver tables | `FROM nhs_silver.fct_tac`, not bare `fct_tac` | `nhs_gold` and `nhs_silver` are separate databases |
| Reconciliation tolerance | Flag absolute residuals above £1k | Allows sub-£1k source rounding while retaining material exceptions |
| Analysis queries read `v_kpis`, pivot extra lines from `fct_tac` | No new view per question | Any SubCode is available to analysis without changing the model |
| Latest year and trust taken from the data / a parameter | No year or ODS code in any query | The analysis keeps working when a new year is loaded |

---

## 4.10 Relevant Files

| File | What to Read |
|------|-------------|
| [data_pipeline/python/ingestion/load_tac_data.py](../../../data_pipeline/python/ingestion/load_tac_data.py) | `populate_dim_trust()`, `promote_to_fact()` |
| [SQL Guide](../sql_database_guide/README.md) | How the schema script builds Silver and Gold, the view deploy order, how a view runs |
| [data_pipeline/sql/schema/create_tables_mysql.sql](../../../data_pipeline/sql/schema/create_tables_mysql.sql) | Full dimension + fact DDL |
| [data_pipeline/sql/views/](../../../data_pipeline/sql/views/) | Standalone, canonical version of every `v_*` view |
| [data_pipeline/sql/financial_performance/](../../../data_pipeline/sql/financial_performance/) | The five financial performance files and their named queries |
| [financial_insights/financial_performance/](../../../financial_insights/financial_performance/) | Each analysis query with its result and key findings |
| [financial_insights/measures/kpi_definitions.md](../../../financial_insights/measures/kpi_definitions.md) | The formula behind each KPI |
| [financial_insights/measures/key_ratios.md](../../../financial_insights/measures/key_ratios.md) | Ratios from each financial statement, with their SQL |
| [data_guide/account_codes.md](../../../data_guide/account_codes.md) | Every SubCode the views use, with its sign |
| [data_pipeline/sql/CLAUDE.md](../../../data_pipeline/sql/CLAUDE.md) | Naming conventions, view standards, query style |
| [Data Guide, section 4](../../../data_guide/README.md#4-worksheetname-the-books-of-account) | Each book of account in accounting terms |
| [Project documentation, section 2.5](../../project_documentation.md#25-data-modelling--analytics-stage-4) | The purpose of this stage |
| [Project documentation, section 3.2](../../project_documentation.md#32-financial-findings-and-reconciliation) | The financial findings and the reconciliation to the published balances |

---

*Previous: [Stage ③ — Data Cleaning & Transformation](../03_data_cleaning_and_transformation/README.md)*
*Next: [Stage ⑤ — Data Preparation for Reporting](../05_data_preparation_for_reporting/README.md)*
