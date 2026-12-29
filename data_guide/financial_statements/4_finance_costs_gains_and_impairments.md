# Notes on Finance Costs, Gains and Impairments

The two books that explain what happens between the operating result and the final result: interest and other finance items, and falls in the value of assets.

## Contents

1. [Finance Income, Finance Costs, Other Gains and Losses (TAC11 Finance & Other)](#finance-income-finance-costs-other-gains-and-losses-tac11-finance--other)
2. [Impairments (TAC12 Impairment)](#impairments-tac12-impairment)

Each book is explained in the same order: what it is, what it contains, what the figures show and its account codes. The
[Finance Costs and Gains](../../financial_insights/notes_to_the_accounts/04_fin_finance_costs_and_gains.ipynb) and
[Impairments](../../financial_insights/notes_to_the_accounts/05_imp_impairments.ipynb) notebooks extract them with SQL.

---

# Finance Income, Finance Costs, Other Gains and Losses (TAC11 Finance & Other)

## What TAC11 Finance & Other Is

This explains the lines on the income statement between the operating surplus and the surplus for the year. The largest costs usually come from private finance schemes: the interest on them and the yearly remeasurement of what is owed. Interest on leases is smaller. Note that many codes here begin with `SCI`, like the income statement, although they belong to this book.

## What TAC11 Finance & Other Contains

Five ledgers, 65 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Finance Revenue](#ledger-1-finance-revenue) | Interest earned on bank balances and investments. | 6 | `FIN` |
| [Ledger 2: Finance Expenditure](#ledger-2-finance-expenditure) | Interest on loans, leases and private finance schemes, and other costs of funding the trust. | 15 | `SCI`, `FIN` |
| [Ledger 3: The Late Payment of Commercial Debts (Interest) Act 1998](#ledger-3-the-late-payment-of-commercial-debts-interest-act-1998) | What the trust owed or paid under the law that lets suppliers charge interest on late payment. | 3 | `FIN` |
| [Ledger 4: Other Gains and (Losses)](#ledger-4-other-gains-and-losses) | Profits and losses on selling assets, and changes in the value of investments. | 35 | `SCI`, `FIN` |
| [Ledger 5: Discontinued Operations](#ledger-5-discontinued-operations) | Income, costs and gains for activities the trust has stopped. | 6 | `FIN` |

## What the TAC11 Finance & Other Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The book explains the lines between the operating result and the surplus/(deficit) for the year: **finance income**, **finance costs** and **other gains/(losses)**.

**Finance income.** Almost all of it is interest on bank accounts (`FIN0010`). The total (`FIN0070`) is finance income on the income statement (`SCI0150`).

**Finance costs.** This block shows what the trust pays on its debt:

- Main finance costs on PFI and LIFT schemes (`SCI1280`) are the interest on private finance hospitals, and the largest line.
- Remeasurement of the PFI liability (`SCI1295`) is the extra debt recorded when yearly payments rise with inflation. It is a cost, but no cash is paid for it this year.
- Interest on lease obligations (`SCI1260`) is the cost of financing leased buildings and equipment.
- Interest on capital loans (`SCI1210`) is paid to the Department of Health and Social Care.

The total (`SCI1340`) is finance expense on the income statement (`SCI0160`), where it is negative. In 2025/26 private finance made up more than four fifths of it, although fewer than half of trusts have a scheme.

**Late payment of suppliers.** Ledger 3 shows the interest the trust became liable for because it paid late (`FIN0089`) and what it actually paid (`FIN0090`). It is a disclosure, not an extra cost.

**Other gains/(losses).** This ledger lists the results of selling or revaluing assets:

- Gains on selling property (`SCI1100A`) and losses on disposing of it (`SCI1150B`) are shown on separate lines.
- Total gains/(losses) on disposal (`SCI1200`) brings all the disposals together.
- Fair value gains/(losses) on investment property (`SCI0220A`) are changes in market value.

The total (`SCI1205`) is `SCI0190A` on the income statement. The amounts are small beside finance costs.

**Discontinued operations.** Ledger 5 shows the income, costs and gains of activities the trust has stopped. Its total (`FIN0190`) is `SCI0240B` on the income statement. Only two trusts used it in 2025/26.

## TAC11 Finance & Other Account Codes

### Ledger 1: Finance Revenue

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

### Ledger 2: Finance Expenditure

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

### Ledger 3: The Late Payment of Commercial Debts (Interest) Act 1998

What the trust owed or paid under the law that lets suppliers charge interest on late payment.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `FIN0089` | Total liability accruing in year under this legislation as a result of late payments | + |
| `FIN0090` | Amounts actually paid and included within other interest arising from claims made under this legislation | + |
| `FIN0100` | Compensation paid to cover debt recovery costs under this legislation | + |

### Ledger 4: Other Gains and (Losses)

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

### Ledger 5: Discontinued Operations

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

## What TAC12 Impairment Is

An impairment is recorded when an asset is worth less than its book value. For trusts this is often the result of revaluing buildings, not of physical damage: a new hospital wing may be valued at less than it cost to build. It is a non-cash charge, but it can turn a small operating surplus into a large reported deficit, so this project shows results before and after impairments.

## What TAC12 Impairment Contains

One ledger, 11 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Impairments of Assets](#ledger-1-impairments-of-assets) | Shows why assets lost value, such as damage, obsolescence or a change in market price, and whether the loss went to the income statement or to the revaluation reserve. | 11 | `IMP` |

## What the TAC12 Impairment Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The book answers two questions: **why** assets lost value, and **where** the loss was charged. Losses are positive here and reversals are negative.

**Charged to the operating result.** These losses reduce the surplus. Each line is a reason:

- Changes in market price (`IMP0040`) is by far the largest. A building is revalued and found to be worth less than its book value.
- Other (`IMP0035`) is second.
- Unforeseen obsolescence (`IMP0025`), abandoned construction (`IMP0020`) and loss or damage (`IMP0010`) are much smaller.

The total (`IMP0045`) is the impairments line in [TAC08](3_expenditure_and_staff.md#operating-expenditure-tac08-op-exp) (`EXP0260`).

**Charged to the revaluation reserve.** When an asset was revalued upwards in the past, a later fall is first set against that gain. This part (`IMP0050`) bypasses the surplus and appears in other comprehensive income (`SOC0100`).

**Total impairments.** Adding the two gives `IMP0055`. In 2025/26 about two thirds was charged to the operating result, so impairments explain a large part of the reported deficit without using any cash.

**Impairments and reversals.** The first column (`A12CY01`) is the net figure. The other two separate new impairments (`A12CY02`) from reversals of earlier ones (`A12CY03`).

## TAC12 Impairment Account Codes

### Ledger 1: Impairments of Assets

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

Previous: [Notes on Expenditure and Staff](3_expenditure_and_staff.md) | [Data guide](../README.md) | [Account Codes](../account_codes.md) | Next: [Notes on What the Trust Owns](5_what_the_trust_owns.md)
