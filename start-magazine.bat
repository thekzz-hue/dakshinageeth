@echo off
cd /d "%~dp0"
echo Starting Agam Digital Magazine local server...
start "Agam Magazine Server" /D "%~dp0" cmd /k "py -m http.server 8000 || python -m http.server 8000"
timeout /t 2 /nobreak >nul
start "" http://localhost:8000
echo.
echo Keep the Agam Magazine Server window open while reading.
