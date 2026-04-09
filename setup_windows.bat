@echo off
REM ═══════════════════════════════════════════════════════
REM  StockAI — Windows Setup Script
REM  Double-click this file or run from Command Prompt
REM ═══════════════════════════════════════════════════════

echo.
echo  ╔══════════════════════════════════════╗
echo  ║    StockAI Windows Setup             ║
echo  ╚══════════════════════════════════════╝
echo.

REM Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo  [ERROR] Python not found. Install Python 3.10-3.12 from python.org
    pause
    exit /b 1
)

echo  [1/4] Creating virtual environment...
python -m venv venv

echo  [2/4] Activating virtual environment...
call venv\Scripts\activate.bat

echo  [3/4] Installing dependencies...
pip install --upgrade pip
pip install -r requirements.txt

echo  [4/4] Running database migrations...
python manage.py migrate

echo.
echo  ╔══════════════════════════════════════╗
echo  ║  Done! To start the server:           ║
echo  ║                                       ║
echo  ║    venv\Scripts\activate              ║
echo  ║    python manage.py runserver         ║
echo  ║                                       ║
echo  ║  Then open: http://127.0.0.1:8000     ║
echo  ╚══════════════════════════════════════╝
echo.
pause
