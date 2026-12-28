# Income and costs: what every SubCode means

[Back to the main data dictionary](../data_dictionary.md)

What trusts earn and what they spend: patient income, other income, operating costs, staff, and finance costs.

## The books on this page and their ledgers

Each book holds one or more ledgers. The ledger number is the `TableID` in the Excel file. Click a ledger to see its codes.

**[TAC06 Op Inc 1](#tac06-op-inc-1): Operating income from patient care**

- **[Ledger 1](#ledger-1-income-from-patient-care-by-nature), income by kind of service.** Splits patient income into acute, mental health, ambulance and community services. Use it to see what the trust was paid to do.
- **[Ledger 2](#ledger-2-income-from-patient-care-by-source), income by who paid.** Splits the same total between integrated care boards, NHS England, local authorities, private patients and others. Never add it to ledger 1.
- **[Ledger 3](#ledger-3-overseas-visitors-relating-to-patients-charged-directly-by-the-provider), overseas visitors.** For patients who must pay for their own care: how much was charged, collected and written off.

**[TAC07 Op Inc 2](#tac07-op-inc-2): Other operating income**

- **[Ledger 1](#ledger-1-other-operating-income), other operating income.** Lists income that is not for patient care, such as training, research, donations and services sold to others, and ends with the trust's total operating income.
- **[Ledger 3](#ledger-3-fees-and-charges---aggregate-of-all-schemes-that-individually-have-a-cost-exceeding-1m), fees and charges.** For large charging schemes only, compares the income with the full cost of running them.
- **[Ledger 4](#ledger-4-operating-lease-income-and-future-receipts-trust-as-a-lessor), rent from property leased to others.** Shows rent earned this year and rent due in future years, where the trust is the landlord.

**[TAC08 Op Exp](#tac08-op-exp): Operating expenditure**

- **[Ledger 1](#ledger-1-operating-expenditure), operating expenditure.** The full list of running costs, from staff and drugs to depreciation and clinical negligence. This is the main ledger for cost analysis.
- **[Ledger 2](#ledger-2-other-auditor-remuneration), other work by the external auditor.** Shows what the auditor was paid for work other than the audit itself, because too much of it could affect their independence.
- **[Ledger 3](#ledger-3-limitation-on-auditors-liability), limit on the auditor's liability.** A single figure: the most the auditor would have to pay if it were found at fault.

**[TAC09 Staff](#tac09-staff): Staff costs and numbers**

- **[Ledger 2](#ledger-2-employee-expenses-group-after-consolidation-of-charity), the pay bill.** Breaks staff cost into salaries, social security, pensions, bank and agency staff.
- **[Ledger 3](#ledger-3-average-number-of-employees-wte-basis), staff numbers.** Gives average whole-time equivalents for each staff group, such as doctors, nurses and administrators. Divide the pay bill by its total to get cost per person.
- **[Ledger 5](#ledger-5-early-retirements-due-to-ill-health), early retirement through ill health.** The number of cases and their cost.
- **[Ledger 6](#ledger-6-staff-sickness-absence), sickness absence.** Days lost and the average for each member of staff. It covers the calendar year, not the financial year.
- **[Ledger 7](#ledger-7-reporting-of-other-compensation-schemes---exit-packages), exit packages by size.** Counts redundancy and other departure payments in bands, from under £10,000 to over £200,000. The prior year is in ledger 8.
- **[Ledger 9](#ledger-9-exit-packages-other-non-compulsory-departure-payment), exit packages by type.** Explains the departures that were not compulsory, such as voluntary redundancy and agreed resignations.

**[TAC11 Finance & other](#tac11-finance--other): Finance income, finance costs, other gains and losses**

- **[Ledger 1](#ledger-1-finance-revenue), finance income.** Interest earned on bank balances and investments.
- **[Ledger 2](#ledger-2-finance-expenditure), finance costs.** Interest on loans, leases and private finance schemes, and other costs of funding the trust.
- **[Ledger 3](#ledger-3-the-late-payment-of-commercial-debts-interest-act-1998), interest for paying suppliers late.** What the trust owed or paid under the law that lets suppliers charge interest on late payment.
- **[Ledger 4](#ledger-4-other-gains-and-losses), other gains and losses.** Profits and losses on selling assets, and changes in the value of investments.
- **[Ledger 5](#ledger-5-discontinued-operations), discontinued operations.** Income, costs and gains for activities the trust has stopped. Very few trusts use it.

## How to read this page

Each book opens with a short explanation, followed by its ledgers and the codes inside them. The wording after each code is
NHS England's own, from the 2025/26 guide, so dates in it refer to that year. The sign in brackets is the one NHS England
expects.

Where a ledger has more than one column, the columns are listed first, because you need the MainCode as well as the SubCode.
If these terms are new to you, read [the All data sheet](../data_dictionary.md#3-the-all-data-sheet-the-figures) first.

## How to read the form images

The images come from NHS England's 2025/26 guide. They are blank forms, so the figures are zero or empty.

- **Table ID**, top right of each block, is the ledger number: `TableID` in the data.
- **Maincode**, across the top, is the column. `CY` is this year and `PY` is last year.
- **Subcode**, down the right, is the account line.
- **Expected sign** is the sign shown in brackets in the lists of codes.

For example, this year's patient care income is where column `A02CY01` meets line `SCI0100A`.

The guide has no colour key, but the colours follow a pattern:

- **Yellow** cells are typed in by the trust for this year, and **green** cells for last year.
- **White** cells showing 0 are worked out by the form or brought in from another book.
- **Hatched** cells cannot be used.
- **Orange** cells are for trusts that become foundation trusts during the year.
- **Pale blue** descriptions relate to NHS charities.
- **A grey *i*** marks a line with a help note in the Excel file.

**The example figures.** The explanations beside the images use real 2025/26 figures: all trusts in this project's database
added together, in £ million. They are rounded, so a total can differ by £1 million from its parts. They are taken before NHS
England removes trading between trusts, so they will not match the national accounts.

---

## TAC06 Op Inc 1

**Operating income from patient care**

This is the main income book, and it shows the same total twice. Ledger 1 analyses it **by nature**, meaning the kind of service provided. Ledger 2 analyses it **by source**, meaning who paid. Both end on the same figure, so **never add the two together**.

Most of the money comes from **integrated care boards**, the local NHS bodies that plan and pay for care, and from **NHS England**, which pays for specialised services. The words **aligned payment and incentive** describe the main NHS contract: a fixed amount agreed in advance, plus a variable amount that depends on how many patients are treated.

![The TAC06 Op Inc 1 sheet in NHS England's 2025/26 guide, showing patient care income by nature, by source, and from overseas visitors.](../../docs/images/tac06_op_inc_1_guide.png)

*The TAC06 Op Inc 1 sheet in NHS England's 2025/26 guide. The total by nature is `INC0350` and the same total by source is `INC1220`.*

### Reading TAC06 Op Inc 1, block by block

**Ledger 1: what the money was for.** The bold headings are kinds of service. In 2025/26 the £133,382 million (`INC0350`) was
made up of:

- acute services, about £94,135 million, or 71%
- mental health services, about £16,780 million, or 13%
- community services, about £10,704 million, or 8%
- ambulance services, about £4,289 million, or 3%
- lines that apply to all trusts, about £7,476 million, or 6%

The form has no subtotals for these headings, so you have to add the codes under each one yourself.

**Fixed against variable income.** For acute services, `INC0198` is the fixed part of the main contract, £62,544 million, and
`INC0197` is the part that moves with activity, £19,858 million. Roughly three quarters of that contract income is therefore
fixed, whatever number of patients is treated.

**The pension line.** `INC0333`, £5,293 million, is not cash the trust can spend. NHS England pays part of the employer pension
contribution on the trust's behalf, so the trust shows the same amount as income here and as a cost in
[TAC09](#tac09-staff), line `STA0250A`.

**The hatched cell.** Pay award central funding (`INC0332`) is blocked out for 2025/26 but open for 2024/25. The code still
exists only so that last year can be shown.

**Ledger 2: who paid.** The same £133,382 million (`INC1220`), split by payer. Integrated care boards (`INC1115`) paid £109,757
million, or 82%, and NHS England (`INC1100`) paid £17,765 million, or 13%. Private patients (`INC1170`) were £829 million, under
1%.

**Ledger 3: overseas visitors.** This follows the money for patients who are charged directly. Trusts recognised £157 million
(`OPP0010`), collected £47 million in cash (`OPP0020`) and wrote off £54 million (`OPP0040`). The cash and write-offs also
cover earlier years' invoices, so the three do not add up to one another.

### Ledger 1: Income from patient care (by nature)

*Acute services*

- `INC0197` Aligned payment & incentive (API) income - Variable (based on activity) (+)
- `INC0198` Aligned payment & incentive (API) income - Fixed (not variable based on activity) (+)
- `INC0200` High cost drugs income from commissioners (+)
- `INC0210` Other NHS clinical income (+)

*Mental health services*

- `INC0231` Aligned payment & incentive (API) income (+)
- `INC0235` Services delivered as part of a mental health collaborative (+)
- `INC0236` Income for commissioning services from other providers as a mental health collaborative lead provider (+)
- `INC0240` Clinical partnerships providing mandatory services (including S75 agreements) (+)
- `INC0250` Clinical income for the secondary commissioning of mandatory services (+)
- `INC0260` Other clinical income from mandatory services (+)

*Ambulance services*

- `INC0270` A&E income (+)
- `INC0280` PTS income (+)
- `INC0290` Other income (+)

*Community services*

- `INC0302` Aligned payment & incentive (API) income (+)
- `INC0310` Income from other sources (e.g. local authorities) (+)

*All trusts*

- `INC0330` Private patient income (+)
- `INC0332` Pay award central funding (+)
- `INC0333` Additional pension contribution central funding (+)
- `INC0340` Other clinical income (+)
- `INC0350` Total income from patient care activities (+)

### Ledger 2: Income from patient care (by source)

- `INC1100` NHS England (including central pay award funding) (+)
- `INC1115` Integrated care boards (+)
- `INC1120` NHS foundation trusts (+)
- `INC1130` NHS trusts (+)
- `INC1140` Local authorities (+)
- `INC1150` Department of Health and Social Care (+)
- `INC1160` NHS other (including UKHSA & MHRA) (+)
- `INC1170` Non NHS: private patients (+)
- `INC1180` Non NHS: overseas patients (non-reciprocal, chargeable to patient) (+)
- `INC1190` Injury cost recovery scheme (+)
- `INC1200` Non NHS: other (+)
- `INC1220` Total income from patient care activities (+)

*Of Which*

- `OPP0001` Related to continuing operations (+)
- `OPP0002` Related to discontinued operations (+)

### Ledger 3: Overseas visitors (relating to patients charged directly by the provider)

- `OPP0010` Income recognised this year (+)
- `OPP0020` Cash payments received in-year (relating to invoices raised in current and previous years) (+)
- `OPP0030` Amounts added to allowance for impairment of receivables (relating to invoices raised in current and prior years) (+)
- `OPP0040` Amounts written off in-year (relating to invoices raised in current and previous years) (+)

---

## TAC07 Op Inc 2

**Other operating income**

This covers income that does not come from treating patients: training doctors and nurses, research, donations, and services sold to other organisations. The split between the first two groups is an accounting one. The first group is income from contracts with customers (IFRS 15). The second falls under other standards, such as grants, donations and leases.

The line to know is `INC1365`, **total operating income**, which adds patient care and other income together.

![The TAC07 Op Inc 2 sheet in NHS England's 2025/26 guide, showing other operating income, fees and charges, and operating lease income.](../../docs/images/tac07_op_inc_2_guide.png)

*The TAC07 Op Inc 2 sheet in NHS England's 2025/26 guide. The ledger numbers go 1, 3, 4: there is no ledger 2.*

### Reading TAC07 Op Inc 2, block by block

**Ledger 1, first block: contracts.** Four lines here make up most of other operating income in 2025/26:

- education and training (`INC1240A`), £4,359 million, mainly funding to train doctors, nurses and other staff
- other contract income (`INC1350`), £2,692 million
- services to other bodies that are not patient care (`INC1280A`), £2,243 million
- research and development (`INC1230A`), £1,533 million

**Ledger 1, second block: everything else.** These are grants, donations, leases and charity income. They are small in total,
but the capital donations matter. A grant for a new building counts as income in full when it is recognised, which can make one
year look better than it was.

**Watch the pairs.** Several subjects have two codes, one in each block. Research is `INC1230A` and `INC1230B`, and education is
`INC1240A` and `INC1240B`. Add both to get the full amount.

**The totals.** Other operating income came to £12,408 million (`INC1360`). The form then brings in patient care income
(`INC1364`) and gives total operating income of £145,790 million (`INC1365`). Do not add `INC1364` to the other lines, because
it already belongs to TAC06.

**Ledger 3: fees and charges.** This covers only charging schemes that each cost more than £1 million to run, and compares their
income (`OPO0110`) with their full cost (`OPO0120`).

**Ledger 4: the trust as a landlord.** The top half repeats the rent received this year, £160 million (`OPO0320`), which is
already inside ledger 1. The bottom half shows rent due in future years, £1,106 million (`OPO0410`). It is a promise of future
income, not income for this year.

### Ledger 1: Other operating income

*Other operating income recognised in accordance with IFRS 15*

- `INC1230A` Research and development (IFRS 15) (+)
- `INC1240A` Education and training (excluding notional apprenticeship levy income) (+)
- `INC1280A` Non-patient care services to other bodies (+)
- `INC1320` Income in respect of employee benefits accounted on a gross basis (+)
- `INC1350` Other (recognised in accordance with IFRS 15) (+)

*Other operating income recognised in accordance with other standards*

- `INC1230B` Research and development (non-IFRS 15 e.g. IAS 20) (+)
- `INC1240B` Education and training - notional income from apprenticeship fund (+)
- `INC1250A` Donations/grants of physical assets (non-cash) - received from NHS charities (+)
- `INC1250B` Donations/grants of physical assets (non-cash) - received from other bodies (including independent charities) (+)
- `INC1250C` Peppercorn leased assets recognised (+)
- `INC1260A` Cash donations for the purchase of capital assets - received from NHS charities (+)
- `INC1260B` Cash donations for the purchase of capital assets - received from other bodies (including independent charities) (+)
- `INC1260C` Cash grants for the purchase of capital assets - received from other bodies (+)
- `INC1270A` Charitable and other contributions to expenditure - received from NHS charities (+)
- `INC1270B` Charitable and other contributions to expenditure - received from other bodies (including independent charities) (+)
- `INC1300` Support from DHSC for mergers (+)
- `INC1330A` Finance leases - variable lease receipts (previously contingent rent) (+)
- `INC1340A` Operating leases - minimum lease receipts (+)
- `INC1340B` Operating leases - variable lease receipts (+)
- `INC1345` Insurance contracts (IFRS 17) - insurance revenue (+)
- `INC1346` Reinsurance contracts (IFRS 17) - amounts recovered from reinsurer (+)
- `INC1355A` Amortisation of PFI deferred income / credits (+)
- `OPO0010` Charitable fund incoming resources (+)
- `INC1355` Other (recognised in accordance with standards other than IFRS 15) (+)
- `INC1360` Total other operating income (+)

*Of which*

- `INC1361` Related to continuing operations (+)
- `INC1362` Related to discontinued operations (+)

*Other lines*

- `INC1364` Total income from patient care activities (from TAC06) (+)
- `INC1365` Total operating income (+)

### Ledger 3: Fees and charges - aggregate of all schemes that, individually, have a cost exceeding £1m

- `OPO0110` Income (+)
- `OPO0120` Full cost (-)
- `OPO0130` Surplus / (deficit) (+/-)

### Ledger 4: Operating lease income and future receipts (trust as a lessor)

*Lease receipts recognised as income in year*

- `OPO0300` Minimum lease receipts (+)
- `OPO0310` Variable lease receipts (+)
- `OPO0320` Total in-year operating lease income (+)

*Of which*

- `OPO0330` Income generated from owned assets (+)
- `OPO0340` Income generated from subleased right of use assets (+)

*Future minimum lease receipts due*

- `OPO0350` Not later than one year (+)
- `OPO0360` Later than one year and not later than two years (+)
- `OPO0370` Later than two years and not later than three years (+)
- `OPO0380` Later than three years and not later than four years (+)
- `OPO0390` Later than four years and not later than five years (+)
- `OPO0400` Later than five years (+)

*Other lines*

- `OPO0410` Total (+)

---

## TAC08 Op Exp

**Operating expenditure**

This is the most useful book for cost analysis. It breaks the single operating expenses figure on the income statement into its parts. Staff are by far the largest line (`EXP0130`), followed by drugs and clinical supplies.

Several costs are peculiar to the NHS. The **clinical negligence premium** (`EXP0290A`) is the insurance contribution trusts pay to NHS Resolution, which settles claims from patients. **Purchase of healthcare** is care the trust pays another organisation to provide. **Mental health collaborative** lines appear where one trust holds the budget for a group and pays the others.

NHS England prints this as one long list. The headings in ledger 1 below were added for this page to make it easier to read. They are not NHS England's.

**In this project:** the source of `v_expenditure_breakdown`. It adds `EXP0130`, `EXP0140`, `EXP0300`, `EXP0320` and `EXP0350` to give pay, and treats depreciation, amortisation and impairments (`EXP0240`, `EXP0250`, `EXP0260`) as the charges to add back for EBITDA. Several smaller lines are not yet assigned to pay or non pay.

### Ledger 1: Operating expenditure

*Buying care from other organisations*

- `EXP0100` Purchase of healthcare from NHS and DHSC group bodies (excl. expenses as a mental health collaborative lead provider) (+)
- `EXP0110` Purchase of healthcare from non-NHS and non-DHSC group bodies (excl. expenses as a mental health collaborative lead provider) (+)
- `EXP0102` Mental health collaboratives (lead provider) - purchase of healthcare from NHS bodies (+)
- `EXP0112` Mental health collaboratives (lead provider) - purchase of healthcare from non-NHS bodies (+)
- `EXP0120` Purchase of social care (+)

*Staff and directors*

- `EXP0130` Staff and executive directors costs (+)
- `EXP0140` Non-executive directors (+)
- `EXP0380H` Early retirements - staff costs (+)
- `EXP0380I` Early retirements - non-staff (+)
- `EXP0350` Redundancy costs - staff costs (+)
- `EXP0360` Redundancy costs - non-staff (+)

*Supplies, drugs and stock*

- `EXP0150` Supplies and services – clinical (excluding drugs costs) (+)
- `EXP0155` Supplies and services – clinical: utilisation of consumables donated from DHSC group bodies for COVID response (+)
- `EXP0160` Supplies and services - general (+)
- `EXP0170` Drugs costs (drugs inventory consumed and purchase of non-inventory drugs) (+)
- `EXP0380A` Inventories written down (net including drugs) (+)
- `EXP0379` Inventories written down (consumables donated from DHSC group bodies for COVID response) (+)

*Premises, transport, leases and running costs*

- `EXP0200` Establishment (+)
- `EXP0210` Premises - business rates collected by local authorities (+)
- `EXP0220` Premises - other (+)
- `EXP0230A` Transport (business travel only) (+)
- `EXP0230B` Transport - other (including patient travel) (+)
- `EXP0340A` Lease expenditure - short term leases (&lt;= 12 months) (+)
- `EXP0340B` Lease expenditure - low value assets (&lt;£5k, excluding short term leases) (+)
- `EXP0340C` Lease expenditure - variable lease payments not included in the liability (+)
- `EXP0340D` Lease expenditure - irrecoverable VAT (map to premises costs in accounts) (+)
- `EXP0370` Charges to operating expenditure for on-SoFP IFRIC 12 schemes (e.g. PFI / LIFT) on IFRS basis (+)
- `EXP0375` Charges to operating expenditure for off-SoFP PFI / LIFT schemes (+)
- `EXP0380J` Car parking and security (+)
- `EXP0380K` Hospitality (+)

*Depreciation, impairments and movements in provisions*

- `EXP0240` Depreciation (+)
- `EXP0250` Amortisation (+)
- `EXP0260` Impairments net of (reversals) (+/-)
- `EXP0270A` Movement in credit loss allowance: contract receivables/assets (+/-)
- `EXP0270C` Movement in credit loss allowance: finance lease receivables (+/-)
- `EXP0270B` Movement in credit loss allowance: all other receivables & investments (+/-)
- `EXP0380B` Provisions arising / released in year (+/-)
- `EXP0380C` Change in provisions discount rate (+/-)

*Clinical negligence and insurance*

- `EXP0290A` Clinical negligence - amounts payable to NHS Resolution (premium) (+)
- `EXP0290B` Clinical negligence - excesses payable and premiums due to alternative insurers (+)
- `EXP0380G` Insurance (premiums paid as a policy holder, excluding reinsurance) (+)
- `EXP0345` Insurance contracts (IFRS 17) - insurance expenses (excluding financing) (+)
- `EXP0346` Reinsurance contracts (IFRS 17) - allocation of reinsurance premiums paid (+)

*Research, education and training*

- `EXP0300` Research and development - staff costs (+)
- `EXP0310` Research and development - non-staff (+)
- `EXP0320` Education and training - staff costs (+)
- `EXP0330A` Education and training - non-staff (+)
- `EXP0330B` Education and training - notional expenditure funded from apprenticeship fund (+)

*Consultancy, audit and legal fees*

- `EXP0190` Consultancy (+)
- `EXP0280A` Audit services - statutory audit (+)
- `EXP0280B` Other auditor remuneration (payable to external auditor only) (+)
- `OPX0010` Charitable fund audit (+)
- `EXP0380D` Internal audit - staff costs (+)
- `EXP0380E` Internal audit - non-staff (+)
- `EXP0380F` Legal fees (+)

*Losses and other costs*

- `EXP0380L` Other losses and special payments - staff costs (+)
- `EXP0380M` Other losses and special payments - non-staff (+)
- `EXP0380N` Grossing up consortium arrangements (+)
- `EXP0380O` Other services (e.g. external payroll) (+)
- `OPX0020` Other NHS charitable fund resources expended (+)
- `EXP0380Z` Other (+)

*Total*

- `EXP0390` Total operating expenditure (+)
- `OPX0030` Related to continuing operations (+)
- `OPX0040` Related to discontinued operations (+)

### Ledger 2: Other auditor remuneration

*Other auditor remuneration paid to the external auditor is analysed as follows*

- `OPX0050` 1. The auditing of accounts of any associate of the Trust (+)
- `OPX0060` 2. Audit-related assurance services (+)
- `OPX0070` 3. Taxation compliance services (+)
- `OPX0080` 4. All taxation advisory services not falling within item 3 above (+)
- `OPX0090` 5. internal audit services (only those payable to the external auditor) (+)
- `OPX0100` 6. All assurance services not falling within items 1 to 5 (+)
- `OPX0110` 7. Corporate finance transaction services not falling within items 1 to 6 above (+)
- `OPX0120` 8. All other non-audit services not falling within items 2 to 7 above (+)
- `OPX0130` TOTAL (+)

### Ledger 3: Limitation on auditor's liability

- `OPX0140` Limitation on auditor's liability (+)

---

## TAC09 Staff

**Staff costs and numbers**

This book explains the largest cost in the NHS. Ledger 2 analyses the pay bill and ledger 3 counts the staff. Numbers are given as **whole-time equivalents**, so two people each working half a week count as one.

**Bank** staff are workers the trust can call on for extra shifts. **Agency** staff come from an outside company and usually cost more, so agency spending is watched closely.

Each line appears for the total, permanent staff and other staff. The 2025/26 files also repeat the total under `A09CY01A`. Use **only `A09CY01`** or you will count staff more than once.

**In this project:** the source of `v_workforce`: total staff `STA0490` and pay bill `STA0366`.

### Ledger 2: Employee expenses (Group after consolidation of charity)

Columns: `A09CY01` Total, `A09CY01P` Permanent, `A09CY01O` Other.

- `STA0230` Salaries and wages (+)
- `STA0240` Social security costs (+)
- `STA0245` Apprenticeship levy (+)
- `STA0250` Pension cost - employer contributions to NHS pension scheme (+)
- `STA0250A` Pension cost - employer contributions paid by NHSE on provider's behalf (+)
- `STA0260` Pension cost - other (+)
- `STA0270` Other post employment benefits (+)
- `STA0280` Other employment benefits (+)
- `STA0290` Termination benefits (+)
- `STA0300` Temporary staff - external bank (+)
- `STA0310` Temporary staff - agency/contract staff (+)
- `STA0320` NHS charitable funds staff (+)
- `STA0330` Total gross staff costs (+)
- `STA0340` Recoveries from DHSC Group bodies in respect of staff cost netted off expenditure (-)
- `STA0350` Recoveries from other bodies in respect of staff cost netted off expenditure (-)
- `STA0360` Total staff costs (+)
- `STA0365` Costs capitalised as part of assets (+)
- `STA0366` Total employee benefits excl. capitalised costs (+)

### Ledger 3: Average number of employees (WTE basis)

Columns: `A09CY01` Total (number), `A09CY01P` Permanent (number), `A09CY01O` Other (number).

- `STA0370` Medical and dental (+)
- `STA0380` Ambulance staff (+)
- `STA0390` Administration and estates (+)
- `STA0400` Healthcare assistants and other support staff (+)
- `STA0410` Nursing, midwifery and health visiting staff (+)
- `STA0420` Nursing, midwifery and health visiting learners (+)
- `STA0430` Scientific, therapeutic and technical staff (+)
- `STA0440` Healthcare science staff (+)
- `STA0450` Social care staff (+)
- `STA0480` Other (+)
- `STA0490` Total average numbers (+)

*Of which*

- `STA0500` Number of employees (WTE) engaged on capital projects (+)

### Ledger 5: Early retirements due to ill health

Columns: `A09CY14` amount, `A09CY15` amount (number).

- `STA0510` No of early retirements on the grounds of ill-health (+)
- `STA0520` Value of early retirements on the grounds of ill-health (+)

### Ledger 6: Staff sickness absence

Measured in numbers, not pounds.

- `STA0530` Total days lost in calendar year (+)
- `STA0540` Average WTEs for calendar year (+)
- `STA0550` Average working days lost (per WTE) (+)

### Ledger 7: Reporting of other compensation schemes - exit packages

Columns: `A09CY17` Number of compulsory redundancies (number), `A09CY18` Cost of compulsory redundancies, `A09CY19` Number of other departures agreed (number), `A09CY20` Cost of other departures agreed, `A09CY21` Total number of exit packages (number), `A09CY22` Total cost of exit packages, `A09CY23` Number of departures where special payments have been made (number), `A09CY24` Cost of special payment element included in exit packages.

*Exit package cost band (including any special payment element)*

- `STA0560` &lt;£10,000 (+)
- `STA0570` £10,000 - £25,000 (+)
- `STA0580` £25,001 - £50,000 (+)
- `STA0590` £50,001 - £100,000 (+)
- `STA0600` £100,001 - £150,000 (+)
- `STA0610` £150,001 - £200,000 (+)
- `STA0620` >£200,000 (+)
- `STA0630` Total (+)

The prior year figures are in ledger 8, with the same lines.

### Ledger 9: Exit packages: other (non-compulsory) departure payment

Columns: `A09CY25` Payments agreed (number), `A09CY26` Total value of agreements.

- `STA0720` Voluntary redundancies including early retirement contractual costs (+)
- `STA0730` Mutually agreed resignations (MARS) contractual costs (+)
- `STA0740` Early retirements in the efficiency of the service contractual costs (+)
- `STA0750` Contractual payments in lieu of notice (+)
- `STA0760` Exit payments following employment tribunals or court orders (+)
- `STA0770` Non-contractual payments requiring HMT / DHSC approval (special severance payments) (+)
- `STA0780` Total (+)

*Of which*

- `STA0790` Non-contractual payments requiring HMT / DHSC approval made to individuals where the payment value was more than 12 months’ of their annual salary (+)

---

## TAC11 Finance & other

**Finance income, finance costs, other gains and losses**

This explains the lines on the income statement between the operating surplus and the surplus for the year. The largest costs usually come from private finance schemes: the interest on them and the yearly remeasurement of what is owed. Interest on leases is smaller. Note that many codes here begin with `SCI`, like the income statement, although they belong to this book.

### Ledger 1: Finance revenue

- `FIN0010` Interest on bank accounts (+)
- `FIN0030` Interest income on finance leases (+)
- `FIN0040` Interest on other investments / financial assets (+)
- `FIN0050` NHS charitable fund investment income (+)
- `FIN0060` Other (+)
- `FIN0070` Total finance revenue (+)

### Ledger 2: Finance expenditure

*Interest on loans from the Department of Health and Social Care*

- `SCI1210` Capital loans (+)
- `SCI1220` Revenue support / working capital loans (+)

*Other interest*

- `SCI1240` Interest on other loans (+)
- `SCI1250` Interest on bank overdrafts (+)
- `SCI1260` Interest on lease obligations (+)
- `SCI1270` Interest on the late payment of commercial debt (+)

*Finance costs on PFI, LIFT and other service concession arrangements*

- `SCI1280` Main finance costs (+)
- `SCI1290` Contingent finance costs (should be nil on an IFRS 16 basis) (+)
- `SCI1295` Remeasurement of PFI / other service concession liability resulting from change in index or rate (+/-)

*Other lines*

- `FIN0080` Total interest expense (+)
- `SCI1320` Unwinding of discount on provisions (+/-)
- `SCI1325` Insurance contract net finance expenses (+/-)
- `SCI1326` Reinsurance contract net finance expenses (+/-)
- `SCI1330` Other finance costs (+)
- `SCI1340` Total finance expenditure (+)

### Ledger 3: The late payment of commercial debts (interest) Act 1998

- `FIN0089` Total liability accruing in year under this legislation as a result of late payments (+)
- `FIN0090` Amounts actually paid and included within other interest arising from claims made under this legislation (+)
- `FIN0100` Compensation paid to cover debt recovery costs under this legislation (+)

### Ledger 4: Other gains and (losses)

- `SCI1100A` Gains on disposal of property, plant and equipment (sale) (+)
- `SCI1100B` Gains on disposal of PPE from creation of a finance lease (lessor) (+)
- `SCI1110` Gains on disposal of intangible assets (sale) (+)
- `SCI1115A` Gains on disposal of right of use assets (creation of a sublease) (+)
- `SCI1115B` Gains on disposal of right of use assets (lease termination - lessee) (+)
- `SCI1120` Gains on disposal of investment properties (sale) (+)
- `SCI1130A` Gain on disposal of financial assets held at amortised cost (+)
- `SCI1130B` Gain on disposal of other financial assets / investments (+)
- `SCI1140` Gains on disposal of assets held for sale (+)
- `SCI1150B` Losses on disposal of property, plant and equipment (sale or other derecognition) (-)
- `SCI1150C` Losses on disposal of PPE from creation of a finance lease (lessor) (-)
- `SCI1160` Losses on disposal of intangible assets (sale or other derecognition) (-)
- `SCI1165A` Losses on disposal of right of use assets (creation of a sublease) (-)
- `SCI1165B` Losses on disposal of right of use assets (lease termination - lessee) (-)
- `SCI1170` Losses on disposal of investment properties (sale or other derecognition) (-)
- `SCI1180A` Losses disposal of financial assets held at amortised cost (-)
- `SCI1180B` Losses on disposal of other financial assets / investments (-)
- `SCI1190` Losses on disposal of assets held for sale (-)
- `SCI1191` Losses on disposal of peppercorn leased assets (new peppercorn lease as lessor, terminated peppercorn lease as lessee) (-)
- `SCI1150A` Capital grants in kind issued (-)
- `FIN0110` Gains / losses on disposal of charitable fund assets (+/-)
- `SCI1200` Total gains/(losses) on disposal of assets (+/-)
- `SCI1201` Gains/(losses) on foreign exchange (+/-)
- `SCI0220A` Fair value gains/(losses) on investment properties (+/-)
- `SCI0220B` Fair value gains/(losses) on financial assets / investments (+/-)
- `FIN0120` Fair value gains/(losses) on charitable fund investments & investment properties (+/-)
- `SCI0220C` Fair value gains/(losses) on financial liabilities (+/-)
- `SCI0220D` Recycling gains/(losses) on disposal of financial assets mandated as FV through OCI (+/-)
- `FIN0130` Recycling gains/(losses) on disposal of charitable fund financial assets mandated as FV through OCI (+/-)
- `FIN0133` Gains/(losses) on remeasurement of finance lease receivables (lessor) (+/-)
- `FIN0134` Gains/(losses) on termination of finance leases (lessor) (+/-)
- `FIN0136` Lease liability remeasurements where NBV of the asset is nil (+)
- `FIN0135` Loss associated with loss of controlling interest in charitable fund (-)
- `SCI1203` Other gains/(losses) (+/-)
- `SCI1205` Total other gains/(losses) (+/-)

### Ledger 5: Discontinued operations

- `FIN0140` Operating income of discontinued operations (+)
- `FIN0150` Operating expenses of discontinued operations (-)
- `FIN0160` Gain on disposal of discontinued operations (+)
- `FIN0170` (Loss) on disposal of discontinued operations (-)
- `FIN0180` Corporation tax expense attributable to discontinued operations (+/-)
- `FIN0190` Total (+/-)

---

Previous: [Main statements](1_main_statements.md) | [Main data dictionary](../data_dictionary.md) | Next: [Assets](3_assets.md)
