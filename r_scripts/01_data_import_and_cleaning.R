# ======================================================
# GLOBAL AI ADOPTION ANALYSIS - Data Import and Cleaning
# ======================================================

# Step 1: IMPORT THE ABT DATASET
# Load the required library
install.packages("readr")
library(readr)

# Import the ABT dataset 
ai_data <- read_csv("data/global_ai_adoption_abt.csv")

# Display the dataset
View(ai_data)

# Check dataset dimensions
dim(ai_data)

# Display column names
colnames(ai_data)

# Display first six records
head(ai_data)

# STEP 2: UNDERSTANDING DATA STRUCTURE
# Display structure and data types
str(ai_data)

# Display summary statistics
summary(ai_data)

# Check column names
names(ai_data)

# Check the number of observations
nrow(ai_data)

# Check the number of variables
ncol(ai_data)

# STEP 3: CHECK MISSING VALUES
# Count missing values in each column
colSums(is.na(ai_data))

# Calculate total missing values
sum(is.na(ai_data))

# Calculate percentage of missing values
colMeans(is.na(ai_data)) * 100

# STEP 4: CHECK DUPLICATE RECORDS
# Count duplicate rows
sum(duplicated(ai_data))

# Identify duplicate rows
duplicate_records <- ai_data[duplicated(ai_data), ]

# Display duplicate records
head(duplicate_records)

# Check dataset dimensions after duplicate identification
dim(duplicate_records)

