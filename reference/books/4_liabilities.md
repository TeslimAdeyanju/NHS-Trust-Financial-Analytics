# Liabilities: what every SubCode means

[Back to the main data dictionary](../data_dictionary.md)

What trusts owe: payables, borrowings, provisions and private finance schemes.

## The books on this page and their ledgers

Each book holds one or more ledgers. The ledger number is the `TableID` in the Excel file. Click a ledger to see its codes.

**[TAC20 Payables](#tac20-payables): Payables and other liabilities**

- **[Ledger 1](#ledger-1-trade-and-other-payables), money owed to suppliers and others.** Lists trade creditors, accruals, tax and unpaid capital bills, split between those due within a year and later. It also shows how much is owed to other NHS bodies.
- **[Ledger 2](#ledger-2-early-retirements-in-other-payables-above), early retirements included in payables.** The amount owed to buy out early retirement costs, and the number of cases.
- **[Ledger 4](#ledger-4-other-liabilities), other liabilities.** Mostly deferred income: money received before the trust has done the work.
- **[Ledger 5](#ledger-5-reconciliation-of-movements-in-insurance-contract-liabilities--assets), insurance contracts.** Follows the liability on contracts treated as insurance under IFRS 17, from opening to closing balance. No trust had figures in it in 2025/26.
- **[Ledger 7](#ledger-7-other-financial-liabilities), other financial liabilities.** Derivatives and other unusual financial debts. Few trusts have any.

**[TAC21 Borrowings](#tac21-borrowings): Borrowings**

- **[Ledger 1](#ledger-1-borrowings), what the trust has borrowed.** Lists loans, leases and private finance debt, split between amounts due within a year and later.
- **[Ledger 2](#ledger-2-lease-liabilities---maturity-analysis), leases: when the payments are due.** Future lease payments by period, less the interest within them. The prior year is in ledger 3.
- **[Ledger 4](#ledger-4-movements-in-the-carrying-value-of-lease-liabilities), leases: movements in the year.** How the lease debt changed, through new leases, interest and payments. The prior year is in ledger 5.
- **[Ledger 6](#ledger-6-reconciliation-of-liabilities-arising-from-financing-activities), all borrowing: movements in the year.** The same kind of movement for loans, leases and private finance together, separating cash payments from changes that involve no cash. The prior year is in ledger 7.

**[TAC22 Provisions](#tac22-provisions): Provisions and contingent liabilities**

- **[Ledger 1](#ledger-1-provisions-for-liabilities-and-charges), what the provisions are for.** Closing balances by type, such as legal claims, pensions and redundancy, split between current and non-current.
- **[Ledger 2](#ledger-2-movements-in-provisions-for-liabilities-and-charges), movements in the year.** New provisions, amounts paid and amounts no longer needed, with one column for each type. It also shows when payment is expected.
- **[Ledger 6](#ledger-6-clinical-negligence-liabilities), clinical negligence claims.** One figure, held by NHS Resolution for the trust. It is not in the trust's own balance sheet.
- **[Ledger 7](#ledger-7-contingent-liabilities--assets), possible liabilities and assets.** Contingent items: costs or gains that depend on something uncertain. They are disclosed, not charged.

**[TAC24 On-SoFP PFI](#tac24-on-sofp-pfi): Private finance schemes on the balance sheet**

- **[Ledger 1](#ledger-1-on-sofp-pfi-lift-or-other-service-concession-arrangement-obligations), the debt on the balance sheet.** What is still owed for the schemes, when it falls due and how much of it is future interest.
- **[Ledger 2](#ledger-2-total-future-payments-committed-in-respect-of-pfi-lift-or-other-service-concession-arrangements-includes-but-may-not-be-limited-to-total-future-unitary-payments), total future payments.** Everything the trust has committed to pay, including services as well as debt. This is much larger than ledger 1.
- **[Ledger 4](#ledger-4-number-of-on-sofp-pfi-and-lift-schemes-and-other-service-concession-schemes), number of schemes.** A count, not an amount.
- **[Ledger 5](#ledger-5-analysis-of-amounts-payable-to-service-concession-operator), what was paid this year.** Splits the annual charge into interest, repayment of debt, services and maintenance.

**[TAC25 Off-SoFP PFI](#tac25-off-sofp-pfi): Private finance schemes off the balance sheet**

- **[Ledger 1](#ledger-1-off-sofp-pfi-and-lift-commitments), future payments and this year's charge.** What the trust is committed to pay in future periods, and the amount charged to running costs this year.
- **[Ledger 2](#ledger-2-number-of-off-sofp-pfi-and-lift-schemes-arrangements), number of schemes.** A count, not an amount.

## How to read this page

Each book opens with a short explanation, followed by its ledgers and the codes inside them. The wording after each code is
NHS England's own, from the 2025/26 guide, so dates in it refer to that year. The sign in brackets is the one NHS England
expects.

Where a ledger has more than one column, the columns are listed first, because you need the MainCode as well as the SubCode.
If these terms are new to you, read [the All data sheet](../data_dictionary.md#3-the-all-data-sheet-the-figures) first.

---

## TAC20 Payables

**Payables and other liabilities**

This is the creditors note. **Accruals** are costs incurred but not yet invoiced. **Capital payables** are unpaid bills for buildings and equipment. **Other liabilities** are mainly deferred income, which is money received before the work was done. The insurance ledger was added in 2025/26, when IFRS 17 came into effect in this data.

### Ledger 1: Trade and other payables

*Current*

- `PAY0010` Trade payables (+)
- `PAY0020` Capital payables (including capital accruals) (+)
- `PAY0030` Accruals (revenue costs only) (+)
- `PAY0035` Annual leave accrual (+)
- `PAY0040` Receipts in advance (including payments on account) (+)
- `PAY0041` PFI lifecycle replacement received in advance (+)
- `PAY0050` Social security costs (+)
- `PAY0060` VAT payables (+)
- `PAY0070` Other taxes payable (+)
- `PAY0080` PDC dividend payable (+)
- `PAY0085` Pension contributions payable (+)
- `PAY0110` Other payables (+)
- `PAY0115` NHS charitable funds: trade and other payables (+)
- `PAY0120` Total current trade and other payables (+)

*Non-Current*

- `PAY0130` Trade payables (+)
- `PAY0140` Capital payables (including capital accruals) (+)
- `PAY0150` Accruals (revenue costs only) (+)
- `PAY0160` Receipts in advance (including payments on account) (+)
- `PAY0161` PFI lifecycle replacement received in advance (+)
- `PAY0170` VAT payables (+)
- `PAY0180` Other taxes payable (+)
- `PAY0190` Other payables (+)
- `PAY0195` NHS charitable funds: trade and other payables (+)
- `PAY0200` Total non-current trade and other payables (+)

*Other lines*

- `PAY0205` Total trade and other payables (+)

*Of which payable to NHS and DHSC group bodies*

- `PAY0210` Current (+)
- `PAY0220` Non-current (+)

### Ledger 2: Early retirements in other payables above

Columns: `A20CY14` amount, `A20CY15` amount (number).

- `PAY0230` To buy out the liability for early retirements over 5 years (+)
- `PAY0240` Number of cases (+)

### Ledger 4: Other liabilities

*Current*

- `PAY0340` Deferred income: contract liability (IFRS 15) (+)
- `PAY0345` Deferred grants (+)
- `PAY0350` PFI: deferred income / credits (+)
- `PAY0360` Lease incentives (relating to low value / short term leases only) (+)
- `PAY0362` Deferred income: other (non-IFRS 15) (+)
- `PAY0363` Insurance contract liabilities (+)
- `PAY0364` Reinsurance contract liabilities (+)
- `PAY0365` NHS charitable funds: other liabilities (+)
- `PAY0370` Total other current liabilities (+)

*Non-current*

- `PAY0380` Deferred income: contract liability (IFRS 15) (+)
- `PAY0385` Deferred grants (+)
- `PAY0390` PFI: deferred income / credits (+)
- `PAY0400` Lease incentives (relating to low value / short term leases only) (+)
- `PAY0405` Deferred income: other (non-IFRS 15) (+)
- `PAY0407` Insurance contract liabilities (+)
- `PAY0408` Reinsurance contract liabilities (+)
- `PAY0415` NHS charitable funds: other liabilities (+)
- `PAY0410` Net defined benefit pension scheme liability (+)
- `PAY0420` Total other non-current liabilities (+)

*Other lines*

- `PAY0425` Total other liabilities (+)

### Ledger 5: Reconciliation of movements in insurance contract liabilities / assets

Columns: `A20CY01` Total net insurance contract liabilities, `A20CY20` Liability for remaining coverage (excl loss component), `A20CY21` Loss component, `A20CY22` Liability for incurred claims.

- `PAY0500` Net balance on insurance contracts at 1 April - brought forward (+)
- `PAY0510` Implementation of IFRS 17 at 1 April 2024 transition date (+)
- `PAY0520` Net balance on insurance contracts at 1 April - restated (+)
- `PAY0530` At start of period for new FTs (+)

*Cash flows*

- `PAY0540` Premiums received (+)
- `PAY0550` Claims and other insurance service expenses paid, including repayment of investment components (-)
- `PAY0560` Insurance acquisition cash flows (-)

*Changes through the I&E*

- `PAY0570` Insurance revenue recognised (-)
- `PAY0580` Incurred claims and other insurance service expenses (+)
- `PAY0590` Amortisation of insurance acquisition cash flows (+)
- `PAY0600` Losses and reversals of losses on onerous contracts (+/-)
- `PAY0620` Net finance expenses from insurance contracts (+/-)

*Other balance sheet movements*

- `PAY0630` Transfer by absorption (+/-)
- `PAY0640` Investment components becoming repayable (+/-)
- `PAY0650` Transfer to FT upon authorisation (-)
- `PAY0690` Net balance on insurance contracts at 31 March (+)

### Ledger 7: Other financial liabilities

*Current*

- `PAY0430` Derivatives and embedded derivatives held at 'fair value through income and expenditure' (+)
- `PAY0440` Other financial liabilities (+)
- `PAY0450` Total (+)

*Non-current*

- `PAY0460` Derivatives and embedded derivatives held at 'fair value through income and expenditure' (+)
- `PAY0470` Other financial liabilities (+)
- `PAY0480` Total (+)

---

## TAC21 Borrowings

**Borrowings**

This shows the trust's debt: loans from the Department of Health and Social Care, lease liabilities and private finance schemes. Ledger 1 gives the balances. The others show when lease payments fall due and how the debt moved in the year.

### Ledger 1: Borrowings

*Current*

- `SFP0570A` Bank overdrafts - Government Banking Service (+)
- `SFP0570B` Bank overdrafts - Commercial (+)
- `BOR0010` NHS charitable funds: bank overdraft (+)
- `SFP0670C` Drawdown in committed facility (non-DHSC) (+)

*Loans from the Department of Health and Social Care*

- `SFP0600` Capital loans (+)
- `SFP0610` Revenue support / working capital loans (+)

*Other current borrowings*

- `SFP0630` Other loans (non-DHSC) (+)
- `SFP0590` Lease liabilities (+)
- `SFP0580` Obligations under PFI, LIFT or other service concession contracts (excl lifecycle) (+)
- `BOR0020` NHS charitable funds: other current borrowings (+)
- `SFP0640` Total current borrowings (+)

*Non-current: Loans from the Department of Health and Social Care*

- `SFP0670` Capital loans (+)
- `SFP0680` Revenue support / working capital loans (+)

*Other non-current borrowings*

- `SFP0700` Other loans (non-DHSC) (+)
- `SFP0660` Lease liabilities (+)
- `SFP0650` Obligations under PFI, LIFT or other service concession contracts (excl lifecycle) (+)
- `BOR0030` NHS charitable funds: other non-current borrowings (+)
- `SFP0710` Total non-current borrowings (+)

### Ledger 2: Lease liabilities - maturity analysis

*Undiscounted future lease payments payable in*

- `BOR0302` Not later than one year (+)
- `BOR0303` Later than one year and not later than five years (+)
- `BOR0304` Later than five years. (+)

*Other lines*

- `BOR0301` Total gross future lease payments (+)
- `BOR0305` Finance charges allocated to future periods (-)
- `BOR0310` Net lease liabilities (+)

*Of which*

- `BOR0340` Leased from other NHS providers (+)
- `BOR0345` Leased from other DHSC group bodies (+)

The prior year figures are in ledger 3, with the same lines.

### Ledger 4: Movements in the carrying value of lease liabilities

- `BOR0440A` Carrying value at 1 April 2025 - brought forward (+)

*Cash movements*

- `BOR0470` Financing cash flows - principal (-)
- `BOR0480` Financing cash flows - interest (-)

*Non-cash movements*

- `BOR0490` At start of period for new FTs (+)
- `BOR0500` Transfers by absorption (+)
- `BOR0510A` Lease additions (recognition of a right of use asset) (+)
- `BOR0510B` Lease additions (not recognised as RoU asset due to simultaneous sublease being created) - intra-government subleases (+)
- `BOR0510C` Lease additions (not recognised as RoU asset due to simultaneous sublease being created) - external to government subleases (+)
- `BOR0515A` Lease liability remeasurements (recognised in right of use asset) (+/-)
- `BOR0515B` Lease liability remeasurements (relating to finance subleased asset - recognised in net investment in the sublease: ie sublease receivable) (+/-)
- `BOR0515C` Lease liability remeasurements (relating to finance subleased asset - recognised in expenditure) (+/-)
- `BOR0530` Interest charge arising in year (application of effective interest rate) (+)
- `BOR0555` Termination of lease (-)
- `BOR0520` Business combinations (not absorption transfers) (+)
- `BOR0560` Transfer to FT upon authorisation (-)
- `BOR0565` Remeasurements - retranslation gains / (losses) on foreign operations (+/-)
- `BOR0566` Lease liability remeasurements (taken to I&E where NBV of asset is nil) (-)
- `BOR0570` Other changes (+/-)
- `BOR0580` Lease liabilities as at 31 March 2026 (+)

The prior year figures are in ledger 5, which uses the same lines and adds these:

- `BOR0450` Prior period adjustment (+/-)
- `BOR0460` Carrying value at 1 April 2024 - restated (+)

### Ledger 6: Reconciliation of liabilities arising from financing activities

Columns: `A21CY01` Total liabilities from financing activities, `A21CY14` DHSC loans, `A21CY15` Other loans, `A21CY19A` Lease liabilities, `A21CY20` PFI, LIFT and other service concession obligations.

- `BOR0440` Carrying value at 1 April 2025 - brought forward (+)

*Cash movements*

- `BOR0470` Financing cash flows - principal (+/-)
- `BOR0480` Financing cash flows - interest (for liabilities measured at amortised cost) - excludes contingent rent for PFI (-)

*Non-cash movements*

- `BOR0490` At start of period for new FTs (+)
- `BOR0500` Transfers by absorption (+/-)
- `BOR0510` Additions (+)
- `BOR0515` Lease liability remeasurements (+/-)
- `BOR0517` Remeasurement of PFI / other service concession liability resulting from change in index or rate (taken to financing costs) (+/-)
- `BOR0520` Business combinations (not absorption transfers) (+/-)
- `BOR0530` Interest charge arising in year (application of effective interest rate) (+)
- `BOR0540` Change in effective interest rate (+/-)
- `BOR0550` Changes in fair values (+/-)
- `BOR0555` Early termination (-)
- `BOR0560` Transfer to FT upon authorisation (-)
- `BOR0570` Other changes (+/-)
- `BOR0580` Carrying value at 31 March 2026 (+)

The prior year figures are in ledger 7, which uses the same lines and adds these:

- `BOR0450` Prior period adjustment (+/-)
- `BOR0460` Carrying value at 1 April 2024 - restated (+)

---

## TAC22 Provisions

**Provisions and contingent liabilities**

A provision is an estimate for something the trust expects to pay, such as a legal claim or redundancy. A **contingent liability** is only possible, so it is disclosed but not charged. **Clinical negligence liabilities** (`PRO0160`) are held by NHS Resolution on the trust's behalf and are **not** in the trust's own balance sheet, although the figure can be very large.

### Ledger 1: Provisions for liabilities and charges

Columns: `A22CY10` Current, `A22CY11` Non-current.

- `PRO0010` Pensions - Early departure costs (+)
- `PRO0015` Pensions - Injury benefits (+)
- `PRO0020` Legal claims (+)
- `PRO0030` Restructuring (+)
- `PRO0050` Pay-related claims (including agenda for change) (+)
- `PRO0060` Redundancy (+)
- `PRO0066` Capitalised lease dilapidations - Cost capitalised under IFRS 16 (+)
- `PRO0016` 2019/20 clinicians' pension reimbursement (+)
- `PRO0070` Other (Includes lease dilapidations previously charged to revenue) (+)
- `PRO0075` Charitable fund provisions (+)
- `PRO0080` Total (+)

### Ledger 2: Movements in provisions for liabilities and charges

Columns: `A22CY01` Total, `A22CY02` Pensions Early departure costs, `A22CY02A` Pensions Injury benefits, `A22CY03` Legal claims, `A22CY04` Restructuring, `A22CY06` Pay-related claims (including agenda for change), `A22CY07` Redundancy, `A22CY10B` Capitalised lease dilapidations Cost capitalised under IFRS 16, `A22CY08A` 2019/20 clinicians' pension reimbursement, `A22CY08` Other (Includes lease dilapidations previously charged to revenue), `A22CY09` Charitable fund provisions.

- `SCI1350` At 1 April 2025 - brought forward (+)
- `PRO0110` At start of period for new FTs (+)
- `SCI1360` Transfers by absorption (+/-)
- `SCI1370` Change in discount rate (+/-)
- `SCI1380` Arising during the year (+)
- `SCI1380A` Arising during the year (relating to RoU assets derecognised under finance subleases only) (+)
- `SCI1390A` Utilised during the year - accruals (-)
- `SCI1390B` Utilised during the year - cash (-)
- `SCI1395` Reclassified to liabilities held in disposal groups (-)
- `SCI1399` Reversed unused - capital (-)
- `SCI1400` Reversed unused - revenue (-)
- `SCI1410` Unwinding of discount (+/-)
- `PRO0115` Movement in charitable fund provisions (+/-)
- `PRO0120` Transfer to FT upon authorisation (-)
- `SCI1420` At 31 March 2026 (+)

*Expected timing of cash flows*

- `PRO0130` Not later than one year (+)
- `PRO0140` Later than one year and not later than five years (+)
- `PRO0150` Later than five years (+)

### Ledger 6: Clinical negligence liabilities

- `PRO0160` Amount included in provisions of the NHS Resolution in respect of clinical negligence liabilities of the trust

### Ledger 7: Contingent (liabilities) / assets

*Value of contingent liabilities*

- `PRO0170` NHS Resolution legal claims (-)
- `PRO0180` Employment tribunal and other employee related litigation (-)
- `PRO0190` Redundancy (-)
- `PRO0200` Other (-)
- `PRO0210` Gross value of contingent liabilities (-)

*Other lines*

- `PRO0220` Amounts recoverable against liabilities (+)
- `PRO0230` Net value of contingent liabilities (-)
- `PRO0240` Net value of contingent assets (+)

---

## TAC24 On-SoFP PFI

**Private finance schemes on the balance sheet**

Under the **Private Finance Initiative** (PFI), a private company builds and maintains a hospital and the trust pays for it over about 25 to 35 years. **LIFT** is a similar scheme for smaller community buildings. The annual charge is called the **unitary payment**, and it covers interest, repayment of the debt and services such as maintenance. This book covers schemes that count as the trust's own asset and debt. SoFP is the Statement of Financial Position, so "on-SoFP" means on the balance sheet.

### Ledger 1: On-SoFP PFI, LIFT or other service concession arrangement obligations

Columns: `A24CY01` Total, `A24CY02` PFI schemes, `A24CY03` LIFT schemes, `A24CY04` Other service concessions.

- `PFI0010` Gross PFI, LIFT or other service concession SoFP obligation (+)

*Of which liabilities are due*

- `PFI0020` Not later than one year (+)
- `PFI0030` Later than one year and not later than five years (+)
- `PFI0040` Later than five years. (+)

*Other lines*

- `PFI0050` Finance charges allocated to future periods (-)
- `PFI0060` Net PFI, LIFT or other service concession SoFP obligation (+)
- `PFI0070` Not later than one year (+)
- `PFI0080` Later than one year and not later than five years (+)
- `PFI0090` Later than five years. (+)

### Ledger 2: Total future payments committed in respect of PFI, LIFT or other service concession arrangements (includes but may not be limited to total future unitary payments)

Columns: `A24CY01` Total, `A24CY02` PFI schemes, `A24CY03` LIFT schemes, `A24CY04` Other service concessions.

- `PFI0100` Total future payments committed in respect of PFI, LIFT or other service concession arrangements (+)

*Of which due*

- `PFI0110` Not later than one year (+)
- `PFI0120` Later than one year and not later than five years (+)
- `PFI0130` Later than five years. (+)

### Ledger 4: Number of on-SoFP PFI and LIFT schemes and other service concession schemes

Columns: `A24CY01` Total (number), `A24CY02` PFI schemes (number), `A24CY03` LIFT schemes (number), `A24CY04` Other service concessions (number).

- `CAP2530` Number of schemes that the trust has (accounted for on-SoFP) as at 31 March 2026 (+)

### Ledger 5: Analysis of amounts payable to service concession operator

Columns: `A24CY01` Total, `A24CY02` PFI schemes, `A24CY03` LIFT schemes, `A24CY04` Other service concessions.

- `CAP2660` Unitary payment payable to service concession operator (total of all schemes) (+)

*(This should be the amount payable to the operator - any PFI support income recognised should NOT be netted off): Consisting of*

- `CAP2610` Interest charge (+)
- `CAP2600` Repayment of balance sheet obligation (+)
- `CAP2590` Service element (and other charges to operating expenditure excluding revenue lifecycle) (+)
- `CAP2620` Capital lifecycle maintenance (+)
- `CAP2630` Revenue lifecycle maintenance (+)
- `CAP2640` Contingent rent (should be nil on an IFRS 16 basis) (+)
- `CAP2646` Addition to lifecycle prepayment - capital (+)
- `CAP2647` Addition to lifecycle prepayment - revenue (+)

*Other amounts paid to operator under the service concession contract but not part of the unitary payment*

- `CAP2680` Amounts charged to revenue (+)
- `CAP2690` Amounts capitalised (+)

*Other lines*

- `CAP2700` Total amount paid to service concession operator (+)
- `PFI0190` PFI support income recognised in other operating income (+)

---

## TAC25 Off-SoFP PFI

**Private finance schemes off the balance sheet**

This covers private finance schemes the trust does not control for accounting purposes. The payments are commitments, but no asset or debt is recorded.

### Ledger 1: Off-SoFP PFI and LIFT commitments

Columns: `A25CY01` Total, `A25CY02` PFI schemes, `A25CY03` LIFT schemes.

- `PFI1000` Not later than one year (+)
- `PFI1010` Later than one year and not later than five years (+)
- `PFI1020` Later than five years. (+)
- `PFI1030` Total (+)
- `PFI1040` Total charge to operating expenditure for off-SoFP schemes (+)

### Ledger 2: Number of off-SoFP PFI and LIFT schemes arrangements

Columns: `A25CY01` Total (number), `A25CY02` PFI schemes (number), `A25CY03` LIFT schemes (number).

- `PFI1050` Number of schemes that the trust has (accounted for off-SoFP) as at 31 March 2026 (+)

---

Previous: [Assets](3_assets.md) | [Main data dictionary](../data_dictionary.md) | Next: [Other disclosures](5_other_disclosures.md)
