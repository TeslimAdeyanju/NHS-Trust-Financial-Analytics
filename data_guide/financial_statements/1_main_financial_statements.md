# The Main Financial Statements

The four statements at the front of every set of accounts: the income statement, the balance sheet, the movements in equity and the cash flow. Every other book explains a line in one of these.

## Contents

1. [Statement of Comprehensive Income (TAC02 SoCI)](#statement-of-comprehensive-income-tac02-soci)
2. [Statement of Financial Position (TAC03 SoFP)](#statement-of-financial-position-tac03-sofp)
3. [Statement of Changes in Equity (TAC04 SOCIE)](#statement-of-changes-in-equity-tac04-socie)
4. [Statement of Cash Flows (TAC05 SoCF)](#statement-of-cash-flows-tac05-socf)

**See the figures:** the [statement notebooks](../../financial_insights/README.md#the-financial-statements) extract each statement from the data with SQL.

Each statement is explained in the same order: what it is, what it contains, the NHS England form and what the figures show.

---

# Statement of Comprehensive Income (TAC02 SoCI)

## What TAC02 SoCI Is

This is the profit and loss account. It sets the trust's income against its costs for the year, then adds the changes in asset values that bypass the result. NHS bodies do not aim to make a profit, so it speaks of a **surplus** or a **deficit** instead.

**In this project:** the source of the income, operating result and net result, through `v_income_expenditure` and `v_profit_and_loss`.

## What TAC02 SoCI Contains

Two ledgers, 32 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| Ledger 1: Statement of comprehensive income | Runs from income, through costs and the surplus or deficit for the year, down to total comprehensive income. This is where most analysis starts. | 26 | `SCI`, `SOC` |
| Ledger 2: Allocation of surplus/ (deficit) for the period | Splits the same surplus or deficit between the trust and any outside owners of its subsidiaries. It adds no new income or cost. | 6 | `SOC` |

## The TAC02 SoCI Form

![The TAC02 SoCI sheet in NHS England's 2025/26 guide, showing ledger 1, the Statement of Comprehensive Income, and ledger 2, the allocation of the surplus or deficit.](../../project_guide/images/tac02_soci_guide.png)

*The TAC02 SoCI sheet in NHS England's 2025/26 guide. It is a blank form, so the figures are zero.*

## What the TAC02 SoCI Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The statement runs in three levels, and it matters which one you quote. The first is the **operating surplus/(deficit)**. The second is the **surplus/(deficit) for the year**. The third is **total comprehensive income/(expense)**.

**Operating surplus/(deficit).** Operating income from patient care activities (`SCI0100A`) and other operating income (`SCI0110A`) are set against operating expenses (`SCI0125A`). Expenses are stored as negatives, so the lines add up to the operating surplus/(deficit) (`SCI0140A`). In 2025/26 this was a deficit: operating expenses were higher than total operating income.

**Finance costs.** This block shows what it costs trusts to fund their capital:

- Finance income (`SCI0150`) is interest received.
- Finance expense (`SCI0160`) is interest and similar charges on loans, leases and private finance initiative (PFI) schemes.
- The PDC dividend (`SCI0170`) is the charge trusts pay the Department of Health and Social Care for the public dividend capital invested in them.
- Net finance costs (`SCI0180`) are the three lines together.

In 2025/26 the net finance cost was larger than the operating deficit. Funding costs therefore did more damage to the result than the operating shortfall did.

**Surplus/(deficit) for the year.** A few smaller lines come after finance costs:

- Other gains/(losses) (`SCI0190A`) come mainly from selling assets and from changes in the value of investments.
- The share of profit/(loss) of associates and joint ventures (`SCI0200`) is the trust's part of the result of organisations it partly owns.
- Gains/(losses) from transfers by absorption (`SCI0210`) arise when NHS bodies merge or hand over services. They can be large in one year and say nothing about performance.
- Corporation tax (`SCI0230`) is paid mainly by the companies that some trusts own.

Together they give the surplus/(deficit) for the year (`SCI0240`), the result most people quote. NHS England judges trusts on an **adjusted** figure that removes items such as impairments, so the two will not match.

**Other comprehensive income.** These are changes in value that go straight to reserves:

- Impairments (`SOC0100`) are falls in value set against earlier upward revaluations.
- Revaluations (`SOC0110`) are increases in value, mostly on buildings.

The last line is total comprehensive income/(expense) (`SOC0190`). In 2025/26 it was a larger loss than the deficit for the year, because impairments were higher than revaluations.

**Allocation of the result.** Ledger 2 splits the same results between the trust (`SOC0210`) and any outside owners of its subsidiaries (`SOC0200`). It adds no new income or cost.

**Where the lines come from.** Patient care income comes from [TAC06](2_income.md#operating-income-from-patient-care-tac06-op-inc-1), other operating income from [TAC07](2_income.md#other-operating-income-tac07-op-inc-2), operating expenses from [TAC08](3_expenditure_and_staff.md#operating-expenditure-tac08-op-exp) and finance costs from [TAC11](4_finance_costs_gains_and_impairments.md#finance-income-finance-costs-other-gains-and-losses-tac11-finance--other).

**Account codes:** [TAC02 SoCI in the account codes list](../account_codes.md#tac02-soci-statement-of-comprehensive-income)

[Back to contents](#contents)

---

# Statement of Financial Position (TAC03 SoFP)

## What TAC03 SoFP Is

This is the balance sheet: what the trust owns, what it owes and how it is financed. The layout is the usual one, except for the last part. A trust has no shareholders, so its equity is called **taxpayers' equity**. The largest item is normally **public dividend capital** (`BAL1410`), the government's long-term stake in the trust, which works much like share capital.

Liabilities are stored as negative figures here, so the sections can simply be added together.

**In this project:** the source of `v_balance_sheet`.

## What TAC03 SoFP Contains

One ledger, 40 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| Ledger 1: Statement of financial position | Lists assets, liabilities and equity at 31 March. It is the only ledger in this book. | 40 | `BAL` |

## The TAC03 SoFP Form

![The TAC03 SoFP sheet in NHS England's 2025/26 guide, showing the Statement of Financial Position with its account codes.](../../project_guide/images/tac03_sofp_guide.png)

*The TAC03 SoFP sheet in NHS England's 2025/26 guide. The liability lines have a minus sign in the Expected sign column.*

## What the TAC03 SoFP Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The statement has two halves that must agree. The top half is **total assets employed**: what the trust owns, less what it owes. The bottom half is **total taxpayers' equity**: who financed it. It is a picture of one day, 31 March.

**Non-current assets.** These are held for more than a year:

- Property, plant and equipment (`BAL1110`) is by far the largest line.
- Right of use assets (`BAL1115`) are the buildings and equipment the trust leases.
- Intangible assets (`BAL1100`) are mostly software.
- Receivables (`BAL1150`) are amounts due after more than a year.

The total is `BAL1180`.

**Current assets.** These are cash, or are expected to turn into cash within a year:

- Cash and cash equivalents (`BAL1240`) is the largest line.
- Receivables (`BAL1200`) are amounts owed to the trust by NHS bodies and others.
- Inventories (`BAL1190`) are drugs and other stock, and are small beside the other two.

The total is `BAL1250`.

**Current liabilities.** These fall due within a year and are stored as negatives:

- Trade and other payables (`BAL1260`) make up most of the total.
- Borrowings (`BAL1270`) are the part of loans, leases and private finance due within the year.
- Other liabilities (`BAL1300`) are mainly income received before the work was done.
- Provisions (`BAL1290`) are estimates of likely costs, such as legal claims.

The total is `BAL1320`. In 2025/26 current liabilities were higher than current assets, so trusts together owed more in the short term than they held.

**Non-current liabilities.** Nearly all of this block is borrowings (`BAL1350`), which includes leases and private finance schemes as well as loans. The total is `BAL1390`. Receivables, payables, borrowings and provisions each appear twice in the statement, once as current and once as non-current, so total borrowings are `BAL1270` plus `BAL1350`.

**Total assets employed.** This line (`BAL1400`) is all the assets less all the liabilities.

**Taxpayers' equity.** This block shows how that amount was financed:

- Public dividend capital (`BAL1410`) is the government's investment, and the largest item.
- The revaluation reserve (`BAL1420`) holds increases in the value of buildings that have not been realised.
- The income and expenditure reserve (`BAL1460`) is the total of past surpluses and deficits. Across all trusts it was negative in 2025/26, so trusts have charged more to it over the years than they have added.

Total equity (`BAL1500`) always equals total assets employed (`BAL1400`).

**Account codes:** [TAC03 SoFP in the account codes list](../account_codes.md#tac03-sofp-statement-of-financial-position)

[Back to contents](#contents)

---

# Statement of Changes in Equity (TAC04 SOCIE)

## What TAC04 SOCIE Is

This book explains why taxpayers' equity changed during the year. The rows are the reasons, such as the surplus for the year, revaluations and new public dividend capital. The columns are the reserves, so every line can appear up to nine times, once for each reserve and once for the total.

## What TAC04 SOCIE Contains

One ledger, 30 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| Ledger 1: Statement of changes in equity | Shows what changed each reserve during the year, with one column for each reserve. | 30 | `SCE` |

## The TAC04 SOCIE Form

![Ledger 1 of the TAC04 SOCIE sheet in NHS England's 2025/26 guide, with one column for the total and one for each reserve.](../../project_guide/images/tac04_socie_guide.png)

*Ledger 1 of the TAC04 SOCIE sheet in NHS England's 2025/26 guide.*

![Ledger 2 of the TAC04 SOCIE sheet in NHS England's 2025/26 guide, showing the prior year with the same reserve columns.](../../project_guide/images/tac04_socie_prior_year_guide.png)

*Ledger 2, the prior year. Its MainCodes contain `PY`, so the project keeps these rows only in the raw layer and leaves them out of the analysis.*

## What the TAC04 SOCIE Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The statement runs from equity at the start of the year to equity at the end. The rows are the reasons it changed. The columns are the reserves, with the total in the first column (`A04CY01`).

**Opening equity.** Taxpayers' equity at 1 April (`SCE0010`) is last year's closing balance.

**The result for the year.** The surplus/(deficit) for the year (`SCE0050`) is the same figure as `SCI0240` on the income statement. It goes to the income and expenditure reserve.

**Changes in asset values.** These follow the other comprehensive income block of the income statement:

- Net impairments (`SCE0090`) reduce the revaluation reserve.
- Revaluations of property, plant and equipment (`SCE0100`) increase it.
- Revaluations of right of use assets (`SCE0112`) do the same for leased assets.

**Government capital.** This is money moving between the trust and the Department of Health and Social Care:

- Public dividend capital received (`SCE0200`) is new investment by the government.
- Public dividend capital repaid (`SCE0210`) is money returned.

**Transfers between reserves.** Lines marked `NIL` on the form move money from one reserve to another, so their total is zero. One example is moving a revaluation gain to the income and expenditure reserve when the asset is sold (`SCE0120`).

**Closing equity.** Taxpayers' equity at 31 March (`SCE0270`) agrees with `BAL1500` on the balance sheet. In 2025/26 equity rose even though trusts made a deficit, because the government put in more new capital than the losses took out.

**Reading the columns.** Each amount appears twice, once in its own reserve and once in the total column. Use `A04CY01` only, or every movement is counted twice. The hatched cells on the form are combinations that cannot happen.

**Account codes:** [TAC04 SOCIE in the account codes list](../account_codes.md#tac04-socie-statement-of-changes-in-equity)

[Back to contents](#contents)

---

# Statement of Cash Flows (TAC05 SoCF)

## What TAC05 SoCF Is

This is a standard indirect cash flow statement. It starts with the operating surplus, removes items that involve no cash such as depreciation, and then shows cash from operations, investment and financing. A trust can report a surplus and still run short of cash, so it is worth reading beside the income statement.

Closing cash here is shown **after** bank overdrafts, while the balance sheet shows cash before them. The small difference is explained in the cash book, `TAC19 CCE`.

**In this project:** the source of `v_cash_flow`.

## What TAC05 SoCF Contains

One ledger, 64 accounts.

| Ledger | What it shows | Accounts | Codes begin with |
|---|---|:---:|---|
| Ledger 1: Statement of cash flows | Shows cash from operations, investing and financing, and agrees opening cash to closing cash. | 64 | `SCF`, `CFS` |

## The TAC05 SoCF Form

![The TAC05 SoCF sheet in NHS England's 2025/26 guide, showing operating, investing and financing cash flows.](../../project_guide/images/tac05_socf_guide.png)

*The TAC05 SoCF sheet in NHS England's 2025/26 guide. The three totals to look for are `SCF0180` for operations, `SCF0240` for investing and `SCF0315` for financing.*

## What the TAC05 SoCF Figures Show

*Comparisons use the 2025/26 totals for all trusts in this project.*

The statement explains the change in cash in three blocks: **operating**, **investing** and **financing** activities. Money in is positive and money out is negative.

**Operating activities.** This block starts from the operating surplus/(deficit) (`SCF0100`) and turns it into cash:

- Depreciation and amortisation (`SCF0105`) and impairments (`SCF0110`) are added back, because they are costs that use no cash.
- Income from capital donations (`SCF0120`) is taken out, because it belongs with investing.
- The movements in receivables (`SCF0135`), inventories (`SCF0150`), payables (`SCF0155`) and provisions (`SCF0165`) are working capital. A rise in receivables is negative, because the cash has not arrived yet.

The total is net cash from operations (`SCF0180`). In 2025/26 it was positive even though trusts made an operating deficit, because so much of their cost was non-cash.

**Investing activities.** This block is mainly the capital programme:

- Purchase of property, plant and equipment (`SCF0210`) is by far the largest line.
- Purchase of intangible assets (`SCF0200`) is mostly software.
- Interest received (`SCF0185`) and sale proceeds (`SCF0215`) bring some cash back.

The total is `SCF0240`.

**Financing activities.** This block shows how the gap was funded:

- Public dividend capital received (`SCF0245`) is new money from the government, and the largest line.
- Lease repayments (`SCF0280`) and private finance repayments (`SCF0285`) reduce those debts.
- Interest on leases (`SCF0295`) and private finance (`SCF0300`) is shown separately from the repayments.
- The PDC dividend (`SCF0305`) goes back to the government.

The total is `SCF0315`. In 2025/26 cash from operations did not cover the capital programme, and new government capital filled the gap.

**Change in cash.** The three totals give the increase/(decrease) in cash (`SCF0320`). Added to opening cash (`SCF0325`), it gives closing cash (`SCF0355`).

**Account codes:** [TAC05 SoCF in the account codes list](../account_codes.md#tac05-socf-statement-of-cash-flows)

[Back to contents](#contents)

---

[Data guide](../README.md) | [Account Codes](../account_codes.md) | Next: [Notes on Income](2_income.md)
