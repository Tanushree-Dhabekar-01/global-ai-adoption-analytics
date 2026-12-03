# SQL Analysis

This folder contains SQL scripts used for database creation, data cleaning, transformation, and analytical querying.

## Database Information

- **Database:** `global_ai_adoption_db`
- **Schema:** `analytics`
- **Raw Table:** `analytics.ai_adoption_raw`
- **Cleaned Table:** `analytics.ai_adoption_clean`
- **Analytical Base Table:** `analytics.ai_adoption_abt`

## SQL Scripts

### 1. 01_schema_setup.sql

- Database and schema setup
- Table creation
- Data structure preparation
- Data import setup

### 2. 02_data_cleaning.sql

- Data quality checks
- Missing-value handling
- Duplicate checks
- Data cleaning and transformation
- Preparation of cleaned analytical data

### 3. 03_analytical_queries.sql

- Aggregations and grouping
- Country-wise and industry-wise analysis
- AI tool and company-size comparisons
- Common Table Expressions (CTEs)
- Window functions
- Joins and analytical summaries
- Analytical Base Table creation

## Outcome

A cleaned and validated analytical dataset containing 145,000 records was prepared for further analysis in R and Power BI.

The SQL workflow helped transform the original dataset into a structured format suitable for exploratory and comparative analysis.
