# ===============================
# DATA ANALYSIS ONLY (NO PLOTS)
# ===============================

rm(list = ls())
install.packages("ggplot2")
install.packages("dplyr")

# -------------------------------
# LOAD LIBRARIES
# -------------------------------
library(tidyverse)
library(car)
library(lmtest)
library(readxl)
library(ggplot2)
library(dplyr)

# -------------------------------
# LOAD DATA
# -------------------------------
data <- read_excel("C:/Users/anirb/Downloads/Harmon Foods INC/Harmon.xlsx")

# Inspect data
str(data)
summary(data)

# -------------------------------
# DATA PREPARATION
# -------------------------------

# Create time index
data$TimeIndex <- seq_len(nrow(data))

# Rename columns for easier modeling
data <- data %>%
  rename(
    CaseShipments = `Case Shipments`,
    ConsumerPacks = `Consumer Packs`,
    DealerAllowance = `Dealer Allowance`,
    SeasonalIndex = `Seasonal Index`
  )

# Verify structure
str(data)

# -------------------------------
# LINEAR REGRESSION MODELS
# -------------------------------

# Full model (NO Promotions column exists)
model_full <- lm(
  CaseShipments ~ ConsumerPacks + DealerAllowance + SeasonalIndex + TimeIndex,
  data = data
)

summary(model_full)

# -------------------------------
# MODEL COMPARISON
# -------------------------------

model_reduced1 <- lm(
  CaseShipments ~ ConsumerPacks + DealerAllowance + TimeIndex,
  data = data
)

model_reduced2 <- lm(
  CaseShipments ~ ConsumerPacks + TimeIndex,
  data = data
)

AIC(model_full, model_reduced1, model_reduced2)
BIC(model_full, model_reduced1, model_reduced2)

anova(model_reduced2, model_reduced1, model_full)

# -------------------------------
# REGRESSION ASSUMPTION CHECKS
# -------------------------------

residuals_full <- residuals(model_full)

shapiro.test(residuals_full)
vif(model_full)
bptest(model_full)

# -------------------------------
# AUTOCORRELATION CHECK
# -------------------------------

dwtest(model_full)

# -------------------------------
# SALES FORECAST: NEXT MONTH
# -------------------------------

new_data <- data.frame(
  ConsumerPacks = 100000,
  DealerAllowance = 500000,
  SeasonalIndex = mean(data$SeasonalIndex, na.rm = TRUE),
  TimeIndex = max(data$TimeIndex) + 1
)

prediction_next <- predict(
  model_full,
  newdata = new_data,
  interval = "prediction",
  level = 0.95
)

prediction_next

# --------------------------------------------
# Data Visualization 
# --------------------------------------------


# i] Case Shipments vs Consumer packs (Basic Scatter)

ggplot(data, aes(x = ConsumerPacks, y = CaseShipments)) +
  geom_point(color = "steelblue", size = 2) +
  labs(
    title = "Case Shipments vs Consumer Packs",
    x = "Consumer Packs",
    y = "Case Shipments"
  ) +
  theme_minimal()

# ii] Scatter Plot with Regression Line (Model Insight)

ggplot(data, aes(x = ConsumerPacks, y = CaseShipments)) +
  geom_point(alpha = 0.7) +
  geom_smooth(method = "lm", se = TRUE, color = "red") +
  labs(
    title = "Linear Relationship: Consumer Packs & Case Shipments",
    subtitle = "Regression line from fitted model",
    x = "Consumer Packs",
    y = "Case Shipments"
  ) +
  theme_classic()

# iii] Bar Plot (Seasonal Index Impact)

ggplot(data, aes(x = factor(Month), y = SeasonalIndex)) +
  geom_bar(stat = "identity", fill = "darkorange") +
  labs(
    title = "Seasonal Index by Month",
    x = "Month",
    y = "Seasonal Index"
  ) +
  theme_minimal()

# iv] Histogram Plot (Distribution of Case Shipments)

ggplot(data, aes(x = CaseShipments)) +
  geom_histogram(
    bins = 10,
    fill = "skyblue",
    color = "black"
  ) +
  labs(
    title = "Distribution of Case Shipments",
    x = "Case Shipments",
    y = "Frequency"
  ) +
  theme_light()

# v] Scales (Log Scale for High Variance)

ggplot(data, aes(x = ConsumerPacks, y = CaseShipments)) +
  geom_point(color = "purple") +
  scale_x_log10() +
  scale_y_log10() +
  labs(
    title = "Log-Scaled Relationship",
    x = "Log Consumer Packs",
    y = "Log Case Shipments"
  ) +
  theme_minimal()

# vi] Coordinate Systems (Flip Axes)

ggplot(data, aes(x = factor(Month), y = CaseShipments)) +
  geom_bar(stat = "identity", fill = "forestgreen") +
  coord_flip() +
  labs(
    title = "Monthly Case Shipments (Flipped Coordinates)",
    x = "Month",
    y = "Case Shipments"
  ) +
  theme_bw()

# vii] Time Trend Visualization (Model Context)

ggplot(data, aes(x = TimeIndex, y = CaseShipments)) +
  geom_line(color = "darkred", linewidth = 1) +
  geom_point() +
  labs(
    title = "Trend of Case Shipments Over Time",
    x = "Time Index",
    y = "Case Shipments"
  ) +
  theme_classic()




