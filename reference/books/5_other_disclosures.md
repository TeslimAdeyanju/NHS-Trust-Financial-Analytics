# Other disclosures: what every SubCode means

[Back to the main data dictionary](../data_dictionary.md)

Pensions, financial instruments, commitments, breakeven duty, and losses.

## The books on this page and their ledgers

Each book holds one or more ledgers. The ledger number is the `TableID` in the Excel file. Click a ledger to see its codes.

**[TAC26 Pension](#tac26-pension): Defined benefit pension schemes**

- **[Ledger 1](#ledger-1-changes-in-the-benefit-obligation-and-fair-value-of-plan-assets-during-the-year-for-the-amounts-recognised-on-the-sofp), movements in the year.** Follows the pension obligation and the scheme's assets from opening to closing balance, ending with the surplus or deficit.
- **[Ledger 2](#ledger-2-reconciliation-of-the-present-value-of-the-defined-benefit-obligation-and-the-present-value-of-the-plan-assets-to-the-assets-and-liabilities-recognised-on-the-sofp), the balance sheet figure.** Shows how the obligation and the assets net down to the amount on the balance sheet.
- **[Ledger 3](#ledger-3-amounts-recognised-in-the-soci), the income statement figure.** The pension cost charged for the year.

**[TAC27 Fin Inst](#tac27-fin-inst): Financial instruments**

- **[Ledger 1](#ledger-1-carrying-value-and-fair-value-of-financial-assets), financial assets by how they are measured.** Receivables, cash and investments, with a column for each measurement method. The prior year is in ledger 2.
- **[Ledger 3](#ledger-3-carrying-value-and-fair-value-of-financial-liabilities), financial liabilities by how they are measured.** The same for loans, leases, private finance and payables. The prior year is in ledger 4.
- **[Ledger 5](#ledger-5-maturity-of-financial-liabilities), when the liabilities fall due.** Amounts due within one year, in one to five years, and later. It is a view of liquidity risk.
- **[Ledger 6](#ledger-6-fair-value-of-financial-assets-and-liabilities), book value against fair value.** Compares the value in the accounts with the estimated market value.

**[TAC28 Disclosures](#tac28-disclosures): Commitments, related parties and breakeven duty**

- **[Ledger 1](#ledger-1-contractual-capital-commitments), capital commitments.** Building and equipment contracts signed but not yet paid for or recorded.
- **[Ledger 2](#ledger-2-leases-exposure-to-future-cash-outflows-not-included-in-lease-liabilities), lease payments not in the debt.** Possible lease costs left out of the lease liability, such as variable rent or leases not yet started.
- **[Ledger 3](#ledger-3-other-financial-commitments), other financial commitments.** Other contracts the trust is committed to, by when they fall due.
- **[Ledger 4](#ledger-4-related-party-transactions), related party transactions.** Income from, and spending with, people and organisations closely connected to the trust.
- **[Ledger 5](#ledger-5-related-party-balances), related party balances.** What those same parties owed the trust, or were owed, at the year end.
- **[Ledger 7](#ledger-7-breakeven-duty-financial-performance), breakeven duty: this year.** Adjusts the year's result to the measure used for the breakeven test. NHS trusts only.
- **[Ledger 8](#ledger-8-breakeven-duty-rolling-assessment), breakeven duty: year by year.** The result for each year since 1997/98 and the running total. NHS trusts only.
- **[Ledger 9](#ledger-9-capital-resource-limit), Capital Resource Limit.** Compares capital spending with the ceiling the trust was given. NHS trusts only.

**[TAC29 Losses+SP](#tac29-lossessp): Losses and special payments**

- **[Ledger 1](#ledger-1-losses-and-special-payments), losses and special payments.** The number and value of cases of theft, bad debts, wasted spending and compensation, with large cases shown separately.
- **[Ledger 2](#ledger-2-gifts), gifts.** Gifts made by the trust, with the largest listed one by one.

## How to read this page

Each book opens with a short explanation, followed by its ledgers and the codes inside them. The wording after each code is
NHS England's own, from the 2025/26 guide, so dates in it refer to that year. The sign in brackets is the one NHS England
expects.

Where a ledger has more than one column, the columns are listed first, because you need the MainCode as well as the SubCode.
If these terms are new to you, read [the All data sheet](../data_dictionary.md#3-the-all-data-sheet-the-figures) first.

---

## TAC26 Pension

**Defined benefit pension schemes**

Most NHS staff belong to the national NHS Pension Scheme, which individual trusts account for as if it were a defined contribution scheme, so it does **not** appear here. This book is only for trusts with staff in other schemes, typically local government pensions. Many trusts have nothing in it.

### Ledger 1: Changes in the benefit obligation and fair value of plan assets during the year for the amounts recognised on the SoFP

- `PEN0010` Present value of the defined benefit obligation at 1 April (-)
- `PEN0020` Prior period adjustment (+/-)
- `PEN0030` Present value of the defined benefit obligation at 1 April (-)
- `PEN0040` At start of period for new FTs (-)
- `PEN0050` Transfers by absorption (+/-)
- `PEN0060` Current service cost (-)
- `PEN0070` Interest cost (-)
- `PEN0080` Contribution by plan participants (-)

*Remeasurement of the net defined benefit (liability) / asset*

- `PEN0090` Actuarial gains/(losses) (+/-)

*Other lines*

- `PEN0100` Benefits paid (+)
- `PEN0110` Past service costs
- `PEN0120` Business combinations (transfers in/out) (+/-)
- `PEN0130` Curtailments and settlements (+)
- `PEN0140` Transferred to NHS foundation trust upon authorisation as FT (+)
- `PEN0150` Present value of the defined benefit obligation at 31 March (-)
- `PEN0160` Plan assets at fair value at 1 April (+)
- `PEN0170` Prior period adjustment (+/-)
- `PEN0180` Present value of plan assets at 1 April (+)
- `PEN0190` At start of period for new FTs (+)
- `PEN0200` Transfers by absorption (+/-)
- `PEN0210` Interest income (+)

*Remeasurement of the net defined benefit (liability) / asset*

- `PEN0220` Return on plan assets (excludes any amounts already included in interest income above) (+)
- `PEN0230` Actuarial gains/(losses) (+/-)
- `PEN0240` Changes in the effect of limiting a net defined benefit asset to the asset ceiling (excluding amounts included in interest income/expense) (+/-)

*Other lines*

- `PEN0250` Contributions by the employer (+)
- `PEN0260` Contributions by the plan participants (+)
- `PEN0270` Benefits paid (-)
- `PEN0280` Business combinations (transfers in/out) (+/-)
- `PEN0290` Settlements (-)
- `PEN0300` Transferred to NHS foundation trust upon authorisation as FT (-)
- `PEN0310` Plan assets at fair value at 31 March (+)
- `PEN0320` Plan surplus/(deficit) at 31 March (+/-)

### Ledger 2: Reconciliation of the present value of the defined benefit obligation and the present value of the plan assets to the assets and liabilities recognised on the SoFP

- `PEN0330` Present value of the defined benefit obligation (-)
- `PEN0340` Plan assets at fair value (+)
- `PEN0370` Net defined benefit (obligation)/asset recognised in the SoFP at 31 March (+/-)
- `PEN0372` Fair value of any reimbursement right recognised as a separate asset on the SoFP (+)
- `PEN0375` Total net (liability)/asset after the impact of reimbursement rights as at 31 March

### Ledger 3: Amounts recognised in the SoCI

- `PEN0380` Current service cost (+/-)
- `PEN0390` Interest expense / income (+/-)
- `PEN0400` Past service cost (+/-)
- `PEN0410` Gains / (losses) on curtailment and settlement (+/-)
- `PEN0420` Total net (charge)/gain recognised in SoCI

---

## TAC27 Fin Inst

**Financial instruments**

This takes receivables, cash, payables and borrowings that already appear in other books and sorts them by how they are measured: at amortised cost or at fair value. It is a disclosure required by accounting standards and adds no new income or cost.

### Ledger 1: Carrying value and fair value of financial assets

Columns: `A27CY01` Total carrying value, `A27CY01A` Financial assets at amortised cost, `A27CY01B` Financial assets at fair value through I&E, `A27CY01D` Financial assets at fair value through OCI.

*Financial assets per the SoFP*

- `FI0020` Receivables (excluding non financial assets) - with DHSC group bodies (+)
- `FI0030` Receivables (excluding non financial assets) - with other bodies (+)
- `FI0040` Other investments / financial assets (+)
- `FI0050` Cash and cash equivalents (+)
- `FI0055` Consolidated NHS Charitable fund financial assets (+)
- `FI0060` Total as at 31 March 2026 (+)

The prior year figures are in ledger 2, with the same lines.

### Ledger 3: Carrying value and fair value of financial liabilities

Columns: `A27CY01` Total, `A27CY01F` Financial liabilities at amortised cost, `A27CY01G` Financial liabilities at fair value through I&E.

*Financial liabilities per the SoFP*

- `FI0081` DHSC loans (+)
- `FI0082` Other borrowings excluding lease and PFI liabilities (+)
- `FI0090` Obligations under leases (+)
- `FI0100` Obligations under PFI, LIFT and other service concession contracts (+)
- `FI0110` Trade and other payables (excluding non financial liabilities) - with DHSC group bodies (+)
- `FI0120` Trade and other payables (excluding non financial liabilities) - with other bodies (+)
- `FI0130` Other financial liabilities (+)
- `FI0140` IAS 37 provisions which are financial liabilities (+)
- `FI0145` Consolidated NHS charitable fund financial liabilities (+)
- `FI0150` Total as at 31 March 2026 (+)

The prior year figures are in ledger 4, with the same lines.

### Ledger 5: Maturity of financial liabilities

*Financial liabilities fall due in*

- `FI0160` In one year or less (+)
- `FI0170` In more than one year but not more than five years (+)
- `FI0190` In more than five years (+)
- `FI0200` Total financial liabilities (+)

### Ledger 6: Fair value of financial assets and liabilities

Columns: `A27CY14` Book value, `A27CY15` Fair value.

*Assets*

- `FI0220` Receivables (excluding non financial assets) - with NHS and DHSC bodies (+)
- `FI0230` Receivables (excluding non financial assets) - with other bodies (+)
- `FI0240` Other investments / financial assets (+)
- `FI0250` Cash and cash equivalents (+)
- `FI0255` Consolidated NHS Charitable fund financial assets (+)
- `FI0260` Total assets (+)

*Liabilities*

- `FI0275` DHSC loans (+)
- `FI0280` Other borrowings excluding lease and PFI liabilities (+)
- `FI0290` Obligations under leases (+)
- `FI0300` Obligations under PFI, LIFT and other service concession contracts (+)
- `FI0310` Trade and other payables (excluding non financial liabilities) - with NHS and DHSC bodies (+)
- `FI0320` Trade and other payables (excluding non financial liabilities) - with other bodies (+)
- `FI0330` Other financial liabilities (+)
- `FI0340` IAS 37 provisions which are financial liabilities (+)
- `FI0345` Consolidated NHS charitable fund financial liabilities (+)
- `FI0350` Total liabilities (+)

---

## TAC28 Disclosures

**Commitments, related parties and breakeven duty**

This gathers several smaller notes. The most interesting are the last three ledgers, which are completed **only by NHS trusts**, not foundation trusts. They test two financial duties: the **breakeven duty**, that income should cover spending over a period of years, and the **capital resource limit**, the ceiling on capital spending.

### Ledger 1: Contractual capital commitments

- `OTD0010` Property, plant and equipment (+)
- `OTD0020` Intangible assets (+)
- `OTD0030` Total (+)

### Ledger 2: Leases: exposure to future cash outflows not included in lease liabilities

*The Trust is potentially exposed to the following cash outflows which are not included in the measurement of lease liabilities*

- `OTD0031` Commitments for leases not yet commenced to which the Trust is contractually committed (+)
- `OTD0032` Variable lease payments (not dependent on an index or rate) (+)
- `OTD0033` Extension options and termination options (not reasonably certain to be exercised) (+)
- `OTD0034` Residual value guarantees (+)
- `OTD0035` Other (+)
- `OTD0039` Total (+)

### Ledger 3: Other financial commitments

- `OTD0040` Not later than 1 year (+)
- `OTD0050` After 1 year and not later than 5 years (+)
- `OTD0060` Paid thereafter (+)
- `OTD0070` Total (+)

### Ledger 4: Related party transactions

Columns: `A28CY02` Revenue, `A28CY03` Expenditure.

- `OTD0080` Value of transactions directly with board members (excluding salaries) (+)
- `OTD0090` Value of transactions directly with key staff members (excluding salaries) (+)

*Value of transactions with other related parties*

- `OTD0100` Charitable funds (where not consolidated) (+)
- `OTD0110` Non-consolidated subsidiaries and associates / joint ventures (+)
- `OTD0120` Other bodies or persons outside of the whole of government accounting boundary (+)
- `OTD0130` Total value of transactions with related parties (+)

### Ledger 5: Related party balances

Columns: `A28CY02` Receivables, `A28CY03` Payables.

- `OTD0140` Value of balances directly with board members (excluding salaries) (+)
- `OTD0150` Value of balances directly with key staff members (excluding salaries) (+)

*Value of balances with other related parties*

- `OTD0160` Charitable funds (where not consolidated) (+)
- `OTD0170` Non-consolidated subsidiaries and associates / joint ventures (+)
- `OTD0180` Other bodies or persons outside of the whole of government accounting boundary (+)
- `OTD0190` Value of credit loss allowances held against related parties (excludes salaries) (-)
- `OTD0210` Total balances with related parties (+)

*Other lines*

- `OTD0200` Value of balances with related parties written off in year (excludes salaries) (-)

### Ledger 7: Breakeven duty financial performance

- `OTD0230` Adjusted financial performance surplus/(deficit) (control total basis) (+/-)
- `OTD0240` Remove impairments scoring to Departmental Expenditure Limit (+/-)
- `OTD0255` Add back non-cash element of On-SoFP pension scheme charges
- `OTD0256` Remove PPA adjustment (+/-)
- `OTD0260` IFRIC 12 breakeven adjustment (+)
- `OTD0270` Breakeven duty financial performance surplus/(deficit) (+/-)

### Ledger 8: Breakeven duty rolling assessment

One column for each year back to 1997/98, so this ledger holds a long history. The current year is `A28CY01`.

- `OTD0280` Breakeven duty in-year financial performance (+/-)
- `OTD0290` Breakeven duty cumulative position (+/-)
- `OTD0300` Operating income (excluding consolidated charitable funds) (+)
- `OTD0310` Cumulative breakeven position as a percentage of operating income

### Ledger 9: Capital Resource Limit

*Gross Capital Expenditure*

- `OTD0330` Property, Plant and Equipment (+)
- `OTD0340` Intangible assets (+)
- `OTD0350` Investment property (+)
- `OTD0360` Right of use assets (+)
- `OTD0370` Total gross capital expenditure (+)

*Less: Disposals*

- `OTD0380` Property, Plant and Equipment (-)
- `OTD0390` Intangible assets (-)
- `OTD0400` Investment property (-)
- `OTD0410` Right of use assets (-)
- `OTD0420` Total disposals (-)

*Other lines*

- `OTD0430` Less: Donated, granted and peppercorn lease additions (-)
- `OTD0440` Plus: Loss on disposal of peppercorn leased assets (+)
- `OTD0445` Plus: Loss on disposal for capital grants in kind (+)
- `OTD0450` Charge against Capital Resource Limit (+/-)
- `OTD0460` Capital Resource Limit (+)
- `OTD0470` Under / (over) spend against CRL (+/-)

---

## TAC29 Losses+SP

**Losses and special payments**

Public bodies must report losses such as theft, bad debts and wasted spending, and **special payments** such as compensation, which fall outside normal business. Each line has two columns, one for the number of cases and one for their value.

### Ledger 1: Losses and special payments

Columns: `A29CY01` Total No. of cases (number), `A29CY02` Total value of cases.

*Losses: 1. Losses of cash due to*

- `LSP0010` A. theft, fraud etc (+)
- `LSP0020` B. overpayment of salaries etc. (+)
- `LSP0030` C. other causes (+)

*Other lines*

- `LSP0040` 2. Fruitless payments and constructive losses (+)

*3. Bad debts and claims abandoned in relation to*

- `LSP0050` A. private patients (+)
- `LSP0060` B. overseas visitors (+)
- `LSP0070` C. other (+)

*4. Damage to buildings, property etc. (including stores losses) due to*

- `LSP0080` A. theft, fraud etc (+)
- `LSP0090` B. stores losses (+)
- `LSP0100` C. other (+)
- `LSP0110` Total losses (+)

*Special payments*

- `LSP0120` 5. Compensation under court order or legally binding arbitration award (+)
- `LSP0130` 6. Extra contractual to contractors (+)

*7. Ex gratia payments in respect of*

- `LSP0140` A. loss of personal effects (+)
- `LSP0150` B. clinical negligence with advice (+)
- `LSP0160` C. personal injury with advice (+)
- `LSP0170` D. other negligence and injury (+)
- `LSP0180` E. other employment payments (should not include special severance payments which are disclosed below) (+)
- `LSP0190` F. patient referrals outside the UK and EEA Guidelines (+)
- `LSP0200` G. other (+)
- `LSP0210` H. maladministration, no financial loss (+)

*Other lines*

- `LSP0220` 8. Special severance payments (+)
- `LSP0230` 9. Extra statutory and regulatory (+)
- `LSP0240` Total special payments (+)
- `LSP0250` Total losses and special payments (+)

*Of which, losses of £300,000 or more*

- `LSP0260` 1. Losses of cash (including cases of fraud) (+)
- `LSP0270` 2. Fruitless payments and constructive losses (+)
- `LSP0280` 3. Bad debts and claims abandoned (+)
- `LSP0290` 4. Damage to buildings, property etc. (+)

*Of which, special payments of £95,000 or more*

- `LSP0301` 5. Compensation under legal obligation (+)
- `LSP0311` 6. Extra contractual to contractors (+)
- `LSP0321` 7. Ex gratia payments (+)
- `LSP0331` 8. Special severance payments (+)
- `LSP0341` 9. Extra statutory and regulatory (+)

### Ledger 2: Gifts

Columns: `A29CY01` Total No. of cases (number), `A29CY02` Total value of cases.

- `LSP0360` Total gifts (+)

*Of which, cases of £300,000 or more*

- `LSP0370` Gift 1 (+)
- `LSP0380` Gift 2 (+)
- `LSP0390` Gift 3 (+)
- `LSP0400` Gift 4 (+)
- `LSP0410` Gift 5 (+)

---

Previous: [Liabilities](4_liabilities.md) | [Main data dictionary](../data_dictionary.md)
