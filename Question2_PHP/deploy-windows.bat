@echo off
setlocal enabledelayedexpansion

echo ==============================================
echo   PHP CRUD Application - Windows Deployment
echo ==============================================

REM --------------------------
REM 1. Locate PHP
REM --------------------------
set PHP_PATH=

for %%p in (
    "C:\xampp\php\php.exe"
    "C:\XAMPP\php\php.exe"
    "%ProgramFiles%\xampp\php\php.exe"
    "%ProgramFiles(x86)%\xampp\php\php.exe"
) do (
    if exist %%p (
        set PHP_PATH=%%~dpp
    )
)

if defined PHP_PATH (
    echo [INFO] Found PHP at: %PHP_PATH%
    set "PATH=%PHP_PATH%;%PATH%"
)

where php >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] PHP not found on system!
    echo Install XAMPP or add PHP to PATH.
    pause
    exit /b 1
)

echo [OK] PHP Version:
php --version
echo.

REM --------------------------
REM 2. Check for PostgreSQL
REM --------------------------
where psql >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [WARNING] PostgreSQL not found!
    echo Download: https://www.postgresql.org/download/windows/
    echo Continuing without DB setup...
    set PG_AVAILABLE=0
) else (
    set PG_AVAILABLE=1
)

REM --------------------------
REM 3. Create Application Directory
REM --------------------------
set APP_DIR=C:\php_app_lab2

echo [INFO] Setting up directory: %APP_DIR%
if not exist "%APP_DIR%" mkdir "%APP_DIR%" || (
    echo [ERROR] Cannot create directory!
    pause
    exit /b 1
)

REM --------------------------
REM 4. Copy project files safely
REM --------------------------
echo [INFO] Copying project files...

REM exclude batch + shell deploy files
echo deploy-windows.bat>"%temp%\exclude.txt"
echo deploy-linux.sh>>"%temp%\exclude.txt"

xcopy "%~dp0*" "%APP_DIR%\" /E /I /Y /EXCLUDE:%temp%\exclude.txt >nul

if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] File copy failed.
    pause
    exit /b 1
)

echo [OK] Files copied successfully.

cd /d "%APP_DIR%" || (
    echo [ERROR] Could not enter app directory!
    pause
    exit /b 1
)

REM --------------------------
REM 5. Create .env only if missing
REM --------------------------
if not exist ".env" (
    echo [INFO] Creating .env file...
    (
        echo DB_HOST=localhost
        echo DB_PORT=5432
        echo DB_NAME=phpapp
        echo DB_USER=phpuser
        echo DB_PASS=phppass123
    ) > .env
) else (
    echo [INFO] .env already exists — not overwriting.
)

REM --------------------------
REM 6. Database Setup (Safe)
REM --------------------------
if %PG_AVAILABLE%==1 (
    echo [INFO] Setting up PostgreSQL database...

    echo Creating DB if not exists...
    psql -U postgres -tc "SELECT 1 FROM pg_database WHERE datname='phpapp'" | find "1" >nul
    if %ERRORLEVEL% NEQ 0 (
        psql -U postgres -c "CREATE DATABASE phpapp;"
    ) else (
        echo [INFO] Database already exists, skipping.
    )

    echo Creating user if not exists...
    psql -U postgres -tc "SELECT 1 FROM pg_roles WHERE rolname='phpuser'" | find "1" >nul
    if %ERRORLEVEL% NEQ 0 (
        psql -U postgres -c "CREATE USER phpuser WITH PASSWORD 'phppass123';"
    ) else (
        echo [INFO] User already exists, skipping.
    )

    psql -U postgres -c "GRANT ALL PRIVILEGES ON DATABASE phpapp TO phpuser;" >nul 2>&1
) else (
    echo [SKIPPED] PostgreSQL not installed.
)

echo.
echo ==============================================
echo   Deployment completed successfully! ✅
echo ==============================================

echo.
echo Run the project with:
echo     php -S localhost:8000
echo.
echo Open in browser:
echo     http://localhost:8000
echo.

REM Do NOT auto-start server (blocks script)
echo [INFO] Server not started automatically to avoid blocking script.
echo You can start it manually when ready.

pause
exit /b 0
