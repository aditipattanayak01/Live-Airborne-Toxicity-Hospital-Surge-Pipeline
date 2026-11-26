"""
======================================================================================
PROJECT 4: Automated Urban Airborne Toxic Stress Index (ATSI) & Hospital Surge Pipeline
AUTHOR: Aditi Pattanayak (Data & Business Analyst)
DOMAIN: Environmental Toxicology & Healthcare Operations
DATA SOURCE: Open-Meteo Global Air Quality Live IoT Sensor API (Zero Manual Input)
======================================================================================
"""

import requests
import pandas as pd
import json
from datetime import datetime

# 1. API Configuration (Bengaluru Coordinates)
CITY = "Bengaluru"
LATITUDE = 12.9716
LONGITUDE = 77.5946
API_URL = (
    f"https://air-quality-api.open-meteo.com/v1/air-quality?"
    f"latitude={LATITUDE}&longitude={LONGITUDE}&"
    f"hourly=pm10,pm2_5,carbon_monoxide,nitrogen_dioxide,ozone&"
    f"timezone=Asia%2FKolkata"
)

def fetch_live_environmental_stream():
    print(f"Connecting to live IoT atmospheric sensors for {CITY}...")
    response = requests.get(API_URL, timeout=10)
    
    if response.status_code != 200:
        raise Exception(f"API Connection Failed: Status Code {response.status_code}")
    
    payload = response.json()
    hourly_data = payload.get("hourly", {})
    
    df = pd.DataFrame({
        "recorded_timestamp": hourly_data.get("time", []),
        "pm2_5_ugm3": hourly_data.get("pm2_5", []),
        "pm10_ugm3": hourly_data.get("pm10", []),
        "nitrogen_dioxide_ugm3": hourly_data.get("nitrogen_dioxide", []),
        "carbon_monoxide_ugm3": hourly_data.get("carbon_monoxide", []),
        "ozone_ugm3": hourly_data.get("ozone", [])
    })
    
    df["city"] = CITY
    df["latitude"] = LATITUDE
    df["longitude"] = LONGITUDE
    
    # 2. Biological Weighting: Airborne Toxic Stress Index (ATSI 0-100)
    # PM2.5 (40%), NO2 (30%), O3 (20%), CO (10%)
    pm25_norm = (df["pm2_5_ugm3"] / 120.0).clip(upper=1.0) * 100.0
    no2_norm = (df["nitrogen_dioxide_ugm3"] / 100.0).clip(upper=1.0) * 100.0
    o3_norm = (df["ozone_ugm3"] / 120.0).clip(upper=1.0) * 100.0
    co_norm = (df["carbon_monoxide_ugm3"] / 1500.0).clip(upper=1.0) * 100.0
    
    df["toxic_stress_index_atsi"] = (
        (pm25_norm * 0.40) + (no2_norm * 0.30) + (o3_norm * 0.20) + (co_norm * 0.10)
    ).round(1)
    
    # 3. Clinical & Hospital Risk Stratification
    conditions = [
        (df["toxic_stress_index_atsi"] >= 75.0),
        (df["toxic_stress_index_atsi"] >= 55.0),
        (df["toxic_stress_index_atsi"] >= 35.0)
    ]
    
    toxicity_labels = [
        "Alveolar Toxic (Severe)",
        "Elevated Respiratory Distress",
        "Mild Irritation"
    ]
    hospital_surge = [
        "Critical Surge Expected (+45% ER Influx)",
        "Moderate Surge Expected (+20-30% ER Influx)",
        "Normal Influx Baseline"
    ]
    
    df["toxicity_level"] = np.select(conditions, toxicity_labels, default="Optimal / Safe")
    df["hospital_er_surge_risk"] = np.select(conditions, hospital_surge, default="Low Risk Influx")
    
    # 4. Save to live feed
    output_path = "d:/JOB/Live_Airborne_Toxicity_Pipeline/data/live_bengaluru_toxicity_feed.csv"
    df.to_csv(output_path, index=False)
    print(f"Successfully streamed {len(df)} live records to {output_path}!")
    return df

if __name__ == "__main__":
    import numpy as np
    fetch_live_environmental_stream()
