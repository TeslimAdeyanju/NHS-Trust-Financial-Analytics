# Data Guide: How to Read the NHS Accounts Data

## Purpose of This Page

NHS England publishes the accounts of every NHS trust as very large Excel files. The files hold codes rather than
descriptions: a row says `EXP0170`, not "drugs costs". This guide explains what the files contain and what every
code means, so that someone who knows accounting but has never worked in the NHS can follow any figure in this
project back to a line in a trust's accounts.

Read it in order the first time. Sections 1 to 3 explain the Excel files. Section 4 introduces the worksheets as
books of account. Section 5 is the chart of accounts, which links each code to the page that explains it.

**To look up a code:** open [Account Codes](account_codes.md) and search for it with Ctrl+F (Command+F on a Mac).

## Contents

1. [The Source Files](#1-the-source-files)
2. [The List of Providers Sheet: Who the Trusts Are](#2-the-list-of-providers-sheet-who-the-trusts-are)
3. [The All Data Sheet: The Figures](#3-the-all-data-sheet-the-figures)
4. [WorkSheetName: The Books of Account](#4-worksheetname-the-books-of-account)
   - [The Main Financial Statements](financial_statements/1_main_financial_statements.md)
   - [Notes on Income](financial_statements/2_income.md)
   - [Notes on Expenditure and Staff](financial_statements/3_expenditure_and_staff.md)
   - [Notes on Finance Costs, Gains and Impairments](financial_statements/4_finance_costs_gains_and_impairments.md)
   - [Notes on What the Trust Owns](financial_statements/5_what_the_trust_owns.md)
   - [Notes on What the Trust Owes](financial_statements/6_what_the_trust_owes.md)
   - [Notes on Private Finance, Pensions and Financial Instruments](financial_statements/7_private_finance_pensions_and_financial_instruments.md)
   - [Other Disclosures](financial_statements/8_other_disclosures.md)
5. [Chart of Accounts](#5-chart-of-accounts)
6. [Points to Watch](#6-points-to-watch)
7. [Abbreviations](#7-abbreviations)

**Other pages in this guide:** [Account Codes](account_codes.md), every code on one page, and the
[NHS reporting calendar](nhs_reporting_calendar.md), for background.

**The official accounts:** the [Consolidated NHS Provider Accounts 2025/26](official_accounts/README.md) are
NHS England's published totals built from these files, with a list showing where each book appears in the report.

**The rest of the project:** [Project documentation](../project_guide/project_documentation.md) explains how the data is loaded, checked and
analysed. The ratios calculated from the accounts are in the Financial Insights folder, on the
[Key Ratios](../financial_insights/measures/key_ratios.md) and [KPI Definitions](../financial_insights/measures/kpi_definitions.md) pages.

---

## 1. The Source Files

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

## 2. The List of Providers Sheet: Who the Trusts Are

Think of this sheet as the **customer master file** in an accounting system. It holds no money. It has one row for each trust
in the file and gives the fixed details about it.

![The List of providers sheet, showing each trust's full name, NHS code, authorisation date, region and sector.](../project_guide/images/list_of_providers.png)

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

## 3. The All Data Sheet: The Figures

This sheet holds every figure from every trust's forms in one long list. Think of it as a **general ledger export**:
one row for each amount, with codes that say which trust, which form, which column and which line it came from.

That layout is why it looks strange at first. A normal set of accounts is a grid, with descriptions down the side and
years across the top. Here each cell of the grid has been turned into its own row, and the descriptions have been
replaced with codes. A single file therefore has hundreds of thousands of rows but only seven columns.

![The All data sheet for Airedale NHS Foundation Trust, showing the seven columns and the rows of the Statement of Comprehensive Income.](../project_guide/images/data_sample.png)

*The first rows of the 2021/22 foundation trusts file, all from Airedale NHS Foundation Trust.*

### The Seven Columns, One by One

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
[MainCode Explained](#maincode-explained).

**RowNumber: which row of the form?** The position of the line on the original form. It helps to put lines back in
their printed order. It can change from year to year, so never use it to identify a line.

**SubCode: which line is it?** This is the **account code**, the most important column. `SCI0100A` always
means operating income from patient care, for every trust. The
[Chart of Accounts](#5-chart-of-accounts) links to an explanation of every one.

**Total: how much?** The amount, normally in thousands of pounds. The 2021/22 files call this column `Value number`.

### How to Read One Row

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

### MainCode Explained

A MainCode such as `A02CY01` has three parts:

- **`A02`** is the form number. `A02` is form TAC02, `A09` is form TAC09.
- **`CY`** or **`PY`** is the year. `CY` means current year and `PY` means prior year.
- **`01`** is the column number within the table. What it stands for depends on the form.

A few have a letter on the end. On the staff form, `A09CY01` is the total, `A09CY01P` is permanent staff
and `A09CY01O` is other staff.

**A code can change meaning.** On the losses form, column `A29CY01` of ledger 2 held the value of recovered losses in 2021/22.
From 2022/23 it holds the number of gifts. The database therefore names each column by year, form, ledger and code, in the
table `dim_maincode`, using the headings printed on NHS England's own forms.

**Current and prior year depend on the file.** Published accounts always show last year's figures beside this year's, and so do
these files. In the 2025/26 file `CY` is 2025/26 and `PY` is 2024/25. The 2024/25 figures are therefore published
twice: as `CY` in their own file and as `PY` in the next one. The project keeps only the `CY` rows in its reporting
tables, so nothing is counted twice. In the picture above, the `A02PY01` rows are the 2020/21 comparatives.

### Units and Signs

**Units.** Money is in thousands of pounds, so 218,758 is £218.758 million. A few ledgers hold something else: staff
numbers, numbers of cases or years of asset life. The detail pages say so where that applies.

**Signs.** The sign depends on the form, so check it before adding anything up. The Sign column on
the [Account Codes](account_codes.md) page shows what NHS England expects: `+`, `-`, or `+/-` where it can go either way.

- On the income statement (`TAC02`), income is positive and expenses are negative.
- On the balance sheet (`TAC03`), assets are positive and liabilities are negative.
- On the expenditure note (`TAC08`), costs are **positive**. The same total appears as a negative on `TAC02`.
- On the payables and borrowings notes (`TAC20`, `TAC21`), liabilities are also **positive**.

A zero is a real answer from the trust. An empty cell means nothing was entered.

---

## 4. WorkSheetName: The Books of Account

Imagine a trust's annual accounts as a shelf of books. Each worksheet is one book, and each book covers one subject.
The first four books are the main financial statements. All the others are the notes that explain a line in
those statements. If the balance sheet says borrowings are £50 million, the borrowings book shows what is owed to whom.

Each page below opens with a table of contents and covers every book in the same order: what it is, what it contains, the
form and what the figures show. Books whose form has not been added yet list their account codes instead of the form.

`TAC` is short for Trust Accounts Consolidation, the number is the form number, and the rest is an abbreviated title.
The numbers have gaps where forms have been withdrawn.

**[The Main Financial Statements](financial_statements/1_main_financial_statements.md)**

- [`TAC02 SoCI`](financial_statements/1_main_financial_statements.md#statement-of-comprehensive-income-tac02-soci) **Statement of Comprehensive Income:** the income statement, the NHS version of a profit and loss account.
- [`TAC03 SoFP`](financial_statements/1_main_financial_statements.md#statement-of-financial-position-tac03-sofp) **Statement of Financial Position:** the balance sheet at 31 March.
- [`TAC04 SOCIE`](financial_statements/1_main_financial_statements.md#statement-of-changes-in-equity-tac04-socie) **Statement of Changes in Equity:** how each reserve moved between the start and the end of the year.
- [`TAC05 SoCF`](financial_statements/1_main_financial_statements.md#statement-of-cash-flows-tac05-socf) **Statement of Cash Flows:** where cash came from and where it went.

**[Notes on Income](financial_statements/2_income.md)**

- [`TAC06 Op Inc 1`](financial_statements/2_income.md#operating-income-from-patient-care-tac06-op-inc-1) **Operating income from patient care:** what the trust earned from treating patients.
- [`TAC07 Op Inc 2`](financial_statements/2_income.md#other-operating-income-tac07-op-inc-2) **Other operating income:** income from everything other than patient care.

**[Notes on Expenditure and Staff](financial_statements/3_expenditure_and_staff.md)**

- [`TAC08 Op Exp`](financial_statements/3_expenditure_and_staff.md#operating-expenditure-tac08-op-exp) **Operating expenditure:** what the trust spent, line by line.
- [`TAC09 Staff`](financial_statements/3_expenditure_and_staff.md#staff-costs-and-numbers-tac09-staff) **Staff costs and numbers:** the pay bill, staff numbers, sickness and exit packages.

**[Notes on Finance Costs, Gains and Impairments](financial_statements/4_finance_costs_gains_and_impairments.md)**

- [`TAC11 Finance & other`](financial_statements/4_finance_costs_gains_and_impairments.md#finance-income-finance-costs-other-gains-and-losses-tac11-finance--other) **Finance income, finance costs, other gains and losses:** interest, disposal gains and discontinued operations.
- [`TAC12 Impairment`](financial_statements/4_finance_costs_gains_and_impairments.md#impairments-tac12-impairment) **Impairments:** reductions in the value of assets.

**[Notes on What the Trust Owns](financial_statements/5_what_the_trust_owns.md)**

- [`TAC13 Intangibles`](financial_statements/5_what_the_trust_owns.md#intangible-assets-tac13-intangibles) **Intangible assets:** software, licences and similar assets.
- [`TAC14 PPE`](financial_statements/5_what_the_trust_owns.md#property-plant-and-equipment-tac14-ppe) **Property, plant and equipment:** hospitals, land, equipment and vehicles.
- [`TAC14A RoU Assets`](financial_statements/5_what_the_trust_owns.md#right-of-use-assets-tac14a-rou-assets) **Right of use assets:** leased buildings and equipment, current year.
- [`TAC14X RoU Assets PY`](financial_statements/5_what_the_trust_owns.md#right-of-use-assets-prior-year-tac14x-rou-assets-py) **Right of use assets, prior year:** the prior year comparatives for the book above.
- [`TAC15 Investments & groups`](financial_statements/5_what_the_trust_owns.md#investments-tac15-investments--groups) **Investments:** investment property, joint ventures and other investments.
- [`TAC16 AHFS`](financial_statements/5_what_the_trust_owns.md#assets-held-for-sale-tac16-ahfs) **Assets held for sale:** assets the trust has decided to sell.
- [`TAC17 Inventories`](financial_statements/5_what_the_trust_owns.md#inventories-tac17-inventories) **Inventories:** stocks of drugs, consumables and energy.
- [`TAC18 Receivables`](financial_statements/5_what_the_trust_owns.md#receivables-tac18-receivables) **Receivables:** money owed to the trust.
- [`TAC19 CCE`](financial_statements/5_what_the_trust_owns.md#cash-and-cash-equivalents-tac19-cce) **Cash and cash equivalents:** bank balances and short-term deposits.

**[Notes on What the Trust Owes](financial_statements/6_what_the_trust_owes.md)**

- [`TAC20 Payables`](financial_statements/6_what_the_trust_owes.md#payables-and-other-liabilities-tac20-payables) **Payables and other liabilities:** money the trust owes to suppliers, staff and the taxman.
- [`TAC21 Borrowings`](financial_statements/6_what_the_trust_owes.md#borrowings-tac21-borrowings) **Borrowings:** loans, leases and private finance debt.
- [`TAC22 Provisions`](financial_statements/6_what_the_trust_owes.md#provisions-and-contingent-liabilities-tac22-provisions) **Provisions and contingent liabilities:** costs that are likely, but uncertain in amount or timing.

**[Notes on Private Finance, Pensions and Financial Instruments](financial_statements/7_private_finance_pensions_and_financial_instruments.md)**

- [`TAC24 On-SoFP PFI`](financial_statements/7_private_finance_pensions_and_financial_instruments.md#private-finance-schemes-on-the-balance-sheet-tac24-on-sofp-pfi) **Private finance schemes on the balance sheet:** hospitals built and maintained by private companies.
- [`TAC25 Off-SoFP PFI`](financial_statements/7_private_finance_pensions_and_financial_instruments.md#private-finance-schemes-off-the-balance-sheet-tac25-off-sofp-pfi) **Private finance schemes off the balance sheet:** the few schemes not treated as the trust's asset.
- [`TAC26 Pension`](financial_statements/7_private_finance_pensions_and_financial_instruments.md#defined-benefit-pension-schemes-tac26-pension) **Defined benefit pension schemes:** local pension schemes on the trust's balance sheet.
- [`TAC27 Fin Inst`](financial_statements/7_private_finance_pensions_and_financial_instruments.md#financial-instruments-tac27-fin-inst) **Financial instruments:** how financial assets and liabilities are measured.

**[Other Disclosures](financial_statements/8_other_disclosures.md)**

- [`TAC28 Disclosures`](financial_statements/8_other_disclosures.md#commitments-related-parties-and-breakeven-duty-tac28-disclosures) **Commitments, related parties and breakeven duty:** future commitments and tests of financial duties.
- [`TAC29 Losses+SP`](financial_statements/8_other_disclosures.md#losses-and-special-payments-tac29-lossessp) **Losses and special payments:** money lost, written off or paid out exceptionally.

---

## 5. Chart of Accounts

SubCodes form the chart of accounts for the NHS data. Each code is one ledger account, and its first letters show the type of
account. The book column links to the page that explains every ledger and code.

| Account type | Code&nbsp;starts&nbsp;with | Subject | Book |
|---|---|---|---|
| **Income** | `INC` | Income from patient care and other activities | [TAC06 Op Inc 1](financial_statements/2_income.md#operating-income-from-patient-care-tac06-op-inc-1)<br>[TAC07 Op Inc 2](financial_statements/2_income.md#other-operating-income-tac07-op-inc-2) |
| | `OPP` | Extra detail on patient income, such as overseas visitors | [TAC06 Op Inc 1](financial_statements/2_income.md#operating-income-from-patient-care-tac06-op-inc-1) |
| | `OPO` | Extra detail on other income, such as rent received | [TAC07 Op Inc 2](financial_statements/2_income.md#other-operating-income-tac07-op-inc-2) |
| | `FIN` | Interest received, and other gains and losses | [TAC11 Finance & other](financial_statements/4_finance_costs_gains_and_impairments.md#finance-income-finance-costs-other-gains-and-losses-tac11-finance--other) |
| **Expenditure** | `EXP` | Running costs, such as staff, drugs and premises | [TAC08 Op Exp](financial_statements/3_expenditure_and_staff.md#operating-expenditure-tac08-op-exp) |
| | `OPX` | Extra detail on costs, such as other work by the auditor | [TAC08 Op Exp](financial_statements/3_expenditure_and_staff.md#operating-expenditure-tac08-op-exp) |
| | `STA` | Pay bill, staff numbers, sickness and exit packages | [TAC09 Staff](financial_statements/3_expenditure_and_staff.md#staff-costs-and-numbers-tac09-staff) |
| | `IMP` | Falls in the value of assets | [TAC12 Impairment](financial_statements/4_finance_costs_gains_and_impairments.md#impairments-tac12-impairment) |
| **Assets** | `PPE` | Property, plant and equipment | [TAC14 PPE](financial_statements/5_what_the_trust_owns.md#property-plant-and-equipment-tac14-ppe) |
| | `ROU` | Right of use (leased) assets | [TAC14 PPE](financial_statements/5_what_the_trust_owns.md#property-plant-and-equipment-tac14-ppe)<br>[TAC14A RoU Assets](financial_statements/5_what_the_trust_owns.md#right-of-use-assets-tac14a-rou-assets) |
| | `INT` | Intangible assets, such as software and licences | [TAC13 Intangibles](financial_statements/5_what_the_trust_owns.md#intangible-assets-tac13-intangibles) |
| | `IGR` | Investment property, joint ventures and other investments | [TAC15 Investments & groups](financial_statements/5_what_the_trust_owns.md#investments-tac15-investments--groups) |
| | `AHS` | Assets held for sale | [TAC16 AHFS](financial_statements/5_what_the_trust_owns.md#assets-held-for-sale-tac16-ahfs) |
| | `INV` | Inventories, such as drugs, consumables and energy | [TAC17 Inventories](financial_statements/5_what_the_trust_owns.md#inventories-tac17-inventories) |
| | `REC` | Receivables: money owed to the trust | [TAC18 Receivables](financial_statements/5_what_the_trust_owns.md#receivables-tac18-receivables) |
| | `CCE` | Cash and bank balances | [TAC19 CCE](financial_statements/5_what_the_trust_owns.md#cash-and-cash-equivalents-tac19-cce) |
| **Liabilities** | `PAY` | Payables: money owed to suppliers and others, **not** staff pay | [TAC20 Payables](financial_statements/6_what_the_trust_owes.md#payables-and-other-liabilities-tac20-payables) |
| | `BOR` | Movements in borrowings, and lease payments due | [TAC21 Borrowings](financial_statements/6_what_the_trust_owes.md#borrowings-tac21-borrowings) |
| | `SFP` | Loan, lease and private finance balances | [TAC21 Borrowings](financial_statements/6_what_the_trust_owes.md#borrowings-tac21-borrowings) |
| | `PRO` | Provisions, such as legal claims and redundancy | [TAC22 Provisions](financial_statements/6_what_the_trust_owes.md#provisions-and-contingent-liabilities-tac22-provisions) |
| | `PFI` | Private finance schemes: amounts owed and committed | [TAC24 On-SoFP PFI](financial_statements/7_private_finance_pensions_and_financial_instruments.md#private-finance-schemes-on-the-balance-sheet-tac24-on-sofp-pfi)<br>[TAC25 Off-SoFP PFI](financial_statements/7_private_finance_pensions_and_financial_instruments.md#private-finance-schemes-off-the-balance-sheet-tac25-off-sofp-pfi) |
| | `CAP` | Private finance schemes: payments to the operator | [TAC24 On-SoFP PFI](financial_statements/7_private_finance_pensions_and_financial_instruments.md#private-finance-schemes-on-the-balance-sheet-tac24-on-sofp-pfi) |
| **Equity** | `SCE` | Movements in each reserve | [TAC04 SOCIE](financial_statements/1_main_financial_statements.md#statement-of-changes-in-equity-tac04-socie) |
| **Main statements** | `SCI` | Income statement, finance costs and provision movements | [TAC02 SoCI](financial_statements/1_main_financial_statements.md#statement-of-comprehensive-income-tac02-soci)<br>[TAC11 Finance & other](financial_statements/4_finance_costs_gains_and_impairments.md#finance-income-finance-costs-other-gains-and-losses-tac11-finance--other)<br>[TAC22 Provisions](financial_statements/6_what_the_trust_owes.md#provisions-and-contingent-liabilities-tac22-provisions) |
| | `SOC` | Other comprehensive income, such as revaluations | [TAC02 SoCI](financial_statements/1_main_financial_statements.md#statement-of-comprehensive-income-tac02-soci) |
| | `BAL` | Balance sheet | [TAC03 SoFP](financial_statements/1_main_financial_statements.md#statement-of-financial-position-tac03-sofp) |
| | `SCF` | Cash flow statement | [TAC05 SoCF](financial_statements/1_main_financial_statements.md#statement-of-cash-flows-tac05-socf) |
| | `CFS` | Cash flow lines for loans and charitable funds | [TAC05 SoCF](financial_statements/1_main_financial_statements.md#statement-of-cash-flows-tac05-socf) |
| **Disclosures** | `PEN` | Local defined benefit pension schemes | [TAC26 Pension](financial_statements/7_private_finance_pensions_and_financial_instruments.md#defined-benefit-pension-schemes-tac26-pension) |
| | `FI` | Financial instruments | [TAC27 Fin Inst](financial_statements/7_private_finance_pensions_and_financial_instruments.md#financial-instruments-tac27-fin-inst) |
| | `OTD` | Commitments, related parties and breakeven duty | [TAC28 Disclosures](financial_statements/8_other_disclosures.md#commitments-related-parties-and-breakeven-duty-tac28-disclosures) |
| | `LSP` | Losses and special payments | [TAC29 Losses+SP](financial_statements/8_other_disclosures.md#losses-and-special-payments-tac29-lossessp) |

Ledger totals feed the main statements. For example, the running costs in `TAC08 Op Exp` add up to total operating expenditure
(`EXP0390`), which is reported as operating expenses (`SCI0125A`) on the income statement.

`SCI` codes appear in three books, so check the WorkSheetName as well as the code.

---

## 6. Points to Watch

- **Use only current year rows.** Each file repeats last year's figures as `PY`. Including them counts every year twice.
- **Totals will not match the national accounts.** The files are taken before NHS England removes trading between trusts, and some
  trusts may be missing.
- **Figures cover the whole group.** They include the subsidiaries and charities a trust consolidates.
- **Sickness figures cover the calendar year,** not the April to March financial year.
- **Patient income is listed twice** on `TAC06`: by type of service (codes starting `INC0`) and by who paid (codes starting `INC1`).
  Each list adds up to the same total, so use one or the other.
- **Codes can change between years.** This guide follows 2025/26. Some older codes and books have been withdrawn, such as the lease
  notes `TAC10` and `TAC23`. These codes changed meaning, so do not compare them across the years shown:
  - `SCE0032`: the move to the IFRS 16 lease standard on 1 April 2022, then from 2025/26 the end of the revaluation model for
    intangible assets.
  - `SCI1150A`: the loss on returning donated COVID assets, then from 2024/25 capital grants in kind issued.
  - `BOR0465`: the move to IFRS 16 for leases in 2022/23, then for private finance schemes in 2023/24.
  - `INC0198`, `INC0231` and `INC0302`: block contract income in 2021/22, then the aligned payment and incentive contract. Only
    from 2023/24 is the acute contract split into fixed (`INC0198`) and variable (`INC0197`).

---

## 7. Abbreviations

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
