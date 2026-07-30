@echo off
echo === Starting ORION-FACTORY Backend ^& 3D Simulation ===
call venv\Scripts\activate.bat
set PYTHONPATH=.

echo Launching FastAPI WebSockets Server (Port 8000)...
python app\main.py
