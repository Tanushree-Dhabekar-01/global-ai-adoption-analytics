# Global AI Adoption Analytics

## Project Overview

Global AI Adoption Analytics is an end-to-end data analytics project that explores patterns in AI adoption across different countries, industries, AI tools, age groups, company sizes, and years.

The project uses SQL for database management and data analysis, R for exploratory data analysis and statistical modelling, and Microsoft Power BI for interactive data visualisation.

The analysis is based on a dataset containing 145,000 records covering 10 countries, 8 industries, 5 AI tools, and the period 2023–2024.

## Project Objectives

- Analyse AI adoption patterns across different countries and industries.
- Compare adoption rates across different AI tools.
- Examine adoption patterns across age groups and company sizes.
- Compare adoption rates between 2023 and 2024.
- Explore the relationship between adoption rate and daily active users.
- Apply regression and clustering techniques.
- Develop an interactive dashboard to present analytical findings.

## Dataset Information

| Attribute | Description |
|---|---|
| Dataset | Global AI Adoption Across Industries |
| Total Records | 145,000 |
| Analytical Variables | 10 |
| Countries | 10 |
| Industries | 8 |
| AI Tools | 5 |
| Time Period | 2023–2024 |
| Data Source | Kaggle |

**Dataset Source:**  
https://www.kaggle.com/datasets/tfisthis/global-ai-tool-adoption-across-industries/data

The dataset includes country, industry, AI tool, adoption rate, daily active users, year, age group, company size, and derived analytical summary variables.

## Technology Stack

| Technology | Purpose |
|---|---|
| PostgreSQL | Database management and SQL analysis |
| pgAdmin 4 | Database administration |
| R | Exploratory data analysis and modelling |
| RStudio | R development environment |
| Microsoft Power BI | Interactive dashboard development |
| GitHub | Project documentation and version control |

## Project Workflow

### 1. SQL Analysis

- Created a PostgreSQL database named `global_ai_adoption_db`.
- Created the `analytics` schema.
- Imported 145,000 records into the raw table.
- Performed data-quality checks.
- Checked missing values, duplicates, and numeric ranges.
- Cleaned and transformed the data.
- Applied aggregations, joins, CTEs, and window functions.
- Created country-wise and industry-wise summary tables.
- Developed an Analytical Base Table (ABT) containing 145,000 records.

### 2. Exploratory Data Analysis in R

- Imported the analytical dataset into RStudio.
- Examined the data structure and descriptive statistics.
- Checked missing values and duplicate records.
- Analysed categorical variables.
- Created distribution plots and comparative visualisations.
- Calculated correlation between adoption rate and daily active users.

### 3. Statistical and Predictive Modelling

The following techniques were applied:

- Simple Linear Regression
- Multiple Linear Regression
- Model comparison
- Training and testing data split
- Model evaluation using MAE, RMSE, and R-squared
- K-means clustering
- Elbow method for cluster selection

### 4. Power BI Dashboard

An interactive three-page dashboard was developed.

**Page 1: AI Adoption Overview**

- Average adoption rate
- Total records analysed
- Countries covered
- AI tools analysed
- Country-wise adoption
- Industry-wise adoption
- AI tool-wise adoption
- Year-wise adoption

**Page 2: Comparative Analysis**

- Adoption across age groups
- Adoption by company size
- Industry comparisons
- AI tool comparisons
- Interactive slicers for country, industry, AI tool, and year

**Page 3: Advanced Analytics**

- Cluster distribution
- Average adoption by cluster
- Average daily active users by cluster
- Adoption rate versus daily active users
- Interactive year and cluster slicers

## Key Analytical Findings

The following findings are based on the dataset analysed in this project.

| Analysis | Key Finding |
|---|---|
| Overall average adoption | 49.87% |
| Highest country average | Germany (50.18%) |
| Lowest country average | USA (49.50%) |
| Highest industry average | Agriculture (50.33%) |
| Lowest industry average | Manufacturing (49.58%) |
| Highest AI tool average | Claude (50.20%) |
| Lowest AI tool average | Stable Diffusion (49.66%) |
| Highest age-group average | 55+ (50.04%) |
| Highest company-size average | Startup (50.04%) |
| Correlation with daily active users | 0.0022 |

### Regression Analysis

The regression models showed negligible explanatory and predictive power.

- Simple regression R-squared: approximately 0.000005.
- Multiple regression R-squared: approximately 0.00018.
- Test-set R-squared: approximately -0.00018.
- Test-set MAE: approximately 24.95.
- Test-set RMSE: approximately 28.81.

These results indicate that the available variables do not meaningfully explain or predict adoption rates using the regression models tested.

### Clustering Analysis

K-means clustering was performed using standardised adoption rate and daily active users.

Four clusters were selected using the elbow method. The resulting groups represented combinations of relatively high or low adoption rates and relatively high or low daily active users.

These clusters are exploratory groupings and should not be interpreted as confirmed real-world customer segments.

## Business Recommendations

1. **Avoid decisions based only on small adoption-rate differences:** Country, industry, and AI tool averages are relatively close. Additional performance indicators should be considered before making strategic decisions.

2. **Collect richer adoption-related information:** Future analysis should include user satisfaction, frequency of AI usage, employee productivity, training, implementation costs, and perceived usefulness.

3. **Evaluate AI adoption through multiple indicators:** Adoption rate and daily active users should be examined alongside other measures to understand actual AI engagement and business value.

4. **Use segmentation as an exploratory tool:** The four clusters can help organise observations for further investigation but should be validated using richer data.

5. **Strengthen predictive analysis:** Future modelling should use more informative variables and better-defined observations to improve predictive performance.

## Limitations

- The project uses a secondary dataset sourced from Kaggle.
- The dataset may be simulated. Findings describe patterns in the supplied dataset and should not be presented as verified real-world global AI adoption facts.
- The precise unit of observation is not clearly established. Records should not automatically be interpreted as independent users or organisations.
- The `user_feedback` field contained random-looking text and was excluded from meaningful text analysis.
- Regression models showed very low explanatory and predictive performance.
- Observational patterns do not establish cause-and-effect relationships.

## Conclusion

This project demonstrates an end-to-end data analytics workflow, starting from database creation and data preparation to exploratory analysis, statistical modelling, clustering, and interactive dashboard development.

The analysis highlights the importance of data quality, meaningful variable selection, model evaluation, and responsible interpretation of analytical results.

---

**Project By:** Tanushree Dhabekar  
**Programme:** MBA  
**Specialisation:** Business Analytics

**Project Type:** Academic Data Analytics Project
