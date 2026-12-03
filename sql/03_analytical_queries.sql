-- Advanced Analytical Queries

-----------------------------------------------------------
-- 1. CTEs (Common Table Expressions) and Window functions
-----------------------------------------------------------

-- Rank countries using a window function RANK()
WITH country_adoption AS (
    SELECT
        country,
        ROUND(AVG(adoption_rate), 2) AS avg_adoption_rate
    FROM analytics.ai_adoption_clean
    GROUP BY country
)
SELECT
    country,
    avg_adoption_rate,
    RANK() OVER (
        ORDER BY avg_adoption_rate DESC
    ) AS adoption_rank
FROM country_adoption
ORDER BY adoption_rank;

-- Rank AI tools using a window function DENSE_RANK()
WITH tool_adoption AS (
    SELECT
        ai_tool,
        ROUND(AVG(adoption_rate), 2) AS avg_adoption_rate
    FROM analytics.ai_adoption_clean
    GROUP BY ai_tool
)
SELECT
    ai_tool,
    avg_adoption_rate,
    DENSE_RANK() OVER (
        ORDER BY avg_adoption_rate DESC
    ) AS tool_rank
FROM tool_adoption
ORDER BY tool_rank;

-- Year-over-year comparison using a window funtion LAG()
WITH yearly_adoption AS (
    SELECT
        year,
        ROUND(AVG(adoption_rate), 2) AS avg_adoption_rate
    FROM analytics.ai_adoption_clean
    GROUP BY year
)
SELECT
    year,
    avg_adoption_rate,
    LAG(avg_adoption_rate) OVER (
        ORDER BY year
    ) AS previous_year_adoption,
    ROUND(
        avg_adoption_rate -
        LAG(avg_adoption_rate) OVER (ORDER BY year),
        2
    ) AS adoption_change
FROM yearly_adoption
ORDER BY year;

-- Industry ranking within each country using PARTITION BY
WITH industry_adoption AS (
    SELECT
        country,
        industry,
        ROUND(AVG(adoption_rate), 2) AS avg_adoption_rate
    FROM analytics.ai_adoption_clean
    GROUP BY country, industry
)
SELECT
    country,
    industry,
    avg_adoption_rate,
    RANK() OVER (
        PARTITION BY country
        ORDER BY avg_adoption_rate DESC
    ) AS industry_rank
FROM industry_adoption
ORDER BY country, industry_rank;

-----------------------------------------------------------
-- 2. SQL Joins
-----------------------------------------------------------

-- Create country summary table
CREATE TABLE analytics.country_summary AS
SELECT
    country,
    COUNT(*) AS total_records,
    ROUND(AVG(adoption_rate), 2) AS avg_adoption_rate,
    ROUND(AVG(daily_active_users), 2) AS avg_daily_active_users
FROM analytics.ai_adoption_clean
GROUP BY country;

-- Verify table
SELECT * FROM analytics.country_summary
ORDER BY avg_adoption_rate DESC;

-- Perform an INNER JOIN for country table
SELECT
    d.country,
    d.industry,
    d.company_size,
    d.adoption_rate,
    s.avg_adoption_rate AS country_avg_adoption
FROM analytics.ai_adoption_clean AS d
INNER JOIN analytics.country_summary AS s
    ON d.country = s.country
LIMIT 20;

-- Create an industry summary table
CREATE TABLE analytics.industry_summary AS
SELECT
    industry,
    COUNT(*) AS total_records,
    ROUND(AVG(adoption_rate), 2) AS avg_adoption_rate,
    ROUND(AVG(daily_active_users), 2) AS avg_daily_active_users
FROM analytics.ai_adoption_clean
GROUP BY industry;

-- Verify table
SELECT * FROM analytics.industry_summary
ORDER BY avg_adoption_rate DESC;

-- Perform an INNER JOIN for industry table
SELECT
    d.country,
    d.industry,
    d.ai_tool,
    d.company_size,
    d.adoption_rate,
    s.avg_adoption_rate AS industry_avg_adoption
FROM analytics.ai_adoption_clean AS d
INNER JOIN analytics.industry_summary AS s
    ON d.industry = s.industry
LIMIT 20;

-----------------------------------------------------------
-- 3. Analytical Base Table (ABT)
-----------------------------------------------------------

-- Create the Analytical Base Table (ABT)
CREATE TABLE analytics.ai_adoption_abt AS
SELECT
    d.country,
    d.industry,
    d.ai_tool,
    d.adoption_rate,
    d.daily_active_users,
    d.year,
    d.age_group,
    d.company_size,
    c.avg_adoption_rate AS country_avg_adoption,
    i.avg_adoption_rate AS industry_avg_adoption
FROM analytics.ai_adoption_clean AS d
INNER JOIN analytics.country_summary AS c
    ON d.country = c.country
INNER JOIN analytics.industry_summary AS i
    ON d.industry = i.industry;

-- Verify ABT
SELECT COUNT(*) AS total_records
FROM analytics.ai_adoption_abt;

-- Preview the ABT
SELECT * FROM analytics.ai_adoption_abt
LIMIT 10;

-- Check record count
SELECT COUNT(*)
FROM analytics.ai_adoption_abt;

-- Check missing values
SELECT
    COUNT(*) FILTER (WHERE country IS NULL) AS missing_country,
    COUNT(*) FILTER (WHERE industry IS NULL) AS missing_industry,
    COUNT(*) FILTER (WHERE ai_tool IS NULL) AS missing_ai_tool,
    COUNT(*) FILTER (WHERE adoption_rate IS NULL) AS missing_adoption_rate,
    COUNT(*) FILTER (WHERE daily_active_users IS NULL) AS missing_daily_users,
    COUNT(*) FILTER (WHERE year IS NULL) AS missing_year,
    COUNT(*) FILTER (WHERE age_group IS NULL) AS missing_age_group,
    COUNT(*) FILTER (WHERE company_size IS NULL) AS missing_company_size,
    COUNT(*) FILTER (WHERE country_avg_adoption IS NULL) AS missing_country_avg,
    COUNT(*) FILTER (WHERE industry_avg_adoption IS NULL) AS missing_industry_avg
FROM analytics.ai_adoption_abt;

-- Check numeric ranges
SELECT
    MIN(adoption_rate) AS min_adoption,
    MAX(adoption_rate) AS max_adoption,
    MIN(daily_active_users) AS min_daily_users,
    MAX(daily_active_users) AS max_daily_users,
    MIN(year) AS first_year,
    MAX(year) AS last_year
FROM analytics.ai_adoption_abt;
