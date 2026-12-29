# The main financial statements

The four statements at the front of every set of accounts: the income statement, the balance sheet, the movements in equity and the cash flow. Every other book explains a line in one of these.

## Contents

1. [TAC02 SoCI](#tac02-soci): **Statement of Comprehensive Income**
   - [What it is](#what-tac02-soci-is) | [What it contains](#what-tac02-soci-contains) | [The form](#the-tac02-soci-form) | [What the figures show](#what-the-tac02-soci-figures-show)
   - [Account codes](#tac02-soci-account-codes)
     - [Ledger 1: Statement of comprehensive income](#ledger-1-statement-of-comprehensive-income)
     - [Ledger 2: Allocation of surplus/ (deficit) for the period](#ledger-2-allocation-of-surplus-deficit-for-the-period)
2. [TAC03 SoFP](#tac03-sofp): **Statement of Financial Position**
   - [What it is](#what-tac03-sofp-is) | [What it contains](#what-tac03-sofp-contains) | [The form](#the-tac03-sofp-form) | [What the figures show](#what-the-tac03-sofp-figures-show)
   - [Account codes](#tac03-sofp-account-codes)
     - [Ledger 1: Statement of financial position](#ledger-1-statement-of-financial-position)
3. [TAC04 SOCIE](#tac04-socie): **Statement of Changes in Equity**
   - [What it is](#what-tac04-socie-is) | [What it contains](#what-tac04-socie-contains) | [The form](#the-tac04-socie-form) | [What the figures show](#what-the-tac04-socie-figures-show)
   - [Account codes](#tac04-socie-account-codes)
     - [Ledger 1: Statement of changes in equity](#ledger-1-statement-of-changes-in-equity)
4. [TAC05 SoCF](#tac05-socf): **Statement of Cash Flows**
   - [What it is](#what-tac05-socf-is) | [What it contains](#what-tac05-socf-contains) | [The form](#the-tac05-socf-form) | [What the figures show](#what-the-tac05-socf-figures-show)
   - [Account codes](#tac05-socf-account-codes)
     - [Ledger 1: Statement of cash flows](#ledger-1-statement-of-cash-flows)

---

## TAC02 SoCI

**Statement of Comprehensive Income**

### What TAC02 SoCI is

This is the profit and loss account. NHS bodies do not aim to make a profit, so it speaks of a **surplus** or a **deficit** instead. It has three levels, and it matters which one you quote. The **operating surplus** (`SCI0140A`) is income less running costs. The **surplus for the year** (`SCI0240`) also takes off finance costs and the dividend paid to the government. **Total comprehensive income** (`SOC0190`) then adds changes in asset values that bypass the income statement.

Two lines are peculiar to the NHS. The **PDC dividend** (`SCI0170`) is a charge trusts pay the Department of Health and Social Care for the capital it has invested in them. **Transfers by absorption** (`SCI0210`) are the assets and liabilities that move when NHS bodies merge or hand over services: they can produce a large one-off gain or loss that says nothing about performance.

**In this project:** the source of the income, operating result and net result, through `v_income_expenditure` and `v_profit_and_loss`.

### What TAC02 SoCI contains

Two ledgers, 32 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Statement of comprehensive income](#ledger-1-statement-of-comprehensive-income) | Runs from income, through costs and the surplus or deficit for the year, down to total comprehensive income. | 26 | `SCI`, `SOC` |
| [Ledger 2: Allocation of surplus/ (deficit) for the period](#ledger-2-allocation-of-surplus-deficit-for-the-period) | Splits the same surplus or deficit between the trust and any outside owners of its subsidiaries. | 6 | `SOC` |

### The TAC02 SoCI form

![The TAC02 SoCI sheet in NHS England's 2025/26 guide, showing ledger 1, the Statement of Comprehensive Income, and ledger 2, the allocation of the surplus or deficit.](../../docs/images/tac02_soci_guide.png)

*The TAC02 SoCI sheet in NHS England's 2025/26 guide. It is a blank form, so the figures are zero.*

### What the TAC02 SoCI figures show

*The figures are 2025/26 totals for all trusts in this project, in £ million and rounded.*

**Top block: the operating result.** Three lines and a total. In 2025/26 trusts together earned £133,381 million from patient
care (`SCI0100A`) and £12,406 million from other sources (`SCI0110A`), and spent £147,089 million (`SCI0125A`). That left an
operating deficit of £1,302 million (`SCI0140A`). Operating expenses are stored as a negative, so the
three lines add up to the result.

**Finance costs block.** This is the cost of funding the trust. Interest received (`SCI0150`) was £511 million, interest and
similar costs (`SCI0160`) were £1,328 million, and the dividend to the government (`SCI0170`) was £1,096 million. The net cost
was £1,913 million (`SCI0180`), which is larger than the operating deficit itself.

**Down to the surplus or deficit for the year.** A few smaller lines follow, then the result most people quote: `SCI0240`, a
deficit of £3,174 million. This is the accounting result. NHS England judges trusts on an **adjusted** figure, which removes
items such as impairments, so the two will not match.

**Other comprehensive income.** These are changes in value that skip the income statement, mostly on buildings. Impairments
(`SOC0100`) took off £1,358 million and upward revaluations (`SOC0110`) added £1,056 million. The final line, `SOC0190`, was a
loss of £3,484 million.

**Ownership of the result.** Ledger 2 is not extra income. It splits the same results between the trust and any outside owners of
its subsidiaries.

**Where the lines come from.** Most lines are totals carried from other books. Patient income comes from
[TAC06](2_income.md#tac06-op-inc-1), other income from [TAC07](2_income.md#tac07-op-inc-2), expenses from
[TAC08](3_expenditure_and_staff.md#tac08-op-exp) and finance costs from [TAC11](4_finance_costs_gains_and_impairments.md#tac11-finance--other).

### TAC02 SoCI account codes

#### Ledger 1: Statement of comprehensive income

Runs from income, through costs and the surplus or deficit for the year, down to total comprehensive income. This is where most analysis starts.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `SCI0100A` | Operating income from patient care activities | + |
| `SCI0110A` | Other operating income | + |
| `SCI0125A` | Operating expenses | - |
| `SCI0140A` | Operating surplus / (deficit) | +/- |
| | **Finance costs** | |
| `SCI0150` | Finance income | + |
| `SCI0160` | Finance expense | - |
| `SCI0170` | PDC dividend expense | - |
| `SCI0180` | Net finance costs | +/- |
| | **Other lines** | |
| `SCI0190A` | Other gains/(losses) | +/- |
| `SCI0200` | Share of profit/(loss) of associates/ joint ventures | +/- |
| `SCI0210` | Gains/(losses) from transfers by absorption | +/- |
| `SCI0230` | Corporation tax expense | - |
| `SCI0240A` | Surplus/(deficit) from continuing operations | +/- |
| `SCI0240B` | Surplus/(deficit) from discontinued operations and the gain/(loss) on disposal of discontinued operations | +/- |
| `SCI0240` | Surplus/(deficit) for the year | +/- |
| | **Other comprehensive income: Will not be reclassified to income and expenditure** | |
| `SOC0100` | Impairments | - |
| `SOC0110` | Revaluations | +/- |
| `SOC0120` | Share of comprehensive income from associates and joint ventures | +/- |
| `SOC0125` | Fair value gains/(losses) on equity instruments designated at FV through OCI | +/- |
| `SOC0130` | Other recognised gains and losses | +/- |
| `SOC0140` | Remeasurements of net defined benefit pension scheme liability / asset | +/- |
| `SOC0150` | Other reserve movements | +/- |
| | **May be reclassified to income and expenditure when certain conditions are met** | |
| `SOC0160` | Fair value gains/(losses) on financial assets mandated at FV through OCI | +/- |
| `SOC0170` | Recycling gains/(losses) on disposal of financial assets mandated at FV through OCI | +/- |
| `SOC0180` | Foreign exchange gains/(losses) recognised directly in OCI | +/- |
| `SOC0190` | Total comprehensive income / (expense) for the period | +/- |

#### Ledger 2: Allocation of surplus/ (deficit) for the period

Splits the same surplus or deficit between the trust and any outside owners of its subsidiaries. It adds no new income or cost.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **(a) Surplus/ (deficit) for the period attributable to** | |
| `SOC0200` | (i) non-controlling interest, and | +/- |
| `SOC0210` | (ii) owners of the parent | +/- |
| `SOC0220` | TOTAL | +/- |
| | **(b) total comprehensive income/ (expense) for the period attributable to** | |
| `SOC0230` | (i) non-controlling interest, and | +/- |
| `SOC0240` | (ii) owners of the parent | +/- |
| `SOC0250` | TOTAL | +/- |

[Back to contents](#contents)

---

## TAC03 SoFP

**Statement of Financial Position**

### What TAC03 SoFP is

This is the balance sheet: what the trust owns, what it owes and how it is financed. The layout is the usual one, except for the last part. A trust has no shareholders, so its equity is called **taxpayers' equity**. The largest item is normally **public dividend capital** (`BAL1410`), the government's long-term stake in the trust, which works much like share capital.

Liabilities are stored as negative figures here, so the sections can simply be added together.

**In this project:** the source of `v_balance_sheet`.

### What TAC03 SoFP contains

One ledger, 40 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Statement of financial position](#ledger-1-statement-of-financial-position) | Lists assets, liabilities and equity at 31 March. | 40 | `BAL` |

### The TAC03 SoFP form

![The TAC03 SoFP sheet in NHS England's 2025/26 guide, showing the Statement of Financial Position with its account codes.](../../docs/images/tac03_sofp_guide.png)

*The TAC03 SoFP sheet in NHS England's 2025/26 guide. The liability lines have a minus sign in the Expected sign column.*

### What the TAC03 SoFP figures show

*The figures are 2025/26 totals for all trusts in this project, in £ million and rounded.*

**The date.** A balance sheet is a picture of one day, which is 31 March 2026 for this year.

**Non-current assets.** Property, plant and equipment (`BAL1110`) dominates: £60,679 million of the £70,283 million total
(`BAL1180`) in 2025/26. Leased assets sit on their own line, right of use assets (`BAL1115`), at £5,594 million.

**Current assets.** The two lines that matter are cash (`BAL1240`), £9,987 million, and receivables (`BAL1200`), £7,076 million.
The total was £18,736 million (`BAL1250`).

**Current liabilities.** Payables (`BAL1260`) were £16,653 million of the £20,701 million total (`BAL1320`). Trusts
together owed £1,965 million more in the short term than they held.

**Non-current liabilities.** Nearly all of it is borrowings (`BAL1350`), £18,859 million, which includes leases and private
finance schemes as well as loans.

**Total assets employed.** `BAL1400` is everything above added together, liabilities being negative. It was £48,545 million.

**Financed by.** The bottom block explains who funded that amount. Public dividend capital (`BAL1410`) was £64,375 million and
the revaluation reserve (`BAL1420`) £10,658 million. The income and expenditure reserve (`BAL1460`) was **minus** £26,853
million: over the years, more has been charged to it than credited. The block totals £48,545 million (`BAL1500`).

**Agreement.** `BAL1400` equals `BAL1500`: what the trust employs is always equal to how it is financed.

**Current and non-current.** Receivables, payables, borrowings and provisions each appear twice, once as current and once as
non-current, under different codes. Total borrowings are `BAL1270` plus `BAL1350`.

### TAC03 SoFP account codes

#### Ledger 1: Statement of financial position

Lists assets, liabilities and equity at 31 March. It is the only ledger in this book.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Non-current assets** | |
| `BAL1100` | Intangible assets | + |
| `BAL1110` | Property, plant and equipment | + |
| `BAL1115` | Right of use assets | + |
| `BAL1120` | Investment property | + |
| `BAL1130` | Investments in joint ventures and associates | + |
| `BAL1140` | Other investments / financial assets | + |
| `BAL1150` | Receivables | + |
| `BAL1170` | Other assets | + |
| `BAL1180` | Total non-current assets | + |
| | **Current assets** | |
| `BAL1190` | Inventories | + |
| `BAL1200` | Receivables | + |
| `BAL1210` | Other investments / financial assets | + |
| `BAL1220` | Other assets | + |
| `BAL1230` | Non-current assets held for sale and assets in disposal groups | + |
| `BAL1240` | Cash and cash equivalents | + |
| `BAL1250` | Total current assets | + |
| | **Current liabilities** | |
| `BAL1260` | Trade and other payables | - |
| `BAL1270` | Borrowings | - |
| `BAL1280` | Other financial liabilities | - |
| `BAL1290` | Provisions | - |
| `BAL1300` | Other liabilities | - |
| `BAL1310` | Liabilities in disposal groups | - |
| `BAL1320` | Total current liabilities | - |
| | **Other lines** | |
| `BAL1330` | Total assets less current liabilities | +/- |
| | **Non-current liabilities** | |
| `BAL1340` | Trade and other payables | - |
| `BAL1350` | Borrowings | - |
| `BAL1360` | Other financial liabilities | - |
| `BAL1370` | Provisions | - |
| `BAL1380` | Other liabilities | - |
| `BAL1390` | Total non-current liabilities | - |
| | **Other lines** | |
| `BAL1400` | Total assets employed | +/- |
| | **Financed by: Taxpayers' equity** | |
| `BAL1410` | Public dividend capital | + |
| `BAL1420` | Revaluation reserve | + |
| `BAL1430` | Financial assets at FV through OCI reserve | +/- |
| `BAL1440` | Other reserves | +/- |
| `BAL1450` | Merger reserve | +/- |
| `BAL1460` | Income and expenditure reserve | +/- |
| | **Others' equity** | |
| `BAL1470` | Non-controlling Interest | + |
| `BAL1490` | Charitable fund reserves | + |
| `BAL1500` | Total taxpayers' and others' equity | +/- |

[Back to contents](#contents)

---

## TAC04 SOCIE

**Statement of Changes in Equity**

### What TAC04 SOCIE is

This book explains why taxpayers' equity changed during the year. The rows are the reasons, such as the surplus for the year, revaluations and new public dividend capital. The columns are the reserves, so every line can appear up to nine times, once for each reserve and once for the total.

### What TAC04 SOCIE contains

One ledger, 30 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Statement of changes in equity](#ledger-1-statement-of-changes-in-equity) | Shows what changed each reserve during the year, with one column for each reserve. | 30 | `SCE` |

### The TAC04 SOCIE form

![Ledger 1 of the TAC04 SOCIE sheet in NHS England's 2025/26 guide, with one column for the total and one for each reserve.](../../docs/images/tac04_socie_guide.png)

*Ledger 1 of the TAC04 SOCIE sheet in NHS England's 2025/26 guide.*

### What the TAC04 SOCIE figures show

*The figures are 2025/26 totals for all trusts in this project, in £ million and rounded.*

**The layout.** The rows are the reasons equity changed and the columns are the reserves. The first column, `A04CY01`, is the total of the eight
reserves to its right. The hatched cells are combinations that cannot happen. New public dividend capital, for example, can
only go in the Public Dividend Capital column.

**Opening line.** `SCE0010` is equity at 1 April 2025, £46,304 million in total.

**What changed it in 2025/26.** The main movements in the total column were:

- the deficit for the year (`SCE0050`), minus £3,174 million. This is the same figure as `SCI0240` on the income statement
- impairments (`SCE0090`), minus £1,358 million
- revaluations of property (`SCE0100`), plus £1,034 million
- new public dividend capital from the government (`SCE0200`), plus £5,810 million

**Closing line.** `SCE0270` is equity at 31 March 2026, £48,545 million, the same as `BAL1500` on the balance sheet. So equity
rose even though trusts made a deficit, because the government put in new capital.

**Lines marked `NIL`.** These move money from one reserve to another, so the total should be zero. Public dividend capital
written off is one of them: it leaves one reserve and is charged to another.

**The same amount appears more than once.** The £5,810 million of new capital is in `A04CY01` **and** in `A04CY04`.
Adding up every row for `SCE0200` gives twice the real figure. The total movement is in `A04CY01` only.

### TAC04 SOCIE account codes

#### Ledger 1: Statement of changes in equity

Shows what changed each reserve during the year, with one column for each reserve.

**Columns**

| MainCode | What the column holds |
|---|---|
| `A04CY01` | Total |
| `A04CY02` | Charitable fund reserves |
| `A04CY03` | Non-controlling interest |
| `A04CY04` | Public Dividend Capital |
| `A04CY05` | Revaluation reserve |
| `A04CY06` | Financial assets at FV through OCI reserve |
| `A04CY07` | Other reserves |
| `A04CY08` | Merger reserve |
| `A04CY09` | Income and expenditure reserve |

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| `SCE0010` | Taxpayers' and others' equity at 1 April 2025 - brought forward | +/- |
| `SCE0032` | Withdrawal of revaluation model for intangible assets on 1 April 2025 |  |
| `SCE0040` | At start of period for new FTs | +/- |
| `SCE0050` | Surplus/(deficit) for the year | +/- |
| `SCE0060` | Transfers by absorption: transfers between reserves |  |
| `SCE0065` | Transfers by absorption: transfers between reserves (charitable fund) |  |
| `SCE0070` | Transfer from reval reserve to I&E reserve for impairments arising from consumption of economic benefits |  |
| `SCE0080` | Transfers between reserves |  |
| `SCE0090` | Net impairments | +/- |
| `SCE0100` | Revaluations - property, plant and equipment | + |
| `SCE0112` | Revaluations - right of use assets | + |
| `SCE0115` | Revaluations and impairments - charitable fund assets | +/- |
| `SCE0120` | Transfer to retained earnings on disposal of assets |  |
| `SCE0130` | Share of comprehensive income from associates and joint ventures | +/- |
| `SCE0140` | Fair value gains/(losses) on financial assets mandated at FV through OCI | +/- |
| `SCE0145` | Fair value gains/(losses) on equity instruments designated at FV through OCI | +/- |
| `SCE0150` | Recycling gains/(losses) on disposal of financial assets mandated at FV through OCI | +/- |
| `SCE0160` | Foreign exchange gains/(losses) recognised directly in OCI | +/- |
| `SCE0170` | Other recognised gains and losses | +/- |
| `SCE0180` | Remeasurements of defined net benefit pension scheme liability / asset | +/- |
| `SCE0190` | Originating capital for trust established in year | + |
| `SCE0200` | Public dividend capital received | + |
| `SCE0210` | Public dividend capital repaid | - |
| `SCE0220` | Public dividend capital written off |  |
| `SCE0230` | Other movements in PDC in year | +/- |
| `SCE0240` | Reserves eliminated on dissolution | +/- |
| `SCE0250` | Other reserve movements | +/- |
| `SCE0255` | Other reserve movements - charitable fund consolidation adjustment | +/- |
| `SCE0260` | Transfer to FT upon authorisation | +/- |
| `SCE0270` | Taxpayers' and others' equity at 31 March 2026 | +/- |

The prior year figures are in ledger 2, which uses the same lines and adds these:

| SubCode | Account | Sign |
|---|---|:---:|
| `SCE0020` | Prior period adjustment | +/- |
| `SCE0021` | Implementation of IFRS 17 at 1 April 2024 transition date | +/- |
| `SCE0030` | Taxpayers' and others' equity at 1 April 2024 - restated | +/- |
| `SCE0110` | Revaluations - intangible assets | + |

![Ledger 2 of the TAC04 SOCIE sheet in NHS England's 2025/26 guide, showing the prior year with the same reserve columns.](../../docs/images/tac04_socie_prior_year_guide.png)

*Ledger 2, the prior year. Its MainCodes contain `PY`, so the project keeps these rows only in the raw layer and leaves them out of the analysis.*

[Back to contents](#contents)

---

## TAC05 SoCF

**Statement of Cash Flows**

### What TAC05 SoCF is

This is a standard indirect cash flow statement. It starts with the operating surplus, removes items that involve no cash such as depreciation, and then shows cash from operations, investment and financing. A trust can report a surplus and still run short of cash, so it is worth reading beside the income statement.

Closing cash here is shown **after** bank overdrafts, while the balance sheet shows cash before them. The small difference is explained in the cash book, `TAC19 CCE`.

**In this project:** the source of `v_cash_flow`.

### What TAC05 SoCF contains

One ledger, 64 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| [Ledger 1: Statement of cash flows](#ledger-1-statement-of-cash-flows) | Shows cash from operations, investing and financing, and agrees opening cash to closing cash. | 64 | `SCF`, `CFS` |

### The TAC05 SoCF form

![The TAC05 SoCF sheet in NHS England's 2025/26 guide, showing operating, investing and financing cash flows.](../../docs/images/tac05_socf_guide.png)

*The TAC05 SoCF sheet in NHS England's 2025/26 guide. The three totals to look for are `SCF0180` for operations, `SCF0240` for investing and `SCF0315` for financing.*

### What the TAC05 SoCF figures show

*The figures are 2025/26 totals for all trusts in this project, in £ million and rounded.*

**Operating activities.** The form starts from the operating deficit, minus £1,305 million in 2025/26 (`SCF0100`), and turns it
into cash. Depreciation and amortisation (`SCF0105`, £4,667 million) and impairments (`SCF0110`, £2,685 million) are added back,
because they are costs that use no cash. The lines from `SCF0135` to `SCF0165` are working capital: receivables, stock and
payables. The result was £5,357 million of cash **generated** (`SCF0180`), despite the deficit.

**Investing activities.** Buying property and equipment (`SCF0210`) used £7,322 million, and the block as a whole used £7,008
million (`SCF0240`).

**Financing activities.** The government provided £5,810 million of public dividend capital (`SCF0245`). Going the other way
were lease and private finance repayments (`SCF0280` and `SCF0285`), interest, and the dividend paid back to the government
(`SCF0305`, £1,103 million). The block brought in £2,096 million (`SCF0315`).

**The bottom block.** Cash rose by £446 million (`SCF0320`), from £9,541 million at the start of the year (`SCF0325`) to £9,987
million at the end (`SCF0355`).

**The overall picture.** Cash from operations did not cover the building and equipment programme. New
government capital filled the gap.

**The signs.** Money in is positive and money out is negative. For working capital, a rise in receivables is negative because
the cash has not arrived yet, which is why the form writes it as (Increase)/decrease.

### TAC05 SoCF account codes

#### Ledger 1: Statement of cash flows

Shows cash from operations, investing and financing, and agrees opening cash to closing cash.

**Accounts**

| SubCode | Account | Sign |
|---|---|:---:|
| | **Cash flows from operating activities** | |
| `SCF0100A` | Operating surplus/(deficit) from continuing operations | +/- |
| `SCF0100B` | Operating surplus/(deficit) of discontinued operations | +/- |
| `SCF0100` | Operating surplus/(deficit) | +/- |
| | **Non-cash or non-operating income and expense** | |
| `SCF0105` | Depreciation and amortisation | + |
| `SCF0110` | Impairments and reversals | + |
| `SCF0120` | Income recognised in respect of capital donations (cash and non-cash) | - |
| `SCF0125` | Amortisation of PFI deferred income / credit | - |
| `SCF0130` | On SoFP pension liability - employer contributions paid less net charge to the SOCI | +/- |
| `SCF0135` | (Increase)/decrease in receivables | +/- |
| `SCF0140A` | (Increase)/decrease in other assets | +/- |
| `SCF0150` | (Increase)/decrease in inventories | +/- |
| `SCF0155` | Increase/(decrease) in trade and other payables | +/- |
| `SCF0160` | Increase/(decrease) in other liabilities | +/- |
| `SCF0165` | Increase/(decrease) in provisions | +/- |
| `CFS0010` | Movements in charitable fund working capital | +/- |
| `SCF0170` | Corporation tax (paid) / received | +/- |
| `SCF0175A` | Movements in operating cash flows of discontinued operations | +/- |
| `CFS0020` | NHS charitable funds: other movements in operating cash flows | +/- |
| `SCF0175B` | Other movements in operating cash flows | +/- |
| `SCF0180` | Net cash generated from / (used in) operations | +/- |
| | **Cash flows from investing activities** | |
| `SCF0185` | Interest received | + |
| `SCF0190` | Purchase of financial assets / investments | - |
| `SCF0195` | Proceeds from sales / settlements of financial assets / investments | + |
| `SCF0200` | Purchase of intangible assets | - |
| `SCF0205` | Proceeds from sales of intangible assets | + |
| `SCF0210` | Purchase of property, plant and equipment and investment property | - |
| `SCF0215` | Proceeds from sales of property, plant and equipment and investment property | + |
| `SCF0216A` | Initial direct costs or up front payments in respect of new right of use assets (lessee) | - |
| `SCF0216B` | Receipt of cash lease incentives (lessee) | + |
| `SCF0216C` | Lease termination fees paid (lessee) | - |
| `SCF0220` | Receipt of cash donations to purchase capital assets | + |
| `SCF0226` | Prepayment of PFI capital contributions (cash payments) | - |
| `SCF0227` | Finance lease receipts (principal and interest) | + |
| `CFS0030` | NHS charitable funds: net cash flows from investing activities | +/- |
| `SCF0235A` | Cash flows attributable to investing activities of discontinued operations | +/- |
| `SCF0230` | Cash movement from acquisitions of business units and subsidiaries (not absorption transfers) | +/- |
| `SCF0235` | Cash movement from disposals of business units and subsidiaries (not absorption transfers) | +/- |
| `SCF0240` | Net cash generated from/(used in) investing activities | +/- |
| | **Cash flows from financing activities** | |
| `SCF0245` | Public dividend capital received | + |
| `SCF0250` | Public dividend capital repaid | - |
| `CFS1000` | Movement in loans from the Department of Health and Social Care | +/- |
| `CFS1010` | Movement in other loans | +/- |
| `SCF0275` | Other capital receipts | + |
| `SCF0280` | Capital element of lease liability repayments | - |
| `SCF0285` | Capital element of PFI, LIFT and other service concession payments | - |
| `SCF0290A` | Interest on DHSC loans | - |
| `SCF0290C` | Interest on other loans | - |
| `SCF0290B` | Other interest (e.g. overdrafts) | - |
| `SCF0295` | Interest element of lease liability repayments | - |
| `SCF0300` | Interest element of PFI, LIFT and other service concession obligations | - |
| `SCF0305` | PDC dividend (paid)/refunded | +/- |
| `SCF0310A` | Cash flows attributable to financing activities of discontinued operations | +/- |
| `CFS0040` | NHS charitable funds: net cash flows from financing activities | +/- |
| `SCF0310` | Cash flows from (used in) other financing activities | +/- |
| `SCF0315` | Net cash generated from/(used in) financing activities | +/- |
| | **Other lines** | |
| `SCF0320` | Increase/(decrease) in cash and cash equivalents | +/- |
| `SCF0325A` | Cash and cash equivalents at 1 April - brought forward | +/- |
| `SCF0325B` | Prior period adjustments | +/- |
| `SCF0325` | Cash and cash equivalents at 1 April - restated | +/- |
| `SCF0345` | Cash and cash equivalents at start of period for new FTs | +/- |
| `SCF0350` | Cash and cash equivalents transferred by absorption | +/- |
| `SCF0115` | Unrealised gains/(losses) on foreign exchange | +/- |
| `SCF0340` | Cash transferred to NHS foundation trust upon authorisation as FT | +/- |
| `SCF0355` | Cash and cash equivalents at 31 March | +/- |

[Back to contents](#contents)

---

[Main data dictionary](../data_dictionary.md) | [All codes](../all_codes.md) | Next: [Notes on income](2_income.md)
