@echo off
setlocal enabledelayedexpansion

echo ================================================
echo   Django CRUD Application - Windows Deployment
echo ================================================

REM -----------------------------------------------
REM 1. Check Python
REM -----------------------------------------------
where python >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Python not installed!
    echo Install from: https://www.python.org/downloads/
    pause
    exit /b 1
)

echo [INFO] Python Version:
python --version
echo.

REM Check pip
where pip >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] pip missing! Python installation broken.
    pause
    exit /b 1
)

REM -----------------------------------------------
REM 2. Check PostgreSQL
REM -----------------------------------------------
where psql >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [WARNING] PostgreSQL not found in PATH.
    echo Install from: https://www.postgresql.org/download/windows/
    echo Or manually ensure psql works.
)
echo.

REM -----------------------------------------------
REM 3. Prepare project directory
REM -----------------------------------------------
set APP_DIR=C:\python_lab3

if "%~dp0"=="%APP_DIR%\" (
    echo [INFO] Script already inside target directory. Skipping copy.
) else (
    echo [INFO] Copying project files to %APP_DIR% ...
    if not exist "%APP_DIR%" mkdir "%APP_DIR%"

    REM Exclude file
    set EXFILE=%TEMP%\django_exclude.txt
    (
        echo deploy-windows.bat
        echo deploy-linux.sh
        echo *.log
    ) > "%EXFILE%"

    xcopy "%~dp0*" "%APP_DIR%\" /E /I /Y /EXCLUDE:"%EXFILE%" >nul
)

cd /d "%APP_DIR%"

REM -----------------------------------------------
REM 4. Validate Django structure
REM -----------------------------------------------
if not exist manage.py (
    echo [ERROR] manage.py not found! Invalid Django project.
    pause
    exit /b 1
)

REM -----------------------------------------------
REM 5. Virtual environment
REM -----------------------------------------------
echo [INFO] Creating virtual environment...
python -m venv venv

if exist venv\Scripts\activate.bat (
    call venv\Scripts\activate.bat
) else (
    call venv\Scripts\activate
)

python -m pip install --upgrade pip setuptools wheel

REM -----------------------------------------------
REM 6. Install requirements
REM -----------------------------------------------
if exist requirements.txt (
    echo [INFO] Installing dependencies...
    pip install -r requirements.txt
) else (
    echo [WARNING] requirements.txt not found. Skipping.
)

REM -----------------------------------------------
REM 7. Create .env safely
REM -----------------------------------------------
if not exist .env (
    if exist .env.example (
        copy .env.example .env >nul
    ) else (
        (
            echo DB_NAME=djangoapp
            echo DB_USER=djangouser
            echo DB_PASSWORD=djangopass123
            echo DB_HOST=localhost
            echo DB_PORT=5432
            echo SECRET_KEY=exam_secret_key_123
            echo DEBUG=True
        ) > .env
    )
    echo [INFO] .env file created.
) else (
    echo [INFO] .env already exists.
)

REM -----------------------------------------------
REM 8. Database setup
REM -----------------------------------------------
echo [INFO] Creating PostgreSQL database (if possible)...

psql -U postgres -c "CREATE DATABASE djangoapp;" 2>nul
psql -U postgres -c "CREATE USER djangouser WITH PASSWORD 'djangopass123';" 2>nul
psql -U postgres -c "GRANT ALL PRIVILEGES ON DATABASE djangoapp TO djangouser;" 2>nul

echo [INFO] Database setup complete.
echo.

REM -----------------------------------------------
REM 9. Migrations
REM -----------------------------------------------
echo [INFO] Applying migrations...
python manage.py makemigrations
python manage.py migrate

echo [INFO] Collecting static files...
python manage.py collectstatic --noinput 2>nul

REM -----------------------------------------------
REM 10. Start server
REM -----------------------------------------------
echo.
echo ================================================
echo   Deployment completed successfully! 🎉
echo ================================================
echo.
echo Run the server manually using:
echo   venv\Scripts\activate
echo   python manage.py runserver 0.0.0.0:8000
echo.
echo Application URL: http://localhost:8000
echo Admin Panel: http://localhost:8000/admin
echo.

echo Starting Django server now...
python manage.py runserver 0.0.0.0:8000

pause
