# 🌿 Automated Urban Airborne Toxic Stress Index (ATSI) & Hospital Respiratory Surge Early-Warning Pipeline

## 📌 Executive Summary
Urban atmospheric pollution has traditionally been reported as generic Air Quality Index (AQI) metrics that obscure direct clinical etiology. This project engineers an automated, real-time end-to-end data pipeline streaming live IoT sensor feeds across Bengaluru via the **Open-Meteo Air Quality REST API**.

By synthesizing environmental toxicology principles with clinical risk modeling, the pipeline computes a novel **Airborne Toxic Stress Index (ATSI)** that quantifies alveolar tissue exposure and models **Hospital Emergency Room (ER) respiratory surge probabilities** 24 to 48 hours in advance—enabling preemptive clinical staffing and resource allocation.

---

## 📊 Live Power BI Surveillance Dashboard
![Live Airborne Toxicity Dashboard](power_bi/dashboard_preview.jpg)

---

## 🛠️ Technology Stack & Architecture
* **Data Ingestion & Pipeline Orchestration:** PowerShell Automated Scheduler / Python (`requests`, `pandas`, `numpy`)
* **Live IoT Data Source:** Open-Meteo Global Atmospheric Sensor REST API (PM2.5, PM10, NO2, CO, O3)
* **Relational Database:** MySQL 8.0 (`environmental_health_db.live_urban_toxicity_logs`)
* **Surveillance Analytics & BI:** Microsoft Power BI Desktop (DAX time-series monitoring, dynamic threshold alerting)

```
[Live Open-Meteo IoT API] 
          │ (Automated HTTP GET / JSON)
          ▼
[Python / PowerShell Pipeline] ───► Feature Engineering: ATSI & Clinical Surge Risk
          │
          ├───► [MySQL 8.0 Database (Historical Logs)]
          │
          └───► [Power BI Surveillance Dashboard] ───► Real-Time ER Surge Early-Warning
```

---

## 🔬 Domain Innovation: Airborne Toxic Stress Index (ATSI)
Unlike standard AQI which only highlights the single highest pollutant, ATSI models multi-pollutant biological synergy:
$$\text{ATSI} = 0.40 \times \text{PM}_{2.5} + 0.30 \times \text{NO}_2 + 0.20 \times \text{O}_3 + 0.10 \times \text{CO}$$

* **PM2.5 (40% Weight):** Microscopic particulates penetrate deep alveolar capillary barriers, driving acute systemic inflammation.
* **NO2 (30% Weight):** Primary vehicle exhaust combustion byproduct inducing bronchospasm and exacerbating COPD/asthma.
* **O3 (20% Weight):** Photochemical tropospheric oxidant damaging airway epithelial lining during afternoon peak solar radiation.
* **CO (10% Weight):** Binds to hemoglobin forming carboxyhemoglobin, reducing cellular oxygenation.

### Clinical Surge Stratification:
| ATSI Range | Alveolar Toxicity Classification | Hospital ER Surge Probability | Clinical Action / Protocol |
| :--- | :--- | :--- | :--- |
| **0 – 34.9** | Optimal / Safe Air Quality | Low Risk Influx | Routine Outpatient Monitoring |
| **35.0 – 54.9** | Mild Bronchial Irritation | Normal Influx Baseline | Standard Pulmonology Staffing |
| **55.0 – 74.9** | Elevated Respiratory Distress | Moderate Surge (+20% to 30% Influx) | Preemptive Bronchodilator & Oxygen Staging |
| **75.0 – 100** | Alveolar Toxic (Severe Hazard) | Critical Surge (+45% Influx) | Activate ER Pulmonology Surge Protocol |

---

## 📂 Repository Structure
```
Live_Airborne_Toxicity_Pipeline/
├── data/
│   └── live_bengaluru_toxicity_feed.csv    # Live automated time-series feed
├── power_bi/
│   ├── LIVE_DASHBOARD_GUIDE.md             # Visual layout & DAX formulas
│   └── Live_Toxicity_Hospital_Surge_Dashboard.pbix # Interactive surveillance report
├── scripts/
│   ├── fetch_live_data.ps1                 # Automated live API stream fetcher (PowerShell)
│   └── live_toxicity_pipeline.py           # Python data cleaning & biological index model
├── sql/
│   └── 01_live_toxicity_schema.sql         # Relational database schema & indexing
└── README.md                               # Project documentation
```

---

## 🚀 How to Run the Live Pipeline
1. **Fetch Fresh Sensor Feeds:**
   Run PowerShell script:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\fetch_live_data.ps1
   ```
2. **Database Initialization:**
   Execute `sql/01_live_toxicity_schema.sql` in MySQL Workbench.
3. **Launch Surveillance Dashboard:**
   Open `power_bi/Live_Toxicity_Hospital_Surge_Dashboard.pbix` and hit **Refresh** to stream the latest live atmospheric telemetry.

---
**Author:** Aditi Pattanayak  
*B.Sc. Zoology | MBA Business Analytics & Marketing*
