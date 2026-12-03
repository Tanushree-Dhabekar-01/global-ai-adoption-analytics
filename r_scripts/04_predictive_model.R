# ==============================================
# GLOBAL AI ADOPTION ANALYSIS - PREDICTIVE MODEL
# ==============================================

# STEP 1: SIMPLE REGRESSION

model_simple <- lm(adoption_rate ~ daily_active_users, data = ai_data)

summary(model_simple)

# STEP 2: MULTIPLE REGRESSION

model_multiple <- lm(
  adoption_rate ~ daily_active_users + year +
    country + industry + ai_tool +
    age_group + company_size,
  data = ai_data
)

summary(model_multiple)

# STEP 3: MODEL COMPARISON

model_comparison <- data.frame(
  Model = c("Simple Linear Regression", "Multiple Linear Regression"),
  R_Squared = c(
    summary(model_simple)$r.squared,
    summary(model_multiple)$r.squared
  ),
  Adjusted_R_Squared = c(
    summary(model_simple)$adj.r.squared,
    summary(model_multiple)$adj.r.squared
  ),
  P_Value = c(
    pf(summary(model_simple)$fstatistic[1],
       summary(model_simple)$fstatistic[2],
       summary(model_simple)$fstatistic[3],
       lower.tail = FALSE),
    pf(summary(model_multiple)$fstatistic[1],
       summary(model_multiple)$fstatistic[2],
       summary(model_multiple)$fstatistic[3],
       lower.tail = FALSE)
  )
)

print(model_comparison)

# STEP 4: TRAINING AND TESTING DATA

set.seed(123)

train_index <- sample(
  seq_len(nrow(ai_data)),
  size = 0.8 * nrow(ai_data)
)

train_data <- ai_data[train_index, ]
test_data <- ai_data[-train_index, ]

dim(train_data)
dim(test_data)

# STEP 5: Build the model using training data

model_train <- lm(
  adoption_rate ~ daily_active_users + year +
    country + industry + ai_tool +
    age_group + company_size,
  data = train_data
)

summary(model_train)

#Predict adoption rates on testing data
predictions <- predict(model_train, newdata = test_data)

head(predictions)


head(test_data$adoption_rate)

#Compare actual vs predicted values
# Mean Absolute Error
mae <- mean(abs(test_data$adoption_rate - predictions))

# Root Mean Squared Error
rmse <- sqrt(mean((test_data$adoption_rate - predictions)^2))

# R-squared on testing data
ss_res <- sum((test_data$adoption_rate - predictions)^2)
ss_tot <- sum((test_data$adoption_rate - mean(test_data$adoption_rate))^2)

r_squared_test <- 1 - (ss_res / ss_tot)

# Display results
cat("MAE:", mae, "\n")
cat("RMSE:", rmse, "\n")
cat("Testing R-squared:", r_squared_test, "\n")


#Visualise actual vs predicted values
results <- data.frame(
  Actual = test_data$adoption_rate,
  Predicted = predictions
)

ggplot(results, aes(x = Actual, y = Predicted)) +
  geom_point(color = "steelblue", alpha = 0.3, size = 0.8) +
  geom_abline(
    intercept = 0,
    slope = 1,
    color = "red",
    linewidth = 1
  ) +
  labs(
    title = "Actual vs Predicted AI Adoption Rate",
    x = "Actual Adoption Rate (%)",
    y = "Predicted Adoption Rate (%)"
  ) +
  theme_minimal()

#STEP 6: RESIDUAL ANALYSIS
residuals_test <- test_data$adoption_rate - predictions

summary(residuals_test)

#STEP 7: RESIDUAL PLOT
residual_results <- data.frame(
  Predicted = predictions,
  Residuals = residuals_test
)

ggplot(residual_results, aes(x = Predicted, y = Residuals)) +
  geom_point(color = "steelblue", alpha = 0.3, size = 0.8) +
  geom_hline(
    yintercept = 0,
    color = "red",
    linewidth = 1
  ) +
  labs(
    title = "Residual Plot",
    x = "Predicted Adoption Rate (%)",
    y = "Residuals"
  ) +
  theme_minimal()

final_model_results <- data.frame(
  Metric = c("MAE", "RMSE", "Testing R-squared"),
  Value = c(mae, rmse, r_squared_test)
)

print(final_model_results)

write.csv(
  final_model_results,
  "Documentation/model_evaluation_results.csv",
  row.names = FALSE
)
