"""
build_notebooks.py
------------------
Build the notebooks from the .sql files:

    data_pipeline/sql/financial_statements/0[1-4]_*.sql  ->  financial_insights/financial_statements/*.ipynb   one financial statement each
    data_pipeline/sql/financial_performance/0[1-5]_*.sql    ->  financial_insights/financial_performance/*.ipynb    one question each

The .sql files are the single source: every "-- name:" block becomes one question in its
notebook. The comment lines under the marker become the question's objective and technique,
and the SQL itself goes into a code cell. financial_insights/written_findings/, written from the results,
becomes the notebook's "Key findings" section. Edit the .sql file, then rebuild and re-run:

    python data_pipeline/python/reporting/build_notebooks.py
    jupyter nbconvert --to notebook --execute --inplace financial_insights/financial_statements/*.ipynb financial_insights/financial_performance/*.ipynb
"""

import re
from pathlib import Path

import nbformat as nbf

ROOT = Path(__file__).resolve().parents[3]
SQL_DIR = ROOT / "data_pipeline" / "sql" / "financial_performance"
OUT_DIR = ROOT / "financial_insights" / "financial_performance"
FINDINGS_DIR = ROOT / "financial_insights" / "written_findings"

STATEMENT_SQL_DIR = ROOT / "data_pipeline" / "sql" / "financial_statements"
STATEMENT_OUT_DIR = ROOT / "financial_insights" / "financial_statements"

TITLES = {
    "01_financial_pressure": "Financial Pressure Across NHS Trusts",
    "02_cost_drivers": "What Drives the Deficits?",
    "03_peer_benchmarking": "Benchmarking One Trust against Its Peers",
    "04_sector_trends": "Sector and Regional Trends",
    "05_benchmarking": "Which Trusts Stand Out?",
}

INTRO = """> This notebook is part of a SQL portfolio built on real NHS England financial data. Every
> answer below is a MySQL query, run against the warehouse this project builds, with its
> result shown underneath."""

DATABASE_OVERVIEW = """### Database Overview

The queries run against the MySQL warehouse built from NHS England's Trust Accounts Consolidation (TAC)
returns, one row per trust per year:

- `nhs_gold.v_kpis`: income, costs, operating and net surplus, EBITDA and pay per trust and year
- `nhs_silver.fct_tac`: the long fact table, one row per TAC line (`sub_code`) per trust and year
- `nhs_silver.dim_trust`: trust name, sector, region and trust type

TAC is annual and actuals only. Money is stored in £000s; columns ending `_m` or `_bn` are converted in
the query. Margins are income-weighted (`SUM / SUM`) unless a column says otherwise. No query is pinned
to a year: the latest year always comes from the data."""

SETUP = '''# Import the libraries
import os

import pandas as pd
import pymysql

# Connect to the warehouse (the password comes from the environment, never from the notebook)
connection = pymysql.connect(
    host=os.getenv("DB_HOST", "127.0.0.1"),
    port=int(os.getenv("DB_PORT", "3306")),
    user=os.getenv("DB_USER", "root"),
    password=os.environ["DB_PASSWORD"],
    database="nhs_gold",
    charset="utf8mb4",
)


# Run one SQL statement and return the result as a DataFrame
def execute_query(query):
    with connection.cursor() as cursor:
        cursor.execute(query)
        if cursor.description is None:  # e.g. SET: there is nothing to show
            return None
        columns = [col[0] for col in cursor.description]
        return pd.DataFrame(cursor.fetchall(), columns=columns)'''

PARAMETER_NOTE = """To benchmark a different trust, run `execute_query("SET @org_code = 'XXX'")` with its ODS code before
this cell. Left unset, the query picks the trust with the lowest operating margin in the latest year."""


def parse(sql_file: Path, label: str = "Question"):
    """Return (question or statement name, [(name, objective, technique, [statements])])."""
    text = sql_file.read_text(encoding="utf-8")
    header, *rest = re.split(r"^-- name:\s*(\w+)\s*$", text, flags=re.MULTILINE)

    question = re.search(re.escape(label) + r":(.*?)(?:\n--\s*\n|\n-- =)", header, flags=re.DOTALL).group(1)
    question = " ".join(line.lstrip("- ").strip() for line in question.splitlines()).strip()

    queries = []
    for name, body in zip(rest[0::2], rest[1::2]):
        lines = body.strip().splitlines()
        comments = []
        while lines and lines[0].startswith("--"):
            comments.append(lines.pop(0)[2:].strip())
        notes = " ".join(comments)
        objective, _, technique = notes.partition("Technique:")
        statements = [s.strip() + ";" for s in re.split(r";\s*$", "\n".join(lines), flags=re.MULTILINE)
                      if s.strip()]
        queries.append((name, objective.strip(), technique.strip(), statements))
    return question, queries


# Words that stay in small letters inside a headline, and short forms that stay in capitals
SMALL_WORDS = {"a", "an", "the", "and", "or", "but", "of", "to", "in", "on", "for", "by", "with", "from",
               "against", "at", "as", "vs", "per", "over"}
SHORT_FORMS = {"kpis": "KPIs", "wte": "WTE", "ebitda": "EBITDA", "nhs": "NHS", "sql": "SQL"}


def proper_case(text: str) -> str:
    """Write a headline in proper case: "check the totals" becomes "Check the Totals"."""
    words = text.split(" ")
    result = []
    for i, word in enumerate(words):
        starts = i == 0 or words[i - 1].endswith((":", "—", ".")) or i == len(words) - 1
        if word.lower() in SHORT_FORMS:
            word = SHORT_FORMS[word.lower()]
        elif word in SMALL_WORDS and not starts:
            pass
        elif word[1:] == word[1:].lower() and not re.search(r"[`_/\d]", word):
            # Capitalise each part of a hyphenated word, and skip an opening bracket
            word = re.sub(r"(^\(?|-)([a-z])", lambda m: m[1] + m[2].upper(), word)
        result.append(word)
    return " ".join(result)


def md(text):
    return nbf.v4.new_markdown_cell(text.strip())


def code(text):
    return nbf.v4.new_code_cell(text.strip())


def build(sql_file: Path) -> None:
    stem = sql_file.stem
    question, queries = parse(sql_file)
    number = int(stem[:2])

    # First sentence of each technique, for the overview lists
    techniques = "\n".join(f"- **Question {i}:** {t[0].upper() + t[1:].split('. ')[0].rstrip('.')}"
                           for i, (_, _, t, _) in enumerate(queries, 1))
    cells = [
        md(f"# 📊 {number}. {TITLES[stem]}\n___\n\n{INTRO}"),
        md(f"**Question:** {question[0].upper() + question[1:]}\n\n"
           f"The queries come from [`data_pipeline/sql/financial_performance/{stem}.sql`](../../data_pipeline/sql/financial_performance/{stem}.sql). "
           f"The SQL techniques they show:\n\n{techniques}\n\n---\n\n{DATABASE_OVERVIEW}"),
        code(SETUP),
    ]

    for i, (name, objective, technique, statements) in enumerate(queries, 1):
        heading = proper_case(name.replace("_", " "))
        text = f"### Question {i}: {heading}\n\n**Objective:** {objective}\n\n**SQL technique:** {technique}"
        if name == "choose_trust":
            text += f"\n\n{PARAMETER_NOTE}"
        solution = "\n\n".join(statements)
        text += f"\n\n#### Solution\n\n```sql\n{solution}\n```"
        cells += [md("___"), md(text)]
        for statement in statements:
            cells.append(code(f'sqlquery = """\n{statement}\n"""\n\nexecute_query(sqlquery)'))

    findings = FINDINGS_DIR / "financial_performance" / f"{stem}.md"
    if findings.exists():
        cells += [md("___"), md("### Key Findings\n\n_From the 2021/22 to 2025/26 TAC returns. Rewrite "
                                f"[`financial_insights/written_findings/financial_performance/{stem}.md`](../written_findings/financial_performance/{stem}.md) after loading a new year._\n\n"
                                + findings.read_text(encoding="utf-8"))]

    cells += [md("___"), md(f"### Summary\n\nThis notebook answered one question with "
                            f"{len(queries)} queries, using:\n\n{techniques}\n\n"
                            "Every figure above comes straight from the SQL: nothing is calculated in Python.")]

    nb = nbf.v4.new_notebook()
    nb["cells"] = cells
    nb["metadata"]["kernelspec"] = {"name": "python3", "display_name": "Python 3", "language": "python"}
    nbf.write(nb, OUT_DIR / f"{stem}.ipynb")
    print(f"wrote {stem}.ipynb ({len(queries)} questions)")


# ── Statement notebooks ─────────────────────────────────────────────────────

STATEMENT_CONNECT = SETUP.split("# Run one SQL statement")[0].strip()

# The helper only changes how the table looks. The figures are the ones MySQL returned.
STATEMENT_HELPER = '''# Show an amount as it appears in accounts: 1,234.5, or (1,234.5) for a negative
def accounts_style(value):
    return f"({abs(value):,.1f})" if round(value, 1) < 0 else f"{abs(value):,.1f}"


# Run one SQL statement and show the result as a table
def execute_query(query):
    with connection.cursor() as cursor:
        cursor.execute(query)
        if cursor.description is None:  # e.g. SET: there is nothing to show
            return None
        columns = [col[0] for col in cursor.description]
        table = pd.DataFrame(cursor.fetchall(), columns=columns)
    amounts = [c for c in columns if c.endswith(("_m", "_000s"))]
    words = [c for c in columns if c in ("section", "line_name", "total", "agreement", "organisation_name")]
    return (
        table.style.hide(axis="index")
        .format(accounts_style, subset=amounts)
        .set_properties(subset=words, **{"text-align": "left"})
    )'''

STATEMENT_PARAMETER_NOTE = """To see a different trust, run `execute_query("SET @org_code = 'XXX'")` with its ODS code before
this cell. Left unset, the query picks the trust with the largest income."""


def build_statement(sql_file: Path) -> None:
    """One notebook per financial statement: each named query is a section with its output below."""
    stem = sql_file.stem
    statement, queries = parse(sql_file, "Statement")
    # The paragraph under the "Statement:" line in the file header says what the statement is
    header = sql_file.read_text(encoding="utf-8").split("-- Statement:")[1]
    about = " ".join(line.lstrip("- ").strip() for line in header.split("\n--\n")[1].splitlines())
    contents = "\n".join(f"{i}. {proper_case(name.replace('_', ' '))}" for i, (name, *_) in enumerate(queries, 1))

    cells = [md(
        f"# {statement}\n\n{about}\n\n"
        f"The queries come from [`data_pipeline/sql/financial_statements/{stem}.sql`](../../data_pipeline/sql/financial_statements/{stem}.sql). They read "
        "`nhs_gold.v_financial_statements`, which holds every line of the statement in print order for each "
        "trust and year. Every table below is the result of the SQL above it.\n\n"
        "**Reading the tables:** columns ending `_m` are £ million. Costs, liabilities and payments are negative "
        "and shown in brackets. The totals add up the trusts in the data and still include trading between "
        "trusts, so they are not NHS England's published sector totals.\n\n"
        "The [Data Guide](../../data_guide/financial_statements/1_main_financial_statements.md) explains what "
        f"each line means.\n\n## Contents\n\n{contents}"
    )]
    findings = FINDINGS_DIR / "financial_statements" / f"{stem}.md"
    if findings.exists():
        cells.append(md("## What the Statement Shows\n\n" + findings.read_text(encoding="utf-8")))
    cells += [md("## Connect to the Database"), code(STATEMENT_CONNECT), code(STATEMENT_HELPER)]

    for i, (name, objective, technique, statements) in enumerate(queries, 1):
        text = (f"## {i}. {proper_case(name.replace('_', ' '))}\n\n{objective}\n\n"
                f"**How the SQL works:** {technique[0].upper() + technique[1:]}")
        if name == "choose_trust":
            text += f"\n\n{STATEMENT_PARAMETER_NOTE}"
        cells.append(md(text))
        cells += [code(f'execute_query("""\n{sql}\n""")') for sql in statements]

    nb = nbf.v4.new_notebook()
    nb["cells"] = cells
    nb["metadata"]["kernelspec"] = {"name": "python3", "display_name": "Python 3", "language": "python"}
    STATEMENT_OUT_DIR.mkdir(exist_ok=True)
    nbf.write(nb, STATEMENT_OUT_DIR / f"{stem}.ipynb")
    print(f"wrote statements/{stem}.ipynb ({len(queries)} sections)")


if __name__ == "__main__":
    for path in sorted(STATEMENT_SQL_DIR.glob("0[1-4]_*.sql")):
        build_statement(path)
    for path in sorted(SQL_DIR.glob("0[1-5]_*.sql")):
        build(path)
