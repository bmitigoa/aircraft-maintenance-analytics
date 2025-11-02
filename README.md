# ✈️ Aircraft Maintenance Analytics — Predicting Engine Performance

This project applies **data science techniques to aircraft maintenance**, focusing on predictive analysis of simulated engine performance data.  
It demonstrates how **data-driven insights** can enhance aviation safety, reduce maintenance costs, and improve reliability.

The analysis uses R to simulate sensor data from a commercial aircraft engine, detect anomalies, visualize performance trends, and build a regression-based forecast model for exhaust temperature — a critical indicator of engine health.

---

## 🎯 Objectives

- Generate and analyze synthetic aircraft engine sensor data.  
- Detect abnormal readings in temperature and vibration patterns.  
- Visualize degradation trends over flight cycles.  
- Build a predictive model to estimate future engine temperature.  
- Demonstrate the power of predictive maintenance using R.

---

## 🧰 Tools and Technologies

- **R (v4.5.0+)**
- **tidyverse** — Data manipulation and visualization  
- **ggplot2** — Trend and anomaly plotting  
- **lubridate** — Time-series management  
- **forecast** — Predictive modeling  

---

## 📊 Dataset Overview

This project uses **simulated data** representing sensor readings from a commercial aircraft engine (e.g., Airbus A320).

| Variable | Description |
|-----------|--------------|
| Cycle | Flight cycle number |
| Engine_ID | Engine identifier |
| Exhaust_Temp | Exhaust gas temperature (°C) |
| Vibration | Engine vibration level (g) |
| Oil_Pressure | Engine oil pressure (psi) |
| Date | Timestamp of reading |

The data includes randomly introduced anomalies to simulate abnormal behavior observed before maintenance events.

---

## 🔍 Analysis Workflow

1. **Data Simulation**  
   Synthetic flight cycle data generated using R randomization techniques.

2. **Anomaly Detection**  
   Simple rule-based thresholds identify cycles with high exhaust temperature (>600°C) or excessive vibration (>0.6g).

3. **Trend Analysis**  
   Visualized temperature, vibration, and oil pressure degradation over time.

4. **Predictive Modeling**  
   Linear regression model built to predict exhaust temperature from cycle count, vibration, and oil pressure.

5. **Forecasting**  
   Predicted next 30 flight cycles to demonstrate forward-looking maintenance alerts.

---

## 📈 Key Visualizations

### Exhaust Temperature Trend
![Exhaust Temperature Trend](exhaust_temp_trend.png)

### Vibration Over Time
![Vibration Trend](vibration_trend.png)

### Oil Pressure Decline
![Oil Pressure Trend](oil_pressure_trend.png)

### Forecasted Exhaust Temperature
![Temperature Forecast](temperature_forecast.png)

---

## 💡 Insights

- **Exhaust temperature** and **vibration** both increase as the engine operates over more cycles — a key sign of wear.  
- **Oil pressure** declines steadily, supporting maintenance scheduling before performance thresholds are reached.  
- The **predictive model** demonstrates how aircraft engineers can anticipate potential issues rather than react to them.

---

## 📂 Project Structure


---

## 👨‍💻 Author

**Baraka Mitigoa**  
Aeronautical Engineer | MSc Computing & Information Systems (Data Science)  
Passionate about merging **aviation engineering and data-driven decision-making** for smarter maintenance solutions.

[GitHub: @bmitigoa](https://github.com/bmitigoa)  
[LinkedIn: Baraka Mitigoa](https://www.linkedin.com/in/baraka-mitigoa)

---

## 🏁 How to Run

To reproduce this analysis:

```r
# 1. Open aircraft_engine_analysis.R in RStudio
# 2. Install required packages if missing:
# install.packages(c("tidyverse", "ggplot2", "dplyr", "lubridate", "forecast"))
# 3. Run all code blocks (Ctrl + Shift + Enter)
# 4. View plots in the "Plots" tab and generated files in your working directory
