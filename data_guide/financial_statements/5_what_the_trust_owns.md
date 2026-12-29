# Notes on What the Trust Owns

The nine books behind the asset side of the balance sheet, from software and buildings to stock, debtors and cash.

## Contents

1. [Intangible Assets (TAC13 Intangibles)](#intangible-assets-tac13-intangibles)
2. [Property, Plant and Equipment (TAC14 PPE)](#property-plant-and-equipment-tac14-ppe)
3. [Right of Use Assets (TAC14A RoU Assets)](#right-of-use-assets-tac14a-rou-assets)
4. [Right of Use Assets, Prior Year (TAC14X RoU Assets PY)](#right-of-use-assets-prior-year-tac14x-rou-assets-py)
5. [Investments (TAC15 Investments & Groups)](#investments-tac15-investments--groups)
6. [Assets Held for Sale (TAC16 AHFS)](#assets-held-for-sale-tac16-ahfs)
7. [Inventories (TAC17 Inventories)](#inventories-tac17-inventories)
8. [Receivables (TAC18 Receivables)](#receivables-tac18-receivables)
9. [Cash and Cash Equivalents (TAC19 CCE)](#cash-and-cash-equivalents-tac19-cce)

Each book is explained in the same order: what it is, what it contains, what the figures show and its account codes.

---

# Intangible Assets (TAC13 Intangibles)

## What TAC13 Intangibles Is

This is the fixed asset note for assets with no physical form, mostly software. It follows the usual pattern: opening cost, additions, disposals and closing cost, then the same for amortisation, then net book value.

## What TAC13 Intangibles Contains

Two ledgers, 34 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Intangible Assets](#ledger-1-intangible-assets) | Follows software, licences and similar assets from opening cost to closing book value, one column for each type. | 27 | `INT` |
| [Ledger 6: Range of Lives of Intangible Assets](#ledger-6-range-of-lives-of-intangible-assets) | The shortest and longest number of years over which each type of asset is written off. | 7 | `INT` |

## What the TAC13 Intangibles Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The note has two halves, cost and amortisation, and ends with **net book value** (`INT0360`).

**Cost.** This half follows what the trust paid for its intangible assets:

- Opening cost (`INT0010`) is brought forward from last year.
- Purchased and internally generated additions (`INT0060`) are the main increase.
- Reclassifications (`INT0150`) move finished projects into the right group.
- Disposals (`INT0170`) are assets no longer used, usually old software.

The half ends with closing cost (`INT0190`).

**Amortisation.** This half follows how much of that cost has been written off:

- Opening amortisation (`INT0200`) is brought forward.
- The charge for the year (`INT0250`) agrees with `EXP0250` in [TAC08](3_expenditure_and_staff.md#operating-expenditure-tac08-op-exp).
- Disposals (`INT0330`) remove the amortisation on assets no longer used. In 2025/26 they almost equalled the cost removed, so most of those assets were already fully written off.

The half ends with closing amortisation (`INT0350`).

**Net book value.** Cost less amortisation gives `INT0360`, the intangible assets line on the balance sheet (`BAL1100`). Software licences (`A13CY02`) were almost half of it in 2025/26, followed by assets under construction (`A13CY09`), which are systems not yet in use.

**Useful lives.** Ledger 6 gives the shortest and longest number of years over which each type of asset is written off. It holds years, not pounds.

## TAC13 Intangibles Account Codes

### Ledger 1: Intangible Assets

Follows software, licences and similar assets from opening cost to closing book value, one column for each type.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A13CY01` | Total |
| `A13CY02` | Software licences |
| `A13CY03` | Licences & trademarks |
| `A13CY04` | Patents |
| `A13CY05` | IT (internally generated and 3rd party) |
| `A13CY06` | Development expenditure |
| `A13CY07` | Goodwill |
| `A13CY08` | Websites |
| `A13CY09` | Intangible assets under construction |
| `A13CY10` | Other (purchased) |
| `A13CY11` | Charitable fund intangible assets |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `INT0010` | Cost at 1 April 2025 - brought forward | + |
| `INT0040` | At start of period for new FTs | + |
| `INT0050` | Transfers by absorption | +/- |
| `INT0060` | Additions - purchased / internally generated | + |
| `INT0080` | Additions - donations of physical assets (non-cash) | + |
| `INT0090` | Additions - assets purchased from cash donations/grants | + |
| `INT0095` | Transfer of donated assets (non-cash) from consolidated charitable fund to trust | + |
| `INT0145` | Remeasurements - retranslation gains / (losses) on foreign operations | +/- |
| `INT0150` | Reclassifications | +/- |
| `INT0160` | Transfers to/from assets held for sale and assets in disposal groups | +/- |
| `INT0170` | Disposals/derecognition | - |
| `INT0180` | Transfer to FT upon authorisation | - |
| `INT0190` | Cost at 31 March 2026 | + |
| `INT0200` | Accumulated amortisation at 1 April 2025 - brought forward | + |
| `INT0230` | At start of period for new FTs | + |
| `INT0240` | Transfers by absorption | +/- |
| `INT0250` | Provided during the year | + |
| `INT0255` | Transfer of donated assets (non-cash) from consolidated charitable fund to trust | - |
| `INT0260` | Impairments charged to operating expenses | + |
| `INT0280` | Reversal of impairments credited to operating expenses | - |
| `INT0305` | Remeasurements - retranslation gains / (losses) on foreign operations | +/- |
| `INT0310` | Reclassifications | +/- |
| `INT0320` | Transfers to/from assets held for sale and assets in disposal groups | +/- |
| `INT0330` | Disposals/derecognition | - |
| `INT0340` | Transfer to FT upon authorisation | - |
| `INT0350` | Accumulated amortisation at 31 March 2026 | + |
| `INT0360` | Net book value at 31 March 2026 | + |

The prior year figures are in ledger 3, which uses the same lines and adds these:

| SubCode | Account | Sign |
|---|---|:---:|
| `INT0020` | Prior period adjustment | +/- |
| `INT0030` | Valuation / gross cost at 1 April 2024 - restated | + |
| `INT0100` | Impairments charged to operating expenses | - |
| `INT0110` | Impairments charged to the revaluation reserve | - |
| `INT0120` | Reversal of impairments credited to operating expenses | + |
| `INT0130` | Reversal of impairments credited to the revaluation reserve | + |
| `INT0140` | Revaluations | +/- |
| `INT0210` | Prior period adjustment | +/- |
| `INT0220` | Accumulated amortisation at 1 April 2024 - restated | + |
| `INT0270` | Impairments charged to the revaluation reserve | + |
| `INT0290` | Reversal of impairments credited to the revaluation reserve | - |
| `INT0300` | Revaluations | +/- |

### Ledger 6: Range of Lives of Intangible Assets

The shortest and longest number of years over which each type of asset is written off.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A13CY15` | Min life (years) |
| `A13CY16` | Max life (years) |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Intangible assets - internally generated** | |
| `INT0390` | Information technology | + |
| `INT0400` | Development expenditure | + |
| `INT0410` | Websites | + |
| | **Intangible assets - purchased** | |
| `INT0430` | Software licences | + |
| `INT0440` | Licences & trademarks | + |
| `INT0450` | Patents | + |
| `INT0460` | Other (purchased) | + |

[Back to contents](#contents)

---

# Property, Plant and Equipment (TAC14 PPE)

## What TAC14 PPE Is

This is the main fixed asset note. The rows show the movements in the year and the columns show the type of asset, so the MainCode tells you whether a figure is for land, buildings or equipment. The first block is cost or valuation, the second is accumulated depreciation, and the net book value agrees to the balance sheet.

Additions are split by how they were paid for (purchased, donated, or funded by grant), which matters because donated assets do not use the trust's own capital allowance.

## What TAC14 PPE Contains

Three ledgers, 53 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Property, Plant and Equipment](#ledger-1-property-plant-and-equipment) | Follows land, buildings and equipment from opening cost, through additions, revaluations and disposals, to closing cost and depreciation. | 41 | `PPE` |
| [Ledger 4: Property, Plant and Equipment Financing](#ledger-4-property-plant-and-equipment-financing) | Splits the closing book value between assets the trust bought, assets under private finance schemes and assets it was given. | 5 | `PPE` |
| [Ledger 10: Range of Lives of Property, Plant and Equipment](#ledger-10-range-of-lives-of-property-plant-and-equipment) | The shortest and longest number of years over which each type of asset is depreciated. | 7 | `PPE` |

## What the TAC14 PPE Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The note has two halves, cost and depreciation, for each type of asset. The difference is **net book value** (`PPE0420`).

**Cost or valuation.** This half follows the value of land, buildings and equipment:

- The opening value (`PPE0010`) is brought forward from last year.
- Purchased additions (`PPE0060`) are the trust's capital spending, and the main increase.
- Additions from cash donations and grants (`PPE0090`) are paid for by others.
- Impairments (`PPE0100` and `PPE0110`) are falls in value. The first goes to the operating result and the second to the revaluation reserve.
- Disposals (`PPE0170`) are assets sold or scrapped.

The half ends with the closing value (`PPE0190`).

**Depreciation.** This half follows how much has been charged so far:

- The opening balance (`PPE0200`) is brought forward.
- The charge for the year (`PPE0250`) is the largest part of depreciation in [TAC08](3_expenditure_and_staff.md#operating-expenditure-tac08-op-exp). The rest is on leased assets in TAC14A.
- Revaluations (`PPE0300`) clear old depreciation when buildings are valued again.

The half ends with closing depreciation (`PPE0350`).

**Types of asset.** The columns separate land, buildings and equipment:

- Buildings (`A14CY03`) were more than two thirds of net book value in 2025/26.
- Assets under construction (`A14CY05`) were second. More than half of purchased additions went here first, then moved to another column once finished.
- Plant and machinery (`A14CY06`) covers medical equipment.

**How the assets were financed.** Ledger 4 splits the same net book value by who paid for it:

- Owned and purchased (`PPE0360`) is the largest part.
- On-balance-sheet private finance (`PPE0380`) covers hospitals built under PFI and LIFT.
- Donated or granted (`PPE0410`) is the smallest of the three.

The total (`PPE0420`) is the property, plant and equipment line on the balance sheet (`BAL1110`).

**Useful lives.** Ledger 10 gives the shortest and longest number of years for each type of asset. It holds years, not pounds.

## TAC14 PPE Account Codes

### Ledger 1: Property, Plant and Equipment

Follows land, buildings and equipment from opening cost, through additions, revaluations and disposals, to closing cost and depreciation.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A14CY01` | Total |
| `A14CY02` | Land |
| `A14CY03` | Buildings excluding dwellings |
| `A14CY04` | Dwellings |
| `A14CY05` | Assets under construction and payments on account |
| `A14CY06` | Plant & machinery |
| `A14CY07` | Transport equipment |
| `A14CY08` | Information technology |
| `A14CY09` | Furniture & fittings |
| `A14CY10` | Charitable fund PPE assets |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `PPE0010` | Valuation / gross cost at 1 April 2025 - brought forward | + |
| `PPE0040` | At start of period for new FTs | + |
| `PPE0050` | Transfers by absorption | +/- |
| `PPE0060` | Additions - purchased (including capital lifecycle additions) | + |
| `PPE0070` | Additions - IFRIC 12 scheme assets (excluding lifecycle) | + |
| `PPE0080` | Additions - donations of physical assets (non-cash) | + |
| `PPE0090` | Additions - assets purchased from cash donations/grants | + |
| `PPE0095` | Transfer of donated assets (non-cash) from consolidated charitable fund to trust | + |
| `PPE0096` | Additions - assets re-recognised at the end of an intra-government finance lease (trust was lessor) | + |
| `PPE0097` | Additions - assets re-recognised at the end of an external to government finance lease (trust was lessor) | + |
| `PPE0100` | Impairments charged to operating expenses | - |
| `PPE0110` | Impairments charged to the revaluation reserve | - |
| `PPE0120` | Reversal of impairments credited to operating expenses | + |
| `PPE0130` | Reversal of impairments credited to the revaluation reserve | + |
| `PPE0140` | Revaluations | +/- |
| `PPE0145` | Remeasurements - retranslation gains / (losses) on foreign operations | +/- |
| `PPE0150` | Reclassifications | +/- |
| `PPE0160` | Transfers to/from assets held for sale and assets in disposal groups | +/- |
| `PPE0170` | Disposals/derecognition | - |
| `PPE0172` | Disposals - new finance lease (lessor) | - |
| `PPE0151` | Reclassifications from RoU assets where ownership has transferred | + |
| `PPE0180` | Transfer to FT upon authorisation | - |
| `PPE0190` | Valuation/gross cost at 31 March 2026 | + |
| `PPE0200` | Accumulated depreciation at 1 April 2025 - brought forward | + |
| `PPE0230` | At start of period for new FTs | + |
| `PPE0240` | Transfers by absorption | +/- |
| `PPE0250` | Provided during the year | + |
| `PPE0255` | Transfer of donated assets (non-cash) from consolidated charitable fund to trust | - |
| `PPE0260` | Impairments charged to operating expenses | + |
| `PPE0270` | Impairments charged to the revaluation reserve | + |
| `PPE0280` | Reversal of impairments credited to operating expenses | - |
| `PPE0290` | Reversal of impairments credited to the revaluation reserve | - |
| `PPE0300` | Revaluations | +/- |
| `PPE0305` | Remeasurements - retranslation gains / (losses) on foreign operations | +/- |
| `PPE0310` | Reclassifications | +/- |
| `PPE0320` | Transfers to/from assets held for sale and assets in disposal groups | +/- |
| `PPE0330` | Disposals/derecognition | - |
| `PPE0332` | Disposals - new finance lease (lessor) | - |
| `PPE0311` | Reclassifications from RoU assets where ownership has transferred | + |
| `PPE0340` | Transfer to FT upon authorisation | - |
| `PPE0350` | Accumulated depreciation at 31 March 2026 | + |

The prior year figures are in ledger 3, which uses the same lines and adds these:

| SubCode | Account | Sign |
|---|---|:---:|
| `PPE0020` | Prior period adjustment | +/- |
| `PPE0030` | Valuation / gross cost at 1 April 2024 - restated | + |
| `ROU0145` | Remeasurements - retranslation gains / (losses) on foreign operations | +/- |
| `PPE0210` | Prior period adjustment | +/- |
| `PPE0220` | Accumulated depreciation at 1 April 2024 - restated | + |

### Ledger 4: Property, Plant and Equipment Financing

Splits the closing book value between assets the trust bought, assets under private finance schemes and assets it was given.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A14CY01` | Total |
| `A14CY02` | Land |
| `A14CY03` | Buildings excluding dwellings |
| `A14CY04` | Dwellings |
| `A14CY05` | Assets under construction and payments on account |
| `A14CY06` | Plant & machinery |
| `A14CY07` | Transport equipment |
| `A14CY08` | Information technology |
| `A14CY09` | Furniture & fittings |
| `A14CY10` | Charitable fund PPE assets |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `PPE0360` | Owned - purchased | + |
| `PPE0380` | On-SoFP PFI contracts and other service concession arrangements | + |
| `PPE0390` | Off-SoFP PFI residual interests | + |
| `PPE0410` | Owned - donated / granted | + |
| `PPE0420` | NBV total at 31 March 2026 | + |

The prior year figures are in ledger 5, with the same lines.

### Ledger 10: Range of Lives of Property, Plant and Equipment

The shortest and longest number of years over which each type of asset is depreciated.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A14CY15` | Min life (years) |
| `A14CY16` | Max life (years) |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `PPE0490` | Land | + |
| `PPE0500` | Buildings excluding dwellings | + |
| `PPE0510` | Dwellings | + |
| `PPE0520` | Plant & machinery | + |
| `PPE0530` | Transport equipment | + |
| `PPE0540` | Information technology | + |
| `PPE0550` | Furniture & fittings | + |

[Back to contents](#contents)

---

# Right of Use Assets (TAC14A RoU Assets)

## What TAC14A RoU Assets Is

Under IFRS 16 a leased asset goes on the balance sheet as a **right of use asset**. This has applied to the NHS since 1 April 2022, so there is nothing here for 2021/22. A **peppercorn lease** is one with little or no rent, which is common between public bodies.

## What TAC14A RoU Assets Contains

One ledger, 54 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Right of Use Assets](#ledger-1-right-of-use-assets) | The same kind of note as property, plant and equipment, but for assets the trust leases. | 54 | `ROU` |

## What the TAC14A RoU Assets Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The note follows leased assets in the same two halves as property, plant and equipment, and ends with **net book value** (`ROU0360`).

**Cost or valuation.** This half follows the value of the right to use leased assets:

- The opening value (`ROU0010`) is brought forward from last year.
- Lease additions (`ROU0070`) are new leases. The same amount is added to the lease debt in [TAC21](6_what_the_trust_owes.md#borrowings-tac21-borrowings).
- Remeasurements (`ROU0096`) are changes to existing leases, such as a rent review or a longer term.
- Lease terminations (`ROU0171`) remove leases that have ended.

The half ends with the closing value (`ROU0190`).

**Depreciation.** This half follows how much of that right has been used up:

- The charge for the year (`ROU0250`) takes the place of most of what used to be rent.
- Peppercorn leases have their own line (`ROU0251`).

In 2025/26 the charge was higher than new leases and remeasurements together, so the value of leased assets fell. The half ends with closing depreciation (`ROU0350`).

**Net book value.** `ROU0360` is the right of use assets line on the balance sheet (`BAL1115`). Property (`A14ACY02`) is most of it. Equipment (`A14ACY03`) and vehicles (`A14ACY04`) are much smaller.

**Who the assets are leased from.** Two lines repeat part of the net book value: assets leased from other NHS providers (`ROU0361`) and from other Department of Health and Social Care bodies (`ROU0362`). Do not add them to the total.

## TAC14A RoU Assets Account Codes

### Ledger 1: Right of Use Assets

The same kind of note as property, plant and equipment, but for assets the trust leases. New leases appear as additions.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A14ACY01` | Total |
| `A14ACY02` | Property (land and buildings) |
| `A14ACY03` | Plant & machinery |
| `A14ACY04` | Transport equipment |
| `A14ACY05` | Information technology |
| `A14ACY06` | Furniture & fittings |
| `A14ACY07` | Intangible assets |
| `A14ACY08` | Charitable fund RoU assets |
| `A14ACY13` | Of which: leased from DHSC group bodies |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `ROU0010` | Valuation / gross cost at 1 April 2025 - brought forward | + |
| `ROU0040` | At start of period for new FTs | + |
| `ROU0050` | Transfers by absorption | +/- |
| `ROU0070` | Additions - lease liability | + |
| `ROU0071` | Additions - up front lease payments (before or on commencement) | + |
| `ROU0072` | Additions - initial direct costs of obtaining a lease | + |
| `ROU0073` | Additions - cash lease incentives (reduce the RoU addition value) | - |
| `ROU0080` | Additions - peppercorn leases | + |
| `ROU0081` | Re-recognition of RoU asset at end of sublease - intra-gov sublease | + |
| `ROU0082` | Re-recognition of RoU asset at end of sublease - ext to gov sublease | + |
| `ROU0096` | Remeasurements of the lease liability | +/- |
| `ROU0097` | Dilapidation provisions arising (capitalised in RoU asset) | + |
| `ROU0098` | Dilapidation provisions reversed unused | - |
| `ROU0099` | Dilapidation provisions - change in discount rate | +/- |
| `ROU0100` | Impairments charged to operating expenses | - |
| `ROU0110` | Impairments charged to the revaluation reserve | - |
| `ROU0120` | Reversal of impairments credited to operating expenses | + |
| `ROU0130` | Reversal of impairments credited to the revaluation reserve | + |
| `ROU0140` | Revaluations | +/- |
| `ROU0145` | Remeasurements - retranslation gains / (losses) on foreign operations | +/- |
| `ROU0150` | Reclassifications | +/- |
| `ROU0171` | Disposals/derecognition - lease termination | - |
| `ROU0172` | Disposals/derecognition - peppercorn lease termination | - |
| `ROU0173` | Disposals/derecognition - new sublease (leased to intra-government body) | - |
| `ROU0174` | Disposals/derecognition - new sublease (leased to external to government) | - |
| `ROU0175` | Disposals/derecognition - new peppercorn sublease (intra-government) | - |
| `ROU0176` | Disposals/derecognition - new peppercorn sublease (ext to government) | - |
| `ROU0151` | Reclassifications to PPE where ownership has transferred | - |
| `ROU0180` | Transfer to FT upon authorisation | - |
| `ROU0190` | Valuation/gross cost at 31 March 2026 | + |
| `ROU0200` | Accumulated depreciation at 1 April 2025 - brought forward | + |
| `ROU0230` | At start of period for new FTs | + |
| `ROU0240` | Transfers by absorption | +/- |
| `ROU0250` | Provided during the year - right of use asset | + |
| `ROU0251` | Provided during the year - peppercorn leased asset | + |
| `ROU0260` | Impairments charged to operating expenses | + |
| `ROU0270` | Impairments charged to the revaluation reserve | + |
| `ROU0280` | Reversal of impairments credited to operating expenses | - |
| `ROU0290` | Reversal of impairments credited to the revaluation reserve | - |
| `ROU0300` | Revaluations | +/- |
| `ROU0305` | Remeasurements - retranslation gains / (losses) on foreign operations | +/- |
| `ROU0310` | Reclassifications | +/- |
| `ROU0331` | Disposals/derecognition - lease termination | - |
| `ROU0332` | Disposals/derecognition - peppercorn lease termination | - |
| `ROU0333` | Disposals/derecognition - new sublease (leased to intra-government body) | - |
| `ROU0334` | Disposals/derecognition - new sublease (leased to external to government) | - |
| `ROU0335` | Disposals/derecognition - new peppercorn sublease (intra-government) | - |
| `ROU0336` | Disposals/derecognition - new peppercorn sublease (ext to government) | - |
| `ROU0311` | Reclassifications to PPE where ownership has transferred | - |
| `ROU0340` | Transfer to FT upon authorisation | - |
| `ROU0350` | Accumulated depreciation at 31 March 2026 | + |
| `ROU0360` | Net book value at 31 March 2026 | + |
| | **Of which** | |
| `ROU0361` | Leased from other NHS providers | + |
| `ROU0362` | Leased from other DHSC group bodies | + |

The prior year figures are in `TAC14X RoU Assets PY`, which uses the same lines and adds these:

| SubCode | Account | Sign |
|---|---|:---:|
| `ROU0020` | Prior period adjustment | +/- |
| `ROU0030` | Valuation / gross cost at 1 April 2024 - restated | + |
| `ROU0210` | Prior period adjustment | +/- |
| `ROU0220` | Accumulated depreciation at 1 April 2024 - restated | + |

[Back to contents](#contents)

---

# Right of Use Assets, Prior Year (TAC14X RoU Assets PY)

## What TAC14X RoU Assets PY Is

This holds the prior year figures for `TAC14A RoU Assets` and uses the same codes. All its rows are `PY`, so none of them reach the project's reporting tables.

## What TAC14X RoU Assets PY Contains

The same ledger and account codes as [TAC14A RoU Assets](#right-of-use-assets-tac14a-rou-assets), filled in for the prior year.

[Back to contents](#contents)

---

# Investments (TAC15 Investments & Groups)

## What TAC15 Investments & Groups Is

This covers property held for rent or growth instead of patient care, stakes in joint ventures and associates, and other financial investments, including those held by NHS charities. For most trusts the amounts are small.

## What TAC15 Investments & Groups Contains

Four ledgers, 54 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Investment Property](#ledger-1-investment-property) | Property held for rent or growth instead of patient care, from opening to closing value. | 16 | `IGR` |
| [Ledger 2: Investments in Joint Ventures and Associates (Equity Accounting)](#ledger-2-investments-in-joint-ventures-and-associates-equity-accounting) | The trust's share in organisations it partly owns, including its share of their profit or loss. | 16 | `IGR` |
| [Ledger 3: Other Investments / Financial Assets (Non-Current)](#ledger-3-other-investments--financial-assets-non-current) | Other financial investments expected to be held for more than a year. | 18 | `IGR` |
| [Ledger 4: Other Investments / Financial Assets (Current)](#ledger-4-other-investments--financial-assets-current) | Loans, deposits and other investments due within a year. | 4 | `IGR` |

## What the TAC15 Investments & Groups Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

Each ledger follows one kind of investment from its value at 1 April to its value at 31 March. Most trusts have little or nothing here.

**Investment property.** Ledger 1 covers property held for rent or growth. The main change is in market value: gains (`IGR0080`) and losses (`IGR0090`) go to the income statement. The closing value is `IGR0140`.

**Joint ventures and associates.** Ledger 2 covers organisations the trust partly owns:

- The share of profit/(loss) (`IGR0250`) raises or lowers the value of the stake.
- Dividends received (`IGR0290`) reduce it, because the money has been paid out.

The closing value is `IGR0340`.

**Other non-current investments.** Ledger 3 covers financial investments held for more than a year, such as shares and long-term loans. Changes in value go to the income statement (`IGR0410` and `IGR0420`) or straight to reserves (`IGR0430` and `IGR0435`), depending on the type of investment. The closing value is `IGR0500`.

**Current investments.** Ledger 4 is a list of balances, not a movement. It covers loans due within a year (`IGR0505`), National Loans Fund deposits (`IGR0510`) and other current investments (`IGR0515`). The total is `IGR0520`.

**The charity columns.** NHS charities have their own columns. Add them to the trust's own figures to agree with the balance sheet.

## TAC15 Investments & Groups Account Codes

### Ledger 1: Investment Property

Property held for rent or growth instead of patient care, from opening to closing value.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A15CY01` | Investment property |
| `A15CY01A` | RoU assets classified as investment property |
| `A15CY02` | Charitable fund investment property |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `IGR0010` | Carrying value at 1 April | + |
| `IGR0020` | Prior period adjustments | +/- |
| `IGR0030` | Carrying value at 1 April - restated | + |
| `IGR0040` | At start of period for new FTs | + |
| `IGR0050` | Transfers by absorption | + |
| `IGR0060` | Additions | + |
| `IGR0062` | Remeasurements of the lease liability | +/- |
| `IGR0065` | Capitalised dilapidation provisions | +/- |
| `IGR0080` | Fair value gains [taken to I&E] | + |
| `IGR0090` | Fair value losses (impairment) [taken to I&E] | - |
| `IGR0100` | Reclassifications to/from PPE | +/- |
| `IGR0105` | Reclassifications to/from RoU assets | +/- |
| `IGR0110` | Transfers to/from assets held for sale and assets in disposal groups | +/- |
| `IGR0120` | Disposals | - |
| `IGR0130` | Transfer to FT upon authorisation | - |
| `IGR0140` | Carrying value at 31 March | + |

### Ledger 2: Investments in Joint Ventures and Associates (Equity Accounting)

The trust's share in organisations it partly owns, including its share of their profit or loss.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A15CY03` | Investments in JVs and associates outside of the WGA boundary |
| `A15CY04` | Investments in JVs and associates designated as DHSC group bodies |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `IGR0190` | Carrying value at 1 April | + |
| `IGR0200` | Prior period adjustments | +/- |
| `IGR0210` | Carrying value at 1 April - restated | + |
| `IGR0220` | At start of period for new FTs | + |
| `IGR0230` | Transfers by absorption | + |
| `IGR0240` | Additions | + |
| `IGR0250` | Share of profit/(loss) | +/- |
| `IGR0260` | Impairments | - |
| `IGR0270` | Reversal of impairment | + |
| `IGR0280` | Transfers to/from assets held for sale and assets in disposal groups | +/- |
| `IGR0290` | Disbursements / dividends received | - |
| `IGR0300` | Disposals | - |
| `IGR0310` | Share of Other Comprehensive Income recognised by joint ventures/associates | +/- |
| `IGR0320` | Other equity movements (translation gains/losses) | +/- |
| `IGR0330` | Transfer to FT upon authorisation | - |
| `IGR0340` | Carrying value at 31 March | + |

### Ledger 3: Other Investments / Financial Assets (Non-Current)

Other financial investments expected to be held for more than a year.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A15CY01` | Other investment / financial assets |
| `A15CY02` | Charitable fund investments |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `IGR0350` | Carrying value at 1 April | + |
| `IGR0360` | Prior period adjustments | +/- |
| `IGR0370` | Carrying value at 1 April - restated | + |
| `IGR0380` | At start of period for new FTs | + |
| `IGR0390` | Transfers by absorption | + |
| `IGR0400` | Additions | + |
| `IGR0410` | Fair value gains [taken to I&E] (for assets held at FV through I&E) | + |
| `IGR0420` | Fair value losses [taken to I&E] (for assets held at FV through I&E) | - |
| `IGR0430` | Fair value movements [taken to OCI] (for financial assets mandated as FV through OCI) | +/- |
| `IGR0435` | Fair value movements [taken to OCI] (for equity instruments designated as FV through OCI) | +/- |
| `IGR0439` | (Increase)/decrease in credit loss allowance (stages 1 and 2) |  |
| `IGR0440` | Net impairments on credit impaired financial assets (stage 3 credit losses) |  |
| `IGR0460` | Transfers to/from assets held for sale and assets in disposal groups | +/- |
| `IGR0470` | Amortisation at the effective interest rate (assets held at amortised cost only where applicable) | +/- |
| `IGR0475` | Current portion of loans receivable transferred to current financial assets | - |
| `IGR0480` | Disposals | - |
| `IGR0490` | Transfer to FT upon authorisation | - |
| `IGR0500` | Carrying value at 31 March | + |

### Ledger 4: Other Investments / Financial Assets (Current)

Loans, deposits and other investments due within a year.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A15CY01` | Other investment / financial assets |
| `A15CY02` | Charitable fund investments |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `IGR0505` | Loans receivable within 12 months transferred from non-current financial assets | + |
| `IGR0510` | NLF deposits (where not considered to be cash equivalents) | + |
| `IGR0515` | Other current financial assets | + |
| `IGR0520` | Total current investments / financial assets at 31 March | + |

[Back to contents](#contents)

---

# Assets Held for Sale (TAC16 AHFS)

## What TAC16 AHFS Is

AHFS stands for assets held for sale. When a trust decides to sell a building or piece of land, it moves from the fixed asset books to this one.

## What TAC16 AHFS Contains

Two ledgers, 15 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Non-Current Assets for Sale and Assets in Disposal Groups](#ledger-1-non-current-assets-for-sale-and-assets-in-disposal-groups) | Follows assets held for sale from the start to the end of the year: assets added to the list, assets sold and assets taken off it. | 11 | `AHS` |
| [Ledger 4: Liabilities in Disposal Groups](#ledger-4-liabilities-in-disposal-groups) | Any debts that will pass to the buyer along with a group of assets. | 4 | `AHS` |

## What the TAC16 AHFS Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The note follows assets waiting to be sold, from **opening** (`AHS0010`) to **closing** net book value (`AHS0120`).

**Added in the year.** Assets classified as held for sale (`AHS0060`) are moved here from the fixed asset books once the trust decides to sell.

**Taken off in the year.** Three things reduce the balance:

- Assets sold (`AHS0070`) is the main one.
- Impairments (`AHS0080`) are recorded when the expected sale price is below book value.
- Assets no longer for sale (`AHS0100`) go back to the fixed asset books.

**Closing balance.** `AHS0120` is assets held for sale on the balance sheet (`BAL1230`). In 2025/26 almost all of it was land (`A16CY03`) and buildings (`A16CY04`).

**Liabilities in disposal groups.** Ledger 4 lists debts that would pass to the buyer with a group of assets. No trust had any in 2025/26.

## TAC16 AHFS Account Codes

### Ledger 1: Non-Current Assets for Sale and Assets in Disposal Groups

Follows assets held for sale from the start to the end of the year: assets added to the list, assets sold and assets taken off it.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A16CY01` | Total |
| `A16CY02` | Intangible assets |
| `A16CY03` | PPE: Land |
| `A16CY04` | PPE: Buildings excl. dwellings |
| `A16CY05` | PPE: Dwellings |
| `A16CY06` | PPE: Assets under construction |
| `A16CY07` | PPE: Plant & machinery |
| `A16CY08` | PPE: Transport equipment |
| `A16CY09` | PPE: Information technology |
| `A16CY10` | PPE: Furniture & fittings |
| `A16CY11` | Investment properties |
| `A16CY12` | Interests in JVs and associates |
| `A16CY13` | Other investments / financial assets |
| `A16CY14` | Charitable fund assets held for sale |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `AHS0010` | NBV of non-current assets for sale and assets in disposal groups at 1 April 2025 - brought forward | + |
| `AHS0040` | At start of period for new FTs | + |
| `AHS0050` | Transfers by absorption | +/- |
| `AHS0060` | Plus assets classified as available for sale in the year | + |
| `AHS0065` | Assets purchased for subsequent disposal | + |
| `AHS0070` | Less assets sold in year | - |
| `AHS0080` | Less impairment of assets held for sale | - |
| `AHS0090` | Plus reversal of impairment of assets held for sale | + |
| `AHS0100` | Less assets no longer classified as held for sale, for reasons other than disposal by sale | - |
| `AHS0110` | Transfer to FT upon authorisation | - |
| `AHS0120` | NBV of non-current assets for sale and assets in disposal groups at 31 March 2026 | + |

The prior year figures are in ledger 3, which uses the same lines and adds these:

| SubCode | Account | Sign |
|---|---|:---:|
| `AHS0020` | Prior period adjustment | +/- |
| `AHS0030` | NBV of non-current assets for sale and assets in disposal groups at 1 April 2024 - restated | + |

### Ledger 4: Liabilities in Disposal Groups

Any debts that will pass to the buyer along with a group of assets.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Categorised as** | |
| `AHS0130` | Provisions | + |
| `AHS0140` | Trade and other payables | + |
| `AHS0150` | Other | + |
| `AHS0160` | Total | + |

[Back to contents](#contents)

---

# Inventories (TAC17 Inventories)

## What TAC17 Inventories Is

This is the stock note: opening stock, purchases, amounts used and closing stock. The columns separate drugs from other consumables.

## What TAC17 Inventories Contains

One ledger, 14 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Inventory Movements](#ledger-1-inventory-movements) | Opening stock, purchases, amounts used, write-downs and closing stock, with columns for drugs, consumables, energy and others. | 14 | `INV` |

## What the TAC17 Inventories Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The note follows stock from **opening** (`INV0010`) to **closing** value (`INV0130`).

**Movements in the year.** Three lines explain nearly all of the change:

- Additions (`INV0060`) are what was bought.
- Inventories consumed (`INV0070`) are what was used, and are charged to expenses.
- Write-downs (`INV0080`) are stock that expired, was damaged or lost value.

Purchases and use were almost equal in 2025/26, and both were about ten times the closing stock. Trusts hold only a few weeks of supplies.

**Types of stock.** The columns separate what is held:

- Drugs (`A17CY02`) are about two thirds of what is bought and used.
- Consumables (`A17CY03`) are items such as gloves, dressings and implants. They are the largest part of the closing stock.
- Energy (`A17CY05`) is mainly fuel kept on site.

**How stock is valued.** Two lines below the total repeat it by method: the lower of cost and net realisable value (`INV0140`) and fair value less costs to sell (`INV0150`). Do not add them to the total. The closing balance is inventories on the balance sheet (`BAL1190`).

## TAC17 Inventories Account Codes

### Ledger 1: Inventory Movements

Opening stock, purchases, amounts used, write-downs and closing stock, with columns for drugs, consumables, energy and others.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A17CY01` | Total |
| `A17CY02` | Drugs |
| `A17CY03` | Consumables |
| `A17CY03A` | Consumables donated from DHSC group bodies |
| `A17CY04` | Work in progress |
| `A17CY05` | Energy |
| `A17CY06` | Other |
| `A17CY07` | Charitable fund inventory |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `INV0010` | Carrying value at 1 April 2025 - brought forward | + |
| `INV0040` | At start of period for new FTs | + |
| `INV0050` | Transfers by absorption | +/- |
| `INV0060` | Additions (purchased) | + |
| `INV0070` | Inventories consumed (recognised in expenses) | - |
| `INV0080` | Write-down of inventories recognised as an expense | - |
| `INV0090` | Reversal of any write down of inventories | + |
| `INV0100` | Transfer (to) / from inventory work in progress |  |
| `INV0110` | Other | +/- |
| `INV0115` | Movement in charitable funds inventories | +/- |
| `INV0120` | Transfer to FT upon authorisation | - |
| `INV0130` | Carrying value at 31 March 2026 | + |
| | **Of which** | |
| `INV0140` | Held at lower of cost and NRV | + |
| `INV0150` | Held at fair value less costs to sell | + |

The prior year figures are in ledger 2, which uses the same lines and adds these:

| SubCode | Account | Sign |
|---|---|:---:|
| `INV0020` | Prior period adjustment | +/- |
| `INV0030` | Carrying value at 1 April 2024 - restated | + |

[Back to contents](#contents)

---

# Receivables (TAC18 Receivables)

## What TAC18 Receivables Is

This is the debtors note. **Contract receivables** are amounts earned from customers, mainly other NHS bodies. The **allowance for credit losses** is the bad debt provision. The later ledgers deal with property the trust leases out to others.

## What TAC18 Receivables Contains

Five ledgers, 98 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Receivables](#ledger-1-receivables) | Lists debtors and prepayments, split between those due within a year and later. | 47 | `REC` |
| [Ledger 2: Allowances for Credit Losses (Doubtful Debts)](#ledger-2-allowances-for-credit-losses-doubtful-debts) | How the allowance changed: new amounts, debts written off and allowances no longer needed. | 14 | `REC` |
| [Ledger 3: Other Assets](#ledger-3-other-assets) | A few items that fit nowhere else, such as a pension scheme in surplus. | 10 | `REC` |
| [Ledger 4: Finance Lease Receivables - Maturity Analysis](#ledger-4-finance-lease-receivables---maturity-analysis) | For property and equipment the trust leases out on a long-term basis, the receipts expected in each future period. | 13 | `REC` |
| [Ledger 6: Movements in the Carrying Value of Finance Lease Receivables (Net Investment in the Lease)](#ledger-6-movements-in-the-carrying-value-of-finance-lease-receivables-net-investment-in-the-lease) | How the amount owed under those leases changed, through new leases, interest and receipts. | 14 | `REC` |

## What the TAC18 Receivables Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The main ledger lists what is owed to the trust, split between amounts due **within a year** and **later**. The other ledgers cover bad debts, other assets and leases to others.

**Current receivables.** These are due within a year:

- Invoiced contract receivables (`REC0001`) are bills sent but not yet paid.
- Contract receivables not yet invoiced (`REC0002`) are work done but not yet billed.
- Prepayments (`REC0060`) are costs paid in advance.
- VAT receivable (`REC0140`) is tax to be reclaimed.
- The allowance for impaired contract receivables (`REC0039`) is negative. It is the part the trust does not expect to collect.

The total is `REC0170`, which is `BAL1200` on the balance sheet.

**Non-current receivables.** The same list repeats for amounts due after a year. It is much smaller, and the total is `REC0330` (`BAL1150` on the balance sheet). The two totals together are `REC0335`.

**Owed by the NHS.** Two lines repeat the part owed by NHS and Department of Health and Social Care bodies: current (`REC0340`) and non-current (`REC0350`). Do not add them to the total.

**Allowance for credit losses.** Ledger 2 explains how the bad debt provision changed:

- New allowances (`REC1150`) are added.
- Reversals (`REC1170`) are debts that were collected after all.
- Utilisation (`REC1180`) is debts written off.

The closing balance is `REC1220`. The cost for the year (`REC1230`) goes to operating expenses. In 2025/26 nearly all the allowance was for debts owed by bodies outside the Department of Health and Social Care group.

**Other assets.** Ledger 3 holds items that fit nowhere else, such as a pension scheme in surplus (`REC0620`).

**Leases to others.** Ledger 4 shows the finance lease payments the trust expects to receive, by year, and takes off future interest (`REC1480`) to reach the amount owed today (`REC1500`). Ledger 6 follows the same balance from opening (`REC1250`) to closing (`REC1380`).

## TAC18 Receivables Account Codes

### Ledger 1: Receivables

Lists debtors and prepayments, split between those due within a year and later. It also shows how much is owed by other NHS bodies.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Current** | |
| `REC0001` | Contract receivables (IFRS 15): invoiced | + |
| `REC0002` | Contract receivables (IFRS 15): not yet invoiced / non-invoiced | + |
| `REC0005` | Contract assets (IFRS 15) | + |
| `REC0020` | Capital receivables (including accrued capital related income) | + |
| `REC0039` | Allowance for impaired contract receivables / assets | - |
| `REC0040` | Allowance for impaired other receivables | - |
| `REC0050` | Deposits and advances | + |
| `REC0060` | Prepayments (revenue) [non-PFI] | + |
| `REC0070` | Prepayments (capital) [non-PFI] | + |
| `REC0080` | PFI prepayments - capital contributions | + |
| `REC0090` | PFI lifecycle prepayments (revenue) | + |
| `REC0100` | PFI lifecycle prepayments (capital) | + |
| `REC0110` | Interest receivable (excludes finance lease interest) | + |
| `REC0119` | Finance lease receivables - invoiced / due but not yet paid (included in AoB) | + |
| `REC0120` | Finance lease receivables - not yet invoiced / not relating to current year (excluded from AoB) | + |
| `REC0125` | Operating lease receivables | + |
| `REC0130` | PDC dividend receivable | + |
| `REC0140` | VAT receivable | + |
| `REC0150` | Corporation and other taxes receivable | + |
| `REC0155` | Clinician pension tax provision reimbursement funding from NHSE | + |
| `REC0160` | Other receivables | + |
| `REC0165` | NHS charitable funds: receivables | + |
| `REC0170` | Total current receivables | + |
| | **Non-current** | |
| `REC0171` | Contract receivables (IFRS 15): invoiced | + |
| `REC0172` | Contract receivables (IFRS 15): not yet invoiced / non-invoiced | + |
| `REC0175` | Contract assets (IFRS 15) | + |
| `REC0190` | Capital receivables (including accrued capital related income) | + |
| `REC0209` | Allowance for impaired contract receivables / assets | - |
| `REC0210` | Allowance for impaired other receivables | - |
| `REC0220` | Deposits and advances | + |
| `REC0230` | Prepayments (revenue) [non-PFI] | + |
| `REC0240` | Prepayments (capital) [non-PFI] | + |
| `REC0250` | PFI prepayments - capital contributions | + |
| `REC0260` | PFI lifecycle prepayments (revenue) | + |
| `REC0270` | PFI lifecycle prepayments (capital) | + |
| `REC0280` | Interest receivable | + |
| `REC0290` | Finance lease receivables (excluded from AoB) | + |
| `REC0295` | Operating lease receivables | + |
| `REC0300` | VAT receivable | + |
| `REC0310` | Corporation and other taxes receivable | + |
| `REC0315` | Clinician pension tax provision reimbursement funding from NHSE | + |
| `REC0320` | Other receivables | + |
| `REC0325` | NHS charitable funds: receivables | + |
| `REC0330` | Total non-current receivables | + |
| | **Other lines** | |
| `REC0335` | Total receivables | + |
| | **Of which receivable from NHS and DHSC group bodies** | |
| `REC0340` | Current | + |
| `REC0350` | Non-current | + |

### Ledger 2: Allowances for Credit Losses (Doubtful Debts)

How the allowance changed: new amounts, debts written off and allowances no longer needed.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A18CY01` | Total |
| `A18CY14A` | Contract receivables and contract assets due from DHSC group bodies |
| `A18CY14B` | Contract receivables and contract assets due from other bodies |
| `A18CY15A` | All other receivables due from DHSC group bodies |
| `A18CY15B` | All other receivables due from other bodies |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `REC1100` | Allowance for credit losses at 1 April - brought forward | + |
| `REC1110` | Prior period adjustments | +/- |
| `REC1120` | Allowance for credit losses at 1 April - restated | + |
| `REC1130` | At start of period for new FTs | +/- |
| `REC1140` | Transfer by absorption | +/- |
| `REC1150` | New allowances arising | + |
| `REC1160` | Changes in the calculation of existing allowances | +/- |
| `REC1170` | Reversals of allowances (where receivable is collected in-year) | - |
| `REC1180` | Utilisation of allowances (where receivable is written off) | - |
| `REC1190` | Changes arising following modification of contractual cash flows | +/- |
| `REC1200` | Foreign exchange and other changes | +/- |
| `REC1210` | Transfer to FT upon authorisation | +/- |
| `REC1220` | Total allowance for credit losses at 31 March | + |
| `REC1230` | Loss / (gain) recognised in expenditure | + |

### Ledger 3: Other Assets

A few items that fit nowhere else, such as a pension scheme in surplus.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Current** | |
| `REC0590` | Other assets | + |
| `REC0591` | Insurance contract assets | + |
| `REC0592` | Reinsurance contract assets | + |
| `REC0600` | Short term PFI receivable | + |
| `REC0610` | Total other current assets | + |
| | **Non-current** | |
| `REC0620` | Net defined benefit pension scheme asset | + |
| `REC0621` | Insurance contract assets | + |
| `REC0622` | Reinsurance contract assets | + |
| `REC0630` | Other assets | + |
| `REC0640` | Total other non-current assets | + |

### Ledger 4: Finance Lease Receivables - Maturity Analysis

For property and equipment the trust leases out on a long-term basis, the receipts expected in each future period.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Undiscounted future lease receipts receivable in** | |
| `REC1400` | Not later than one year | + |
| `REC1410` | Later than one year and not later than two years | + |
| `REC1420` | Later than two years and not later than three years | + |
| `REC1430` | Later than three years and not later than four years | + |
| `REC1440` | Later than four years and not later than five years | + |
| `REC1450` | Later than five years. | + |
| | **Other lines** | |
| `REC1460` | Total future finance lease payments to be received | + |
| `REC1470` | Estimated value of unguaranteed residual interest | + |
| `REC1480` | Unearned interest income | - |
| `REC1490` | Allowance for uncollectable lease payments | - |
| `REC1500` | Net investment in lease (net lease receivable) | + |
| | **Of which** | |
| `REC1535` | Leased to other NHS providers | + |
| `REC1540` | Leased to other DHSC group bodies | + |

The prior year figures are in ledger 5, with the same lines.

### Ledger 6: Movements in the Carrying Value of Finance Lease Receivables (Net Investment in the Lease)

How the amount owed under those leases changed, through new leases, interest and receipts.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `REC1250` | Finance lease receivables at 1 April 2025 - brought forward | + |
| `REC1290` | At start of period for New FTs | + |
| `REC1300` | Transfers by absorption | + |
| `REC1310` | Additions - new finance leases of assets previously held in PPE | + |
| `REC1311` | Additions - new finance subleases of previously held RoU assets | + |
| `REC1312` | Additions - finance subleases granted simultaneously with the headlease | + |
| `REC1320` | Interest arising (unwinding of discount) | + |
| `REC1330` | Remeasurements of lease receivables - taken to I&E | +/- |
| `REC1340` | Remeasurements of lease receivables - arising from movements in head lease liability passed on to sublessee | +/- |
| `REC1345` | Movement in allowances for uncollectable lease payments (amounts arising or reversed) | +/- |
| `REC1350` | Lease receipts (cash payments received) | - |
| `REC1360` | Derecognition due to lease termination | - |
| `REC1370` | Transfer to FT upon authorisation | + |
| `REC1380` | Finance lease receivables at 31 March 2026 | + |

The prior year figures are in ledger 7, which uses the same lines and adds these:

| SubCode | Account | Sign |
|---|---|:---:|
| `REC1260` | Prior period adjustment | +/- |
| `REC1270` | Finance lease receivables at 1 April 2024 - restated | + |

[Back to contents](#contents)

---

# Cash and Cash Equivalents (TAC19 CCE)

## What TAC19 CCE Is

This shows where the cash is held. Most of it sits with the **Government Banking Service** rather than a commercial bank. Ledger 2 also explains the difference between cash on the balance sheet and cash on the cash flow statement, which is any bank overdraft. **Third party assets** in ledger 3 are money held for others, such as patients, and do not belong to the trust.

The second column holds charitable fund cash. Add both columns together when agreeing cash to the main statements.

**In this project:** used in `v_statement_reconciliation` to reconcile cash.

## What TAC19 CCE Contains

Three ledgers, 19 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Cash and Cash Equivalents Movements](#ledger-1-cash-and-cash-equivalents-movements) | Opening cash, the change in the year and closing cash. | 8 | `CCE` |
| [Ledger 2: Breakdown of Cash and Cash Equivalents](#ledger-2-breakdown-of-cash-and-cash-equivalents) | Splits cash between the Government Banking Service, commercial banks and deposits, then takes off overdrafts to reach the cash flow statement figure. | 8 | `CCE` |
| [Ledger 3: Third Party Assets Held](#ledger-3-third-party-assets-held) | Cash that belongs to someone else, so it is not in the trust's own balance. | 3 | `CCE` |

## What the TAC19 CCE Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The book shows how much cash the trust has, **where it is held** and what is held **for other people**.

**Change in the year.** Ledger 1 starts with cash at 1 April (`CCE0010`), adds the net change in the year (`CCE0060`) and ends with cash at 31 March (`CCE0080`).

**Where the cash is held.** Ledger 2 splits the closing balance:

- The Government Banking Service (`CCE0100`) holds nearly all of it.
- Commercial banks and cash in hand (`CCE0090`) hold a small part.
- National Loans Fund deposits (`CCE0110`) were used by only four trusts in 2025/26.

The total (`CCE0130`) is cash on the balance sheet (`BAL1240`).

**From the balance sheet to the cash flow statement.** Bank overdrafts (`CCE0140`) and drawings on a committed facility (`CCE0150`) are taken off to give the cash flow figure (`CCE0160`). It agrees with closing cash in [TAC05](1_main_financial_statements.md#statement-of-cash-flows-tac05-socf) (`SCF0355`).

**Money held for others.** Ledger 3 is cash that belongs to patients and others (`CCE0190`). It is not in the trust's own balance.

**The two columns.** The trust's own cash is in `A19CY01` and charitable fund cash is in `A19CY02`. Add both to agree with the main statements.

## TAC19 CCE Account Codes

### Ledger 1: Cash and Cash Equivalents Movements

Opening cash, the change in the year and closing cash.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A19CY01` | Cash and cash equivalents |
| `A19CY02` | Charitable funds: cash and cash equivalents |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `CCE0010` | At 1 April | + |
| `CCE0020` | Prior period adjustments | +/- |
| `CCE0030` | At 1 April (restated) | + |
| `CCE0040` | At start of period for new FTs | + |
| `CCE0050` | Transfers by absorption | + |
| `CCE0060` | Net change in year | +/- |
| `CCE0070` | Transfers to FT upon authorisation | +/- |
| `CCE0080` | At 31 March | + |

### Ledger 2: Breakdown of Cash and Cash Equivalents

Splits cash between the Government Banking Service, commercial banks and deposits, then takes off overdrafts to reach the cash flow statement figure.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A19CY01` | Cash and cash equivalents |
| `A19CY02` | Charitable funds: cash and cash equivalents |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Total cash and cash equivalents balance at period end is broken down into** | |
| `CCE0090` | Cash at commercial banks and in hand | + |
| `CCE0100` | Cash with the Government Banking Service | + |
| `CCE0110` | Deposits with the National Loan Fund | + |
| `CCE0120` | Other current investments | + |
| `CCE0130` | Total cash and cash equivalents as in SoFP | + |
| | **Other lines** | |
| `CCE0140` | Bank overdrafts (GBS and commercial banks) | - |
| `CCE0150` | Drawdown in committed facility (non-DHSC) | - |
| `CCE0160` | Total cash and cash equivalents as in SoCF | +/- |

### Ledger 3: Third Party Assets Held

Cash that belongs to someone else, so it is not in the trust's own balance.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `CCE0170` | Bank balances | + |
| `CCE0180` | Monies on deposit | + |
| `CCE0190` | Total third party assets | + |

[Back to contents](#contents)

---

Previous: [Notes on Finance Costs, Gains and Impairments](4_finance_costs_gains_and_impairments.md) | [Data guide](../README.md) | [Account Codes](../account_codes.md) | Next: [Notes on What the Trust Owes](6_what_the_trust_owes.md)
