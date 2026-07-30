@echo off
taskkill /F /IM python.exe /T 2>nul
taskkill /F /IM node.exe /T 2>nul

timeout /t 1 /nobreak >nul
call run.bat > output.log 2>&1
