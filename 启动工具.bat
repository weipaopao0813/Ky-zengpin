@echo off
cd /d "%~dp0"
if not exist "runtime\python\pythonw.exe" (
  echo Runtime missing: runtime\python\pythonw.exe
  pause
  exit /b 1
)
start "" "runtime\python\pythonw.exe" "app\main.pyw"
