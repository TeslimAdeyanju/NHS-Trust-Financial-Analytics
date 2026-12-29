-- Canonical Gold-view deployment order.
-- Run from the repository root with client commands enabled so SOURCE paths resolve:
--   mysql --commands -u root -p < analytics/sql/schema/deploy_gold_views.sql

SOURCE analytics/sql/views/v_income_expenditure.sql;
SOURCE analytics/sql/views/v_profit_and_loss.sql;
SOURCE analytics/sql/views/v_balance_sheet.sql;
SOURCE analytics/sql/views/v_cash_flow.sql;
SOURCE analytics/sql/views/v_expenditure_breakdown.sql;
SOURCE analytics/sql/views/v_workforce.sql;
SOURCE analytics/sql/views/v_kpis.sql;
SOURCE analytics/sql/views/v_trust_annual_scorecard.sql;
SOURCE analytics/sql/views/v_statement_reconciliation.sql;

-- The statement layout is a small reference table; rebuilding it touches no financial data.
SOURCE analytics/sql/schema/create_statement_lines.sql;
SOURCE analytics/sql/views/v_financial_statements.sql;
