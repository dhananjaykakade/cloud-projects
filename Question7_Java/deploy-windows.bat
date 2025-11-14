@echo off
setlocal enabledelayedexpansion

echo ===============================================
echo   Java Spring Boot - Windows Deployment Script
echo ===============================================

REM ------------------------------------------------
REM 1. Check Java Installation
REM ------------------------------------------------
echo Checking Java installation...

java -version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Java is not installed or not in PATH!
    echo Install Java 17+ from:
    echo https://www.oracle.com/java/technologies/downloads/
    pause
    exit /b 1
)

for /f "tokens=2 delims==" %%v in ('java -XshowSettings:properties -version 2^>^&1 ^| findstr "java.version"') do set JAVA_VER=%%v

echo Detected Java version: %JAVA_VER%

REM Require Java 17 or higher
echo %JAVA_VER% | findstr /r "^1[7-9]\." >nul
if errorlevel 1 (
    echo [ERROR] Java 17+ is required.
    pause
    exit /b 1
)

echo Java OK!


REM ------------------------------------------------
REM 2. Check Maven
REM ------------------------------------------------
echo Checking Maven installation...

mvn --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Maven is not installed!
    echo Download from:
    echo https://maven.apache.org/download.cgi
    pause
    exit /b 1
)

echo Maven OK!


REM ------------------------------------------------
REM 3. Check PostgreSQL (Optional)
REM ------------------------------------------------
psql --version >nul 2>&1
if errorlevel 1 (
    echo [WARNING] PostgreSQL not found.
    echo Skipping database validation.
) else (
    echo PostgreSQL found.
)


REM ------------------------------------------------
REM 4. Validate Project Structure
REM ------------------------------------------------
if not exist pom.xml (
    echo [ERROR] pom.xml not found!
    echo Make sure you run this script INSIDE the Spring Boot project folder.
    pause
    exit /b 1
)

echo Project structure OK!


REM ------------------------------------------------
REM 5. Environment Setup
REM ------------------------------------------------
echo Checking .env file...

if not exist .env (
    if exist .env.example (
        echo Creating .env from .env.example...
        copy /Y .env.example .env >nul
    ) else (
        echo No .env.example found. Creating new .env...
        (
            echo DB_HOST=localhost
            echo DB_PORT=5432
            echo DB_NAME=springapp
            echo DB_USER=postgres
            echo DB_PASS=postgres
        )> .env
    )
    echo Configure database details inside .env if needed.
)

echo .env OK!


REM ------------------------------------------------
REM 6. Build Project
REM ------------------------------------------------
echo Building project with Maven...
call mvn clean install -DskipTests

if errorlevel 1 (
    echo [ERROR] Build failed!
    echo Fix the errors above and try again.
    pause
    exit /b 1
)

echo Build successful!


REM ------------------------------------------------
REM 7. Run Application Safely
REM ------------------------------------------------
echo.
echo ===============================================
echo  Starting Spring Boot Application
echo  URL: http://localhost:8080
echo  Press CTRL + C to stop the server
echo ===============================================
echo.

call mvn spring-boot:run
if errorlevel 1 (
    echo [ERROR] Application failed to start!
    pause
    exit /b 1
)

pause
exit /b 0
