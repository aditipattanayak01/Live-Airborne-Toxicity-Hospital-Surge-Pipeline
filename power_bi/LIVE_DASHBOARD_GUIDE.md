# 🌿 Live Urban Air Toxicity & Hospital Surge Dashboard Guide

**Project:** Automated Urban Airborne Toxic Stress Index (ATSI) & Hospital Surge Pipeline  
**Target:** 1-Page Real-Time Environmental Health & Hospital Risk Suite  
**Data Source:** Open-Meteo Live IoT Air Quality Sensor Stream (100% Automated, Zero Manual Input)  

---

## 1. Connecting Data in Power BI Desktop
1. Click **Get Data** ➔ **Text/CSV**.
2. Select: `d:\JOB\Live_Airborne_Toxicity_Pipeline\data\live_bengaluru_toxicity_feed.csv`
3. Click **Load**!

*(Note: Whenever you want to fetch fresh live data, simply click the PowerShell fetch script or click Refresh in Power BI!).*

---

## 2. Power BI DAX Measures (Copy & Paste)

### Measure 1: Current Toxic Stress Index (ATSI)
```dax
Current ATSI Score = AVERAGE(live_bengaluru_toxicity_feed[toxic_stress_index_atsi])
```

### Measure 2: Average PM2.5 Fine Particulate Level
```dax
Avg PM2.5 = AVERAGE(live_bengaluru_toxicity_feed[pm2_5_ugm3])
```

### Measure 3: Average Nitrogen Dioxide Level (Traffic Exhaust)
```dax
Avg NO2 = AVERAGE(live_bengaluru_toxicity_feed[nitrogen_dioxide_ugm3])
```

---

## 3. Recommended 1-Page Live Dashboard Layout

### 📌 Top Row: Live Environmental Health Cards
1. **Current Toxic Stress Index (ATSI)** (e.g., `50.5` - Target safe threshold is <35)
2. **Current PM2.5 Fine Dust Level** (e.g., `57.6 μg/m³` - Red alert if >60)
3. **Current Nitrogen Dioxide (NO2)** (e.g., `60.6 μg/m³`)
4. **Hospital ER Surge Status Card** (e.g., `"Normal Influx Baseline"`)

---

### 📌 Middle Row: Time-Series Toxic Pollutant Trends
* **Visual 1 (Left - 60% width): Hourly Multi-Pollutant Trend**
  * **Chart Type:** Line Chart
  * **X-Axis:** `recorded_timestamp`
  * **Y-Axis:** `pm2_5_ugm3`, `nitrogen_dioxide_ugm3`, `ozone_ugm3`
  * **Insight:** Shows diurnal peaks: Morning and evening vehicular NO2 spikes vs mid-day ozone spikes!

* **Visual 2 (Right - 40% width): Toxicity Level Classification**
  * **Chart Type:** Donut Chart
  * **Legend:** `toxicity_level`
  * **Values:** `Count of recorded_timestamp`
