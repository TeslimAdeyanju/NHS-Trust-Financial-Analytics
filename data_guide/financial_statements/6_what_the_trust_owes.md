# Notes on what the trust owes

The three books behind the liability side of the balance sheet: creditors, debt, and costs that are expected but not yet certain.

## Contents

1. [Payables and other liabilities (TAC20 Payables)](#payables-and-other-liabilities-tac20-payables)
2. [Borrowings (TAC21 Borrowings)](#borrowings-tac21-borrowings)
3. [Provisions and contingent liabilities (TAC22 Provisions)](#provisions-and-contingent-liabilities-tac22-provisions)

Each book is explained in the same order: what it is, what it contains, what the figures show and its account codes.

---

# Payables and other liabilities (TAC20 Payables)

## What TAC20 Payables is

This is the creditors note. **Accruals** are costs incurred but not yet invoiced. **Capital payables** are unpaid bills for buildings and equipment. **Other liabilities** are mainly deferred income, which is money received before the work was done. The insurance ledger was added in 2025/26, when IFRS 17 came into effect in this data.

## What TAC20 Payables contains

Five ledgers, 71 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Trade and other payables](#ledger-1-trade-and-other-payables) | Lists trade creditors, accruals, tax and unpaid capital bills, split between those due within a year and later. | 27 | `PAY` |
| [Ledger 2: Early retirements in other payables above](#ledger-2-early-retirements-in-other-payables-above) | The amount owed to buy out early retirement costs, and the number of cases. | 2 | `PAY` |
| [Ledger 4: Other liabilities](#ledger-4-other-liabilities) | Mostly deferred income: money received before the trust has done the work. | 20 | `PAY` |
| [Ledger 5: Reconciliation of movements in insurance contract liabilities / assets](#ledger-5-reconciliation-of-movements-in-insurance-contract-liabilities--assets) | Follows the liability on contracts treated as insurance under IFRS 17, from opening to closing balance. | 16 | `PAY` |
| [Ledger 7: Other financial liabilities](#ledger-7-other-financial-liabilities) | Derivatives and other unusual financial debts. | 6 | `PAY` |

## What the TAC20 Payables figures show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The main ledger lists what the trust owes, split between amounts due **within a year** and **later**. The other ledgers cover deferred income and a few rare items.

**Current payables.** These are due within a year:

- Accruals (`PAY0030`) are costs incurred but not yet invoiced, and the largest line.
- Trade payables (`PAY0010`) are supplier invoices waiting to be paid.
- Capital payables (`PAY0020`) are unpaid bills for buildings and equipment.
- Social security (`PAY0050`), pension contributions (`PAY0085`) and other taxes (`PAY0070`) are mostly payroll deductions to be handed over.

The total is `PAY0120`, which is `BAL1260` on the balance sheet, where it is negative.

**Non-current payables.** The same list repeats for amounts due after a year. Few trusts have any, and the total is `PAY0200`.

**Owed to the NHS.** Two lines repeat the part owed to NHS and Department of Health and Social Care bodies: current (`PAY0210`) and non-current (`PAY0220`). In 2025/26 it was about a tenth of current payables. Do not add them to the total.

**Early retirements.** Ledger 2 shows the cost of buying out early retirements (`PAY0230`), which is already inside other payables, and the number of cases (`PAY0240`).

**Other liabilities.** Ledger 4 is mostly deferred income (`PAY0340`): money received before the trust has done the work. It becomes income later. The total is `PAY0425`.

**Insurance contracts and other financial liabilities.** Ledger 5 follows insurance contract liabilities under IFRS 17, and no trust had any in 2025/26. Ledger 7 covers derivatives and similar debts, which are very rare.

## TAC20 Payables account codes

### Ledger 1: Trade and other payables

Lists trade creditors, accruals, tax and unpaid capital bills, split between those due within a year and later. It also shows how much is owed to other NHS bodies.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Current** | |
| `PAY0010` | Trade payables | + |
| `PAY0020` | Capital payables (including capital accruals) | + |
| `PAY0030` | Accruals (revenue costs only) | + |
| `PAY0035` | Annual leave accrual | + |
| `PAY0040` | Receipts in advance (including payments on account) | + |
| `PAY0041` | PFI lifecycle replacement received in advance | + |
| `PAY0050` | Social security costs | + |
| `PAY0060` | VAT payables | + |
| `PAY0070` | Other taxes payable | + |
| `PAY0080` | PDC dividend payable | + |
| `PAY0085` | Pension contributions payable | + |
| `PAY0110` | Other payables | + |
| `PAY0115` | NHS charitable funds: trade and other payables | + |
| `PAY0120` | Total current trade and other payables | + |
| | **Non-Current** | |
| `PAY0130` | Trade payables | + |
| `PAY0140` | Capital payables (including capital accruals) | + |
| `PAY0150` | Accruals (revenue costs only) | + |
| `PAY0160` | Receipts in advance (including payments on account) | + |
| `PAY0161` | PFI lifecycle replacement received in advance | + |
| `PAY0170` | VAT payables | + |
| `PAY0180` | Other taxes payable | + |
| `PAY0190` | Other payables | + |
| `PAY0195` | NHS charitable funds: trade and other payables | + |
| `PAY0200` | Total non-current trade and other payables | + |
| | **Other lines** | |
| `PAY0205` | Total trade and other payables | + |
| | **Of which payable to NHS and DHSC group bodies** | |
| `PAY0210` | Current | + |
| `PAY0220` | Non-current | + |

### Ledger 2: Early retirements in other payables above

The amount owed to buy out early retirement costs, and the number of cases.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A20CY14` | amount |
| `A20CY15` | amount (number) |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `PAY0230` | To buy out the liability for early retirements over 5 years | + |
| `PAY0240` | Number of cases | + |

### Ledger 4: Other liabilities

Mostly deferred income: money received before the trust has done the work.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Current** | |
| `PAY0340` | Deferred income: contract liability (IFRS 15) | + |
| `PAY0345` | Deferred grants | + |
| `PAY0350` | PFI: deferred income / credits | + |
| `PAY0360` | Lease incentives (relating to low value / short term leases only) | + |
| `PAY0362` | Deferred income: other (non-IFRS 15) | + |
| `PAY0363` | Insurance contract liabilities | + |
| `PAY0364` | Reinsurance contract liabilities | + |
| `PAY0365` | NHS charitable funds: other liabilities | + |
| `PAY0370` | Total other current liabilities | + |
| | **Non-current** | |
| `PAY0380` | Deferred income: contract liability (IFRS 15) | + |
| `PAY0385` | Deferred grants | + |
| `PAY0390` | PFI: deferred income / credits | + |
| `PAY0400` | Lease incentives (relating to low value / short term leases only) | + |
| `PAY0405` | Deferred income: other (non-IFRS 15) | + |
| `PAY0407` | Insurance contract liabilities | + |
| `PAY0408` | Reinsurance contract liabilities | + |
| `PAY0415` | NHS charitable funds: other liabilities | + |
| `PAY0410` | Net defined benefit pension scheme liability | + |
| `PAY0420` | Total other non-current liabilities | + |
| | **Other lines** | |
| `PAY0425` | Total other liabilities | + |

### Ledger 5: Reconciliation of movements in insurance contract liabilities / assets

Follows the liability on contracts treated as insurance under IFRS 17, from opening to closing balance. No trust had figures in it in 2025/26.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A20CY01` | Total net insurance contract liabilities |
| `A20CY20` | Liability for remaining coverage (excl loss component) |
| `A20CY21` | Loss component |
| `A20CY22` | Liability for incurred claims |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `PAY0500` | Net balance on insurance contracts at 1 April - brought forward | + |
| `PAY0510` | Implementation of IFRS 17 at 1 April 2024 transition date | + |
| `PAY0520` | Net balance on insurance contracts at 1 April - restated | + |
| `PAY0530` | At start of period for new FTs | + |
| | **Cash flows** | |
| `PAY0540` | Premiums received | + |
| `PAY0550` | Claims and other insurance service expenses paid, including repayment of investment components | - |
| `PAY0560` | Insurance acquisition cash flows | - |
| | **Changes through the I&E** | |
| `PAY0570` | Insurance revenue recognised | - |
| `PAY0580` | Incurred claims and other insurance service expenses | + |
| `PAY0590` | Amortisation of insurance acquisition cash flows | + |
| `PAY0600` | Losses and reversals of losses on onerous contracts | +/- |
| `PAY0620` | Net finance expenses from insurance contracts | +/- |
| | **Other balance sheet movements** | |
| `PAY0630` | Transfer by absorption | +/- |
| `PAY0640` | Investment components becoming repayable | +/- |
| `PAY0650` | Transfer to FT upon authorisation | - |
| `PAY0690` | Net balance on insurance contracts at 31 March | + |

### Ledger 7: Other financial liabilities

Derivatives and other unusual financial debts. Few trusts have any.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Current** | |
| `PAY0430` | Derivatives and embedded derivatives held at 'fair value through income and expenditure' | + |
| `PAY0440` | Other financial liabilities | + |
| `PAY0450` | Total | + |
| | **Non-current** | |
| `PAY0460` | Derivatives and embedded derivatives held at 'fair value through income and expenditure' | + |
| `PAY0470` | Other financial liabilities | + |
| `PAY0480` | Total | + |

[Back to contents](#contents)

---

# Borrowings (TAC21 Borrowings)

## What TAC21 Borrowings is

This shows the trust's debt: loans from the Department of Health and Social Care, lease liabilities and private finance schemes. Ledger 1 gives the balances. The others show when lease payments fall due and how the debt moved in the year.

## What TAC21 Borrowings contains

Four ledgers, 61 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Borrowings](#ledger-1-borrowings) | Lists loans, leases and private finance debt, split between amounts due within a year and later. | 18 | `SFP`, `BOR` |
| [Ledger 2: Lease liabilities - maturity analysis](#ledger-2-lease-liabilities---maturity-analysis) | Future lease payments by period, less the interest within them. | 8 | `BOR` |
| [Ledger 4: Movements in the carrying value of lease liabilities](#ledger-4-movements-in-the-carrying-value-of-lease-liabilities) | How the lease debt changed, through new leases, interest and payments. | 19 | `BOR` |
| [Ledger 6: Reconciliation of liabilities arising from financing activities](#ledger-6-reconciliation-of-liabilities-arising-from-financing-activities) | The same kind of movement for loans, leases and private finance together, separating cash payments from changes that involve no cash. | 16 | `BOR` |

## What the TAC21 Borrowings figures show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The first ledger gives the balance owed, split between amounts due **within a year** and **later**. The other ledgers show when lease payments fall due and how the debt moved.

**What is owed.** Each kind of debt has a current and a non-current code:

- Private finance schemes (`SFP0580` and `SFP0650`) are the largest debt, although fewer than half of trusts have one.
- Lease liabilities (`SFP0590` and `SFP0660`) are second, and every trust has some.
- Capital loans from the Department of Health and Social Care (`SFP0600` and `SFP0670`) are third.
- Other loans (`SFP0630` and `SFP0700`) are small.

The totals are `SFP0640` for current and `SFP0710` for non-current. They are `BAL1270` and `BAL1350` on the balance sheet, where they are negative.

**When lease payments fall due.** Ledger 2 lists the payments due within one year (`BOR0302`), in one to five years (`BOR0303`) and later (`BOR0304`). Taking off future interest (`BOR0305`) gives the lease debt today (`BOR0310`).

**How lease debt moved.** Ledger 4 runs from the opening balance (`BOR0440A`) to the closing balance (`BOR0580`):

- New leases (`BOR0510A`) and remeasurements (`BOR0515A`) increase the debt.
- Interest (`BOR0530`) is added, then paid (`BOR0480`).
- Repayments of principal (`BOR0470`) reduce the debt.

In 2025/26 repayments were higher than new leases and remeasurements together, so lease debt fell.

**How all debt moved.** Ledger 6 does the same for loans, leases and private finance together, with one column for each. It separates cash payments from changes that involve no cash, such as the remeasurement of private finance debt when prices rise (`BOR0517`). That line pushed the debt up in 2025/26, although repayments took it down by more.

## TAC21 Borrowings account codes

### Ledger 1: Borrowings

Lists loans, leases and private finance debt, split between amounts due within a year and later.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Current** | |
| `SFP0570A` | Bank overdrafts - Government Banking Service | + |
| `SFP0570B` | Bank overdrafts - Commercial | + |
| `BOR0010` | NHS charitable funds: bank overdraft | + |
| `SFP0670C` | Drawdown in committed facility (non-DHSC) | + |
| | **Loans from the Department of Health and Social Care** | |
| `SFP0600` | Capital loans | + |
| `SFP0610` | Revenue support / working capital loans | + |
| | **Other current borrowings** | |
| `SFP0630` | Other loans (non-DHSC) | + |
| `SFP0590` | Lease liabilities | + |
| `SFP0580` | Obligations under PFI, LIFT or other service concession contracts (excl lifecycle) | + |
| `BOR0020` | NHS charitable funds: other current borrowings | + |
| `SFP0640` | Total current borrowings | + |
| | **Non-current: Loans from the Department of Health and Social Care** | |
| `SFP0670` | Capital loans | + |
| `SFP0680` | Revenue support / working capital loans | + |
| | **Other non-current borrowings** | |
| `SFP0700` | Other loans (non-DHSC) | + |
| `SFP0660` | Lease liabilities | + |
| `SFP0650` | Obligations under PFI, LIFT or other service concession contracts (excl lifecycle) | + |
| `BOR0030` | NHS charitable funds: other non-current borrowings | + |
| `SFP0710` | Total non-current borrowings | + |

### Ledger 2: Lease liabilities - maturity analysis

Future lease payments by period, less the interest within them.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Undiscounted future lease payments payable in** | |
| `BOR0302` | Not later than one year | + |
| `BOR0303` | Later than one year and not later than five years | + |
| `BOR0304` | Later than five years. | + |
| | **Other lines** | |
| `BOR0301` | Total gross future lease payments | + |
| `BOR0305` | Finance charges allocated to future periods | - |
| `BOR0310` | Net lease liabilities | + |
| | **Of which** | |
| `BOR0340` | Leased from other NHS providers | + |
| `BOR0345` | Leased from other DHSC group bodies | + |

The prior year figures are in ledger 3, with the same lines.

### Ledger 4: Movements in the carrying value of lease liabilities

How the lease debt changed, through new leases, interest and payments.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `BOR0440A` | Carrying value at 1 April 2025 - brought forward | + |
| | **Cash movements** | |
| `BOR0470` | Financing cash flows - principal | - |
| `BOR0480` | Financing cash flows - interest | - |
| | **Non-cash movements** | |
| `BOR0490` | At start of period for new FTs | + |
| `BOR0500` | Transfers by absorption | + |
| `BOR0510A` | Lease additions (recognition of a right of use asset) | + |
| `BOR0510B` | Lease additions (not recognised as RoU asset due to simultaneous sublease being created) - intra-government subleases | + |
| `BOR0510C` | Lease additions (not recognised as RoU asset due to simultaneous sublease being created) - external to government subleases | + |
| `BOR0515A` | Lease liability remeasurements (recognised in right of use asset) | +/- |
| `BOR0515B` | Lease liability remeasurements (relating to finance subleased asset - recognised in net investment in the sublease: ie sublease receivable) | +/- |
| `BOR0515C` | Lease liability remeasurements (relating to finance subleased asset - recognised in expenditure) | +/- |
| `BOR0530` | Interest charge arising in year (application of effective interest rate) | + |
| `BOR0555` | Termination of lease | - |
| `BOR0520` | Business combinations (not absorption transfers) | + |
| `BOR0560` | Transfer to FT upon authorisation | - |
| `BOR0565` | Remeasurements - retranslation gains / (losses) on foreign operations | +/- |
| `BOR0566` | Lease liability remeasurements (taken to I&E where NBV of asset is nil) | - |
| `BOR0570` | Other changes | +/- |
| `BOR0580` | Lease liabilities as at 31 March 2026 | + |

The prior year figures are in ledger 5, which uses the same lines and adds these:

| SubCode | Account | Sign |
|---|---|:---:|
| `BOR0450` | Prior period adjustment | +/- |
| `BOR0460` | Carrying value at 1 April 2024 - restated | + |

### Ledger 6: Reconciliation of liabilities arising from financing activities

The same kind of movement for loans, leases and private finance together, separating cash payments from changes that involve no cash.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A21CY01` | Total liabilities from financing activities |
| `A21CY14` | DHSC loans |
| `A21CY15` | Other loans |
| `A21CY19A` | Lease liabilities |
| `A21CY20` | PFI, LIFT and other service concession obligations |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `BOR0440` | Carrying value at 1 April 2025 - brought forward | + |
| | **Cash movements** | |
| `BOR0470` | Financing cash flows - principal | +/- |
| `BOR0480` | Financing cash flows - interest (for liabilities measured at amortised cost) - excludes contingent rent for PFI | - |
| | **Non-cash movements** | |
| `BOR0490` | At start of period for new FTs | + |
| `BOR0500` | Transfers by absorption | +/- |
| `BOR0510` | Additions | + |
| `BOR0515` | Lease liability remeasurements | +/- |
| `BOR0517` | Remeasurement of PFI / other service concession liability resulting from change in index or rate (taken to financing costs) | +/- |
| `BOR0520` | Business combinations (not absorption transfers) | +/- |
| `BOR0530` | Interest charge arising in year (application of effective interest rate) | + |
| `BOR0540` | Change in effective interest rate | +/- |
| `BOR0550` | Changes in fair values | +/- |
| `BOR0555` | Early termination | - |
| `BOR0560` | Transfer to FT upon authorisation | - |
| `BOR0570` | Other changes | +/- |
| `BOR0580` | Carrying value at 31 March 2026 | + |

The prior year figures are in ledger 7, which uses the same lines and adds these:

| SubCode | Account | Sign |
|---|---|:---:|
| `BOR0450` | Prior period adjustment | +/- |
| `BOR0460` | Carrying value at 1 April 2024 - restated | + |

[Back to contents](#contents)

---

# Provisions and contingent liabilities (TAC22 Provisions)

## What TAC22 Provisions is

A provision is an estimate for something the trust expects to pay, such as a legal claim or redundancy. A **contingent liability** is only possible, so it is disclosed but not charged. **Clinical negligence liabilities** (`PRO0160`) are held by NHS Resolution on the trust's behalf and are **not** in the trust's own balance sheet, although the figure can be very large.

## What TAC22 Provisions contains

Four ledgers, 38 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Provisions for liabilities and charges](#ledger-1-provisions-for-liabilities-and-charges) | Closing balances by type, such as legal claims, pensions and redundancy, split between current and non-current. | 11 | `PRO` |
| [Ledger 2: Movements in provisions for liabilities and charges](#ledger-2-movements-in-provisions-for-liabilities-and-charges) | New provisions, amounts paid and amounts no longer needed, with one column for each type. | 18 | `SCI`, `PRO` |
| [Ledger 6: Clinical negligence liabilities](#ledger-6-clinical-negligence-liabilities) | One figure, held by NHS Resolution for the trust. | 1 | `PRO` |
| [Ledger 7: Contingent (liabilities) / assets](#ledger-7-contingent-liabilities--assets) | Contingent items: costs or gains that depend on something uncertain. | 8 | `PRO` |

## What the TAC22 Provisions figures show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The first two ledgers cover provisions, which **are** in the accounts. The last two cover claims that are **not**: clinical negligence held by NHS Resolution, and contingent items.

**Provisions by type.** Ledger 1 lists the closing balances:

- Other (`PRO0070`) is the largest, and collects everything with no line of its own.
- Injury benefits (`PRO0015`) and early departure costs (`PRO0010`) are pension payments to former staff, spread over many years.
- The clinicians' pension reimbursement (`PRO0016`) is a pension tax scheme for 2019/20. NHS England funds it, so there is a matching receivable in [TAC18](5_what_the_trust_owns.md#receivables-tac18-receivables).
- Legal claims (`PRO0020`) and redundancy (`PRO0060`) are mostly due within a year.

The total (`PRO0080`) has one column for current (`A22CY10`) and one for non-current (`A22CY11`).

**How provisions moved.** Ledger 2 runs from the opening balance (`SCI1350`) to the closing balance (`SCI1420`):

- Arising during the year (`SCI1380`) is new provisions.
- Utilised (`SCI1390A` and `SCI1390B`) is what was settled.
- Reversed unused (`SCI1400`) is estimates that turned out to be too high. It reduces cost.

In 2025/26 trusts reversed more than they paid out, and the total fell.

**When payment is expected.** Three lines repeat the closing balance by date: within one year (`PRO0130`), in one to five years (`PRO0140`) and later (`PRO0150`).

**Clinical negligence.** One figure (`PRO0160`) shows the claims NHS Resolution expects to pay for the trust. It was many times larger than all the trusts' own provisions in 2025/26, and it is not in their balance sheets.

**Contingent items.** Ledger 7 lists costs that are only possible, such as legal claims (`PRO0170`). They are disclosed, not charged. The net total is `PRO0230`, and possible gains are `PRO0240`.

## TAC22 Provisions account codes

### Ledger 1: Provisions for liabilities and charges

Closing balances by type, such as legal claims, pensions and redundancy, split between current and non-current.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A22CY10` | Current |
| `A22CY11` | Non-current |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `PRO0010` | Pensions - Early departure costs | + |
| `PRO0015` | Pensions - Injury benefits | + |
| `PRO0020` | Legal claims | + |
| `PRO0030` | Restructuring | + |
| `PRO0050` | Pay-related claims (including agenda for change) | + |
| `PRO0060` | Redundancy | + |
| `PRO0066` | Capitalised lease dilapidations - Cost capitalised under IFRS 16 | + |
| `PRO0016` | 2019/20 clinicians' pension reimbursement | + |
| `PRO0070` | Other (Includes lease dilapidations previously charged to revenue) | + |
| `PRO0075` | Charitable fund provisions | + |
| `PRO0080` | Total | + |

### Ledger 2: Movements in provisions for liabilities and charges

New provisions, amounts paid and amounts no longer needed, with one column for each type. It also shows when payment is expected.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A22CY01` | Total |
| `A22CY02` | Pensions Early departure costs |
| `A22CY02A` | Pensions Injury benefits |
| `A22CY03` | Legal claims |
| `A22CY04` | Restructuring |
| `A22CY06` | Pay-related claims (including agenda for change) |
| `A22CY07` | Redundancy |
| `A22CY10B` | Capitalised lease dilapidations Cost capitalised under IFRS 16 |
| `A22CY08A` | 2019/20 clinicians' pension reimbursement |
| `A22CY08` | Other (Includes lease dilapidations previously charged to revenue) |
| `A22CY09` | Charitable fund provisions |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `SCI1350` | At 1 April 2025 - brought forward | + |
| `PRO0110` | At start of period for new FTs | + |
| `SCI1360` | Transfers by absorption | +/- |
| `SCI1370` | Change in discount rate | +/- |
| `SCI1380` | Arising during the year | + |
| `SCI1380A` | Arising during the year (relating to RoU assets derecognised under finance subleases only) | + |
| `SCI1390A` | Utilised during the year - accruals | - |
| `SCI1390B` | Utilised during the year - cash | - |
| `SCI1395` | Reclassified to liabilities held in disposal groups | - |
| `SCI1399` | Reversed unused - capital | - |
| `SCI1400` | Reversed unused - revenue | - |
| `SCI1410` | Unwinding of discount | +/- |
| `PRO0115` | Movement in charitable fund provisions | +/- |
| `PRO0120` | Transfer to FT upon authorisation | - |
| `SCI1420` | At 31 March 2026 | + |
| | **Expected timing of cash flows** | |
| `PRO0130` | Not later than one year | + |
| `PRO0140` | Later than one year and not later than five years | + |
| `PRO0150` | Later than five years | + |

### Ledger 6: Clinical negligence liabilities

One figure, held by NHS Resolution for the trust. It is not in the trust's own balance sheet.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `PRO0160` | Amount included in provisions of the NHS Resolution in respect of clinical negligence liabilities of the trust |  |

### Ledger 7: Contingent (liabilities) / assets

Contingent items: costs or gains that depend on something uncertain. They are disclosed, not charged.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Value of contingent liabilities** | |
| `PRO0170` | NHS Resolution legal claims | - |
| `PRO0180` | Employment tribunal and other employee related litigation | - |
| `PRO0190` | Redundancy | - |
| `PRO0200` | Other | - |
| `PRO0210` | Gross value of contingent liabilities | - |
| | **Other lines** | |
| `PRO0220` | Amounts recoverable against liabilities | + |
| `PRO0230` | Net value of contingent liabilities | - |
| `PRO0240` | Net value of contingent assets | + |

[Back to contents](#contents)

---

Previous: [Notes on what the trust owns](5_what_the_trust_owns.md) | [Data guide](../README.md) | [Account codes](../account_codes.md) | Next: [Notes on private finance, pensions and financial instruments](7_private_finance_pensions_and_financial_instruments.md)
