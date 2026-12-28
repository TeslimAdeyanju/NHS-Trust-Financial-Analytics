# Data Dictionary: how to read the NHS accounts data

## Purpose of this page

NHS England publishes the accounts of every NHS trust as very large Excel files. The files hold codes rather than
descriptions: a row says `EXP0170`, not "drugs costs". This guide explains what the files contain and what every
code means, so that someone who knows accounting but has never worked in the NHS can follow any figure in this
project back to a line in a trust's accounts.

Read it in order the first time. Sections 1 to 3 explain the Excel files. Section 4 introduces the worksheets as
books of account. Section 5 helps you find the book for any code. Section 6 links to five
detail pages that explain every ledger and every code. After that, use the detail pages for looking things up.

**To look up a code quickly:** use its first letters to find its book in
[Which book does a code belong to?](#5-which-book-does-a-code-belong-to), follow the link, then press Ctrl+F (Command+F on a
Mac) and type the code, for example `EXP0170`.

## Contents

1. [The source files](#1-the-source-files)
2. [The List of providers sheet: who the trusts are](#2-the-list-of-providers-sheet-who-the-trusts-are)
3. [The All data sheet: the figures](#3-the-all-data-sheet-the-figures)
   - [The seven columns, one by one](#the-seven-columns-one-by-one)
   - [How to read one row](#how-to-read-one-row)
   - [MainCode explained](#maincode-explained)
   - [Units and signs](#units-and-signs)
4. [WorkSheetName: the books of account](#4-worksheetname-the-books-of-account)
5. [Which book does a code belong to?](#5-which-book-does-a-code-belong-to)
6. [What every SubCode means: the detail pages](#6-what-every-subcode-means-the-detail-pages)
   - [Main statements](books/1_main_statements.md)
   - [Income and costs](books/2_income_and_costs.md)
   - [Assets](books/3_assets.md)
   - [Liabilities](books/4_liabilities.md)
   - [Other disclosures](books/5_other_disclosures.md)
7. [Points to watch](#7-points-to-watch)
8. [Abbreviations](#8-abbreviations)

---

## 1. The source files

The data is called **Trust Accounts Consolidation**, shortened to **TAC**. At the end of each financial year every
trust fills in the same standard set of accounts forms and sends them to NHS England, which uses them to prepare
the consolidated accounts for the whole NHS provider sector. NHS England then
[publishes the completed forms](https://www.england.nhs.uk/financial-accounting-and-reporting/nhs-providers-tac-data-publications/).

There are **two files a year**, because there are two kinds of trust:

- **NHS trusts**, which are more directly accountable to the Department of Health and Social Care.
- **NHS foundation trusts**, which have more freedom over how they run themselves.

Both fill in the same forms, so the two files have the same layout. The project uses ten files, covering 2021/22 to
2025/26:

| Year | NHS trusts file | Foundation trusts file |
|------|-----------------|------------------------|
| 2021/22 | `tac_nhs_trusts_2021_22.xlsx` | `tac_nhs_foundation_trusts_2021_22.xlsx` |
| 2022/23 | `tac_nhs_trusts_2022_23.xlsx` | `tac_nhs_foundation_trusts_2022_23.xlsx` |
| 2023/24 | `tac_nhs_trusts_2023_24.xlsx` | `tac_nhs_foundation_trusts_2023_24.xlsx` |
| 2024/25 | `tac_nhs_trusts_2024_25.xlsx` | `tac_nhs_foundation_trusts_2024_25.xlsx` |
| 2025/26 | `tac_nhs_trusts_2025_26.xlsx` | `tac_nhs_foundation_trusts_2025_26.xlsx` |

The year and the type of trust come only from the file name. They are not columns inside the file, so renaming a
file would mislabel everything in it.

NHS England also publishes an **illustrative file** each year, such as `tac_illustrative_2025_26.xlsx`. It is a blank
copy of the forms and holds no trust figures. It shows the wording beside every code, so it is the key to the whole
dataset, and it is where the descriptions on the detail pages come from.

Each data file has several sheets. Two of them matter here: **List of providers** tells you who the trusts are, and
**All data** holds their figures. The others are an introduction and ready-made pivot tables, which this project
does not use.

---

## 2. The List of providers sheet: who the trusts are

Think of this sheet as the **customer master file** in an accounting system. It holds no money. It has one row for each trust
in the file and gives the fixed details about it.

![The List of providers sheet, showing each trust's full name, NHS code, authorisation date, region and sector.](../docs/images/list_of_providers.png)

*The 2021/22 foundation trusts file, opened in Excel.*

**Full name of Provider.** The legal name of the trust. "Provider" is the NHS word for an organisation that provides
care, as opposed to one that pays for it. This is the only link to the All data sheet, which identifies trusts by
name and not by code.

**NHS code.** A short, permanent identifier issued by the Organisation Data Service, so it is often called the
**ODS code**. Airedale NHS Foundation Trust is `RCF`. Most codes have three characters. North London NHS Foundation
Trust, created in 2024, has five (`G6V2S`). Names change and are sometimes spelt differently, but the code stays the
same, so the project uses the code to follow a trust from year to year. In the database it is `org_code`.

**Authorisation date.** The date the trust became a foundation trust. Excel in the picture shows dates month first, so
`6/1/10` for Airedale is 1 June 2010. NHS trusts have no such date and the 2025/26 files no longer include this
column. The project does not use it.

**Region.** One of the seven NHS England regions: East of England, London, Midlands, North East and Yorkshire, North
West, South East and South West.

**Sector.** The main kind of care the trust provides. It is the fairest basis for comparing trusts, because each kind has
a different cost structure:

- **Acute:** general hospitals, with accident and emergency, surgery and maternity. The largest group by far.
- **Specialist:** hospitals that concentrate on one area, such as children, cancer or heart disease.
- **Mental Health:** inpatient and community mental health services. Staff make up a larger share of the cost.
- **Community:** care outside hospital, such as district nursing.
- **Ambulance:** emergency response and patient transport.

**Comments.** To the right of the area shown in the picture. It is normally empty. NHS England uses it to say when a
trust has been **left out** of the All data sheet, usually because its board had not adopted the accounts by the time the data was
published. In 2025/26, for example, Croydon Health Services is on the list but has no figures. Always check
this column before concluding that a trust has disappeared.

---

## 3. The All data sheet: the figures

This sheet holds every figure from every trust's forms in one long list. Think of it as a **general ledger export**:
one row for each amount, with codes that say which trust, which form, which column and which line it came from.

That layout is why it looks strange at first. A normal set of accounts is a grid, with descriptions down the side and
years across the top. Here each cell of the grid has been turned into its own row, and the descriptions have been
replaced with codes. A single file therefore has hundreds of thousands of rows but only seven columns.

![The All data sheet for Airedale NHS Foundation Trust, showing the seven columns and the rows of the Statement of Comprehensive Income.](../docs/images/data_sample.png)

*The first rows of the 2021/22 foundation trusts file, all from Airedale NHS Foundation Trust.*

### The seven columns, one by one

**OrganisationName: whose figure is it?** The trust's name, exactly as in the List of providers. The 2021/22 files
call this column `Organisation Name`, with a space.

**WorkSheetName: which form is it from?** Every trust completes the same set of forms, and each form is one worksheet.
`TAC02 SoCI` is the income statement, `TAC03 SoFP` the balance sheet, `TAC09 Staff` the staff costs note. This page
treats each one as a book of account, and [section 4](#4-worksheetname-the-books-of-account) introduces them all.

**TableID: which table on that form?** A form can hold several tables. `TAC09 Staff`, for instance, has one table for pay
costs and another for staff numbers. This page calls each table a **ledger**. The numbers are not always consecutive,
because NHS England retires tables without renumbering the rest.

**MainCode: which column of the table?** It says whether the figure is for the current or the prior year and, where a table
has several columns, which one. In `TAC14 PPE`, for example, land, buildings and equipment are separate columns. See
[MainCode explained](#maincode-explained).

**RowNumber: which row of the form?** The position of the line on the original form. It helps to put lines back in
their printed order. It can change from year to year, so never use it to identify a line.

**SubCode: which line is it?** This is the **account code**, the most important column. `SCI0100A` always
means operating income from patient care, for every trust. [Section 6](#6-what-every-subcode-means-the-detail-pages)
explains every one.

**Total: how much?** The amount, normally in thousands of pounds. The 2021/22 files call this column `Value number`.

### How to read one row

Take the first row in the picture:

> Airedale NHS Foundation Trust | TAC02 SoCI | 1 | A02CY01 | 12 | SCI0100A | 218,758.00

Read from left to right, it says: *for Airedale, on the income statement, in the first table, in the current year column,
on row 12, the line for operating income from patient care is £218,758 thousand,* which is about £218.8 million.

The next three rows complete the operating result, and they add up as you would expect:

- `SCI0100A` Income from patient care: 218,758
- `SCI0110A` Other operating income: 22,111
- `SCI0125A` Operating expenses: (238,086)
- `SCI0140A` **Operating surplus: 2,783**

To identify one figure you need the trust, the year, the **MainCode** and the **SubCode** together. The SubCode gives the line and
the MainCode gives the column, in the same way that a cell in Excel needs both a row and a column.

### MainCode explained

A MainCode such as `A02CY01` has three parts:

- **`A02`** is the form number. `A02` is form TAC02, `A09` is form TAC09.
- **`CY`** or **`PY`** is the year. `CY` means current year and `PY` means prior year.
- **`01`** is the column number within the table. What it stands for depends on the form.

A few have a letter on the end. On the staff form, `A09CY01` is the total, `A09CY01P` is permanent staff
and `A09CY01O` is other staff.

**Current and prior year depend on the file.** Published accounts always show last year's figures beside this year's, and so do
these files. In the 2025/26 file `CY` is 2025/26 and `PY` is 2024/25. The 2024/25 figures are therefore published
twice: as `CY` in their own file and as `PY` in the next one. The project keeps only the `CY` rows in its reporting
tables, so nothing is counted twice. In the picture above, the `A02PY01` rows are the 2020/21 comparatives.

### Units and signs

**Units.** Money is in thousands of pounds, so 218,758 is £218.758 million. A few ledgers hold something else: staff
numbers, numbers of cases or years of asset life. The detail pages say so where that applies.

**Signs.** The sign depends on the form, so check it before adding anything up. The detail pages show the sign NHS England
expects in brackets after each line: `(+)`, `(-)`, or `(+/-)` where it can go either way.

- On the income statement (`TAC02`), income is positive and expenses are negative.
- On the balance sheet (`TAC03`), assets are positive and liabilities are negative.
- On the expenditure note (`TAC08`), costs are **positive**. The same total appears as a negative on `TAC02`.
- On the payables and borrowings notes (`TAC20`, `TAC21`), liabilities are also **positive**.

A zero is a real answer from the trust. An empty cell means nothing was entered.

---

## 4. WorkSheetName: the books of account

Imagine a trust's annual accounts as a shelf of books. Each worksheet is one book, and each book covers one subject.
The first four books are the main financial statements. All the others are the notes that explain a line in
those statements. If the balance sheet says borrowings are £50 million, the borrowings book shows what is owed to whom.

`TAC` is short for Trust Accounts Consolidation, the number is the form number, and the rest is an abbreviated title.
The numbers have gaps where forms have been withdrawn.

**The main financial statements**

- [`TAC02 SoCI`](books/1_main_statements.md#tac02-soci) **Statement of Comprehensive Income:** the income statement, the NHS version of a profit and loss account.
- [`TAC03 SoFP`](books/1_main_statements.md#tac03-sofp) **Statement of Financial Position:** the balance sheet at 31 March.
- [`TAC04 SOCIE`](books/1_main_statements.md#tac04-socie) **Statement of Changes in Equity:** how each reserve moved between the start and the end of the year.
- [`TAC05 SoCF`](books/1_main_statements.md#tac05-socf) **Statement of Cash Flows:** where cash came from and where it went.

**Notes on income**

- [`TAC06 Op Inc 1`](books/2_income_and_costs.md#tac06-op-inc-1) **Operating income from patient care:** what the trust earned from treating patients.
- [`TAC07 Op Inc 2`](books/2_income_and_costs.md#tac07-op-inc-2) **Other operating income:** income from everything other than patient care.

**Notes on expenditure and staff**

- [`TAC08 Op Exp`](books/2_income_and_costs.md#tac08-op-exp) **Operating expenditure:** what the trust spent, line by line.
- [`TAC09 Staff`](books/2_income_and_costs.md#tac09-staff) **Staff costs and numbers:** the pay bill, staff numbers, sickness and exit packages.

**Notes on finance costs, gains and impairments**

- [`TAC11 Finance & other`](books/2_income_and_costs.md#tac11-finance--other) **Finance income, finance costs, other gains and losses:** interest, disposal gains and discontinued operations.
- [`TAC12 Impairment`](books/3_assets.md#tac12-impairment) **Impairments:** reductions in the value of assets.

**Notes on what the trust owns**

- [`TAC13 Intangibles`](books/3_assets.md#tac13-intangibles) **Intangible assets:** software, licences and similar assets.
- [`TAC14 PPE`](books/3_assets.md#tac14-ppe) **Property, plant and equipment:** hospitals, land, equipment and vehicles.
- [`TAC14A RoU Assets`](books/3_assets.md#tac14a-rou-assets) **Right of use assets:** leased buildings and equipment, current year.
- [`TAC14X RoU Assets PY`](books/3_assets.md#tac14x-rou-assets-py) **Right of use assets, prior year:** the prior year comparatives for the book above.
- [`TAC15 Investments & groups`](books/3_assets.md#tac15-investments--groups) **Investments:** investment property, joint ventures and other investments.
- [`TAC16 AHFS`](books/3_assets.md#tac16-ahfs) **Assets held for sale:** assets the trust has decided to sell.
- [`TAC17 Inventories`](books/3_assets.md#tac17-inventories) **Inventories:** stocks of drugs, consumables and energy.
- [`TAC18 Receivables`](books/3_assets.md#tac18-receivables) **Receivables:** money owed to the trust.
- [`TAC19 CCE`](books/3_assets.md#tac19-cce) **Cash and cash equivalents:** bank balances and short-term deposits.

**Notes on what the trust owes**

- [`TAC20 Payables`](books/4_liabilities.md#tac20-payables) **Payables and other liabilities:** money the trust owes to suppliers, staff and the taxman.
- [`TAC21 Borrowings`](books/4_liabilities.md#tac21-borrowings) **Borrowings:** loans, leases and private finance debt.
- [`TAC22 Provisions`](books/4_liabilities.md#tac22-provisions) **Provisions and contingent liabilities:** costs that are likely, but uncertain in amount or timing.

**Notes on private finance, pensions and financial instruments**

- [`TAC24 On-SoFP PFI`](books/4_liabilities.md#tac24-on-sofp-pfi) **Private finance schemes on the balance sheet:** hospitals built and maintained by private companies.
- [`TAC25 Off-SoFP PFI`](books/4_liabilities.md#tac25-off-sofp-pfi) **Private finance schemes off the balance sheet:** the few schemes not treated as the trust's asset.
- [`TAC26 Pension`](books/5_other_disclosures.md#tac26-pension) **Defined benefit pension schemes:** local pension schemes on the trust's balance sheet.
- [`TAC27 Fin Inst`](books/5_other_disclosures.md#tac27-fin-inst) **Financial instruments:** how financial assets and liabilities are measured.

**Other disclosures**

- [`TAC28 Disclosures`](books/5_other_disclosures.md#tac28-disclosures) **Commitments, related parties and breakeven duty:** future commitments and tests of financial duties.
- [`TAC29 Losses+SP`](books/5_other_disclosures.md#tac29-lossessp) **Losses and special payments:** money lost, written off or paid out exceptionally.

---

## 5. Which book does a code belong to?

In any accounting system, transactions are not kept in one long list. They are posted to **ledger accounts**, and the accounts
are grouped by type: income, expenditure, assets, liabilities and equity. Each account has a code, and the first part of the
code normally tells you which type it is. In many companies, for example, codes starting with 4 are sales and codes starting
with 5 are cost of sales. The list of all these codes is the **chart of accounts**.

The NHS data works the same way. Each book in section 4 holds one or more ledgers, each ledger holds its accounts, and every
account has a SubCode. The difference is that NHS England starts its codes with **letters** instead of numbers, and the letters
are usually short for the subject. `EXP0170` is an expenditure account (drugs costs), and `PAY0010` is a payables account (trade payables).

Grouped as an accountant would group them, the main codes are:

- **Income:** what the trust earned. `INC` is income from patients and other sources, and `FIN` is mostly interest received and
  other gains.
- **Expenditure:** what the trust spent. `EXP` is running costs, `STA` is the detail behind the pay bill, and `IMP` is the fall in
  value of assets.
- **Assets:** what the trust owns or is owed. `PPE` is land, buildings and equipment, `ROU` is leased assets, `INT` is intangible
  assets, `INV` is stock, `REC` is receivables and `CCE` is cash.
- **Liabilities:** what the trust owes. `PAY` is payables, `BOR` is borrowings, `PRO` is provisions and `PFI` is private finance
  schemes.
- **Equity:** what is left after liabilities are taken from assets. `SCE` is the movement in each reserve.
- **The main statements:** the summary that the ledgers feed into. `SCI` is the income statement, `BAL` is the balance sheet and
  `SCF` is the cash flow statement.

The remaining codes, such as `OTD` and `LSP`, are disclosures: extra information the accounts must give. The index covers them all.

**How a ledger account reaches the main statements.** The detail sits in the ledger, and only its total is carried to the
statement. Drugs (`EXP0170`), staff (`EXP0130`) and every other running cost add up to total operating expenditure (`EXP0390`)
in the expenditure book. That total then appears as one line, operating expenses (`SCI0125A`), on the income statement. It is
shown there as a negative, and any discontinued operations are reported separately. So start from the statement to see **what**
the figure is, and go to the ledger to see **why**.

**What the index below is for.** Use it like the index at the back of a textbook. When you meet a code in the Excel file and do
not know what it is:

1. Take the letters at the start of the code. For `REC0001`, that is `REC`.
2. Find those letters in the index. `REC` is receivables, in the book `TAC18 Receivables`.
3. Click the book to open its page, then find the full code. `REC0001` is contract receivables that have been invoiced.

| Code starts with | Subject | Book |
|---|---|---|
| `AHS` | Assets held for sale | [TAC16 AHFS](books/3_assets.md#tac16-ahfs) |
| `BAL` | Balance sheet | [TAC03 SoFP](books/1_main_statements.md#tac03-sofp) |
| `BOR` | Borrowings | [TAC21 Borrowings](books/4_liabilities.md#tac21-borrowings) |
| `CAP` | Private finance payments | [TAC24 On-SoFP PFI](books/4_liabilities.md#tac24-on-sofp-pfi) |
| `CCE` | Cash | [TAC19 CCE](books/3_assets.md#tac19-cce) |
| `CFS` | Cash flow, loans and charitable funds | [TAC05 SoCF](books/1_main_statements.md#tac05-socf) |
| `EXP` | Expenditure | [TAC08 Op Exp](books/2_income_and_costs.md#tac08-op-exp) |
| `FI` | Financial instruments | [TAC27 Fin Inst](books/5_other_disclosures.md#tac27-fin-inst) |
| `FIN` | Finance income and other gains | [TAC11 Finance & other](books/2_income_and_costs.md#tac11-finance--other) |
| `IGR` | Investments | [TAC15 Investments & groups](books/3_assets.md#tac15-investments--groups) |
| `IMP` | Impairments | [TAC12 Impairment](books/3_assets.md#tac12-impairment) |
| `INC` | Income | [TAC06 Op Inc 1](books/2_income_and_costs.md#tac06-op-inc-1), [TAC07 Op Inc 2](books/2_income_and_costs.md#tac07-op-inc-2) |
| `INT` | Intangible assets | [TAC13 Intangibles](books/3_assets.md#tac13-intangibles) |
| `INV` | Inventories | [TAC17 Inventories](books/3_assets.md#tac17-inventories) |
| `LSP` | Losses and special payments | [TAC29 Losses+SP](books/5_other_disclosures.md#tac29-lossessp) |
| `OPO` | Extra lines on other income | [TAC07 Op Inc 2](books/2_income_and_costs.md#tac07-op-inc-2) |
| `OPP` | Extra lines on patient income | [TAC06 Op Inc 1](books/2_income_and_costs.md#tac06-op-inc-1) |
| `OPX` | Extra lines on expenditure | [TAC08 Op Exp](books/2_income_and_costs.md#tac08-op-exp) |
| `OTD` | Other disclosures | [TAC28 Disclosures](books/5_other_disclosures.md#tac28-disclosures) |
| `PAY` | Payables, **not** staff pay | [TAC20 Payables](books/4_liabilities.md#tac20-payables) |
| `PEN` | Pensions | [TAC26 Pension](books/5_other_disclosures.md#tac26-pension) |
| `PFI` | Private finance schemes | [TAC24 On-SoFP PFI](books/4_liabilities.md#tac24-on-sofp-pfi), [TAC25 Off-SoFP PFI](books/4_liabilities.md#tac25-off-sofp-pfi) |
| `PPE` | Property, plant and equipment | [TAC14 PPE](books/3_assets.md#tac14-ppe) |
| `PRO` | Provisions | [TAC22 Provisions](books/4_liabilities.md#tac22-provisions) |
| `REC` | Receivables | [TAC18 Receivables](books/3_assets.md#tac18-receivables) |
| `ROU` | Right of use (leased) assets | [TAC14 PPE](books/3_assets.md#tac14-ppe), [TAC14A RoU Assets](books/3_assets.md#tac14a-rou-assets) |
| `SCE` | Changes in equity | [TAC04 SOCIE](books/1_main_statements.md#tac04-socie) |
| `SCF` | Cash flow | [TAC05 SoCF](books/1_main_statements.md#tac05-socf) |
| `SCI` | Income statement and finance lines | [TAC02 SoCI](books/1_main_statements.md#tac02-soci), [TAC11 Finance & other](books/2_income_and_costs.md#tac11-finance--other), [TAC22 Provisions](books/4_liabilities.md#tac22-provisions) |
| `SFP` | Movements in debt | [TAC21 Borrowings](books/4_liabilities.md#tac21-borrowings) |
| `SOC` | Other comprehensive income | [TAC02 SoCI](books/1_main_statements.md#tac02-soci) |
| `STA` | Staff | [TAC09 Staff](books/2_income_and_costs.md#tac09-staff) |

**Check the book as well as the letters.** A few codes sit in a book you would not expect. `SCI` is the main example: it starts
on the income statement but also appears in the finance and provisions books, so check the WorkSheetName as well.

---

## 6. What every SubCode means: the detail pages

The codes inside each ledger are described on five separate pages, in the order of a set of accounts. The `TAC` links in
sections 4 and 5 also take you straight to the right book.

- **[Main statements](books/1_main_statements.md):** The four main financial statements: the income statement, the balance sheet, changes in equity and cash flow. Books: `TAC02 SoCI`, `TAC03 SoFP`, `TAC04 SOCIE`, `TAC05 SoCF`.
- **[Income and costs](books/2_income_and_costs.md):** What trusts earn and what they spend: patient income, other income, operating costs, staff, and finance costs. Books: `TAC06 Op Inc 1`, `TAC07 Op Inc 2`, `TAC08 Op Exp`, `TAC09 Staff`, `TAC11 Finance & other`.
- **[Assets](books/3_assets.md):** What trusts own: buildings, equipment, leased assets, investments, stock, money owed to them and cash. Impairments, the falls in asset values, are here too. Books: `TAC12 Impairment`, `TAC13 Intangibles`, `TAC14 PPE`, `TAC14A RoU Assets`, `TAC14X RoU Assets PY`, `TAC15 Investments & groups`, `TAC16 AHFS`, `TAC17 Inventories`, `TAC18 Receivables`, `TAC19 CCE`.
- **[Liabilities](books/4_liabilities.md):** What trusts owe: payables, borrowings, provisions and private finance schemes. Books: `TAC20 Payables`, `TAC21 Borrowings`, `TAC22 Provisions`, `TAC24 On-SoFP PFI`, `TAC25 Off-SoFP PFI`.
- **[Other disclosures](books/5_other_disclosures.md):** Pensions, financial instruments, commitments, breakeven duty, and losses. Books: `TAC26 Pension`, `TAC27 Fin Inst`, `TAC28 Disclosures`, `TAC29 Losses+SP`.

---

## 7. Points to watch

**Use only current year rows.** Each file repeats last year's figures as `PY`. Combining files without removing them
counts every year twice.

**Two codes have changed meaning.** Do not compare them across years:

- `SCE0032` was the change to IFRS 16 on 1 April 2022. In the 2025/26 guide it is the withdrawal of the revaluation
  model for intangible assets on 1 April 2025.
- `SCI1150A` was the loss on returning donated COVID assets. In the 2025/26 guide it is capital grants in kind issued.

**Sickness figures cover a calendar year.** `STA0530`, `STA0540` and `STA0550` do not follow the April to March
financial year.

**Three books have been withdrawn.** You will meet them only in the older files:

- `TAC00 - IFRS 16 Transition`, codes beginning `TRA`: the one-off effect of the new lease standard, 2022/23 only.
- `TAC10 Op leases`, codes beginning `OPE`: operating leases before the new standard, 2021/22 only.
- `TAC23 Reval Res`, codes beginning `RER`: movements in the revaluation reserve, 2021/22 only.

**Some older codes are not listed here.** These pages follow the 2025/26 guide and cover every code in the 2025/26 data. Codes
retired before then can still appear in earlier years. The 2023/24 guide, `tac_illustrative_2023_24.xlsx`, describes
some of them.

**Figures cover the whole group.** They include any subsidiary companies and NHS charities the trust consolidates.
Codes beginning `OPO`, `OPP` and `OPX`, and columns labelled charitable fund, often relate to these.

**Trust figures do not add up to the national accounts.** NHS England removes trading between trusts when it consolidates,
and these files are before that adjustment. Some trusts may also be missing.

**Some codes have no label in the database.** A code described here may still have no matching description in the
`dim_subcode` table, which was built from the 2023/24 guide.

---

## 8. Abbreviations

- **AHFS:** assets held for sale
- **API:** aligned payment and incentive, the main NHS contract type
- **CCE:** cash and cash equivalents
- **CY and PY:** current year and prior year
- **DHSC:** Department of Health and Social Care
- **FT:** NHS foundation trust
- **FV:** fair value
- **GAM:** Group Accounting Manual, the rules NHS bodies follow when preparing accounts
- **GBS:** Government Banking Service
- **HMT:** HM Treasury
- **I&E:** income and expenditure
- **IFRS:** International Financial Reporting Standards. IFRS 15 covers revenue, IFRS 16 leases and IFRS 17 insurance contracts
- **JV:** joint venture
- **LIFT:** Local Improvement Finance Trust
- **NBV and NRV:** net book value and net realisable value
- **NHSE:** NHS England
- **OCI:** other comprehensive income
- **ODS:** Organisation Data Service
- **PDC:** public dividend capital
- **PFI:** Private Finance Initiative
- **PPE:** property, plant and equipment (not protective equipment)
- **PTS:** patient transport services
- **RoU:** right of use
- **S75:** Section 75 agreement, a pooled budget between the NHS and a local authority
- **SoCF, SoCI, SOCIE and SoFP:** the four main statements: cash flows, comprehensive income, changes in equity, and financial position
- **SP:** special payments
- **TAC:** Trust Accounts Consolidation
- **UKHSA and MHRA:** UK Health Security Agency, and Medicines and Healthcare products Regulatory Agency
- **WGA:** Whole of Government Accounts
- **WTE:** whole-time equivalent
