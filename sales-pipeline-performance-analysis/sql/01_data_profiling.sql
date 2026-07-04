-- =================
-- Sales Pipeline Performance Analysis
-- =================
-- Purpose: Explore the CRM database to understand its structure,
-- validate data quality, and identify potential issues
-- before performing business analysis.
-- =================
--
-- =================
-- Record Counts
-- =================
SELECT COUNT(*) AS total_accounts
FROM accounts;

SELECT COUNT(*) AS total_products
FROM products;

SELECT COUNT(*) AS total_opportunities
FROM sales_pipeline;

SELECT COUNT(*) AS total_sales_reps
FROM sales_teams;
-- ============================================
-- Findings
-- ============================================
-- Accounts: 85
-- Products: 7
-- Sales Representatives: 35
-- Sales Opportunities: 8,800
--
-- Initial observation:
-- The dataset contains substantially more opportunities than accounts, indicating that customers may have multiple sales opportunities over time.


-- =================
-- Preview Data
-- =================
SELECT *
FROM accounts
LIMIT 5;

SELECT *
FROM products
LIMIT 5;

SELECT *
FROM sales_pipeline
LIMIT 5;

SELECT *
FROM sales_teams
LIMIT 5;

-- ============================================
-- Missing Values - Accounts
-- ============================================
SELECT
    COUNT (*) as total_accounts,
    COUNT (account) as accounts_populated,
    COUNT (sector) as sector_populated,
    COUNT (revenue) as revenue_populated,
    COUNT (employees) as employees_populated,
    COUNT (office_location) as office_location_populated,
    COUNT (subsidiary_of) as subsidiary_of_populated
FROM accounts;

SELECT
    COUNT (*) as total_accounts,

    SUM(CASE WHEN account = '' THEN 1 ELSE 0 END) as accounts_missing,
    SUM(CASE WHEN sector = '' THEN 1 ELSE 0 END) as sector_missing,
    SUM(CASE WHEN revenue = '' THEN 1 ELSE 0 END) as revenue_missing,
    SUM(CASE WHEN employees = '' THEN 1 ELSE 0 END) as employees_missing,
    SUM(CASE WHEN office_location = '' THEN 1 ELSE 0 END) as office_location_missing,
    SUM(CASE WHEN subsidiary_of = '' THEN 1 ELSE 0 END) as subsidiary_of_missing

FROM accounts;