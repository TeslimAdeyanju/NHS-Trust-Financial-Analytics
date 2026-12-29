---
markmap:
  initialExpandLevel: 2
  colorFreezeLevel: 2
---

# Stage 5: Data Preparation for Reporting

**Implementation:** Export of curated Gold analytical views as CSVs for Power BI.

> `data/processed/powerbi_export/` — populated by `data_pipeline/python/reporting/export_for_powerbi.py`, which
> queries the views and tables from [stage ④](../04_data_modelling_and_analytics/README.md) — connecting to `nhs_gold`,
> fully-qualifying `nhs_silver.dim_trust`/`nhs_silver.dim_subcode` for the joins that need them — and
> writes thirteen CSVs. This stage's only job is portability: turn a live database
> dependency into flat files any tool — Power BI, a reviewer with no MySQL access — can consume.

---

## 5.1 One Helper, Twelve Callers

Every export funnels through a single function:

```python
def export_query(engine, sql: str, filename: str, **params) -> int:
    df = pd.read_sql(text(sql), engine.connect(), params=params if params else None)
    out_path = OUT_DIR / filename
    df.to_csv(out_path, index=False, encoding="utf-8-sig")  # utf-8-sig for Excel compat
    log.info("  Exported %d rows → %s", len(df), filename)
    return len(df)
```

`main()` calls twelve `export_*(engine)` functions in sequence — `export_dimensions` (writes both
`dim_trust.csv` and `dim_financial_year.csv` in one call), `export_ie_summary`,
`export_expenditure_breakdown`, `export_workforce`, `export_kpis`, `export_income_detail`,
`export_expenditure_detail`, `export_profit_and_loss`, `export_balance_sheet`, `export_cash_flow`,
`export_statement_reconciliation`, `export_sector_benchmarks` — thirteen files total. Each function owns
one SQL query and one output file.

---

## 5.2 Two Details That Shape Every File

**The UTF-8 BOM.** `encoding="utf-8-sig"` on every `to_csv()` call prepends a byte-order mark. Without it,
Excel — and Power BI's CSV connector, which shares Excel's parser on Windows — misreads the `£` symbol in
column values. This bit me once during testing; it's now non-negotiable on every export in this file.

**`CAST(... AS DOUBLE)` in the SQL itself**, on every numeric column, rather than trusting pandas to
coerce MySQL's native `DECIMAL`:

```sql
SELECT
    org_code, organisation_name, sector, region, trust_type, financial_year,
    CAST(patient_care_income_000s AS DOUBLE) AS patient_care_income_000s,
    CAST(total_income_000s AS DOUBLE)         AS total_income_000s,
    CAST(operating_surplus_000s AS DOUBLE)    AS operating_surplus_000s,
    CAST(net_surplus_000s AS DOUBLE)          AS net_surplus_000s
FROM v_income_expenditure
ORDER BY financial_year, org_code
```

Reading an unwrapped `DECIMAL(18,5)` column back into pandas produces Python `Decimal` objects, which
write to CSV with inconsistent formatting. Casting to `DOUBLE` provides plain numeric values while
preserving the source's fractional £000 precision.

---

## 5.3 Two Files That Don't Come From a View

`export_income_detail()` and `export_expenditure_detail()` are the only two exports that query `fct_tac`
directly instead of a pre-aggregated `v_*` view — because a drilldown-by-line-item table is exactly the
one shape none of the summary views produce (including `v_profit_and_loss`/`v_balance_sheet`, which are
one row per trust per year, not one row per line item):

```sql
SELECT
    t.org_code, t.organisation_name, t.sector, t.trust_type,
    f.financial_year, f.sub_code,
    sc.description AS line_item, sc.analytics_category,
    CAST(f.total_000s AS DOUBLE) AS amount_000s
FROM nhs_silver.fct_tac f
JOIN nhs_silver.dim_trust   t  ON f.org_code = t.org_code
JOIN nhs_silver.dim_subcode sc ON f.sub_code = sc.sub_code
WHERE f.worksheet_name IN ('TAC06 Op Inc 1', 'TAC07 Op Inc 2')   -- income; TAC08 for expenditure
  AND f.main_code NOT LIKE '%PY%'
  AND sc.is_subtotal = 0                                         -- excludes summary rows
ORDER BY f.financial_year, t.org_code, f.sub_code
```

`sc.is_subtotal = 0` matters here specifically: without it, a Power BI visual summing this file would
double-count every trust's total alongside its own line items.

**The lines add up to the accounts.** For every trust and year, the lines in `expenditure_detail.csv` add up to total
operating expenditure (`EXP0390`). The validation script tests this each time, because a code with no label in
`dim_subcode` would drop out of the join and leave the file short.

**`income_detail.csv` lists patient income twice**, because the NHS form does: by type of service (`INC0` codes) and by who
paid (`INC1100` to `INC1200`). Each list adds up to the same total. Filter to one of them before adding up, and add the
other operating income lines (the remaining `INC1` codes and `OPO0010`) to reach total income.

## 5.4 One File That Breaks the £000s Convention on Purpose

`export_sector_benchmarks()` pre-aggregates `v_kpis` by `(financial_year, sector, trust_type)` in SQL —
counts, sums, and averages across every trust in a sector — and divides its money columns by 1,000 in the
query itself, so the CSV lands in **£millions**, not £000s:

```sql
ROUND(SUM(total_income_000s) / 1000, 0) AS total_income_m,
```

This is the one deliberate exception to the £000s rule established back in [stage ①](../01_data_sourcing/README.md):
sector-level sums in £000s run to eight figures and stop being readable on a benchmarking chart axis.

---

## 5.5 The Thirteen Files

| File | Source | Grain |
|------|--------|-------|
| `dim_trust.csv` | `nhs_silver.dim_trust` table | One row per trust |
| `dim_financial_year.csv` | `nhs_silver.dim_financial_year` table | One row per financial year seeded, including 2019/20 and 2020/21, which have no figures |
| `ie_summary.csv` | `v_income_expenditure` | One row per trust per year |
| `expenditure_breakdown.csv` | `v_expenditure_breakdown` | One row per trust per year |
| `workforce.csv` | `v_workforce` | One row per trust per year |
| `kpis.csv` | `v_kpis` | One row per trust per year |
| `income_detail.csv` | `nhs_silver.fct_tac` + `dim_subcode`, filtered | One row per trust per year per income SubCode |
| `expenditure_detail.csv` | `nhs_silver.fct_tac` + `dim_subcode`, filtered | One row per trust per year per expenditure SubCode |
| `profit_and_loss.csv` | `v_profit_and_loss` | One row per trust per year — full statutory P&L, ~27 lines pivoted into columns |
| `balance_sheet.csv` | `v_balance_sheet` | One row per trust per year — full statutory Balance Sheet, 40 `BAL*` lines pivoted into columns |
| `cash_flow.csv` | `v_cash_flow` | One row per trust per year — statutory cash movements and closing cash |
| `statement_reconciliation.csv` | `v_statement_reconciliation` | One row per trust per year — statement coverage and reconciliation residuals |
| `sector_benchmarks.csv` | `v_kpis`, aggregated | One row per financial year per sector per trust type |

### 5.5.1 The Columns in Each File

Seven files start with the same six columns: `org_code`, `organisation_name`, `sector`, `region`, `trust_type`, `financial_year`. The table lists what five of them add, and the two dimension
files in full. The other two, the full statements, are listed below it.

| File | Columns |
|------|---------|
| `dim_trust.csv` | `org_code`, `organisation_name`, `trust_type`, `sector`, `region`, `is_foundation`, `first_year_seen`, `last_year_seen` |
| `dim_financial_year.csv` | `financial_year`, `start_date`, `end_date`, `year_label_short`, `is_complete` |
| `ie_summary.csv` | `patient_care_income_000s`, `other_income_000s`, `total_income_000s`, `total_expenditure_000s`, `operating_surplus_000s`, `net_surplus_000s` |
| `expenditure_breakdown.csv` | `pay_000s`, `non_pay_000s`, `depreciation_amort_000s`, `drugs_cost_000s`, `staff_cost_000s`, `total_expenditure_000s` |
| `workforce.csv` | `total_staff_cost_000s`, `gross_staff_cost_000s`, `total_wte`, `medical_wte`, `nursing_wte`, `admin_estates_wte`, `scientific_tech_wte`, `avg_days_lost_per_wte` |
| `kpis.csv` | `total_income_000s`, `total_expenditure_000s`, `operating_surplus_000s`, `net_surplus_000s`, `pay_000s`, `drugs_cost_000s`, `depreciation_amort_000s`, `ebitda_000s`, `ebitda_margin_pct`, `pay_pct_income`, `cost_per_wte_000s`, `net_surplus_margin_pct`, `total_wte` |
| `cash_flow.csv` | `operating_cash_flow_000s`, `investing_cash_flow_000s`, `financing_cash_flow_000s`, `net_cash_change_000s`, `opening_cash_restated_000s`, `closing_cash_000s`, `absorption_cash_transfer_000s`, `authorisation_cash_transfer_000s`, `new_ft_opening_cash_000s` |

Three files have a slightly different start:

- **`income_detail.csv` and `expenditure_detail.csv`** leave out `region` and add `sub_code`, `line_item`, `analytics_category`, `amount_000s`.
- **`statement_reconciliation.csv`** leaves out `trust_type` and adds `has_soci`, `has_sofp`, `has_socf`, `soci_operating_residual_000s`, `sofp_equity_residual_000s`, `socf_cash_movement_residual_000s`, `cash_overdrafts_000s`, `cash_cross_statement_residual_000s`.
- **`sector_benchmarks.csv`** has no trust columns: `financial_year`, `sector`, `trust_type`, `provider_count`, `total_income_m`, `total_expenditure_m`, `total_op_surplus_m`, `avg_ebitda_margin_pct`, `avg_pay_pct_income`, `avg_net_surplus_margin_pct`, `deficit_count`, `surplus_count`.

The two full statements carry one column per line of the published form:

<details>
<summary><code>profit_and_loss.csv</code></summary>

`patient_care_income_000s`, `other_operating_income_000s`, `operating_expenses_000s`, `operating_surplus_000s`, `finance_income_000s`, `finance_expense_000s`, `pdc_dividend_expense_000s`, `net_finance_costs_000s`, `other_gains_losses_000s`, `share_of_associates_jv_000s`, `gains_losses_transfers_absorption_000s`, `corporation_tax_expense_000s`, `surplus_continuing_operations_000s`, `surplus_discontinued_operations_000s`, `surplus_for_year_000s`, `oci_impairments_000s`, `oci_revaluations_000s`, `oci_share_ci_associates_jv_000s`, `oci_fv_gains_equity_instruments_000s`, `oci_other_gains_losses_000s`, `oci_pension_remeasurement_000s`, `oci_gain_loss_transfers_absorption_000s`, `oci_other_reserve_movements_000s`, `oci_fv_gains_financial_assets_000s`, `oci_recycling_gains_disposal_000s`, `oci_foreign_exchange_gains_000s`, `total_comprehensive_income_000s`

</details>

<details>
<summary><code>balance_sheet.csv</code></summary>

`intangible_assets_000s`, `property_plant_equipment_000s`, `right_of_use_assets_000s`, `investment_property_000s`, `investments_jv_associates_000s`, `other_investments_nca_000s`, `receivables_nca_000s`, `other_assets_nca_000s`, `total_non_current_assets_000s`, `inventories_000s`, `receivables_ca_000s`, `other_investments_ca_000s`, `other_assets_ca_000s`, `assets_held_for_sale_000s`, `cash_and_cash_equivalents_000s`, `total_current_assets_000s`, `payables_cl_000s`, `borrowings_cl_000s`, `other_financial_liabilities_cl_000s`, `provisions_cl_000s`, `other_liabilities_cl_000s`, `liabilities_disposal_groups_000s`, `total_current_liabilities_000s`, `total_assets_less_current_liabilities_000s`, `payables_ncl_000s`, `borrowings_ncl_000s`, `other_financial_liabilities_ncl_000s`, `provisions_ncl_000s`, `other_liabilities_ncl_000s`, `total_non_current_liabilities_000s`, `total_assets_employed_000s`, `public_dividend_capital_000s`, `revaluation_reserve_000s`, `fv_through_oci_reserve_000s`, `other_reserves_000s`, `merger_reserve_000s`, `income_expenditure_reserve_000s`, `non_controlling_interest_000s`, `charitable_fund_reserves_000s`, `total_equity_000s`

</details>

What each line means in accounting terms is in the Data Guide:
[main financial statements](../../../data_guide/financial_statements/1_main_financial_statements.md),
[income](../../../data_guide/financial_statements/2_income.md), and
[expenditure and staff](../../../data_guide/financial_statements/3_expenditure_and_staff.md).

The enrichment script writes a separate nine-file set to `data/processed/transformed/`. This separation
is intentional: transformed KPI flags, income mix and year-on-year measures must not be overwritten by
the canonical Power BI export process.

---

## 5.6 Stage ⑤ Summary

| Concept | Design Decision | Why |
|---------|------------------|-----|
| One `export_query()` helper | Every export funnels through it | One place to get encoding/logging right, once |
| `utf-8-sig` on every file | BOM-prefixed UTF-8 | Excel/Power BI's CSV connector misreads `£` without it |
| `CAST(... AS DOUBLE)` on numeric columns | Done in SQL, not pandas | Preserves fractional £000 values and avoids `Decimal` formatting noise |
| Two detail exports query `fct_tac` directly | No summary view produces line-item grain | `is_subtotal = 0` prevents double-counting on import |
| `sector_benchmarks.csv` is in £m, not £000s | Divided by 1,000 in the SQL | Sector-level £000s sums are unreadable on a chart axis |
| Separate `transformed/` output | Enrichment never writes over `powerbi_export/` | Prevents script order from silently changing reporting schemas |

---

## 5.7 Relevant Files

| File | What to Read |
|------|-------------|
| [data_pipeline/python/reporting/export_for_powerbi.py](../../../data_pipeline/python/reporting/export_for_powerbi.py) | Full script — `export_query()` plus all twelve `export_*()` functions |
| [Stage ⑥, section 6.2](../06_data_visualisation_and_insights/README.md#62-model-relationships) | How the files relate once imported, with the Power BI model diagram |
| [Project documentation, section 2.6](../../project_documentation.md#26-data-preparation-for-reporting-stage-5) | The purpose of this stage |

---

*Previous: [Stage ④ — Data Modelling & Analytics](../04_data_modelling_and_analytics/README.md)*
*Next: [Stage ⑥ — Data Visualisation & Insights](../06_data_visualisation_and_insights/README.md)*
