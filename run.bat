@echo off
echo === Starting ORION-FACTORY Demo Ecosystem ===

call venv\Scripts\activate.bat
set PYTHONPATH=.

echo Launching React Dashboard (Port 3000)...
start "React Dashboard" cmd /c "cd frontend && set DISABLE_ESLINT_PLUGIN=true && npm start"

timeout /t 2 /nobreak >nul

echo Launching Native 3D MuJoCo Window ^& Backend (Port 8000)...
python app\main.py
