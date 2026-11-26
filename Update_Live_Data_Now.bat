@echo off
echo ========================================================
echo  FETCHING LIVE ENVIRONMENTAL SENSORS FROM OPEN-METEO...
echo ========================================================
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\fetch_live_data.ps1"
echo.
echo [DONE] Fresh live data saved! Now go to Power BI and click 'Refresh'!
echo ========================================================
pause
