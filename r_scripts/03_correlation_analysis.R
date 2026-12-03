# ==================================================
# GLOBAL AI ADOPTION ANALYSIS - CORRELATION ANALYSIS
# ==================================================

# STEP 1: Correlation Analysis
# Calculate correlation

correlation_result <- cor(
  ai_data$daily_active_users,
  ai_data$adoption_rate,
  method = "pearson"
)

# Display result

correlation_result

# STEP 2: SCATTERPLOT ANALYSIS

library(ggplot2)

set.seed(123)

sample_data <- ai_data[sample(nrow(ai_data), 2000), ]

ggplot(sample_data, aes(x = daily_active_users, y = adoption_rate)) +
  geom_point(color = "steelblue", alpha = 0.3, size = 0.8) +
  geom_smooth(method = "lm", color = "red", se = FALSE) +
  labs(
    title = "Daily Active Users vs AI Adoption Rate",
    x = "Daily Active Users",
    y = "Adoption Rate (%)"
  ) +
  theme_minimal()
