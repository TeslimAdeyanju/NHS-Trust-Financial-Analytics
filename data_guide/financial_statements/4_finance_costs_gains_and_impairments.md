# Notes on finance costs, gains and impairments

The two books that explain what happens between the operating result and the final result: interest and other finance items, and falls in the value of assets.

## Contents

1. **[Finance income, finance costs, other gains and losses (TAC11 Finance & other)](#finance-income-finance-costs-other-gains-and-losses-tac11-finance--other)**
   - [What it is](#what-tac11-finance--other-is) | [What it contains](#what-tac11-finance--other-contains)
   - [Account codes](#tac11-finance--other-account-codes)
     - [Ledger 1: Finance revenue](#ledger-1-finance-revenue)
     - [Ledger 2: Finance expenditure](#ledger-2-finance-expenditure)
     - [Ledger 3: The late payment of commercial debts (interest) Act 1998](#ledger-3-the-late-payment-of-commercial-debts-interest-act-1998)
     - [Ledger 4: Other gains and (losses)](#ledger-4-other-gains-and-losses)
     - [Ledger 5: Discontinued operations](#ledger-5-discontinued-operations)
2. **[Impairments (TAC12 Impairment)](#impairments-tac12-impairment)**
   - [What it is](#what-tac12-impairment-is) | [What it contains](#what-tac12-impairment-contains)
   - [Account codes](#tac12-impairment-account-codes)
     - [Ledger 1: Impairments of assets](#ledger-1-impairments-of-assets)

---

# Finance income, finance costs, other gains and losses (TAC11 Finance & other)

## What TAC11 Finance & other is

This explains the lines on the income statement between the operating surplus and the surplus for the year. The largest costs usually come from private finance schemes: the interest on them and the yearly remeasurement of what is owed. Interest on leases is smaller. Note that many codes here begin with `SCI`, like the income statement, although they belong to this book.

## What TAC11 Finance & other contains

Five ledgers, 65 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Finance revenue](#ledger-1-finance-revenue) | Interest earned on bank balances and investments. | 6 | `FIN` |
| [Ledger 2: Finance expenditure](#ledger-2-finance-expenditure) | Interest on loans, leases and private finance schemes, and other costs of funding the trust. | 15 | `SCI`, `FIN` |
| [Ledger 3: The late payment of commercial debts (interest) Act 1998](#ledger-3-the-late-payment-of-commercial-debts-interest-act-1998) | What the trust owed or paid under the law that lets suppliers charge interest on late payment. | 3 | `FIN` |
| [Ledger 4: Other gains and (losses)](#ledger-4-other-gains-and-losses) | Profits and losses on selling assets, and changes in the value of investments. | 35 | `SCI`, `FIN` |
| [Ledger 5: Discontinued operations](#ledger-5-discontinued-operations) | Income, costs and gains for activities the trust has stopped. | 6 | `FIN` |

## TAC11 Finance & other account codes

### Ledger 1: Finance revenue

Interest earned on bank balances and investments.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `FIN0010` | Interest on bank accounts | + |
| `FIN0030` | Interest income on finance leases | + |
| `FIN0040` | Interest on other investments / financial assets | + |
| `FIN0050` | NHS charitable fund investment income | + |
| `FIN0060` | Other | + |
| `FIN0070` | Total finance revenue | + |

### Ledger 2: Finance expenditure

Interest on loans, leases and private finance schemes, and other costs of funding the trust.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Interest on loans from the Department of Health and Social Care** | |
| `SCI1210` | Capital loans | + |
| `SCI1220` | Revenue support / working capital loans | + |
| | **Other interest** | |
| `SCI1240` | Interest on other loans | + |
| `SCI1250` | Interest on bank overdrafts | + |
| `SCI1260` | Interest on lease obligations | + |
| `SCI1270` | Interest on the late payment of commercial debt | + |
| | **Finance costs on PFI, LIFT and other service concession arrangements** | |
| `SCI1280` | Main finance costs | + |
| `SCI1290` | Contingent finance costs (should be nil on an IFRS 16 basis) | + |
| `SCI1295` | Remeasurement of PFI / other service concession liability resulting from change in index or rate | +/- |
| | **Other lines** | |
| `FIN0080` | Total interest expense | + |
| `SCI1320` | Unwinding of discount on provisions | +/- |
| `SCI1325` | Insurance contract net finance expenses | +/- |
| `SCI1326` | Reinsurance contract net finance expenses | +/- |
| `SCI1330` | Other finance costs | + |
| `SCI1340` | Total finance expenditure | + |

### Ledger 3: The late payment of commercial debts (interest) Act 1998

What the trust owed or paid under the law that lets suppliers charge interest on late payment.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `FIN0089` | Total liability accruing in year under this legislation as a result of late payments | + |
| `FIN0090` | Amounts actually paid and included within other interest arising from claims made under this legislation | + |
| `FIN0100` | Compensation paid to cover debt recovery costs under this legislation | + |

### Ledger 4: Other gains and (losses)

Profits and losses on selling assets, and changes in the value of investments.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `SCI1100A` | Gains on disposal of property, plant and equipment (sale) | + |
| `SCI1100B` | Gains on disposal of PPE from creation of a finance lease (lessor) | + |
| `SCI1110` | Gains on disposal of intangible assets (sale) | + |
| `SCI1115A` | Gains on disposal of right of use assets (creation of a sublease) | + |
| `SCI1115B` | Gains on disposal of right of use assets (lease termination - lessee) | + |
| `SCI1120` | Gains on disposal of investment properties (sale) | + |
| `SCI1130A` | Gain on disposal of financial assets held at amortised cost | + |
| `SCI1130B` | Gain on disposal of other financial assets / investments | + |
| `SCI1140` | Gains on disposal of assets held for sale | + |
| `SCI1150B` | Losses on disposal of property, plant and equipment (sale or other derecognition) | - |
| `SCI1150C` | Losses on disposal of PPE from creation of a finance lease (lessor) | - |
| `SCI1160` | Losses on disposal of intangible assets (sale or other derecognition) | - |
| `SCI1165A` | Losses on disposal of right of use assets (creation of a sublease) | - |
| `SCI1165B` | Losses on disposal of right of use assets (lease termination - lessee) | - |
| `SCI1170` | Losses on disposal of investment properties (sale or other derecognition) | - |
| `SCI1180A` | Losses disposal of financial assets held at amortised cost | - |
| `SCI1180B` | Losses on disposal of other financial assets / investments | - |
| `SCI1190` | Losses on disposal of assets held for sale | - |
| `SCI1191` | Losses on disposal of peppercorn leased assets (new peppercorn lease as lessor, terminated peppercorn lease as lessee) | - |
| `SCI1150A` | Capital grants in kind issued | - |
| `FIN0110` | Gains / losses on disposal of charitable fund assets | +/- |
| `SCI1200` | Total gains/(losses) on disposal of assets | +/- |
| `SCI1201` | Gains/(losses) on foreign exchange | +/- |
| `SCI0220A` | Fair value gains/(losses) on investment properties | +/- |
| `SCI0220B` | Fair value gains/(losses) on financial assets / investments | +/- |
| `FIN0120` | Fair value gains/(losses) on charitable fund investments & investment properties | +/- |
| `SCI0220C` | Fair value gains/(losses) on financial liabilities | +/- |
| `SCI0220D` | Recycling gains/(losses) on disposal of financial assets mandated as FV through OCI | +/- |
| `FIN0130` | Recycling gains/(losses) on disposal of charitable fund financial assets mandated as FV through OCI | +/- |
| `FIN0133` | Gains/(losses) on remeasurement of finance lease receivables (lessor) | +/- |
| `FIN0134` | Gains/(losses) on termination of finance leases (lessor) | +/- |
| `FIN0136` | Lease liability remeasurements where NBV of the asset is nil | + |
| `FIN0135` | Loss associated with loss of controlling interest in charitable fund | - |
| `SCI1203` | Other gains/(losses) | +/- |
| `SCI1205` | Total other gains/(losses) | +/- |

### Ledger 5: Discontinued operations

Income, costs and gains for activities the trust has stopped. Very few trusts use it.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `FIN0140` | Operating income of discontinued operations | + |
| `FIN0150` | Operating expenses of discontinued operations | - |
| `FIN0160` | Gain on disposal of discontinued operations | + |
| `FIN0170` | (Loss) on disposal of discontinued operations | - |
| `FIN0180` | Corporation tax expense attributable to discontinued operations | +/- |
| `FIN0190` | Total | +/- |

[Back to contents](#contents)

---

# Impairments (TAC12 Impairment)

## What TAC12 Impairment is

An impairment is recorded when an asset is worth less than its book value. For trusts this is often the result of revaluing buildings, not of physical damage: a new hospital wing may be valued at less than it cost to build. It is a non-cash charge, but it can turn a small operating surplus into a large reported deficit, so this project shows results before and after impairments.

## What TAC12 Impairment contains

One ledger, 11 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Impairments of assets](#ledger-1-impairments-of-assets) | Shows why assets lost value, such as damage, obsolescence or a change in market price, and whether the loss went to the income statement or to the revaluation reserve. | 11 | `IMP` |

## TAC12 Impairment account codes

### Ledger 1: Impairments of assets

Shows why assets lost value, such as damage, obsolescence or a change in market price, and whether the loss went to the income statement or to the revaluation reserve.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A12CY01` | Net impairments |
| `A12CY02` | Impairments |
| `A12CY03` | Reversals |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Impairments and (reversals) charged to operating surplus / deficit** | |
| `IMP0010` | Loss or damage resulting from normal operations |  |
| `IMP0015` | Over specification of assets |  |
| `IMP0020` | Abandonment of assets in the course of construction |  |
| `IMP0025` | Unforeseen obsolescence |  |
| `IMP0030` | Loss as a result of a catastrophe |  |
| `IMP0035` | Other |  |
| `IMP0040` | Changes in market price |  |
| `IMP0044` | Impairments of charitable fund assets |  |
| `IMP0045` | Total impairments and (reversals) charged to operating surplus / deficit |  |
| | **Other lines** | |
| `IMP0050` | Total net impairments charged to revaluation reserve |  |
| `IMP0055` | Total impairments and (reversals) |  |

[Back to contents](#contents)

---

Previous: [Notes on expenditure and staff](3_expenditure_and_staff.md) | [Data guide](../README.md) | [Account codes](../account_codes.md) | Next: [Notes on what the trust owns](5_what_the_trust_owns.md)
