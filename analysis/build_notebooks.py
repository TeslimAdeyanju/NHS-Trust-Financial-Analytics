"""
build_notebooks.py
------------------
Build the SQL analysis notebooks (analysis/notebooks/*.ipynb) from sql/analysis/0[1-5]_*.sql.

The .sql files are the single source: every "-- name:" block becomes one question in its
notebook. The comment lines under the marker become the question's objective and technique,
and the SQL itself goes into a code cell. analysis/findings/<file>.md, written from the results,
becomes the notebook's "Key findings" section. Edit the .sql file, then rebuild and re-run:

    python analysis/build_notebooks.py
    jupyter nbconvert --to notebook --execute --inplace analysis/notebooks/*.ipynb
"""

import re
from pathlib import Path

import nbformat as nbf

ROOT = Path(__file__).resolve().parent.parent
SQL_DIR = ROOT / "sql" / "analysis"
OUT_DIR = ROOT / "analysis" / "notebooks"
FINDINGS_DIR = ROOT / "analysis" / "findings"

TITLES = {
    "01_financial_pressure": "Financial pressure across NHS trusts",
    "02_cost_drivers": "What drives the deficits?",
    "03_peer_benchmarking": "Benchmarking one trust against its peers",
    "04_sector_trends": "Sector and regional trends",
    "05_benchmarking": "Which trusts stand out?",
}

INTRO = """> This notebook is part of a SQL portfolio built on real NHS England financial data. Every
> answer below is a MySQL query, run against the warehouse this project builds, with its
> result shown underneath."""

DATABASE_OVERVIEW = """### Database overview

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


def parse(sql_file: Path):
    """Return (board question, [(name, objective, technique, [statements])])."""
    text = sql_file.read_text(encoding="utf-8")
    header, *rest = re.split(r"^-- name:\s*(\w+)\s*$", text, flags=re.MULTILINE)

    question = re.search(r"Board question:(.*?)(?:\n--\s*\n|\n-- =)", header, flags=re.DOTALL).group(1)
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
        md(f"**Board question:** {question[0].upper() + question[1:]}\n\n"
           f"The queries come from [`sql/analysis/{stem}.sql`](../../sql/analysis/{stem}.sql). "
           f"The SQL techniques they show:\n\n{techniques}\n\n---\n\n{DATABASE_OVERVIEW}"),
        code(SETUP),
    ]

    for i, (name, objective, technique, statements) in enumerate(queries, 1):
        heading = name.replace("_", " ").capitalize()
        text = f"### Question {i}: {heading}\n\n**Objective:** {objective}\n\n**SQL technique:** {technique}"
        if name == "choose_trust":
            text += f"\n\n{PARAMETER_NOTE}"
        solution = "\n\n".join(statements)
        text += f"\n\n#### Solution\n\n```sql\n{solution}\n```"
        cells += [md("___"), md(text)]
        for statement in statements:
            cells.append(code(f'sqlquery = """\n{statement}\n"""\n\nexecute_query(sqlquery)'))

    findings = FINDINGS_DIR / f"{stem}.md"
    if findings.exists():
        cells += [md("___"), md("### Key findings\n\n_From the 2021/22 to 2023/24 TAC returns. Rewrite "
                                f"[`analysis/findings/{stem}.md`](../findings/{stem}.md) after loading a new year._\n\n"
                                + findings.read_text(encoding="utf-8"))]

    cells += [md("___"), md(f"### Summary\n\nThis notebook answered one board question with "
                            f"{len(queries)} queries, using:\n\n{techniques}\n\n"
                            "Every figure above comes straight from the SQL: nothing is calculated in Python.")]

    nb = nbf.v4.new_notebook()
    nb["cells"] = cells
    nb["metadata"]["kernelspec"] = {"name": "python3", "display_name": "Python 3", "language": "python"}
    nbf.write(nb, OUT_DIR / f"{stem}.ipynb")
    print(f"wrote {stem}.ipynb ({len(queries)} questions)")


if __name__ == "__main__":
    for path in sorted(SQL_DIR.glob("0[1-5]_*.sql")):
        build(path)
