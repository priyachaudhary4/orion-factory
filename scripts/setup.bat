@echo off
echo === Setting up ORION-FACTORY environment ===
python -m venv venv
call venv\Scripts\activate.bat
pip install -r requirements.txt

echo === Setting up Frontend ===
cd frontend
call npm install
cd ..

echo === Setup complete! ===
