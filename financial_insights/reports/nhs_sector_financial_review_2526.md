# NHS Provider Sector Financial Review
## Financial Year 2025/26: Annual Outturn Analysis

**Prepared by:** Teslim Adeyanju
**Data source:** NHS England Trust Accounts Consolidation (TAC), 200 providers in 2025/26
**Currency:** £m or £bn as stated. Actuals only.
**Basis:** Operating result as reported by each trust (`SCI0140A`), unless stated. This is not NHS England's headline measure, which is shown separately in section 2.

---

## 1. Executive Summary

The sector has stabilised but has not returned to balance. Trusts reported a combined **operating deficit of £1,302m** in 2025/26, level with 2024/25 (£1,301m) and better than the £1,634m deficit of 2023/24.

1. **The underlying position is improving.** Before impairments, which are non-cash, 42 of 200 trusts were in deficit, down from 72 of 206 in 2023/24.
2. **Acute trusts have not recovered.** They lost £1,271m between them and 63.5% were in deficit, while ambulance, community and specialist trusts were in surplus as groups.
3. **Pay remains the main cost driver.** It accounts for 69% of the cost increase since 2021/22.

---

## 2. Five-Year Trend

| | 2021/22 | 2022/23 | 2023/24 | 2024/25 | 2025/26 |
|---|---:|---:|---:|---:|---:|
| Trusts in the data | 215 | 212 | 206 | 207 | 200 |
| Total income (£bn) | 115.6 | 124.4 | 129.2 | 141.1 | 145.8 |
| Total expenditure (£bn) | 113.9 | 124.2 | 130.8 | 142.5 | 147.1 |
| Operating surplus / (deficit) (£m) | 1,690 | 211 | (1,634) | (1,301) | (1,302) |
| Impairments (£m) | 700 | 1,061 | 2,121 | 2,644 | 2,685 |
| Operating result before impairments (£m) | 2,391 | 1,272 | 487 | 1,343 | 1,383 |
| Net surplus / (deficit) (£m) | 477 | (1,399) | (4,295) | (3,190) | (3,174) |
| Trusts in operating deficit | 38 | 87 | 124 | 113 | 103 |
| Trusts in deficit before impairments | 9 | 47 | 72 | 59 | 42 |
| EBITDA margin | 4.7% | 4.3% | 3.7% | 4.2% | 4.2% |

**NHS England's official measure** (all providers, before impairments and transfers): +£562m, −£457m, −£2,312m, −£553m and −£501m, with 74, 105, 136, 112 and 72 providers in deficit.

**Like for like.** The trusts in the data change each year. For the 197 trusts that reported in all five years, income and costs both grew 5.5% in 2025/26, and their EBITDA margin was 4.2%.

---

## 3. Costs and Workforce

Income rose £30.2bn between 2021/22 and 2025/26. Costs rose by more:

| Cost line | Increase (£bn) |
|---|---:|
| Staff costs | 22.9 |
| Drugs | 2.3 |
| Impairments (non-cash) | 2.0 |
| Depreciation and amortisation | 1.6 |
| All other operating costs | 4.4 |

- The trusts employed **1.43 million whole-time equivalent staff** in 2025/26, at a pay bill of £95.2bn.
- The median acute trust's cost per whole-time equivalent rose from £52.6k to £65.5k over four years. Part of the 2024/25 increase is a higher employer pension contribution paid centrally by NHS England, which appears as both income and cost.
- The median acute trust now spends 65.9% of income on pay, up from 62.8%.

---

## 4. Sector Comparison, 2025/26

| Sector | Trusts | In deficit | Operating result (£m) | EBITDA margin | Pay % of income |
|---|---:|---:|---:|---:|---:|
| Acute | 115 | 73 | (1,271) | 4.0% | 63.9% |
| Mental Health | 44 | 21 | (123) | 4.1% | 71.2% |
| Community | 16 | 5 | 12 | 5.1% | 73.7% |
| Ambulance | 10 | 2 | 18 | 5.7% | 75.5% |
| Specialist | 15 | 2 | 62 | 5.6% | 54.7% |

By region, the North West is under the most strain: 20 of its 30 trusts were in deficit, at a margin of −2.3%. London is the only region in surplus (+0.5%).

---

## 5. Limits of This Review

- **Five providers are missing from the 2025/26 data** because their audits were not finished: Birmingham Women's and Children's, Croydon Health Services, Humber Teaching, Northern Care Alliance and University Hospitals Birmingham.
- The figures show where pressure sits, not why.
- The operating result used here is not NHS England's official measure. The [reconciliation workpaper](nhs_financial_reconciliation.md#5-project-figures-against-the-official-accounts) links the two and agrees with the official balance to within £22 million in every year.

**Sources:** [NHS England TAC publications](https://www.england.nhs.uk/financial-accounting-and-reporting/nhs-providers-tac-data-publications/), [consolidated provider accounts 2024/25](https://www.england.nhs.uk/long-read/consolidated-nhs-provider-accounts-2024-25/) and [2025/26](https://www.gov.uk/government/publications/consolidated-nhs-provider-accounts-2025-to-2026) ([project copy](../../data_guide/official_accounts/README.md)). Every project figure comes from the queries in [`data_pipeline/sql/financial_performance/`](../../data_pipeline/sql/financial_performance/) or the `nhs_gold` views.
