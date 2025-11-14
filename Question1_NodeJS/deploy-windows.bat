@echo off
setlocal enabledelayedexpansion

echo ================================================
echo    Node.js CRUD Application - Windows Deploy
echo ================================================

REM -----------------------------------------------
REM 1. Check Node.js
REM -----------------------------------------------
where node >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js not installed!
    pause
    exit /b 1
)

echo [INFO] Node Version:
node --version
echo.

REM Check NPM version
where npm >nul 2>&1
if errorlevel 1 (
    echo [ERROR] npm missing! Node installation corrupted.
    pause
    exit /b 1
)

echo [INFO] NPM Version:
npm --version
echo.

REM -----------------------------------------------
REM 2. Check MongoDB
REM -----------------------------------------------
where mongod >nul 2>&1
if errorlevel 1 (
    echo [WARNING] MongoDB not detected!
    echo Install from https://www.mongodb.com/try/download/community
    echo.
) else (
    echo [INFO] MongoDB binary detected.
)

sc query MongoDB | find "RUNNING" >nul
if errorlevel 1 (
    echo [WARNING] MongoDB is installed but NOT RUNNING!
    echo Start it via Services (services.msc)
)

REM -----------------------------------------------
REM 3. Validate project structure
REM -----------------------------------------------
if not exist "%~dp0package.json" (
    echo [ERROR] package.json NOT found.
    echo Run this script inside the Node.js project directory.
    pause
    exit /b 1
)

REM Detect entry file
set SERVER_FILE=
for %%F in (server.js app.js index.js main.js src\server.js) do (
    if exist "%~dp0%%F" set SERVER_FILE=%%F
)

if not defined SERVER_FILE (
    echo [WARNING] No entry file found (server.js/app.js/index.js/main.js)
    echo Defaulting to index.js if exists...
    if exist index.js set SERVER_FILE=index.js
)

if not defined SERVER_FILE (
    echo [ERROR] No valid server entry file found!
    pause
    exit /b 1
)

echo [INFO] Server file detected: %SERVER_FILE%
echo.

REM -----------------------------------------------
REM 4. Prepare Deployment Folder
REM -----------------------------------------------
set APP_DIR=C:\docker_app_lab1
echo [INFO] Preparing %APP_DIR%

if not exist "%APP_DIR%" mkdir "%APP_DIR%"

set EXFILE=%TEMP%\node_exclude.txt
(
  echo deploy-windows.bat
  echo deploy-linux.sh
  echo *.log
) > "%EXFILE%"

echo [INFO] Copying project files...
xcopy "%~dp0*" "%APP_DIR%\" /E /I /Y /EXCLUDE:"%EXFILE%" >nul

cd /d "%APP_DIR%"

REM -----------------------------------------------
REM 5. Create .env
REM -----------------------------------------------
if not exist .env (
    if exist .env.example (
        copy /Y .env.example .env >nul
        echo [INFO] .env created from example
    ) else (
        (
            echo MONGODB_URI=mongodb://localhost:27017/nodeapp
            echo PORT=3000
        ) > .env
        echo [INFO] Default .env created
    )
)

REM Validate .env contains required fields
findstr /C:"MONGODB_URI" .env >nul || (
    echo MONGODB_URI=mongodb://localhost:27017/nodeapp>>.env
)
findstr /C:"PORT" .env >nul || (
    echo PORT=3000>>.env
)

echo [INFO] .env validation complete
echo.

REM -----------------------------------------------
REM 6. Install dependencies
REM -----------------------------------------------
echo [INFO] Installing dependencies...
call npm install --force
if errorlevel 1 (
    echo [ERROR] npm install FAILED!
    pause
    exit /b 1
)

REM -----------------------------------------------
REM 7. Check PORT availability
REM -----------------------------------------------
echo Checking if port is free...
netstat -ano | find ":3000" >nul
if not errorlevel 1 (
    echo [WARNING] Port 3000 already in use!
    echo App may fail to start.
)

REM -----------------------------------------------
REM 8. Start application
REM -----------------------------------------------
echo.
echo ================================================
echo   Starting Node.js Application (NO PM2)
echo ================================================
echo Press CTRL+C to stop the server.
echo ================================================
echo.

node %SERVER_FILE%
pause
