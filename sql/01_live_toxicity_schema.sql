-- ========================================================================================
-- PROJECT 4: Automated Urban Airborne Toxic Stress Index (ATSI) & Hospital Surge Pipeline
-- FILE: 01_live_toxicity_schema.sql
-- DESCRIPTION: Live IoT environmental database schema for time-series toxicity monitoring.
-- ========================================================================================

CREATE DATABASE IF NOT EXISTS environmental_health_db;
USE environmental_health_db;

DROP TABLE IF EXISTS live_urban_toxicity_logs;

CREATE TABLE live_urban_toxicity_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    recorded_timestamp DATETIME NOT NULL,
    city VARCHAR(50) NOT NULL,
    latitude DECIMAL(7, 4) NOT NULL,
    longitude DECIMAL(7, 4) NOT NULL,
    pm2_5_ugm3 DECIMAL(6, 2) NOT NULL,
    pm10_ugm3 DECIMAL(6, 2) NOT NULL,
    nitrogen_dioxide_ugm3 DECIMAL(6, 2) NOT NULL,
    carbon_monoxide_ugm3 DECIMAL(7, 2) NOT NULL,
    ozone_ugm3 DECIMAL(6, 2) NOT NULL,
    toxic_stress_index_atsi DECIMAL(4, 1) NOT NULL,
    toxicity_level VARCHAR(40) NOT NULL,
    hospital_er_surge_risk VARCHAR(60) NOT NULL,
    recommended_clinical_alert VARCHAR(100) NOT NULL
);

CREATE INDEX idx_toxicity_timestamp ON live_urban_toxicity_logs(recorded_timestamp);
CREATE INDEX idx_atsi_score ON live_urban_toxicity_logs(toxic_stress_index_atsi);
CREATE INDEX idx_city ON live_urban_toxicity_logs(city);

SELECT 'Live Environmental Health Database Initialized Successfully!' AS Status;
