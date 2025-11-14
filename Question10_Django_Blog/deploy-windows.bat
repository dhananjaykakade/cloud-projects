@echo off
echo ========================================
echo Django Blog - Windows Deployment
echo ========================================

REM Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed!
    pause
    exit /b 1
)

REM Check PostgreSQL
psql --version >nul 2>&1
if errorlevel 1 (
    echo WARNING: PostgreSQL not found
)

REM Create virtual environment
if not exist venv (
    echo Creating virtual environment...
    python -m venv venv
)

call venv\Scripts\activate

REM Install dependencies
echo.
echo Installing dependencies...
pip install -r requirements.txt

REM Setup environment
if not exist .env (
    echo.
    copy .env.example .env
    echo Please edit .env with your credentials
    pause
)

REM Run migrations
echo.
echo Running migrations...
python manage.py makemigrations
python manage.py migrate

REM Create superuser
echo.
echo Create admin user:
python manage.py createsuperuser

REM Collect static files
python manage.py collectstatic --noinput

REM Start server
echo.
echo ========================================
echo Starting Django on http://localhost:8000
echo Admin: http://localhost:8000/admin
echo ========================================
python manage.py runserver

pause
