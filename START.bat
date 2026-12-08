@echo off
cd /d "%~dp0"
if not exist .env copy .env.example .env >nul
set "PY=python"
where python >nul 2>&1
if errorlevel 1 set "PY=py"
if not exist .venv\Scripts\python.exe (
  %PY% -m venv .venv
  if errorlevel 1 goto fail
)
.venv\Scripts\python.exe -m pip install -r requirements.txt
if errorlevel 1 goto fail
.venv\Scripts\python.exe -m playwright install chromium
if errorlevel 1 goto fail
.venv\Scripts\python.exe app.py
if errorlevel 1 goto fail
exit /b
:fail
echo Setup failed. Install Python or check the error above.
pause
