# Notes on private finance, pensions and financial instruments

Four specialist books: hospitals paid for through private finance, local pension schemes, and how financial assets and debts are measured.

## Contents

1. **[Private finance schemes on the balance sheet (TAC24 On-SoFP PFI)](#private-finance-schemes-on-the-balance-sheet-tac24-on-sofp-pfi)**
   - [What it is](#what-tac24-on-sofp-pfi-is) | [What it contains](#what-tac24-on-sofp-pfi-contains)
   - [Account codes](#tac24-on-sofp-pfi-account-codes)
     - [Ledger 1: On-SoFP PFI, LIFT or other service concession arrangement obligations](#ledger-1-on-sofp-pfi-lift-or-other-service-concession-arrangement-obligations)
     - [Ledger 2: Total future payments committed in respect of PFI, LIFT or other service concession arrangements (includes but may not be limited to total future unitary payments)](#ledger-2-total-future-payments-committed-in-respect-of-pfi-lift-or-other-service-concession-arrangements-includes-but-may-not-be-limited-to-total-future-unitary-payments)
     - [Ledger 4: Number of on-SoFP PFI and LIFT schemes and other service concession schemes](#ledger-4-number-of-on-sofp-pfi-and-lift-schemes-and-other-service-concession-schemes)
     - [Ledger 5: Analysis of amounts payable to service concession operator](#ledger-5-analysis-of-amounts-payable-to-service-concession-operator)
2. **[Private finance schemes off the balance sheet (TAC25 Off-SoFP PFI)](#private-finance-schemes-off-the-balance-sheet-tac25-off-sofp-pfi)**
   - [What it is](#what-tac25-off-sofp-pfi-is) | [What it contains](#what-tac25-off-sofp-pfi-contains)
   - [Account codes](#tac25-off-sofp-pfi-account-codes)
     - [Ledger 1: Off-SoFP PFI and LIFT commitments](#ledger-1-off-sofp-pfi-and-lift-commitments)
     - [Ledger 2: Number of off-SoFP PFI and LIFT schemes arrangements](#ledger-2-number-of-off-sofp-pfi-and-lift-schemes-arrangements)
3. **[Defined benefit pension schemes (TAC26 Pension)](#defined-benefit-pension-schemes-tac26-pension)**
   - [What it is](#what-tac26-pension-is) | [What it contains](#what-tac26-pension-contains)
   - [Account codes](#tac26-pension-account-codes)
     - [Ledger 1: Changes in the benefit obligation and fair value of plan assets during the year for the amounts recognised on the SoFP](#ledger-1-changes-in-the-benefit-obligation-and-fair-value-of-plan-assets-during-the-year-for-the-amounts-recognised-on-the-sofp)
     - [Ledger 2: Reconciliation of the present value of the defined benefit obligation and the present value of the plan assets to the assets and liabilities recognised on the SoFP](#ledger-2-reconciliation-of-the-present-value-of-the-defined-benefit-obligation-and-the-present-value-of-the-plan-assets-to-the-assets-and-liabilities-recognised-on-the-sofp)
     - [Ledger 3: Amounts recognised in the SoCI](#ledger-3-amounts-recognised-in-the-soci)
4. **[Financial instruments (TAC27 Fin Inst)](#financial-instruments-tac27-fin-inst)**
   - [What it is](#what-tac27-fin-inst-is) | [What it contains](#what-tac27-fin-inst-contains)
   - [Account codes](#tac27-fin-inst-account-codes)
     - [Ledger 1: Carrying value and fair value of financial assets](#ledger-1-carrying-value-and-fair-value-of-financial-assets)
     - [Ledger 3: Carrying value and fair value of financial liabilities](#ledger-3-carrying-value-and-fair-value-of-financial-liabilities)
     - [Ledger 5: Maturity of financial liabilities](#ledger-5-maturity-of-financial-liabilities)
     - [Ledger 6: Fair value of financial assets and liabilities](#ledger-6-fair-value-of-financial-assets-and-liabilities)

---

# Private finance schemes on the balance sheet (TAC24 On-SoFP PFI)

## What TAC24 On-SoFP PFI is

Under the **Private Finance Initiative** (PFI), a private company builds and maintains a hospital and the trust pays for it over about 25 to 35 years. **LIFT** is a similar scheme for smaller community buildings. The annual charge is called the **unitary payment**, and it covers interest, repayment of the debt and services such as maintenance. This book covers schemes that count as the trust's own asset and debt. SoFP is the Statement of Financial Position, so "on-SoFP" means on the balance sheet.

## What TAC24 On-SoFP PFI contains

Four ledgers, 27 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: On-SoFP PFI, LIFT or other service concession arrangement obligations](#ledger-1-on-sofp-pfi-lift-or-other-service-concession-arrangement-obligations) | What is still owed for the schemes, when it falls due and how much of it is future interest. | 9 | `PFI` |
| [Ledger 2: Total future payments committed in respect of PFI, LIFT or other service concession arrangements (includes but may not be limited to total future unitary payments)](#ledger-2-total-future-payments-committed-in-respect-of-pfi-lift-or-other-service-concession-arrangements-includes-but-may-not-be-limited-to-total-future-unitary-payments) | Everything the trust has committed to pay, including services as well as debt. | 4 | `PFI` |
| [Ledger 4: Number of on-SoFP PFI and LIFT schemes and other service concession schemes](#ledger-4-number-of-on-sofp-pfi-and-lift-schemes-and-other-service-concession-schemes) | How many schemes the trust has. | 1 | `CAP` |
| [Ledger 5: Analysis of amounts payable to service concession operator](#ledger-5-analysis-of-amounts-payable-to-service-concession-operator) | Splits the annual charge into interest, repayment of debt, services and maintenance. | 13 | `CAP`, `PFI` |

## TAC24 On-SoFP PFI account codes

### Ledger 1: On-SoFP PFI, LIFT or other service concession arrangement obligations

What is still owed for the schemes, when it falls due and how much of it is future interest.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A24CY01` | Total |
| `A24CY02` | PFI schemes |
| `A24CY03` | LIFT schemes |
| `A24CY04` | Other service concessions |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `PFI0010` | Gross PFI, LIFT or other service concession SoFP obligation | + |
| | **Of which liabilities are due** | |
| `PFI0020` | Not later than one year | + |
| `PFI0030` | Later than one year and not later than five years | + |
| `PFI0040` | Later than five years. | + |
| | **Other lines** | |
| `PFI0050` | Finance charges allocated to future periods | - |
| `PFI0060` | Net PFI, LIFT or other service concession SoFP obligation | + |
| `PFI0070` | Not later than one year | + |
| `PFI0080` | Later than one year and not later than five years | + |
| `PFI0090` | Later than five years. | + |

### Ledger 2: Total future payments committed in respect of PFI, LIFT or other service concession arrangements (includes but may not be limited to total future unitary payments)

Everything the trust has committed to pay, including services as well as debt. This is much larger than ledger 1.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A24CY01` | Total |
| `A24CY02` | PFI schemes |
| `A24CY03` | LIFT schemes |
| `A24CY04` | Other service concessions |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `PFI0100` | Total future payments committed in respect of PFI, LIFT or other service concession arrangements | + |
| | **Of which due** | |
| `PFI0110` | Not later than one year | + |
| `PFI0120` | Later than one year and not later than five years | + |
| `PFI0130` | Later than five years. | + |

### Ledger 4: Number of on-SoFP PFI and LIFT schemes and other service concession schemes

How many schemes the trust has. This is a count, not an amount.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A24CY01` | Total (number) |
| `A24CY02` | PFI schemes (number) |
| `A24CY03` | LIFT schemes (number) |
| `A24CY04` | Other service concessions (number) |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `CAP2530` | Number of schemes that the trust has (accounted for on-SoFP) as at 31 March 2026 | + |

### Ledger 5: Analysis of amounts payable to service concession operator

Splits the annual charge into interest, repayment of debt, services and maintenance.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A24CY01` | Total |
| `A24CY02` | PFI schemes |
| `A24CY03` | LIFT schemes |
| `A24CY04` | Other service concessions |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `CAP2660` | Unitary payment payable to service concession operator (total of all schemes) | + |
| | **(This should be the amount payable to the operator - any PFI support income recognised should NOT be netted off): Consisting of** | |
| `CAP2610` | Interest charge | + |
| `CAP2600` | Repayment of balance sheet obligation | + |
| `CAP2590` | Service element (and other charges to operating expenditure excluding revenue lifecycle) | + |
| `CAP2620` | Capital lifecycle maintenance | + |
| `CAP2630` | Revenue lifecycle maintenance | + |
| `CAP2640` | Contingent rent (should be nil on an IFRS 16 basis) | + |
| `CAP2646` | Addition to lifecycle prepayment - capital | + |
| `CAP2647` | Addition to lifecycle prepayment - revenue | + |
| | **Other amounts paid to operator under the service concession contract but not part of the unitary payment** | |
| `CAP2680` | Amounts charged to revenue | + |
| `CAP2690` | Amounts capitalised | + |
| | **Other lines** | |
| `CAP2700` | Total amount paid to service concession operator | + |
| `PFI0190` | PFI support income recognised in other operating income | + |

[Back to contents](#contents)

---

# Private finance schemes off the balance sheet (TAC25 Off-SoFP PFI)

## What TAC25 Off-SoFP PFI is

This covers private finance schemes the trust does not control for accounting purposes. The payments are commitments, but no asset or debt is recorded.

## What TAC25 Off-SoFP PFI contains

Two ledgers, 6 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Off-SoFP PFI and LIFT commitments](#ledger-1-off-sofp-pfi-and-lift-commitments) | What the trust is committed to pay in future periods, and the amount charged to running costs this year. | 5 | `PFI` |
| [Ledger 2: Number of off-SoFP PFI and LIFT schemes arrangements](#ledger-2-number-of-off-sofp-pfi-and-lift-schemes-arrangements) | How many schemes the trust has. | 1 | `PFI` |

## TAC25 Off-SoFP PFI account codes

### Ledger 1: Off-SoFP PFI and LIFT commitments

What the trust is committed to pay in future periods, and the amount charged to running costs this year.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A25CY01` | Total |
| `A25CY02` | PFI schemes |
| `A25CY03` | LIFT schemes |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `PFI1000` | Not later than one year | + |
| `PFI1010` | Later than one year and not later than five years | + |
| `PFI1020` | Later than five years. | + |
| `PFI1030` | Total | + |
| `PFI1040` | Total charge to operating expenditure for off-SoFP schemes | + |

### Ledger 2: Number of off-SoFP PFI and LIFT schemes arrangements

How many schemes the trust has. This is a count, not an amount.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A25CY01` | Total (number) |
| `A25CY02` | PFI schemes (number) |
| `A25CY03` | LIFT schemes (number) |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `PFI1050` | Number of schemes that the trust has (accounted for off-SoFP) as at 31 March 2026 | + |

[Back to contents](#contents)

---

# Defined benefit pension schemes (TAC26 Pension)

## What TAC26 Pension is

Most NHS staff belong to the national NHS Pension Scheme, which individual trusts account for as if it were a defined contribution scheme, so it does **not** appear here. This book is only for trusts with staff in other schemes, typically local government pensions. Many trusts have nothing in it.

## What TAC26 Pension contains

Three ledgers, 42 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Changes in the benefit obligation and fair value of plan assets during the year for the amounts recognised on the SoFP](#ledger-1-changes-in-the-benefit-obligation-and-fair-value-of-plan-assets-during-the-year-for-the-amounts-recognised-on-the-sofp) | Follows the pension obligation and the scheme's assets from opening to closing balance, ending with the surplus or deficit. | 32 | `PEN` |
| [Ledger 2: Reconciliation of the present value of the defined benefit obligation and the present value of the plan assets to the assets and liabilities recognised on the SoFP](#ledger-2-reconciliation-of-the-present-value-of-the-defined-benefit-obligation-and-the-present-value-of-the-plan-assets-to-the-assets-and-liabilities-recognised-on-the-sofp) | Shows how the obligation and the assets net down to the amount on the balance sheet. | 5 | `PEN` |
| [Ledger 3: Amounts recognised in the SoCI](#ledger-3-amounts-recognised-in-the-soci) | The pension cost charged for the year. | 5 | `PEN` |

## TAC26 Pension account codes

### Ledger 1: Changes in the benefit obligation and fair value of plan assets during the year for the amounts recognised on the SoFP

Follows the pension obligation and the scheme's assets from opening to closing balance, ending with the surplus or deficit.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `PEN0010` | Present value of the defined benefit obligation at 1 April | - |
| `PEN0020` | Prior period adjustment | +/- |
| `PEN0030` | Present value of the defined benefit obligation at 1 April | - |
| `PEN0040` | At start of period for new FTs | - |
| `PEN0050` | Transfers by absorption | +/- |
| `PEN0060` | Current service cost | - |
| `PEN0070` | Interest cost | - |
| `PEN0080` | Contribution by plan participants | - |
| | **Remeasurement of the net defined benefit (liability) / asset** | |
| `PEN0090` | Actuarial gains/(losses) | +/- |
| | **Other lines** | |
| `PEN0100` | Benefits paid | + |
| `PEN0110` | Past service costs |  |
| `PEN0120` | Business combinations (transfers in/out) | +/- |
| `PEN0130` | Curtailments and settlements | + |
| `PEN0140` | Transferred to NHS foundation trust upon authorisation as FT | + |
| `PEN0150` | Present value of the defined benefit obligation at 31 March | - |
| `PEN0160` | Plan assets at fair value at 1 April | + |
| `PEN0170` | Prior period adjustment | +/- |
| `PEN0180` | Present value of plan assets at 1 April | + |
| `PEN0190` | At start of period for new FTs | + |
| `PEN0200` | Transfers by absorption | +/- |
| `PEN0210` | Interest income | + |
| | **Remeasurement of the net defined benefit (liability) / asset** | |
| `PEN0220` | Return on plan assets (excludes any amounts already included in interest income above) | + |
| `PEN0230` | Actuarial gains/(losses) | +/- |
| `PEN0240` | Changes in the effect of limiting a net defined benefit asset to the asset ceiling (excluding amounts included in interest income/expense) | +/- |
| | **Other lines** | |
| `PEN0250` | Contributions by the employer | + |
| `PEN0260` | Contributions by the plan participants | + |
| `PEN0270` | Benefits paid | - |
| `PEN0280` | Business combinations (transfers in/out) | +/- |
| `PEN0290` | Settlements | - |
| `PEN0300` | Transferred to NHS foundation trust upon authorisation as FT | - |
| `PEN0310` | Plan assets at fair value at 31 March | + |
| `PEN0320` | Plan surplus/(deficit) at 31 March | +/- |

### Ledger 2: Reconciliation of the present value of the defined benefit obligation and the present value of the plan assets to the assets and liabilities recognised on the SoFP

Shows how the obligation and the assets net down to the amount on the balance sheet.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `PEN0330` | Present value of the defined benefit obligation | - |
| `PEN0340` | Plan assets at fair value | + |
| `PEN0370` | Net defined benefit (obligation)/asset recognised in the SoFP at 31 March | +/- |
| `PEN0372` | Fair value of any reimbursement right recognised as a separate asset on the SoFP | + |
| `PEN0375` | Total net (liability)/asset after the impact of reimbursement rights as at 31 March |  |

### Ledger 3: Amounts recognised in the SoCI

The pension cost charged for the year.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `PEN0380` | Current service cost | +/- |
| `PEN0390` | Interest expense / income | +/- |
| `PEN0400` | Past service cost | +/- |
| `PEN0410` | Gains / (losses) on curtailment and settlement | +/- |
| `PEN0420` | Total net (charge)/gain recognised in SoCI |  |

[Back to contents](#contents)

---

# Financial instruments (TAC27 Fin Inst)

## What TAC27 Fin Inst is

This takes receivables, cash, payables and borrowings that already appear in other books and sorts them by how they are measured: at amortised cost or at fair value. It is a disclosure required by accounting standards and adds no new income or cost.

## What TAC27 Fin Inst contains

Four ledgers, 36 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Carrying value and fair value of financial assets](#ledger-1-carrying-value-and-fair-value-of-financial-assets) | Receivables, cash and investments, with a column for each measurement method. | 6 | `FI` |
| [Ledger 3: Carrying value and fair value of financial liabilities](#ledger-3-carrying-value-and-fair-value-of-financial-liabilities) | Loans, leases, private finance and payables, with a column for each measurement method. | 10 | `FI` |
| [Ledger 5: Maturity of financial liabilities](#ledger-5-maturity-of-financial-liabilities) | Amounts due within one year, in one to five years, and later. | 4 | `FI` |
| [Ledger 6: Fair value of financial assets and liabilities](#ledger-6-fair-value-of-financial-assets-and-liabilities) | Compares the value in the accounts with the estimated market value. | 16 | `FI` |

## TAC27 Fin Inst account codes

### Ledger 1: Carrying value and fair value of financial assets

Receivables, cash and investments, with a column for each measurement method.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A27CY01` | Total carrying value |
| `A27CY01A` | Financial assets at amortised cost |
| `A27CY01B` | Financial assets at fair value through I&E |
| `A27CY01D` | Financial assets at fair value through OCI |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Financial assets per the SoFP** | |
| `FI0020` | Receivables (excluding non financial assets) - with DHSC group bodies | + |
| `FI0030` | Receivables (excluding non financial assets) - with other bodies | + |
| `FI0040` | Other investments / financial assets | + |
| `FI0050` | Cash and cash equivalents | + |
| `FI0055` | Consolidated NHS Charitable fund financial assets | + |
| `FI0060` | Total as at 31 March 2026 | + |

The prior year figures are in ledger 2, with the same lines.

### Ledger 3: Carrying value and fair value of financial liabilities

Loans, leases, private finance and payables, with a column for each measurement method.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A27CY01` | Total |
| `A27CY01F` | Financial liabilities at amortised cost |
| `A27CY01G` | Financial liabilities at fair value through I&E |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Financial liabilities per the SoFP** | |
| `FI0081` | DHSC loans | + |
| `FI0082` | Other borrowings excluding lease and PFI liabilities | + |
| `FI0090` | Obligations under leases | + |
| `FI0100` | Obligations under PFI, LIFT and other service concession contracts | + |
| `FI0110` | Trade and other payables (excluding non financial liabilities) - with DHSC group bodies | + |
| `FI0120` | Trade and other payables (excluding non financial liabilities) - with other bodies | + |
| `FI0130` | Other financial liabilities | + |
| `FI0140` | IAS 37 provisions which are financial liabilities | + |
| `FI0145` | Consolidated NHS charitable fund financial liabilities | + |
| `FI0150` | Total as at 31 March 2026 | + |

The prior year figures are in ledger 4, with the same lines.

### Ledger 5: Maturity of financial liabilities

Amounts due within one year, in one to five years, and later. It is a view of liquidity risk.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Financial liabilities fall due in** | |
| `FI0160` | In one year or less | + |
| `FI0170` | In more than one year but not more than five years | + |
| `FI0190` | In more than five years | + |
| `FI0200` | Total financial liabilities | + |

### Ledger 6: Fair value of financial assets and liabilities

Compares the value in the accounts with the estimated market value.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A27CY14` | Book value |
| `A27CY15` | Fair value |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Assets** | |
| `FI0220` | Receivables (excluding non financial assets) - with NHS and DHSC bodies | + |
| `FI0230` | Receivables (excluding non financial assets) - with other bodies | + |
| `FI0240` | Other investments / financial assets | + |
| `FI0250` | Cash and cash equivalents | + |
| `FI0255` | Consolidated NHS Charitable fund financial assets | + |
| `FI0260` | Total assets | + |
| | **Liabilities** | |
| `FI0275` | DHSC loans | + |
| `FI0280` | Other borrowings excluding lease and PFI liabilities | + |
| `FI0290` | Obligations under leases | + |
| `FI0300` | Obligations under PFI, LIFT and other service concession contracts | + |
| `FI0310` | Trade and other payables (excluding non financial liabilities) - with NHS and DHSC bodies | + |
| `FI0320` | Trade and other payables (excluding non financial liabilities) - with other bodies | + |
| `FI0330` | Other financial liabilities | + |
| `FI0340` | IAS 37 provisions which are financial liabilities | + |
| `FI0345` | Consolidated NHS charitable fund financial liabilities | + |
| `FI0350` | Total liabilities | + |

[Back to contents](#contents)

---

Previous: [Notes on what the trust owes](6_what_the_trust_owes.md) | [Data guide](../README.md) | [Account codes](../account_codes.md) | Next: [Other disclosures](8_other_disclosures.md)
