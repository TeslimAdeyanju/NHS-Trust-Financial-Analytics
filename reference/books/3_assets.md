# Assets: what every SubCode means

[Back to the main data dictionary](../data_dictionary.md)

What trusts own: buildings, equipment, leased assets, investments, stock, money owed to them and cash. Impairments, the falls in asset values, are here too.

## The books on this page and their ledgers

Each book holds one or more ledgers. The ledger number is the `TableID` in the Excel file. Click a ledger to see its codes.

**[TAC12 Impairment](#tac12-impairment): Impairments**

- **[Ledger 1](#ledger-1-impairments-of-assets), impairments by cause.** Shows why assets lost value, such as damage, obsolescence or a change in market price, and whether the loss went to the income statement or to the revaluation reserve.

**[TAC13 Intangibles](#tac13-intangibles): Intangible assets**

- **[Ledger 1](#ledger-1-intangible-assets), movements in the year.** Follows software, licences and similar assets from opening cost to closing book value, one column for each type. The prior year is in ledger 3.
- **[Ledger 6](#ledger-6-range-of-lives-of-intangible-assets), useful lives.** The shortest and longest number of years over which each type of asset is written off.

**[TAC14 PPE](#tac14-ppe): Property, plant and equipment**

- **[Ledger 1](#ledger-1-property-plant-and-equipment), movements in the year.** Follows land, buildings and equipment from opening cost, through additions, revaluations and disposals, to closing cost and depreciation. The prior year is in ledger 3.
- **[Ledger 4](#ledger-4-property-plant-and-equipment-financing), how the assets are financed.** Splits the closing book value between assets the trust bought, assets under private finance schemes and assets it was given. The prior year is in ledger 5.
- **[Ledger 10](#ledger-10-range-of-lives-of-property-plant-and-equipment), useful lives.** The shortest and longest number of years over which each type of asset is depreciated.

**[TAC14A RoU Assets](#tac14a-rou-assets): Right of use assets**

- **[Ledger 1](#ledger-1-right-of-use-assets), movements in the year.** The same kind of note as property, plant and equipment, but for assets the trust leases. New leases appear as additions.

**[TAC14X RoU Assets PY](#tac14x-rou-assets-py): Right of use assets, prior year**

- **Ledger 1, prior year leased assets.** The comparative figures for the book above, kept on a separate form.

**[TAC15 Investments & groups](#tac15-investments--groups): Investments**

- **[Ledger 1](#ledger-1-investment-property), investment property.** Property held for rent or growth instead of patient care, from opening to closing value.
- **[Ledger 2](#ledger-2-investments-in-joint-ventures-and-associates-equity-accounting), joint ventures and associates.** The trust's share in organisations it partly owns, including its share of their profit or loss.
- **[Ledger 3](#ledger-3-other-investments--financial-assets-non-current), long-term investments.** Other financial investments expected to be held for more than a year.
- **[Ledger 4](#ledger-4-other-investments--financial-assets-current), short-term investments.** Loans, deposits and other investments due within a year.

**[TAC16 AHFS](#tac16-ahfs): Assets held for sale**

- **[Ledger 1](#ledger-1-non-current-assets-for-sale-and-assets-in-disposal-groups), assets waiting to be sold.** Follows them from the start to the end of the year: assets added to the list, assets sold and assets taken off it. The prior year is in ledger 3.
- **[Ledger 4](#ledger-4-liabilities-in-disposal-groups), liabilities to be sold with them.** Any debts that will pass to the buyer along with a group of assets.

**[TAC17 Inventories](#tac17-inventories): Inventories**

- **[Ledger 1](#ledger-1-inventory-movements), stock movements.** Opening stock, purchases, amounts used, write-downs and closing stock, with columns for drugs, consumables, energy and others. The prior year is in ledger 2.

**[TAC18 Receivables](#tac18-receivables): Receivables**

- **[Ledger 1](#ledger-1-receivables), money owed to the trust.** Lists debtors and prepayments, split between those due within a year and later. It also shows how much is owed by other NHS bodies.
- **[Ledger 2](#ledger-2-allowances-for-credit-losses-doubtful-debts), allowance for bad debts.** How the allowance changed: new amounts, debts written off and allowances no longer needed.
- **[Ledger 3](#ledger-3-other-assets), other assets.** A few items that fit nowhere else, such as a pension scheme in surplus.
- **[Ledger 4](#ledger-4-finance-lease-receivables---maturity-analysis), finance leases: when the money is due.** For property and equipment the trust leases out on a long-term basis, the receipts expected in each future period. The prior year is in ledger 5.
- **[Ledger 6](#ledger-6-movements-in-the-carrying-value-of-finance-lease-receivables-net-investment-in-the-lease), finance leases: movements in the year.** How the amount owed by those tenants changed, through new leases, interest and receipts. The prior year is in ledger 7.

**[TAC19 CCE](#tac19-cce): Cash and cash equivalents**

- **[Ledger 1](#ledger-1-cash-and-cash-equivalents-movements), movement in cash.** Opening cash, the change in the year and closing cash.
- **[Ledger 2](#ledger-2-breakdown-of-cash-and-cash-equivalents), where the cash is held.** Splits it between the Government Banking Service, commercial banks and deposits, then takes off overdrafts to reach the cash flow statement figure.
- **[Ledger 3](#ledger-3-third-party-assets-held), money held for others.** Cash that belongs to someone else, so it is not in the trust's own balance.

## How to read this page

Each book opens with a short explanation, followed by its ledgers and the codes inside them. The wording after each code is
NHS England's own, from the 2025/26 guide, so dates in it refer to that year. The sign in brackets is the one NHS England
expects.

Where a ledger has more than one column, the columns are listed first, because you need the MainCode as well as the SubCode.
If these terms are new to you, read [the All data sheet](../data_dictionary.md#3-the-all-data-sheet-the-figures) first.

---

## TAC12 Impairment

**Impairments**

An impairment is recorded when an asset is worth less than its book value. For trusts this is often the result of revaluing buildings, not of physical damage: a new hospital wing may be valued at less than it cost to build. It is a non-cash charge, but it can turn a small operating surplus into a large reported deficit, so this project shows results before and after impairments.

### Ledger 1: Impairments of assets

Columns: `A12CY01` Net impairments, `A12CY02` Impairments, `A12CY03` Reversals.

*Impairments and (reversals) charged to operating surplus / deficit*

- `IMP0010` Loss or damage resulting from normal operations
- `IMP0015` Over specification of assets
- `IMP0020` Abandonment of assets in the course of construction
- `IMP0025` Unforeseen obsolescence
- `IMP0030` Loss as a result of a catastrophe
- `IMP0035` Other
- `IMP0040` Changes in market price
- `IMP0044` Impairments of charitable fund assets
- `IMP0045` Total impairments and (reversals) charged to operating surplus / deficit

*Other lines*

- `IMP0050` Total net impairments charged to revaluation reserve
- `IMP0055` Total impairments and (reversals)

---

## TAC13 Intangibles

**Intangible assets**

This is the fixed asset note for assets with no physical form, mostly software. It follows the usual pattern: opening cost, additions, disposals and closing cost, then the same for amortisation, then net book value.

### Ledger 1: Intangible assets

Columns: `A13CY01` Total, `A13CY02` Software licences, `A13CY03` Licences & trademarks, `A13CY04` Patents, `A13CY05` IT (internally generated and 3rd party), `A13CY06` Development expenditure, `A13CY07` Goodwill, `A13CY08` Websites, `A13CY09` Intangible assets under construction, `A13CY10` Other (purchased), `A13CY11` Charitable fund intangible assets.

- `INT0010` Cost at 1 April 2025 - brought forward (+)
- `INT0040` At start of period for new FTs (+)
- `INT0050` Transfers by absorption (+/-)
- `INT0060` Additions - purchased / internally generated (+)
- `INT0080` Additions - donations of physical assets (non-cash) (+)
- `INT0090` Additions - assets purchased from cash donations/grants (+)
- `INT0095` Transfer of donated assets (non-cash) from consolidated charitable fund to trust (+)
- `INT0145` Remeasurements - retranslation gains / (losses) on foreign operations (+/-)
- `INT0150` Reclassifications (+/-)
- `INT0160` Transfers to/from assets held for sale and assets in disposal groups (+/-)
- `INT0170` Disposals/derecognition (-)
- `INT0180` Transfer to FT upon authorisation (-)
- `INT0190` Cost at 31 March 2026 (+)
- `INT0200` Accumulated amortisation at 1 April 2025 - brought forward (+)
- `INT0230` At start of period for new FTs (+)
- `INT0240` Transfers by absorption (+/-)
- `INT0250` Provided during the year (+)
- `INT0255` Transfer of donated assets (non-cash) from consolidated charitable fund to trust (-)
- `INT0260` Impairments charged to operating expenses (+)
- `INT0280` Reversal of impairments credited to operating expenses (-)
- `INT0305` Remeasurements - retranslation gains / (losses) on foreign operations (+/-)
- `INT0310` Reclassifications (+/-)
- `INT0320` Transfers to/from assets held for sale and assets in disposal groups (+/-)
- `INT0330` Disposals/derecognition (-)
- `INT0340` Transfer to FT upon authorisation (-)
- `INT0350` Accumulated amortisation at 31 March 2026 (+)
- `INT0360` Net book value at 31 March 2026 (+)

The prior year figures are in ledger 3, which uses the same lines and adds these:

- `INT0020` Prior period adjustment (+/-)
- `INT0030` Valuation / gross cost at 1 April 2024 - restated (+)
- `INT0100` Impairments charged to operating expenses (-)
- `INT0110` Impairments charged to the revaluation reserve (-)
- `INT0120` Reversal of impairments credited to operating expenses (+)
- `INT0130` Reversal of impairments credited to the revaluation reserve (+)
- `INT0140` Revaluations (+/-)
- `INT0210` Prior period adjustment (+/-)
- `INT0220` Accumulated amortisation at 1 April 2024 - restated (+)
- `INT0270` Impairments charged to the revaluation reserve (+)
- `INT0290` Reversal of impairments credited to the revaluation reserve (-)
- `INT0300` Revaluations (+/-)

### Ledger 6: Range of lives of intangible assets

Columns: `A13CY15` Min life (years), `A13CY16` Max life (years).

*Intangible assets - internally generated*

- `INT0390` Information technology (+)
- `INT0400` Development expenditure (+)
- `INT0410` Websites (+)

*Intangible assets - purchased*

- `INT0430` Software licences (+)
- `INT0440` Licences & trademarks (+)
- `INT0450` Patents (+)
- `INT0460` Other (purchased) (+)

---

## TAC14 PPE

**Property, plant and equipment**

This is the main fixed asset note. The rows show the movements in the year and the columns show the type of asset, so the MainCode tells you whether a figure is for land, buildings or equipment. The first block is cost or valuation, the second is accumulated depreciation, and the net book value agrees to the balance sheet.

Additions are split by how they were paid for (purchased, donated, or funded by grant), which matters because donated assets do not use the trust's own capital allowance.

### Ledger 1: Property, plant and equipment

Columns: `A14CY01` Total, `A14CY02` Land, `A14CY03` Buildings excluding dwellings, `A14CY04` Dwellings, `A14CY05` Assets under construction and payments on account, `A14CY06` Plant & machinery, `A14CY07` Transport equipment, `A14CY08` Information technology, `A14CY09` Furniture & fittings, `A14CY10` Charitable fund PPE assets.

- `PPE0010` Valuation / gross cost at 1 April 2025 - brought forward (+)
- `PPE0040` At start of period for new FTs (+)
- `PPE0050` Transfers by absorption (+/-)
- `PPE0060` Additions - purchased (including capital lifecycle additions) (+)
- `PPE0070` Additions - IFRIC 12 scheme assets (excluding lifecycle) (+)
- `PPE0080` Additions - donations of physical assets (non-cash) (+)
- `PPE0090` Additions - assets purchased from cash donations/grants (+)
- `PPE0095` Transfer of donated assets (non-cash) from consolidated charitable fund to trust (+)
- `PPE0096` Additions - assets re-recognised at the end of an intra-government finance lease (trust was lessor) (+)
- `PPE0097` Additions - assets re-recognised at the end of an external to government finance lease (trust was lessor) (+)
- `PPE0100` Impairments charged to operating expenses (-)
- `PPE0110` Impairments charged to the revaluation reserve (-)
- `PPE0120` Reversal of impairments credited to operating expenses (+)
- `PPE0130` Reversal of impairments credited to the revaluation reserve (+)
- `PPE0140` Revaluations (+/-)
- `PPE0145` Remeasurements - retranslation gains / (losses) on foreign operations (+/-)
- `PPE0150` Reclassifications (+/-)
- `PPE0160` Transfers to/from assets held for sale and assets in disposal groups (+/-)
- `PPE0170` Disposals/derecognition (-)
- `PPE0172` Disposals - new finance lease (lessor) (-)
- `PPE0151` Reclassifications from RoU assets where ownership has transferred (+)
- `PPE0180` Transfer to FT upon authorisation (-)
- `PPE0190` Valuation/gross cost at 31 March 2026 (+)
- `PPE0200` Accumulated depreciation at 1 April 2025 - brought forward (+)
- `PPE0230` At start of period for new FTs (+)
- `PPE0240` Transfers by absorption (+/-)
- `PPE0250` Provided during the year (+)
- `PPE0255` Transfer of donated assets (non-cash) from consolidated charitable fund to trust (-)
- `PPE0260` Impairments charged to operating expenses (+)
- `PPE0270` Impairments charged to the revaluation reserve (+)
- `PPE0280` Reversal of impairments credited to operating expenses (-)
- `PPE0290` Reversal of impairments credited to the revaluation reserve (-)
- `PPE0300` Revaluations (+/-)
- `PPE0305` Remeasurements - retranslation gains / (losses) on foreign operations (+/-)
- `PPE0310` Reclassifications (+/-)
- `PPE0320` Transfers to/from assets held for sale and assets in disposal groups (+/-)
- `PPE0330` Disposals/derecognition (-)
- `PPE0332` Disposals - new finance lease (lessor) (-)
- `PPE0311` Reclassifications from RoU assets where ownership has transferred (+)
- `PPE0340` Transfer to FT upon authorisation (-)
- `PPE0350` Accumulated depreciation at 31 March 2026 (+)

The prior year figures are in ledger 3, which uses the same lines and adds these:

- `PPE0020` Prior period adjustment (+/-)
- `PPE0030` Valuation / gross cost at 1 April 2024 - restated (+)
- `ROU0145` Remeasurements - retranslation gains / (losses) on foreign operations (+/-)
- `PPE0210` Prior period adjustment (+/-)
- `PPE0220` Accumulated depreciation at 1 April 2024 - restated (+)

### Ledger 4: Property, plant and equipment financing

Columns: `A14CY01` Total, `A14CY02` Land, `A14CY03` Buildings excluding dwellings, `A14CY04` Dwellings, `A14CY05` Assets under construction and payments on account, `A14CY06` Plant & machinery, `A14CY07` Transport equipment, `A14CY08` Information technology, `A14CY09` Furniture & fittings, `A14CY10` Charitable fund PPE assets.

- `PPE0360` Owned - purchased (+)
- `PPE0380` On-SoFP PFI contracts and other service concession arrangements (+)
- `PPE0390` Off-SoFP PFI residual interests (+)
- `PPE0410` Owned - donated / granted (+)
- `PPE0420` NBV total at 31 March 2026 (+)

The prior year figures are in ledger 5, with the same lines.

### Ledger 10: Range of lives of property, plant and equipment

Columns: `A14CY15` Min life (years), `A14CY16` Max life (years).

- `PPE0490` Land (+)
- `PPE0500` Buildings excluding dwellings (+)
- `PPE0510` Dwellings (+)
- `PPE0520` Plant & machinery (+)
- `PPE0530` Transport equipment (+)
- `PPE0540` Information technology (+)
- `PPE0550` Furniture & fittings (+)

---

## TAC14A RoU Assets

**Right of use assets**

Under IFRS 16 a leased asset goes on the balance sheet as a **right of use asset**. This has applied to the NHS since 1 April 2022, so there is nothing here for 2021/22. A **peppercorn lease** is one with little or no rent, which is common between public bodies.

### Ledger 1: Right of use assets

Columns: `A14ACY01` Total, `A14ACY02` Property (land and buildings), `A14ACY03` Plant & machinery, `A14ACY04` Transport equipment, `A14ACY05` Information technology, `A14ACY06` Furniture & fittings, `A14ACY07` Intangible assets, `A14ACY08` Charitable fund RoU assets, `A14ACY13` Of which: leased from DHSC group bodies.

- `ROU0010` Valuation / gross cost at 1 April 2025 - brought forward (+)
- `ROU0040` At start of period for new FTs (+)
- `ROU0050` Transfers by absorption (+/-)
- `ROU0070` Additions - lease liability (+)
- `ROU0071` Additions - up front lease payments (before or on commencement) (+)
- `ROU0072` Additions - initial direct costs of obtaining a lease (+)
- `ROU0073` Additions - cash lease incentives (reduce the RoU addition value) (-)
- `ROU0080` Additions - peppercorn leases (+)
- `ROU0081` Re-recognition of RoU asset at end of sublease - intra-gov sublease (+)
- `ROU0082` Re-recognition of RoU asset at end of sublease - ext to gov sublease (+)
- `ROU0096` Remeasurements of the lease liability (+/-)
- `ROU0097` Dilapidation provisions arising (capitalised in RoU asset) (+)
- `ROU0098` Dilapidation provisions reversed unused (-)
- `ROU0099` Dilapidation provisions - change in discount rate (+/-)
- `ROU0100` Impairments charged to operating expenses (-)
- `ROU0110` Impairments charged to the revaluation reserve (-)
- `ROU0120` Reversal of impairments credited to operating expenses (+)
- `ROU0130` Reversal of impairments credited to the revaluation reserve (+)
- `ROU0140` Revaluations (+/-)
- `ROU0145` Remeasurements - retranslation gains / (losses) on foreign operations (+/-)
- `ROU0150` Reclassifications (+/-)
- `ROU0171` Disposals/derecognition - lease termination (-)
- `ROU0172` Disposals/derecognition - peppercorn lease termination (-)
- `ROU0173` Disposals/derecognition - new sublease (leased to intra-government body) (-)
- `ROU0174` Disposals/derecognition - new sublease (leased to external to government) (-)
- `ROU0175` Disposals/derecognition - new peppercorn sublease (intra-government) (-)
- `ROU0176` Disposals/derecognition - new peppercorn sublease (ext to government) (-)
- `ROU0151` Reclassifications to PPE where ownership has transferred (-)
- `ROU0180` Transfer to FT upon authorisation (-)
- `ROU0190` Valuation/gross cost at 31 March 2026 (+)
- `ROU0200` Accumulated depreciation at 1 April 2025 - brought forward (+)
- `ROU0230` At start of period for new FTs (+)
- `ROU0240` Transfers by absorption (+/-)
- `ROU0250` Provided during the year - right of use asset (+)
- `ROU0251` Provided during the year - peppercorn leased asset (+)
- `ROU0260` Impairments charged to operating expenses (+)
- `ROU0270` Impairments charged to the revaluation reserve (+)
- `ROU0280` Reversal of impairments credited to operating expenses (-)
- `ROU0290` Reversal of impairments credited to the revaluation reserve (-)
- `ROU0300` Revaluations (+/-)
- `ROU0305` Remeasurements - retranslation gains / (losses) on foreign operations (+/-)
- `ROU0310` Reclassifications (+/-)
- `ROU0331` Disposals/derecognition - lease termination (-)
- `ROU0332` Disposals/derecognition - peppercorn lease termination (-)
- `ROU0333` Disposals/derecognition - new sublease (leased to intra-government body) (-)
- `ROU0334` Disposals/derecognition - new sublease (leased to external to government) (-)
- `ROU0335` Disposals/derecognition - new peppercorn sublease (intra-government) (-)
- `ROU0336` Disposals/derecognition - new peppercorn sublease (ext to government) (-)
- `ROU0311` Reclassifications to PPE where ownership has transferred (-)
- `ROU0340` Transfer to FT upon authorisation (-)
- `ROU0350` Accumulated depreciation at 31 March 2026 (+)
- `ROU0360` Net book value at 31 March 2026 (+)

*Of which*

- `ROU0361` Leased from other NHS providers (+)
- `ROU0362` Leased from other DHSC group bodies (+)

The prior year figures are in `TAC14X RoU Assets PY`, which uses the same lines and adds these:

- `ROU0020` Prior period adjustment (+/-)
- `ROU0030` Valuation / gross cost at 1 April 2024 - restated (+)
- `ROU0210` Prior period adjustment (+/-)
- `ROU0220` Accumulated depreciation at 1 April 2024 - restated (+)

---

## TAC14X RoU Assets PY

**Right of use assets, prior year**

This holds the prior year figures for `TAC14A RoU Assets` and uses the same codes. All its rows are `PY`, so none of them reach the project's reporting tables.

The lines are listed under [TAC14A RoU Assets](#tac14a-rou-assets).

---

## TAC15 Investments & groups

**Investments**

This covers property held for rent or growth instead of patient care, stakes in joint ventures and associates, and other financial investments, including those held by NHS charities. For most trusts the amounts are small.

### Ledger 1: Investment property

Columns: `A15CY01` Investment property, `A15CY01A` RoU assets classified as investment property, `A15CY02` Charitable fund investment property.

- `IGR0010` Carrying value at 1 April (+)
- `IGR0020` Prior period adjustments (+/-)
- `IGR0030` Carrying value at 1 April - restated (+)
- `IGR0040` At start of period for new FTs (+)
- `IGR0050` Transfers by absorption (+)
- `IGR0060` Additions (+)
- `IGR0062` Remeasurements of the lease liability (+/-)
- `IGR0065` Capitalised dilapidation provisions (+/-)
- `IGR0080` Fair value gains [taken to I&E] (+)
- `IGR0090` Fair value losses (impairment) [taken to I&E] (-)
- `IGR0100` Reclassifications to/from PPE (+/-)
- `IGR0105` Reclassifications to/from RoU assets (+/-)
- `IGR0110` Transfers to/from assets held for sale and assets in disposal groups (+/-)
- `IGR0120` Disposals (-)
- `IGR0130` Transfer to FT upon authorisation (-)
- `IGR0140` Carrying value at 31 March (+)

### Ledger 2: Investments in joint ventures and associates (equity accounting)

Columns: `A15CY03` Investments in JVs and associates outside of the WGA boundary, `A15CY04` Investments in JVs and associates designated as DHSC group bodies.

- `IGR0190` Carrying value at 1 April (+)
- `IGR0200` Prior period adjustments (+/-)
- `IGR0210` Carrying value at 1 April - restated (+)
- `IGR0220` At start of period for new FTs (+)
- `IGR0230` Transfers by absorption (+)
- `IGR0240` Additions (+)
- `IGR0250` Share of profit/(loss) (+/-)
- `IGR0260` Impairments (-)
- `IGR0270` Reversal of impairment (+)
- `IGR0280` Transfers to/from assets held for sale and assets in disposal groups (+/-)
- `IGR0290` Disbursements / dividends received (-)
- `IGR0300` Disposals (-)
- `IGR0310` Share of Other Comprehensive Income recognised by joint ventures/associates (+/-)
- `IGR0320` Other equity movements (translation gains/losses) (+/-)
- `IGR0330` Transfer to FT upon authorisation (-)
- `IGR0340` Carrying value at 31 March (+)

### Ledger 3: Other investments / financial assets (non-current)

Columns: `A15CY01` Other investment / financial assets, `A15CY02` Charitable fund investments.

- `IGR0350` Carrying value at 1 April (+)
- `IGR0360` Prior period adjustments (+/-)
- `IGR0370` Carrying value at 1 April - restated (+)
- `IGR0380` At start of period for new FTs (+)
- `IGR0390` Transfers by absorption (+)
- `IGR0400` Additions (+)
- `IGR0410` Fair value gains [taken to I&E] (for assets held at FV through I&E) (+)
- `IGR0420` Fair value losses [taken to I&E] (for assets held at FV through I&E) (-)
- `IGR0430` Fair value movements [taken to OCI] (for financial assets mandated as FV through OCI) (+/-)
- `IGR0435` Fair value movements [taken to OCI] (for equity instruments designated as FV through OCI) (+/-)
- `IGR0439` (Increase)/decrease in credit loss allowance (stages 1 and 2)
- `IGR0440` Net impairments on credit impaired financial assets (stage 3 credit losses)
- `IGR0460` Transfers to/from assets held for sale and assets in disposal groups (+/-)
- `IGR0470` Amortisation at the effective interest rate (assets held at amortised cost only where applicable) (+/-)
- `IGR0475` Current portion of loans receivable transferred to current financial assets (-)
- `IGR0480` Disposals (-)
- `IGR0490` Transfer to FT upon authorisation (-)
- `IGR0500` Carrying value at 31 March (+)

### Ledger 4: Other investments / financial assets (current)

Columns: `A15CY01` Other investment / financial assets, `A15CY02` Charitable fund investments.

- `IGR0505` Loans receivable within 12 months transferred from non-current financial assets (+)
- `IGR0510` NLF deposits (where not considered to be cash equivalents) (+)
- `IGR0515` Other current financial assets (+)
- `IGR0520` Total current investments / financial assets at 31 March (+)

---

## TAC16 AHFS

**Assets held for sale**

AHFS stands for assets held for sale. When a trust decides to sell a building or piece of land, it moves from the fixed asset books to this one.

### Ledger 1: Non-current assets for sale and assets in disposal groups

Columns: `A16CY01` Total, `A16CY02` Intangible assets, `A16CY03` PPE: Land, `A16CY04` PPE: Buildings excl. dwellings, `A16CY05` PPE: Dwellings, `A16CY06` PPE: Assets under construction, `A16CY07` PPE: Plant & machinery, `A16CY08` PPE: Transport equipment, `A16CY09` PPE: Information technology, `A16CY10` PPE: Furniture & fittings, `A16CY11` Investment properties, `A16CY12` Interests in JVs and associates, `A16CY13` Other investments / financial assets, `A16CY14` Charitable fund assets held for sale.

- `AHS0010` NBV of non-current assets for sale and assets in disposal groups at 1 April 2025 - brought forward (+)
- `AHS0040` At start of period for new FTs (+)
- `AHS0050` Transfers by absorption (+/-)
- `AHS0060` Plus assets classified as available for sale in the year (+)
- `AHS0065` Assets purchased for subsequent disposal (+)
- `AHS0070` Less assets sold in year (-)
- `AHS0080` Less impairment of assets held for sale (-)
- `AHS0090` Plus reversal of impairment of assets held for sale (+)
- `AHS0100` Less assets no longer classified as held for sale, for reasons other than disposal by sale (-)
- `AHS0110` Transfer to FT upon authorisation (-)
- `AHS0120` NBV of non-current assets for sale and assets in disposal groups at 31 March 2026 (+)

The prior year figures are in ledger 3, which uses the same lines and adds these:

- `AHS0020` Prior period adjustment (+/-)
- `AHS0030` NBV of non-current assets for sale and assets in disposal groups at 1 April 2024 - restated (+)

### Ledger 4: Liabilities in disposal groups

*Categorised as*

- `AHS0130` Provisions (+)
- `AHS0140` Trade and other payables (+)
- `AHS0150` Other (+)
- `AHS0160` Total (+)

---

## TAC17 Inventories

**Inventories**

This is the stock note: opening stock, purchases, amounts used and closing stock. The columns separate drugs from other consumables.

### Ledger 1: Inventory movements

Columns: `A17CY01` Total, `A17CY02` Drugs, `A17CY03` Consumables, `A17CY03A` Consumables donated from DHSC group bodies, `A17CY04` Work in progress, `A17CY05` Energy, `A17CY06` Other, `A17CY07` Charitable fund inventory.

- `INV0010` Carrying value at 1 April 2025 - brought forward (+)
- `INV0040` At start of period for new FTs (+)
- `INV0050` Transfers by absorption (+/-)
- `INV0060` Additions (purchased) (+)
- `INV0070` Inventories consumed (recognised in expenses) (-)
- `INV0080` Write-down of inventories recognised as an expense (-)
- `INV0090` Reversal of any write down of inventories (+)
- `INV0100` Transfer (to) / from inventory work in progress
- `INV0110` Other (+/-)
- `INV0115` Movement in charitable funds inventories (+/-)
- `INV0120` Transfer to FT upon authorisation (-)
- `INV0130` Carrying value at 31 March 2026 (+)

*Of which*

- `INV0140` Held at lower of cost and NRV (+)
- `INV0150` Held at fair value less costs to sell (+)

The prior year figures are in ledger 2, which uses the same lines and adds these:

- `INV0020` Prior period adjustment (+/-)
- `INV0030` Carrying value at 1 April 2024 - restated (+)

---

## TAC18 Receivables

**Receivables**

This is the debtors note. **Contract receivables** are amounts earned from customers, mainly other NHS bodies. The **allowance for credit losses** is the bad debt provision. The later ledgers deal with property the trust leases out to others.

### Ledger 1: Receivables

*Current*

- `REC0001` Contract receivables (IFRS 15): invoiced (+)
- `REC0002` Contract receivables (IFRS 15): not yet invoiced / non-invoiced (+)
- `REC0005` Contract assets (IFRS 15) (+)
- `REC0020` Capital receivables (including accrued capital related income) (+)
- `REC0039` Allowance for impaired contract receivables / assets (-)
- `REC0040` Allowance for impaired other receivables (-)
- `REC0050` Deposits and advances (+)
- `REC0060` Prepayments (revenue) [non-PFI] (+)
- `REC0070` Prepayments (capital) [non-PFI] (+)
- `REC0080` PFI prepayments - capital contributions (+)
- `REC0090` PFI lifecycle prepayments (revenue) (+)
- `REC0100` PFI lifecycle prepayments (capital) (+)
- `REC0110` Interest receivable (excludes finance lease interest) (+)
- `REC0119` Finance lease receivables - invoiced / due but not yet paid (included in AoB) (+)
- `REC0120` Finance lease receivables - not yet invoiced / not relating to current year (excluded from AoB) (+)
- `REC0125` Operating lease receivables (+)
- `REC0130` PDC dividend receivable (+)
- `REC0140` VAT receivable (+)
- `REC0150` Corporation and other taxes receivable (+)
- `REC0155` Clinician pension tax provision reimbursement funding from NHSE (+)
- `REC0160` Other receivables (+)
- `REC0165` NHS charitable funds: receivables (+)
- `REC0170` Total current receivables (+)

*Non-current*

- `REC0171` Contract receivables (IFRS 15): invoiced (+)
- `REC0172` Contract receivables (IFRS 15): not yet invoiced / non-invoiced (+)
- `REC0175` Contract assets (IFRS 15) (+)
- `REC0190` Capital receivables (including accrued capital related income) (+)
- `REC0209` Allowance for impaired contract receivables / assets (-)
- `REC0210` Allowance for impaired other receivables (-)
- `REC0220` Deposits and advances (+)
- `REC0230` Prepayments (revenue) [non-PFI] (+)
- `REC0240` Prepayments (capital) [non-PFI] (+)
- `REC0250` PFI prepayments - capital contributions (+)
- `REC0260` PFI lifecycle prepayments (revenue) (+)
- `REC0270` PFI lifecycle prepayments (capital) (+)
- `REC0280` Interest receivable (+)
- `REC0290` Finance lease receivables (excluded from AoB) (+)
- `REC0295` Operating lease receivables (+)
- `REC0300` VAT receivable (+)
- `REC0310` Corporation and other taxes receivable (+)
- `REC0315` Clinician pension tax provision reimbursement funding from NHSE (+)
- `REC0320` Other receivables (+)
- `REC0325` NHS charitable funds: receivables (+)
- `REC0330` Total non-current receivables (+)

*Other lines*

- `REC0335` Total receivables (+)

*Of which receivable from NHS and DHSC group bodies*

- `REC0340` Current (+)
- `REC0350` Non-current (+)

### Ledger 2: Allowances for credit losses (doubtful debts)

Columns: `A18CY01` Total, `A18CY14A` Contract receivables and contract assets due from DHSC group bodies, `A18CY14B` Contract receivables and contract assets due from other bodies, `A18CY15A` All other receivables due from DHSC group bodies, `A18CY15B` All other receivables due from other bodies.

- `REC1100` Allowance for credit losses at 1 April - brought forward (+)
- `REC1110` Prior period adjustments (+/-)
- `REC1120` Allowance for credit losses at 1 April - restated (+)
- `REC1130` At start of period for new FTs (+/-)
- `REC1140` Transfer by absorption (+/-)
- `REC1150` New allowances arising (+)
- `REC1160` Changes in the calculation of existing allowances (+/-)
- `REC1170` Reversals of allowances (where receivable is collected in-year) (-)
- `REC1180` Utilisation of allowances (where receivable is written off) (-)
- `REC1190` Changes arising following modification of contractual cash flows (+/-)
- `REC1200` Foreign exchange and other changes (+/-)
- `REC1210` Transfer to FT upon authorisation (+/-)
- `REC1220` Total allowance for credit losses at 31 March (+)
- `REC1230` Loss / (gain) recognised in expenditure (+)

### Ledger 3: Other assets

*Current*

- `REC0590` Other assets (+)
- `REC0591` Insurance contract assets (+)
- `REC0592` Reinsurance contract assets (+)
- `REC0600` Short term PFI receivable (+)
- `REC0610` Total other current assets (+)

*Non-current*

- `REC0620` Net defined benefit pension scheme asset (+)
- `REC0621` Insurance contract assets (+)
- `REC0622` Reinsurance contract assets (+)
- `REC0630` Other assets (+)
- `REC0640` Total other non-current assets (+)

### Ledger 4: Finance lease receivables - maturity analysis

*Undiscounted future lease receipts receivable in*

- `REC1400` Not later than one year (+)
- `REC1410` Later than one year and not later than two years (+)
- `REC1420` Later than two years and not later than three years (+)
- `REC1430` Later than three years and not later than four years (+)
- `REC1440` Later than four years and not later than five years (+)
- `REC1450` Later than five years. (+)

*Other lines*

- `REC1460` Total future finance lease payments to be received (+)
- `REC1470` Estimated value of unguaranteed residual interest (+)
- `REC1480` Unearned interest income (-)
- `REC1490` Allowance for uncollectable lease payments (-)
- `REC1500` Net investment in lease (net lease receivable) (+)

*Of which*

- `REC1535` Leased to other NHS providers (+)
- `REC1540` Leased to other DHSC group bodies (+)

The prior year figures are in ledger 5, with the same lines.

### Ledger 6: Movements in the carrying value of finance lease receivables (net investment in the lease)

- `REC1250` Finance lease receivables at 1 April 2025 - brought forward (+)
- `REC1290` At start of period for New FTs (+)
- `REC1300` Transfers by absorption (+)
- `REC1310` Additions - new finance leases of assets previously held in PPE (+)
- `REC1311` Additions - new finance subleases of previously held RoU assets (+)
- `REC1312` Additions - finance subleases granted simultaneously with the headlease (+)
- `REC1320` Interest arising (unwinding of discount) (+)
- `REC1330` Remeasurements of lease receivables - taken to I&E (+/-)
- `REC1340` Remeasurements of lease receivables - arising from movements in head lease liability passed on to sublessee (+/-)
- `REC1345` Movement in allowances for uncollectable lease payments (amounts arising or reversed) (+/-)
- `REC1350` Lease receipts (cash payments received) (-)
- `REC1360` Derecognition due to lease termination (-)
- `REC1370` Transfer to FT upon authorisation (+)
- `REC1380` Finance lease receivables at 31 March 2026 (+)

The prior year figures are in ledger 7, which uses the same lines and adds these:

- `REC1260` Prior period adjustment (+/-)
- `REC1270` Finance lease receivables at 1 April 2024 - restated (+)

---

## TAC19 CCE

**Cash and cash equivalents**

This shows where the cash is held. Most of it sits with the **Government Banking Service** rather than a commercial bank. Ledger 2 also explains the difference between cash on the balance sheet and cash on the cash flow statement, which is any bank overdraft. **Third party assets** in ledger 3 are money held for others, such as patients, and do not belong to the trust.

The second column holds charitable fund cash. Add both columns together when agreeing cash to the main statements.

**In this project:** used in `v_statement_reconciliation` to reconcile cash.

### Ledger 1: Cash and cash equivalents movements

Columns: `A19CY01` Cash and cash equivalents, `A19CY02` Charitable funds: cash and cash equivalents.

- `CCE0010` At 1 April (+)
- `CCE0020` Prior period adjustments (+/-)
- `CCE0030` At 1 April (restated) (+)
- `CCE0040` At start of period for new FTs (+)
- `CCE0050` Transfers by absorption (+)
- `CCE0060` Net change in year (+/-)
- `CCE0070` Transfers to FT upon authorisation (+/-)
- `CCE0080` At 31 March (+)

### Ledger 2: Breakdown of cash and cash equivalents

Columns: `A19CY01` Cash and cash equivalents, `A19CY02` Charitable funds: cash and cash equivalents.

*Total cash and cash equivalents balance at period end is broken down into*

- `CCE0090` Cash at commercial banks and in hand (+)
- `CCE0100` Cash with the Government Banking Service (+)
- `CCE0110` Deposits with the National Loan Fund (+)
- `CCE0120` Other current investments (+)
- `CCE0130` Total cash and cash equivalents as in SoFP (+)

*Other lines*

- `CCE0140` Bank overdrafts (GBS and commercial banks) (-)
- `CCE0150` Drawdown in committed facility (non-DHSC) (-)
- `CCE0160` Total cash and cash equivalents as in SoCF (+/-)

### Ledger 3: Third party assets held

- `CCE0170` Bank balances (+)
- `CCE0180` Monies on deposit (+)
- `CCE0190` Total third party assets (+)

---

Previous: [Income and costs](2_income_and_costs.md) | [Main data dictionary](../data_dictionary.md) | Next: [Liabilities](4_liabilities.md)
