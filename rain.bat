@echo off
REM rain.bat — runs main.py using the project's .venv python if present
cd /d "%~dp0"
if exist ".venv\Scripts\python.exe" (
  .venv\Scripts\python.exe main.py
) else (
  echo .venv not found, falling back to system python
  python main.py
)
pause
