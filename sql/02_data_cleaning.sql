-- 1. Create the Cleaned Dataset
-- Check for invalid values
SELECT
    COUNT(*) FILTER (
        WHERE adoption_rate < 0 OR adoption_rate > 100
    ) AS invalid_adoption_rates,

    COUNT(*) FILTER (
        WHERE daily_active_users < 0
    ) AS invalid_user_counts,

    COUNT(*) FILTER (
        WHERE year NOT IN (2023, 2024)
    ) AS invalid_years

FROM analytics.ai_adoption_raw;

-- 2. Create the cleaned table
CREATE TABLE analytics.ai_adoption_clean AS

SELECT
    TRIM(country) AS country,
    TRIM(industry) AS industry,
    TRIM(ai_tool) AS ai_tool,
    adoption_rate,
    daily_active_users,
    year,
    NULLIF(TRIM(user_feedback), '') AS user_feedback,
    TRIM(age_group) AS age_group,
    TRIM(company_size) AS company_size

FROM analytics.ai_adoption_raw;

-- Verify the cleaned table
SELECT COUNT(*) AS cleaned_records
FROM analytics.ai_adoption_clean;

SELECT *
FROM analytics.ai_adoption_clean
LIMIT 10;

-- Check count
SELECT COUNT(*) AS cleaned_records
FROM analytics.ai_adoption_clean;

-- Check table existence
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'analytics';

-- Country-wise AI adoption analysis
SELECT
    country,
    COUNT(*) AS total_records,
    ROUND(AVG(adoption_rate), 2) AS avg_adoption_rate,
    ROUND(MIN(adoption_rate), 2) AS min_adoption_rate,
    ROUND(MAX(adoption_rate), 2) AS max_adoption_rate
FROM analytics.ai_adoption_clean
GROUP BY country
ORDER BY avg_adoption_rate DESC;

-- Industry-wise AI adoption analysis
SELECT
    industry,
    COUNT(*) AS total_records,
    ROUND(AVG(adoption_rate), 2) AS avg_adoption_rate,
    ROUND(MIN(adoption_rate), 2) AS min_adoption_rate,
    ROUND(MAX(adoption_rate), 2) AS max_adoption_rate
FROM analytics.ai_adoption_clean
GROUP BY industry
ORDER BY avg_adoption_rate DESC;

-- AI tool-wise adoption analysis
SELECT
    ai_tool,
    COUNT(*) AS total_records,
    ROUND(AVG(adoption_rate), 2) AS avg_adoption_rate,
    ROUND(MIN(adoption_rate), 2) AS min_adoption_rate,
    ROUND(MAX(adoption_rate), 2) AS max_adoption_rate
FROM analytics.ai_adoption_clean
GROUP BY ai_tool
ORDER BY avg_adoption_rate DESC;

-- Company-size-wise AI adoption analysis
SELECT
    company_size,
    COUNT(*) AS total_records,
    ROUND(AVG(adoption_rate), 2) AS avg_adoption_rate,
    ROUND(MIN(adoption_rate), 2) AS min_adoption_rate,
    ROUND(MAX(adoption_rate), 2) AS max_adoption_rate
FROM analytics.ai_adoption_clean
GROUP BY company_size
ORDER BY avg_adoption_rate DESC;

-- Age-group-wise AI adoption analysis
SELECT
    age_group,
    COUNT(*) AS total_records,
    ROUND(AVG(adoption_rate), 2) AS avg_adoption_rate,
    ROUND(MIN(adoption_rate), 2) AS min_adoption_rate,
    ROUND(MAX(adoption_rate), 2) AS max_adoption_rate
FROM analytics.ai_adoption_clean
GROUP BY age_group
ORDER BY avg_adoption_rate DESC;

-- Year-wise AI adoption analysis
SELECT
    year,
    COUNT(*) AS total_records,
    ROUND(AVG(adoption_rate), 2) AS avg_adoption_rate,
    ROUND(MIN(adoption_rate), 2) AS min_adoption_rate,
    ROUND(MAX(adoption_rate), 2) AS max_adoption_rate
FROM analytics.ai_adoption_clean
GROUP BY year
ORDER BY year;

-- Relationship between daily active users and adoption rate
SELECT
    ROUND(
        CORR(daily_active_users, adoption_rate)::NUMERIC,
        4
    ) AS correlation_coefficient
FROM analytics.ai_adoption_clean;

-- Combined analysis of country, industry and company size
SELECT
    country,
    industry,
    company_size,
    COUNT(*) AS total_records,
    ROUND(AVG(adoption_rate), 2) AS avg_adoption_rate
FROM analytics.ai_adoption_clean
GROUP BY
    country,
    industry,
    company_size
ORDER BY
    avg_adoption_rate DESC
LIMIT 20;