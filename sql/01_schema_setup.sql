-- Global AI Adoption Analytics
-- 1. Create analytics schema
CREATE SCHEMA IF NOT EXISTS analytics;

-- Verify database connection
SELECT current_database();

-- Verify schema
SELECT schema_name
FROM information_schema.schemata
WHERE schema_name = 'analytics';

----------------------------------
----------------------------------

-- 2. Create raw AI adoption table
CREATE TABLE analytics.ai_adoption_raw (
    country VARCHAR(100),
    industry VARCHAR(100),
    ai_tool VARCHAR(100),
    adoption_rate NUMERIC(5,2),
    daily_active_users INTEGER,
    year INTEGER,
    user_feedback TEXT,
    age_group VARCHAR(50),
    company_size VARCHAR(50)
);

-- Verify table creation
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'analytics';

----------------------------------
----------------------------------

-- Import the CSV into PostgreSQL
-- Check total number of imported records
SELECT COUNT(*) AS total_records
FROM analytics.ai_adoption_raw;

-- View first 10 records
SELECT *
FROM analytics.ai_adoption_raw
LIMIT 10;

-- Check total records
SELECT COUNT(*) AS total_records
FROM analytics.ai_adoption_raw;

-- Check missing values
SELECT
    COUNT(*) FILTER (WHERE country IS NULL) AS missing_country,
    COUNT(*) FILTER (WHERE industry IS NULL) AS missing_industry,
    COUNT(*) FILTER (WHERE ai_tool IS NULL) AS missing_ai_tool,
    COUNT(*) FILTER (WHERE adoption_rate IS NULL) AS missing_adoption_rate,
    COUNT(*) FILTER (WHERE daily_active_users IS NULL) AS missing_users,
    COUNT(*) FILTER (WHERE year IS NULL) AS missing_year,
    COUNT(*) FILTER (WHERE user_feedback IS NULL) AS missing_feedback,
    COUNT(*) FILTER (WHERE age_group IS NULL) AS missing_age_group,
    COUNT(*) FILTER (WHERE company_size IS NULL) AS missing_company_size
FROM analytics.ai_adoption_raw;

-- Check duplicate records
SELECT
    COUNT(*) AS duplicate_groups
FROM (
    SELECT country, industry, ai_tool,
           adoption_rate, daily_active_users,
           year, user_feedback, age_group,
           company_size
    FROM analytics.ai_adoption_raw
    GROUP BY country, industry, ai_tool,
             adoption_rate, daily_active_users,
             year, user_feedback, age_group,
             company_size
    HAVING COUNT(*) > 1
) AS duplicates;

-- Check numerical ranges
SELECT
    MIN(adoption_rate) AS min_adoption,
    MAX(adoption_rate) AS max_adoption,
    AVG(adoption_rate) AS avg_adoption,
    MIN(daily_active_users) AS min_users,
    MAX(daily_active_users) AS max_users,
    MIN(year) AS earliest_year,
    MAX(year) AS latest_year
FROM analytics.ai_adoption_raw;

--Check distinct categories
SELECT DISTINCT country
FROM analytics.ai_adoption_raw
ORDER BY country;

SELECT DISTINCT industry
FROM analytics.ai_adoption_raw
ORDER BY industry;

SELECT DISTINCT ai_tool
FROM analytics.ai_adoption_raw
ORDER BY ai_tool;

SELECT DISTINCT age_group
FROM analytics.ai_adoption_raw
ORDER BY age_group;

SELECT DISTINCT company_size
FROM analytics.ai_adoption_raw
ORDER BY company_size;

