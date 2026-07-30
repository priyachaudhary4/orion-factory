@echo off
echo === Starting ORION-FACTORY React Dashboard (Port 3000) ===
cd frontend
set DISABLE_ESLINT_PLUGIN=true
npm start
