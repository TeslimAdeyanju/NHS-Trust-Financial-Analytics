-- Canonical Gold-view deployment order.
-- Run from the repository root with client commands enabled so SOURCE paths resolve:
--   mysql --commands -u root -p < data_pipeline/sql/schema/deploy_gold_views.sql

SOURCE data_pipeline/sql/views/v_income_expenditure.sql;
SOURCE data_pipeline/sql/views/v_profit_and_loss.sql;
SOURCE data_pipeline/sql/views/v_balance_sheet.sql;
SOURCE data_pipeline/sql/views/v_cash_flow.sql;
SOURCE data_pipeline/sql/views/v_expenditure_breakdown.sql;
SOURCE data_pipeline/sql/views/v_workforce.sql;
SOURCE data_pipeline/sql/views/v_kpis.sql;
SOURCE data_pipeline/sql/views/v_trust_annual_scorecard.sql;
SOURCE data_pipeline/sql/views/v_statement_reconciliation.sql;

-- The layouts are small reference tables; rebuilding them touches no financial data.
SOURCE data_pipeline/sql/schema/create_statement_lines.sql;
SOURCE data_pipeline/sql/views/v_financial_statements.sql;
SOURCE data_pipeline/sql/schema/create_note_lines.sql;
SOURCE data_pipeline/sql/views/v_notes_to_the_accounts.sql;
