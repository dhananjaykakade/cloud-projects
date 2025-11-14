@echo off
setlocal enabledelayedexpansion

echo ================================================
echo        Flask Todo App - Windows Deployment
echo ================================================

REM ------------------------------------------------
REM 1. Check Python
REM ------------------------------------------------
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python is NOT installed or not in PATH!
    echo Install Python 3.8+ from https://www.python.org/downloads/
    pause
    exit /b 1
)

for /f "tokens=2 delims== " %%v in ('python - <<EOF
import sys
print(sys.version_info.major, sys.version_info.minor)
EOF
') do set PY_VER=%%v

echo Python detected: %PY_VER%
echo.


REM ------------------------------------------------
REM 2. Check Project Structure
REM ------------------------------------------------
if not exist requirements.txt (
    echo [ERROR] requirements.txt not found!
    echo Run this script INSIDE your Flask project directory.
    pause
    exit /b 1
)

if not exist app.py (
    echo [WARNING] app.py not found, looking for run.py...
    if not exist run.py (
        echo [ERROR] No valid Flask entry file found (app.py/run.py)
        pause
        exit /b 1
    )
)


REM ------------------------------------------------
REM 3. Check PostgreSQL (optional)
REM ------------------------------------------------
psql --version >nul 2>&1
if errorlevel 1 (
    echo [WARNING] PostgreSQL not found. Skipping DB verification.
) else (
    echo PostgreSQL detected.
)


REM ------------------------------------------------
REM 4. Create virtual environment
REM ------------------------------------------------
if not exist venv (
    echo Creating virtual environment...
    python -m venv venv
    if errorlevel 1 (
        echo [ERROR] Failed to create virtual environment.
        pause
        exit /b 1
    )
)
echo venv OK.


REM ------------------------------------------------
REM 5. Activate virtual environment
REM ------------------------------------------------
if exist venv\Scripts\activate (
    call venv\Scripts\activate
) else (
    echo [ERROR] Could not activate virtual environment!
    pause
    exit /b 1
)


REM ------------------------------------------------
REM 6. Install dependencies
REM ------------------------------------------------
echo Installing dependencies...
pip install --upgrade pip >nul
pip install -r requirements.txt
if errorlevel 1 (
    echo [ERROR] Failed to install dependencies.
    pause
    exit /b 1
)


REM ------------------------------------------------
REM 7. Setup .env safely
REM ------------------------------------------------
if not exist .env (
    echo Creating .env file...

    if exist .env.example (
        copy /Y .env.example .env >nul
    ) else (
        (
            echo FLASK_ENV=development
            echo SECRET_KEY=tempsecretkey
            echo DATABASE_URL=sqlite:///todo.db
        )> .env
    )

    echo Configure .env if needed.
)
echo .env OK.


REM ------------------------------------------------
REM 8. Create local SQLite/Postgres tables
REM ------------------------------------------------
echo Initializing database tables...
python - <<EOF
print("Trying to import database...")
try:
    from app import db
    db.create_all()
    print("Database created successfully!")
except Exception as e:
    print("Database creation failed:", e)
    print("Fix DB settings inside .env and re-run script.")
EOF


REM ------------------------------------------------
REM 9. Start Flask safely
REM ------------------------------------------------
echo.
echo ================================================
echo Flask server starting on http://localhost:5000
echo Press CTRL + C to stop
echo ================================================
echo.

python app.py
pause
exit /b 0
