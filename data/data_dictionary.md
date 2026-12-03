**Data Dictionary**

A data dictionary is a document that explains every variable in your dataset, its meaning, data type, possible values and purpose in the analysis.



**1. Detailed data dictionary**



No.	Variable	Data type	Description

1	country	Categorical	Country associated with the AI adoption record

2	industry	Categorical	Industry sector associated with the record

3	ai\_tool	Categorical	Name of the AI tool

4	adoption\_rate	Decimal	AI adoption rate, represented on a 0–100 scale

5	daily\_active\_users	Integer	Number of daily active users recorded

6	year	Integer	Year associated with the record

7	user\_feedback	Text	Feedback field associated with the record

8	age\_group	Categorical	Age category associated with the record

9	company\_size	Categorical	Organisation size category



Note: These descriptions are based on column names and observed values. The dataset does not provide detailed definitions of its measurement methodology or units.



**2. Understand the categorical variables**



Variable	Unique categories

country	USA, India, UK, Germany, France, China, Australia, Brazil, Canada, South Korea

industry	Agriculture, Education, Finance, Healthcare, Manufacturing, Retail, Technology, Transportation

ai\_tool	Bard, ChatGPT, Claude, Midjourney, Stable Diffusion

age\_group	18–24, 25–34, 35–44, 45–54, 55+

company\_size	Startup, SME, Enterprise

year	2023, 2024



**3. Numerical variables**

We have three numerical variables. Their descriptive statistics are:

Statistic	Adoption rate	Daily active users

Mean	49.87	5,039.30

Median	49.76	5,036

Minimum	0	100

Maximum	100	9,999

Standard deviation	28.84	2,858.12



**4. Data-quality notes**



Check	Result	Action

Missing values	0	No missing-value treatment currently required

Duplicate rows	0	No exact duplicate removal required

Adoption rate	0–100	Check for valid percentage interpretation

Daily active users	100–9,999	Confirm what population this count represents

User feedback	Random-looking strings	Exclude from text analysis

Year	2023–2024	Suitable for year-wise comparisons

