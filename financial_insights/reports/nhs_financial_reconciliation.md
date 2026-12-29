# NHS Provider Financial Reconciliation: 2021/22 to 2025/26

**Status:** Source audit and three-statement validation completed. The official measure has been rebuilt from the TAC data and agrees with the published balance to within £22 million in every year (section 5).

**Prepared:** 28 October 2026; updated 21 November 2026, 28 December 2026 (official figures for 2024/25 and 2025/26 added; closing-cash test re-run on all five years) and 29 December 2026 (bridge completed against the [2025/26 consolidated accounts](../../data_guide/official_accounts/README.md))

**Scope:** NHS trusts and NHS foundation trusts. All monetary amounts below are £ million unless noted.

## 1. Purpose and Conclusion

The portfolio's previous headline of an operating surplus of £1.6bn in 2021/22 and operating deficit of £1.6bn in 2023/24 was based on project-generated measures and cannot be compared directly with NHS England's consolidated **surplus / (deficit) before impairments and transfers**. These are different measures and may also differ in reporting population, consolidations and adjustments.

The official benchmark is:

| Financial year | Official balance before impairments and transfers (£m) | Providers in deficit (official basis) | Total providers | % in deficit |
| --- | ---: | ---: | ---: | ---: |
| 2021/22 | +562 | 74 | 215 | 34.4% |
| 2022/23 | −457 | 105 | 212 | 49.5% |
| 2023/24 | −2,312 | 136 | 211 | 64.5% |
| 2024/25 | −553 | 112 | 210 | 53.3% |
| 2025/26 | −501 | 72 | 205 | 35.1% |

**Source:** NHS England, consolidated provider accounts for [2021/22](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2021-to-2022), [2022/23](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2022-to-2023), [2023/24](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2023-to-2024), [2024/25](https://www.england.nhs.uk/long-read/consolidated-nhs-provider-accounts-2024-25/) and [2025/26](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2025-to-2026). The counts use the specific official definition *before impairments, transfers and consolidation of charitable funds*, which is not interchangeable with negative operating surplus.

## 2. Diagnostic Comparison with Historical Project Figures

The values in this first table come from the previous project README and accompanying financial review. **They are not freshly reproduced from TAC data.**

| Year | Historical project operating surplus/(deficit), £m | NHS England official balance, £m | Arithmetic difference: project less official, £m | Project deficit trusts | Official deficit trusts |
| --- | ---: | ---: | ---: | ---: | ---: |
| 2021/22 | +1,600 | +562 | +1,038 | 37 of 211 | 74 of 215 |
| 2022/23 | +148 | −457 | +605 | 85 of 207 | 105 of 212 |
| 2023/24 | −1,600 | −2,312 | +712 | 124 of 206 | 136 of 211 |

The current pipeline reproduces the operating result from TAC data for all five years (`SCI0140A`, from query B in section 6):

| Year | Project operating surplus/(deficit), £m | NHS England official balance, £m | Arithmetic difference: project less official, £m | Project deficit trusts | Official deficit trusts |
| --- | ---: | ---: | ---: | ---: | ---: |
| 2021/22 | +1,690 | +562 | +1,128 | 38 of 215 | 74 of 215 |
| 2022/23 | +211 | −457 | +668 | 87 of 212 | 105 of 212 |
| 2023/24 | −1,634 | −2,312 | +678 | 124 of 206 | 136 of 211 |
| 2024/25 | −1,301 | −553 | −748 | 113 of 207 | 112 of 210 |
| 2025/26 | −1,302 | −501 | −801 | 103 of 200 | 72 of 205 |

**Do not interpret these differences as unexplained accounting errors or recognised reconciling items.** They subtract different accounting measures. The project result is after impairments but before finance costs; the official balance is before impairments but after finance costs. Section 5 puts both on the same basis.

## 3. NHS England's Own Bridge

The consolidated accounts reconcile the results by type of trust (the segmental analysis) to the published balance.
The 2025/26 and 2024/25 columns are from [page 71 of the 2025/26 accounts](../../data_guide/official_accounts/consolidated_nhs_provider_accounts_2025_26.pdf) (£m):

| Item | 2022/23 | 2024/25 | 2025/26 |
| --- | ---: | ---: | ---: |
| Operating surplus per segmental analysis | +1,273 | +1,389 | +1,451 |
| Trading between trusts removed | −12 | −7 | −14 |
| Charitable funds added | −1 | −18 | −18 |
| Operating surplus before impairments and transfers | **+1,260** | **+1,364** | **+1,419** |
| Net finance costs | −1,757 | −1,933 | −1,969 |
| Other items | +40 | +16 | +49 |
| Surplus/(deficit) before impairments and transfers | **−457** | **−553** | **−501** |
| Impairments and transfers | −1,058 | −2,664 | −2,719 |
| Surplus/(deficit) for the year | **−1,515** | **−3,217** | **−3,220** |

An operating surplus and an overall deficit are therefore both true for the same year. Trusts cover their running costs
before impairments, then finance costs turn the surplus into a deficit.

The 2023/24 NHS England accounts report that application of IFRS 16 liability measurement principles to PFI and other service-concession liabilities increased the reported deficit by **£1,094m** and increased the count of deficit providers; absent that change, NHS England states **119** rather than 136 would have reported deficits. This is an accounting comparability issue, **not** evidence that £1,094m can simply be removed from every local project measure.

Primary official documents: [2022/23 accounts](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2022-to-2023), [2023/24 accounts](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2023-to-2024) and [2025/26 accounts](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2025-to-2026).

## 4. What the Code Audit Found

1. `data_pipeline/sql/views/v_income_expenditure.sql` extracts `SCI0140A` into `operating_surplus_000s`, and separately extracts `SCI0240` into `net_surplus_000s`. It also constructs income from `SCI0100A + SCI0110A` and expenditure using `ABS(SCI0125A)`.
2. `data_pipeline/sql/views/v_kpis.sql` defines `is_deficit = 1` whenever **operating** surplus is negative. That is *not* NHS England's official deficit-before-impairments-and-transfers classification.
3. `data_pipeline/sql/views/v_trust_annual_scorecard.sql` repeats the operating-based `is_deficit` classification. The national trend SQL sums this flag, creating incomparable published provider counts.
4. `v_kpis` filters `ie.total_income_000s > 0`. This excludes records from the portfolio population and may change the count independently of organisational mergers and source coverage.
5. `MAX(CASE WHEN ...)` pivots require unique fact keys. The fresh load confirmed zero duplicate full-source rows and zero proposed fact-key collisions across all ten workbooks.
6. `data_pipeline/python/ingestion/load_tac_data.py` classifies CY/PY from MainCode and now resolves providers through deterministic normalised keys plus six reviewed aliases. The fresh run found zero ambiguous, duplicate or unmatched provider mappings.
7. Database scripts now require an environment-supplied password. Any password exposed by earlier history should still be rotated.
8. `v_kpis.sql` now applies parentheses consistently around the EBITDA numerator. Its RAG thresholds remain illustrative project bands rather than NHS regulatory ratings.

These observations originated from repository review. Re-run the pipeline and validation after any change to confirm they still hold.

### 4.1 Closing-Cash Exceptions: Explained by Bank Overdrafts

**Conclusion:** the six SoFP-to-SoCF closing-cash exceptions (four in the first three years, two since) are not data or pipeline errors. In every
case the difference is the trust's bank overdraft, which the two statements treat differently by
design. Once overdrafts are added back, no trust-year in the dataset has a closing-cash difference above
the £1,000 tolerance.

**Why the two figures differ.** The Statement of Financial Position (SoFP, `BAL1240`) reports cash and
cash equivalents gross, with any bank overdraft shown separately within borrowings. The Statement of Cash
Flows (SoCF, `SCF0355`) reports cash and cash equivalents *net* of overdrafts that are repayable on demand
and form part of cash management, as IAS 7 requires. TAC's own cash note, `TAC19 CCE`, records the bridge
explicitly:

> Total cash and cash equivalents as in SoFP (`CCE0130`)
> \+ Bank overdrafts (`CCE0140`) + Drawdown in committed facility (`CCE0150`)
> = Total cash and cash equivalents as in SoCF (`CCE0160`)

The project's original check (`cash_cross_statement_residual_000s` in `v_statement_reconciliation`)
compared `BAL1240` with `SCF0355` directly, without the overdraft step, so any trust with an overdraft
showed a residual equal to that overdraft. It has since been corrected (below).

**The six exceptions** (£000):

| Provider/year | SoFP cash (`BAL1240`) | Bank overdraft (`CCE0140`) | SoFP cash after overdraft | SoCF closing cash (`SCF0355`) | Original residual | Residual after bridge (now reported) |
|---|---:|---:|---:|---:|---:|---:|
| Cambridge University Hospitals NHS Foundation Trust — 2021/22 | 224,151 | −135 | 224,016 | 224,016.35 | 134.65 | −0.35 |
| Royal Cornwall Hospitals NHS Trust — 2022/23 | 24,620 | −3 | 24,617 | 24,617 | 3.00 | 0.00 |
| Royal Cornwall Hospitals NHS Trust — 2023/24 | 16,868 | −5 | 16,863 | 16,863 | 5.00 | 0.00 |
| Tees, Esk and Wear Valleys NHS Foundation Trust — 2023/24 | 60,198 | −270 | 59,928 | 59,928.01 | 269.99 | −0.01 |
| Royal Cornwall Hospitals NHS Trust — 2024/25 | 30,378 | −7 | 30,371 | 30,371 | 7.00 | 0.00 |
| Royal Cornwall Hospitals NHS Trust — 2025/26 | 35,422 | −8 | 35,414 | 35,414 | 8.00 | 0.00 |

In words: Tees, Esk and Wear Valleys had an overdraft of £270,000 at 31 March 2024, Cambridge
University Hospitals one of £135,000 at 31 March 2022, and Royal Cornwall Hospitals overdrafts of £3,000,
£5,000, £7,000 and £8,000 at 31 March 2023, 2024, 2025 and 2026. The remaining differences of about £348 and £6 are rounding: the SoCF
lines for the first two trusts carry fractional £000 values while the SoFP and cash note are in whole
thousands.

**Population-wide test.** The bridge was applied to all 1,040 trust-years, not only these six:

| Test (all 1,040 trust-years) | Result |
|---|---:|
| Trust-years with SoFP and SoCF cash both present | 1,040 |
| Trust-years reporting a bank overdraft (`CCE0140` ≠ 0) | 7 |
| Trust-years drawing on a committed facility (`CCE0150` ≠ 0) | 0 |
| Exceptions above £1,000 — original check (`BAL1240 − SCF0355`) | 6 |
| Exceptions above £1,000 — after adding overdraft and facility lines | **0** |
| Largest absolute difference after the bridge | £926 (0.92561 in £000) |

The seventh overdraft — Royal Cornwall Hospitals, 2021/22, £1,000 — produced a residual of exactly £1,000,
which the original check passed because its tolerance is "more than £1,000".

**A trap in the cash note.** `TAC19 CCE` has two value columns, `A19CY01` and `A19CY02`. In 202
trust-years (mostly foundation trusts) the trust reported its cash across both, so `A19CY01` alone
disagrees with the SoCF; the two columns summed agree in every case. Any query using the note must sum
both columns. No overdraft or facility amount appears in `A19CY02` in this dataset, but a corrected check
should still sum both.

**Correction applied.** The closing-cash residual in
`data_pipeline/sql/views/v_statement_reconciliation.sql` now adds the overdraft and committed-facility lines from
`TAC19 CCE` (both columns, exposed as `cash_overdrafts_000s`) before comparing with `SCF0355`:

```sql
-- NULL if any input, or the whole TAC19 note, is missing; otherwise SoFP cash + overdrafts - SoCF cash
CASE WHEN b.cash_and_cash_equivalents_000s IS NULL OR c.closing_cash_000s IS NULL OR n.org_code IS NULL THEN NULL
ELSE b.cash_and_cash_equivalents_000s + n.cash_overdrafts_000s - c.closing_cash_000s END
  AS cash_cross_statement_residual_000s
```

With the correction deployed, the SoFP-to-SoCF closing-cash check passes on the correct basis. Check
`data/processed/validation_report.csv` after each rebuild for the current result.

**Reproduce:**

```sql
WITH c AS (
  SELECT org_code, financial_year,
         MAX(CASE WHEN sub_code = 'BAL1240' THEN total_000s END)                     AS sofp_cash,
         MAX(CASE WHEN sub_code = 'SCF0355' THEN total_000s END)                     AS socf_cash,
         SUM(CASE WHEN sub_code IN ('CCE0140', 'CCE0150') THEN total_000s END)       AS overdrafts
  FROM nhs_silver.fct_tac
  WHERE sub_code IN ('BAL1240', 'SCF0355', 'CCE0140', 'CCE0150')
  GROUP BY org_code, financial_year
)
SELECT org_code, financial_year, sofp_cash, overdrafts, socf_cash,
       sofp_cash - socf_cash                AS residual_now,
       sofp_cash + overdrafts - socf_cash   AS residual_after_bridge
FROM c
WHERE ABS(sofp_cash - socf_cash) > 1 OR ABS(sofp_cash + overdrafts - socf_cash) > 1
ORDER BY ABS(sofp_cash - socf_cash) DESC;
```

## 5. Project Figures against the Official Accounts

### 5.1 The Official Measure Rebuilt from the TAC Data

NHS England's measure can be rebuilt for each trust. Start with the operating result, add back impairments, then
include finance costs and other items (query D in section 6). All amounts are £m and may not add exactly because of rounding.

| Line | 2021/22 | 2022/23 | 2023/24 | 2024/25 | 2025/26 |
| --- | ---: | ---: | ---: | ---: | ---: |
| Operating result (`SCI0140A`) | +1,690 | +211 | −1,634 | −1,301 | −1,302 |
| Add back net impairments (`IMP0045`) | +700 | +1,061 | +2,121 | +2,644 | +2,685 |
| Net finance costs (`SCI0180`) | −1,794 | −1,737 | −2,743 | −1,896 | −1,913 |
| Other items, excluding transfers (`SCI0210`) | −22 | +18 | −33 | +10 | +41 |
| **Project: before impairments and transfers** | **+575** | **−447** | **−2,290** | **−544** | **−489** |
| **Official published balance** | **+562** | **−457** | **−2,312** | **−553** | **−501** |
| Difference | +13 | +10 | +22 | +9 | +12 |
| **Project: trusts in deficit** | **74 of 215** | **105 of 212** | **134 of 206** | **111 of 207** | **71 of 200** |
| **Official: trusts in deficit** | **74 of 215** | **105 of 212** | **136 of 211** | **112 of 210** | **72 of 205** |

**The project reproduces the official balance to within £22 million every year.** The deficit counts are identical in the two
years when every trust is in the data, and at most two apart in the other three. As in the official count, a trust's
charitable funds are left out when deciding whether it is in deficit.

The small differences have two known sources. The project adds up individual trusts without removing trading between them, and
the last three years are missing the trusts listed in 5.3. The files do not hold NHS England's consolidation
entries, so the remaining amount is reported, not split further.

By type of trust, the 2025/26 deficit counts are 61 acute trusts (official 62), 6 mental health, 2 specialist,
2 community and no ambulance trusts (all the same as the official count).

### 5.2 The Main Lines, 2025/26

The accounts give totals for the five trusts missing from the project data on page 102. Adding them back closes the gap:

| Line (£m) | Project, 200 trusts | Five missing trusts | Total | Official, 205 trusts |
| --- | ---: | ---: | ---: | ---: |
| Operating income | 145,787 | 6,531 | 152,318 | 152,383 |
| Property, plant and equipment | 60,679 | 2,421 | 63,100 | 63,152 |
| Net assets | 48,545 | 1,473 | 50,018 | 50,008 |

Official operating income here is before trading between trusts is removed: £152,351 million plus £32 million of charitable
funds. After removing £4,345 million of trading, the published figure is £148,038 million. The project's income and
expenditure totals include that trading, so they should not be quoted as sector totals.

For the other lines the accounts do not give the missing trusts separately. The project should be a little lower than the official
figure, and it is:

| Line (£m) | Project, 200 trusts | Official, 205 trusts | Report |
| --- | ---: | ---: | --- |
| Finance income | 511 | 534 | Page 44 |
| Finance expense | 1,328 | 1,382 | Page 44 |
| PDC dividend | 1,096 | 1,121 | Page 44 |
| Deficit for the year | 3,174 | 3,220 | Page 44 |
| Impairments charged to the operating result | 2,685 | 2,719 | Page 44 |
| Impairments charged to reserves | 1,358 | 1,362 | Page 44 |
| Cash | 9,987 | 10,331 | Page 45 |
| Borrowings | 20,580 | 21,104 | Page 45 |
| Provisions | 1,179 | 1,241 | Page 45 |
| Public dividend capital received | 5,810 | 5,909 | Page 46 |
| Drug costs | 11,675 | 12,181 | Page 75 |
| Clinical negligence premium | 2,844 | 2,985 | Page 75 |
| Average staff numbers (whole-time equivalent) | 1,427,914 | 1,488,840 | Page 76 |

### 5.3 The Missing Trusts

The project trusts plus the missing ones equal the official number of providers in every year: 206 plus 5 is 211 in 2023/24,
207 plus 3 is 210 in 2024/25, and 200 plus 5 is 205 in 2025/26.

| Year | Missing from the TAC files |
| --- | --- |
| 2023/24 | Barking, Havering and Redbridge; Birmingham Women's and Children's; Croydon Health Services; East London; Humber Teaching |
| 2024/25 | Birmingham Women's and Children's; Croydon Health Services; University Hospitals Birmingham |
| 2025/26 | Birmingham Women's and Children's; Croydon Health Services; Humber Teaching; Northern Care Alliance; University Hospitals Birmingham |

The five 2025/26 trusts are the same five that NHS England consolidated on unaudited figures, because their audits were not
finished (pages 22 and 23).

## 6. Reproducible Diagnostic SQL (Read-Only)

Run the queries below against your populated MySQL environment. Queries A to C are TAC summaries, **not** the official consolidated benchmark. Query D rebuilds the official measure.

```sql
-- A. Coverage and missing values for each reporting year
SELECT financial_year,
       COUNT(DISTINCT org_code) AS trusts,
       COUNT(*) AS records,
       SUM(operating_surplus_000s IS NULL) AS missing_operating,
       SUM(net_surplus_000s IS NULL) AS missing_net
FROM nhs_gold.v_income_expenditure
GROUP BY financial_year ORDER BY financial_year;

-- B. Keep operating and statutory net measures separate
SELECT financial_year,
       COUNT(DISTINCT org_code) AS included_trusts,
       ROUND(SUM(operating_surplus_000s)/1000, 1) AS operating_m,
       ROUND(SUM(net_surplus_000s)/1000, 1) AS net_m,
       SUM(operating_surplus_000s < 0) AS operating_deficit_trusts,
       SUM(net_surplus_000s < 0) AS net_deficit_trusts
FROM nhs_gold.v_income_expenditure
GROUP BY financial_year ORDER BY financial_year;

-- C. Detect duplicate TAC keys requiring investigation
SELECT financial_year, org_code, worksheet_name, sub_code,
       COUNT(*) AS rows_per_key
FROM nhs_silver.fct_tac
WHERE worksheet_name = 'TAC02 SoCI'
  AND sub_code IN ('SCI0140A','SCI0240')
GROUP BY financial_year, org_code, worksheet_name, sub_code
HAVING COUNT(*) > 1
ORDER BY rows_per_key DESC;

-- D. Rebuild NHS England's measure: surplus/(deficit) before impairments and transfers.
--    Each trust is worked out first, so the deficit count is on the official basis.
WITH trust_year AS (
  SELECT org_code, financial_year,
         SUM(CASE WHEN worksheet_name = 'TAC02 SoCI' AND sub_code = 'SCI0240' THEN total_000s ELSE 0 END) AS net_result,
         SUM(CASE WHEN worksheet_name = 'TAC02 SoCI' AND sub_code = 'SCI0210' THEN total_000s ELSE 0 END) AS transfers,
         -- IMP0045 is a cost shown as a positive figure, so adding it back removes the impairment
         SUM(CASE WHEN worksheet_name = 'TAC12 Impairment' AND sub_code = 'IMP0045'
                   AND main_code = 'A12CY01' THEN total_000s ELSE 0 END) AS impairments,
         -- Charitable funds column of the statement of changes in equity: result plus consolidation adjustment
         SUM(CASE WHEN worksheet_name = 'TAC04 SOCIE' AND main_code = 'A04CY02'
                   AND sub_code IN ('SCE0050', 'SCE0255') THEN total_000s ELSE 0 END) AS charity
  FROM nhs_silver.fct_tac
  GROUP BY org_code, financial_year
)
SELECT financial_year,
       COUNT(*) AS trusts,
       ROUND(SUM(net_result - transfers + impairments) / 1000) AS before_impairments_transfers_m,
       -- the official count leaves out charitable funds; the official balance includes them
       SUM(net_result - transfers + impairments - charity < 0) AS trusts_in_deficit
FROM trust_year
GROUP BY financial_year ORDER BY financial_year;
```

Query C intentionally surfaces duplicates for review: do not automatically delete them without distinguishing legitimate data dimensions.

## 7. Required Completion Criteria

- [x] Load and checksum the ten annual TAC spreadsheets for the five financial years; source URLs and publication metadata remain documented separately.
- [x] Confirm the exact NHS provider population per year (section 5.3).
- [x] Confirm `SCI0140A`, `SCI0240` and other relevant TAC definitions and their sign conventions.
- [x] Re-run ingestion and verify `CY` selection, duplicate keys, organisational mappings and missing statement measures.
- [x] Export per-provider, per-year SoCI, SoFP, SoCF and statement-reconciliation components.
- [x] Explain the six SoFP-to-SoCF closing-cash exceptions (bank overdrafts; see section 4.1).
- [x] Apply the overdraft bridge to `v_statement_reconciliation` so the closing-cash check passes on the correct basis.
- [x] Obtain the official consolidation, inter-provider and charitable adjustments for 2024/25 and 2025/26 (section 3).
- [ ] Obtain the same adjustments for 2021/22 and 2023/24.
- [ ] Explain every material variance and year-on-year accounting-policy difference.
- [x] Rebuild the deficit count on the **same** official measure and provider population (section 5.1).
- [ ] Add the official-basis result and deficit flag to the Gold views, beside the operating-based `is_deficit`.
- [ ] Then update the Power BI dashboard to show both measures.

## 8. Evidence Classification

**Verified:** Official NHS England benchmark figures and the published bridges in section 3; the official measure and deficit counts rebuilt from TAC data (section 5); the code-level mapping and classification logic described above; the cause of all six SoFP-to-SoCF closing-cash exceptions (bank overdrafts), tested across all 1,040 trust-years; the project operating results in the second table of section 2, reproduced from TAC data.

**Previously reported, not reproduced:** Project `+£1.6bn / +£148m / −£1.6bn` operating values, project trust counts and project income/expenditure table.

**Not possible to verify from the TAC files:** NHS England's individual consolidation entries, and the results of the trusts missing from the files. These make up the remaining difference of £9 million to £22 million a year.

This is a working paper, not a signed-off reconciliation.
