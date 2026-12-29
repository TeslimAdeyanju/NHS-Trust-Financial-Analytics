# Analytics: how the project was built

| Folder | What it does |
| --- | --- |
| [python](python/) | Loads the NHS workbooks, checks them, prepares the exports and builds the notebooks. Its [tests](python/tests/) check the loading and calculation rules |
| [sql](sql/) | Builds the database ([schema](sql/schema/)), the reporting [views](sql/views/), and the queries for the [financial statements](sql/financial_statements/) and the [board questions](sql/board_questions/) |
| [power_bi](power_bi/) | The report, its data model and the [DAX measures](power_bi/dax_measures.md). See the [setup guide](power_bi/setup_guide.md) |

Run every script from the top folder of the repository. The commands are in the
[project documentation](../project_guide/project_documentation.md), and the results are in [insights](../insights/README.md).
