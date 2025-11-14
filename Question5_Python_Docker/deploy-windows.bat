@echo off
setlocal enabledelayedexpansion

echo ================================================
echo        FastAPI Docker - Windows Deployment
echo ================================================

REM ===============================================
REM 1. CHECK DOCKER INSTALLATION
REM ===============================================
docker --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Docker is NOT installed!
    echo Install Docker Desktop from:
    echo https://www.docker.com/products/docker-desktop
    pause
    exit /b 1
)

echo Docker found!


REM ===============================================
REM 2. CHECK IF DOCKER IS RUNNING
REM ===============================================
docker ps >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Docker is installed but NOT running!
    echo Start Docker Desktop first.
    pause
    exit /b 1
)

echo Docker is running!


REM ===============================================
REM 3. CHECK COMPOSE COMMAND (V1/V2)
REM ===============================================
set COMPOSE_CMD=

docker-compose --version >nul 2>&1
if not errorlevel 1 (
    set COMPOSE_CMD=docker-compose
)

if "%COMPOSE_CMD%"=="" (
    docker compose version >nul 2>&1
    if not errorlevel 1 (
        set COMPOSE_CMD=docker compose
    )
)

if "%COMPOSE_CMD%"=="" (
    echo [ERROR] Docker Compose not found!
    echo Update Docker Desktop OR install compose plugin.
    pause
    exit /b 1
)

echo Using Compose: %COMPOSE_CMD%
echo.


REM ===============================================
REM 4. CHECK docker-compose.yml EXISTS
REM ===============================================
if not exist docker-compose.yml (
    echo [ERROR] docker-compose.yml NOT found!
    echo Run this script INSIDE your FastAPI project folder.
    pause
    exit /b 1
)


REM ===============================================
REM 5. CREATE .env IF MISSING
REM ===============================================
if not exist .env (
    if exist .env.example (
        echo Creating .env file...
        copy /Y .env.example .env >nul
    ) else (
        echo [WARNING] .env.example not found.
        echo Creating default .env...
        echo APP_ENV=development> .env
        echo DATABASE_URL=sqlite:///app.db>> .env
    )
)

echo .env ready!
echo.


REM ===============================================
REM 6. BUILD CONTAINERS
REM ===============================================
echo Building Docker images...
%COMPOSE_CMD% build
if errorlevel 1 (
    echo [ERROR] Build failed! Check your Dockerfile.
    pause
    exit /b 1
)


REM ===============================================
REM 7. START CONTAINERS
REM ===============================================
echo Starting containers...
%COMPOSE_CMD% up -d

if errorlevel 1 (
    echo [ERROR] Failed to start containers!
    pause
    exit /b 1
)

echo Waiting for services to start...
timeout /t 8 /nobreak >nul


REM ===============================================
REM 8. CHECK IF ANY CONTAINER EXITED (CRASHED)
REM ===============================================
%COMPOSE_CMD% ps | find "Exit" >nul
if not errorlevel 1 (
    echo [ERROR] A container has crashed!
    echo Showing last 40 log lines:
    %COMPOSE_CMD% logs --tail=40
    pause
    exit /b 1
)


REM ===============================================
REM 9. API HEALTH CHECK
REM ===============================================
echo Checking API health endpoint...
curl -s http://localhost:8000/health > health.txt

if not exist health.txt (
    echo [ERROR] Health check failed: No response!
    pause
    exit /b 1
)

findstr /C:"status" health.txt >nul
if errorlevel 1 (
    echo [ERROR] Unexpected health response:
    type health.txt
    pause
    exit /b 1
)

del health.txt


REM ===============================================
REM SUCCESS
REM ===============================================
echo.
echo ================================================
echo FastAPI Application is RUNNING SUCCESSFULLY!
echo ================================================
echo API Docs:        http://localhost:8000/docs
echo Health Check:    http://localhost:8000/health
echo Logs:            %COMPOSE_CMD% logs -f
echo Stop App:        %COMPOSE_CMD% down
echo ================================================
echo.

pause
