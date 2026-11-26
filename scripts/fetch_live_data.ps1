$apiUrl = "https://air-quality-api.open-meteo.com/v1/air-quality?latitude=12.9716&longitude=77.5946&current=pm10,pm2_5,carbon_monoxide,nitrogen_dioxide,ozone,uv_index&hourly=pm10,pm2_5,carbon_monoxide,nitrogen_dioxide,ozone&timezone=Asia%2FKolkata"
$outputPath = "d:\JOB\Live_Airborne_Toxicity_Pipeline\data\live_bengaluru_toxicity_feed.csv"

Write-Host "Connecting to Open-Meteo Live Air Quality Sensor API for Bengaluru..." -ForegroundColor Cyan
$response = Invoke-RestMethod -Uri $apiUrl -Method Get

$hourlyTimes = $response.hourly.time
$pm10List = $response.hourly.pm10
$pm25List = $response.hourly.pm2_5
$coList = $response.hourly.carbon_monoxide
$no2List = $response.hourly.nitrogen_dioxide
$o3List = $response.hourly.ozone

$sb = [System.Text.StringBuilder]::new()
[void]$sb.AppendLine("recorded_timestamp,city,latitude,longitude,pm2_5_ugm3,pm10_ugm3,nitrogen_dioxide_ugm3,carbon_monoxide_ugm3,ozone_ugm3,toxic_stress_index_atsi,toxicity_level,hospital_er_surge_risk,recommended_clinical_alert")

for ($i = 0; $i -lt $hourlyTimes.Count; $i++) {
    $timeStr = $hourlyTimes[$i]
    
    $pm25Val = $pm25List[$i]
    if ($null -eq $pm25Val) { $pm25 = 35.0 } else { $pm25 = [double]$pm25Val }
    
    $pm10Val = $pm10List[$i]
    if ($null -eq $pm10Val) { $pm10 = 45.0 } else { $pm10 = [double]$pm10Val }
    
    $no2Val = $no2List[$i]
    if ($null -eq $no2Val) { $no2 = 25.0 } else { $no2 = [double]$no2Val }
    
    $coVal = $coList[$i]
    if ($null -eq $coVal) { $co = 400.0 } else { $co = [double]$coVal }
    
    $o3Val = $o3List[$i]
    if ($null -eq $o3Val) { $o3 = 30.0 } else { $o3 = [double]$o3Val }
    
    # Calculate Airborne Toxic Stress Index (ATSI - 0 to 100)
    # Biological weighting based on alveolar penetration: PM2.5 (40%), NO2 (30%), O3 (20%), CO (10%)
    $pm25Norm = [Math]::Min(100.0, ($pm25 / 120.0) * 100.0)
    $no2Norm = [Math]::Min(100.0, ($no2 / 100.0) * 100.0)
    $o3Norm = [Math]::Min(100.0, ($o3 / 120.0) * 100.0)
    $coNorm = [Math]::Min(100.0, ($co / 1500.0) * 100.0)
    
    $atsi = [Math]::Round(($pm25Norm * 0.40) + ($no2Norm * 0.30) + ($o3Norm * 0.20) + ($coNorm * 0.10), 1)
    
    # Toxicity Classification & Hospital Risk
    if ($atsi -ge 75.0) {
        $level = "Alveolar Toxic (Severe)"
        $risk = "Critical Surge Expected (+45% ER Influx)"
        $alert = "Trigger Emergency Bronchodilator & Oxygen Stocking Protocol"
    } elseif ($atsi -ge 55.0) {
        $level = "Elevated Respiratory Distress"
        $risk = "Moderate Surge Expected (+20-30% ER Influx)"
        $alert = "Alert Pulmonology On-Call Staff & Chronic Clinic Triage"
    } elseif ($atsi -ge 35.0) {
        $level = "Mild Irritation"
        $risk = "Normal Influx Baseline"
        $alert = "Routine Outpatient Monitoring"
    } else {
        $level = "Optimal / Safe"
        $risk = "Low Risk Influx"
        $alert = "Standard Operations"
    }
    
    $line = "$timeStr,Bengaluru,12.9716,77.5946,$pm25,$pm10,$no2,$co,$o3,$atsi,$level,$risk,$alert"
    [void]$sb.AppendLine($line)
}

[System.IO.File]::WriteAllText($outputPath, $sb.ToString())
Write-Host "LIVE DATA STREAM CAPTURED SUCCESSFULLY!" -ForegroundColor Green
Write-Host "Total Live Hourly Records: $($hourlyTimes.Count)" -ForegroundColor Green
Write-Host "Saved to: $outputPath" -ForegroundColor Green
