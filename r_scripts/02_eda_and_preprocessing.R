# ===============================================================
# GLOBAL AI ADOPTION ANALYSIS - EDA, Preprocessing, Visualization
# ===============================================================

install.packages("ggplot2")
library(ggplot2)

# Histogram of AI adoption rate
ggplot(ai_data, aes(x = adoption_rate)) +
  geom_histogram(
    bins = 30,
    fill = "steelblue",
    color = "white"
  ) +
  labs(
    title = "Distribution of AI Adoption Rate",
    x = "Adoption Rate (%)",
    y = "Frequency"
  ) +
  theme_minimal()

# Histogram of Daily Active Users
ggplot(ai_data, aes(x = daily_active_users)) +
  geom_histogram(
    bins = 30,
    fill = "darkgreen",
    color = "white"
  ) +
  labs(
    title = "Distribution of Daily Active Users",
    x = "Daily Active Users",
    y = "Frequency"
  ) +
  theme_minimal()

# STEP 1: COUNTRY-WISE RECORD DISTRIBUTION
# Count records for each country

country_count <- as.data.frame(
  table(ai_data$country)
)

# Rename columns
colnames(country_count) <- c("Country", "Total_Records")

# Display results
country_count

# Create bar chart

ggplot(country_count,
       aes(x = reorder(Country, -Total_Records),
           y = Total_Records)) +
  geom_col(fill = "steelblue") +
  labs(
    title = "Country-wise AI Adoption Records",
    x = "Country",
    y = "Number of Records"
  ) +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1)
  )

# STEP 2: INDUSTRY-WISE RECORD DISTRIBUTION
# Count records for each industry

industry_count <- as.data.frame(
  table(ai_data$industry)
)

# Rename columns
colnames(industry_count) <- c("Industry", "Total_Records")

# Display results
industry_count

# Create bar chart

ggplot(industry_count,
       aes(x = reorder(Industry, -Total_Records),
           y = Total_Records)) +
  geom_col(fill = "darkgreen") +
  labs(
    title = "Industry-wise AI Adoption Records",
    x = "Industry",
    y = "Number of Records"
  ) +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1)
  )

# STEP 3: AI TOOL-WISE RECORD DISTRIBUTION
# Count records for each AI tool

tool_count <- as.data.frame(
  table(ai_data$ai_tool)
)

# Rename columns
colnames(tool_count) <- c("AI_Tool", "Total_Records")

# Display results
tool_count

# Create bar chart

ggplot(tool_count,
       aes(x = reorder(AI_Tool, -Total_Records),
           y = Total_Records)) +
  geom_col(fill = "orange") +
  labs(
    title = "AI Tool-wise Record Distribution",
    x = "AI Tool",
    y = "Number of Records"
  ) +
  theme_minimal()

# STEP 4: AGE-GROUP-WISE RECORD DISTRIBUTION
# Count records for each age group

age_count <- as.data.frame(
  table(ai_data$age_group)
)

# Rename columns
colnames(age_count) <- c("Age_Group", "Total_Records")

# Display results
age_count

# Create bar chart

ggplot(age_count,
       aes(x = reorder(Age_Group, -Total_Records),
           y = Total_Records)) +
  geom_col(fill = "purple") +
  labs(
    title = "Age-group-wise AI Adoption Records",
    x = "Age Group",
    y = "Number of Records"
  ) +
  theme_minimal()

# STEP 5: COMPANY-SIZE-WISE RECORD DISTRIBUTION
# Count records for each company size

company_count <- as.data.frame(
  table(ai_data$company_size)
)

# Rename columns
colnames(company_count) <- c("Company_Size", "Total_Records")

# Display results
company_count

# Create bar chart

ggplot(company_count,
       aes(x = reorder(Company_Size, -Total_Records),
           y = Total_Records)) +
  geom_col(fill = "coral") +
  labs(
    title = "Company-size-wise AI Adoption Records",
    x = "Company Size",
    y = "Number of Records"
  ) +
  theme_minimal()

# STEP 6: YEAR-WISE RECORD DISTRIBUTION
# Count records for each year

year_count <- as.data.frame(
  table(ai_data$year)
)

# Rename columns
colnames(year_count) <- c("Year", "Total_Records")

# Display results
year_count

# Create bar chart

ggplot(year_count,
       aes(x = Year,
           y = Total_Records)) +
  geom_col(fill = "darkblue") +
  labs(
    title = "Year-wise AI Adoption Records",
    x = "Year",
    y = "Number of Records"
  ) +
  theme_minimal()

# STEP 7: AVERAGE ADOPTION RATE BY COUNTRY
# Calculate average adoption rate by country

country_adoption <- aggregate(
  adoption_rate ~ country,
  data = ai_data,
  FUN = mean
)

# Sort in descending order

country_adoption <- country_adoption[
  order(-country_adoption$adoption_rate),
]

# Display results

country_adoption

# Create bar chart

ggplot(country_adoption,
       aes(x = reorder(country, adoption_rate),
           y = adoption_rate)) +
  geom_col(fill = "steelblue") +
  labs(
    title = "Average AI Adoption Rate by Country",
    x = "Country",
    y = "Average Adoption Rate (%)"
  ) +
  coord_flip() +
  theme_minimal()

# STEP 8: AVERAGE ADOPTION RATE BY INDUSTRY
# Calculate average adoption rate by industry

industry_adoption <- aggregate(
  adoption_rate ~ industry,
  data = ai_data,
  FUN = mean
)

# Sort in descending order

industry_adoption <- industry_adoption[
  order(-industry_adoption$adoption_rate),
]

# Display results

industry_adoption

# Create bar chart

ggplot(industry_adoption,
       aes(x = reorder(industry, adoption_rate),
           y = adoption_rate)) +
  geom_col(fill = "darkgreen") +
  labs(
    title = "Average AI Adoption Rate by Industry",
    x = "Industry",
    y = "Average Adoption Rate (%)"
  ) +
  coord_flip() +
  theme_minimal()

# STEP 9: AVERAGE ADOPTION RATE BY AI TOOL
# Calculate average adoption rate by AI tool

tool_adoption <- aggregate(
  adoption_rate ~ ai_tool,
  data = ai_data,
  FUN = mean
)

# Sort in descending order

tool_adoption <- tool_adoption[
  order(-tool_adoption$adoption_rate),
]

# Display results

tool_adoption

# Create bar chart

ggplot(tool_adoption,
       aes(x = reorder(ai_tool, adoption_rate),
           y = adoption_rate)) +
  geom_col(fill = "orange") +
  labs(
    title = "Average AI Adoption Rate by AI Tool",
    x = "AI Tool",
    y = "Average Adoption Rate (%)"
  ) +
  coord_flip() +
  theme_minimal()

# STEP 10: AVERAGE ADOPTION RATE BY COMPANY SIZE
# Calculate average adoption rate by company size

company_adoption <- aggregate(
  adoption_rate ~ company_size,
  data = ai_data,
  FUN = mean
)

# Sort in descending order

company_adoption <- company_adoption[
  order(-company_adoption$adoption_rate),
]

# Display results

company_adoption

# Create bar chart

ggplot(company_adoption,
       aes(x = reorder(company_size, adoption_rate),
           y = adoption_rate)) +
  geom_col(fill = "coral") +
  labs(
    title = "Average AI Adoption Rate by Company Size",
    x = "Company Size",
    y = "Average Adoption Rate (%)"
  ) +
  coord_flip() +
  theme_minimal()

# STEP 11: AVERAGE ADOPTION RATE BY AGE GROUP
# Calculate average adoption rate by age group

age_adoption <- aggregate(
  adoption_rate ~ age_group,
  data = ai_data,
  FUN = mean
)

# Sort in descending order

age_adoption <- age_adoption[
  order(-age_adoption$adoption_rate),
]

# Display results

age_adoption

# Create bar chart

ggplot(age_adoption,
       aes(x = reorder(age_group, adoption_rate),
           y = adoption_rate)) +
  geom_col(fill = "purple") +
  labs(
    title = "Average AI Adoption Rate by Age Group",
    x = "Age Group",
    y = "Average Adoption Rate (%)"
  ) +
  coord_flip() +
  theme_minimal()

# STEP 12: AVERAGE ADOPTION RATE BY YEAR
# Calculate average adoption rate by year

year_adoption <- aggregate(
  adoption_rate ~ year,
  data = ai_data,
  FUN = mean
)

# Display results

year_adoption

# Create bar chart

ggplot(year_adoption,
       aes(x = factor(year),
           y = adoption_rate)) +
  geom_col(fill = "darkblue") +
  labs(
    title = "Average AI Adoption Rate by Year",
    x = "Year",
    y = "Average Adoption Rate (%)"
  ) +
  theme_minimal()



