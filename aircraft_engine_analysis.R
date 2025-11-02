# ==================================================
# R Script: aircraft_engine_analysis.R
# Author: Baraka Mitigoa
# Purpose: Analyze aircraft engine performance data 
#          for predictive maintenance insights
# ==================================================

# 1. Load Libraries
library(tidyverse)
library(ggplot2)
library(dplyr)
library(lubridate)
library(forecast)

# 2. Simulate Aircraft Engine Sensor Data
set.seed(42)

n <- 500  # Number of flight cycles
engine_data <- tibble(
  Cycle = 1:n,
  Engine_ID = "A320_ENG_01",
  Exhaust_Temp = 500 + rnorm(n, mean = 0, sd = 25) + seq(0, 80, length.out = n),
  Vibration = 0.4 + rnorm(n, mean = 0, sd = 0.05) + seq(0, 0.2, length.out = n),
  Oil_Pressure = 100 - seq(0, 15, length.out = n) + rnorm(n, 0, 5),
  Date = seq(as.Date("2023-01-01"), by = "day", length.out = n)
)

# Introduce anomalies (simulate potential faults)
engine_data$Exhaust_Temp[sample(400:500, 5)] <- engine_data$Exhaust_Temp[sample(400:500, 5)] + 120
engine_data$Vibration[sample(450:500, 5)] <- engine_data$Vibration[sample(450:500, 5)] + 0.3

# 3. Overview of Data
head(engine_data)
summary(engine_data)

# 4. Detect Anomalies
# Simple rule-based detection
engine_data <- engine_data %>%
  mutate(
    Temp_Alert = ifelse(Exhaust_Temp > 600, 1, 0),
    Vib_Alert = ifelse(Vibration > 0.6, 1, 0)
  )

anomalies <- engine_data %>% filter(Temp_Alert == 1 | Vib_Alert == 1)
print(anomalies)

# 5. Visualizations

# A. Exhaust Temperature over Time
ggplot(engine_data, aes(x = Cycle, y = Exhaust_Temp)) +
  geom_line(color = "steelblue", linewidth = 1) +
  geom_point(data = anomalies, aes(x = Cycle, y = Exhaust_Temp), color = "red", size = 2) +
  labs(title = "Exhaust Gas Temperature Trend",
       x = "Flight Cycle", y = "Exhaust Temperature (°C)") +
  theme_minimal()

# B. Vibration Levels over Time
ggplot(engine_data, aes(x = Cycle, y = Vibration)) +
  geom_line(color = "darkgreen", linewidth = 1) +
  geom_point(data = anomalies, aes(x = Cycle, y = Vibration), color = "orange", size = 2) +
  labs(title = "Engine Vibration Trend",
       x = "Flight Cycle", y = "Vibration (g)") +
  theme_minimal()

# C. Oil Pressure Decline
ggplot(engine_data, aes(x = Cycle, y = Oil_Pressure)) +
  geom_smooth(color = "purple", se = FALSE) +
  labs(title = "Oil Pressure Decline over Time",
       x = "Flight Cycle", y = "Oil Pressure (psi)") +
  theme_minimal()

# 6. Predictive Modeling
# Predict future exhaust temperature trend
model <- lm(Exhaust_Temp ~ Cycle + Vibration + Oil_Pressure, data = engine_data)
summary(model)

# Forecast for next 30 cycles
future_cycles <- data.frame(
  Cycle = seq(max(engine_data$Cycle) + 1, max(engine_data$Cycle) + 30),
  Vibration = mean(engine_data$Vibration),
  Oil_Pressure = mean(engine_data$Oil_Pressure)
)

future_cycles$Predicted_Temp <- predict(model, newdata = future_cycles)

# 7. Visualization: Forecasted Exhaust Temperature
ggplot(future_cycles, aes(x = Cycle, y = Predicted_Temp)) +
  geom_line(color = "red", linewidth = 1) +
  labs(title = "Forecasted Exhaust Temperature for Next 30 Flight Cycles",
       x = "Cycle (Future)", y = "Predicted Temperature (°C)") +
  theme_minimal()

# 8. Save Outputs
write.csv(engine_data, "engine_performance_data.csv", row.names = FALSE)
write.csv(future_cycles, "predicted_temperature.csv", row.names = FALSE)
saveRDS(model, "engine_temp_model.rds")

ggsave("exhaust_temp_trend.png", width = 7, height = 5)
ggsave("vibration_trend.png", width = 7, height = 5)
ggsave("oil_pressure_trend.png", width = 7, height = 5)
ggsave("temperature_forecast.png", width = 7, height = 5)

cat("\n✅ Aircraft Engine Performance Analysis Complete! Data, Model, and Plots saved successfully.\n")
