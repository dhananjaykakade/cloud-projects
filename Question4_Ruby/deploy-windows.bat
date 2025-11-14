@echo off
setlocal enabledelayedexpansion

echo ================================================
echo       Ruby on Rails Blog - Windows Deployment
echo ================================================

REM ------------------------------------------------
REM 1. Validate project folder
REM ------------------------------------------------
if not exist Gemfile (
    echo [ERROR] Gemfile not found!
    echo Run this script INSIDE your Rails project directory.
    pause
    exit /b 1
)

REM ------------------------------------------------
REM 2. Check Ruby
REM ------------------------------------------------
ruby --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Ruby is NOT installed!
    echo Install Ruby 3.x from https://rubyinstaller.org/
    pause
    exit /b 1
)
echo Ruby OK


REM ------------------------------------------------
REM 3. Check Rails
REM ------------------------------------------------
rails --version >nul 2>&1
if errorlevel 1 (
    echo Rails not found. Installing...
    gem install rails
)
echo Rails OK


REM ------------------------------------------------
REM 4. Check PostgreSQL
REM ------------------------------------------------
psql --version >nul 2>&1
if errorlevel 1 (
    echo [WARNING] PostgreSQL not found in PATH!
    echo If DB creation fails, add PostgreSQL\bin to PATH.
)


REM ------------------------------------------------
REM 5. Install MSYS2 (needed for native gems)
REM ------------------------------------------------
where ridk >nul 2>&1
if errorlevel 1 (
    echo [WARNING] DevKit (MSYS2) not initialized!
    echo Run this ONCE in PowerShell:
    echo     ridk install
    echo Continue if already installed.
    pause
)


REM ------------------------------------------------
REM 6. Install Bundler
REM ------------------------------------------------
echo Installing Bundler...
gem install bundler -N


REM ------------------------------------------------
REM 7. Install GEM dependencies
REM ------------------------------------------------
echo Installing gems via bundle...
bundle install
if errorlevel 1 (
    echo [ERROR] bundle install failed!
    pause
    exit /b 1
)


REM ------------------------------------------------
REM 8. Setup .env file
REM ------------------------------------------------
if not exist .env (
    echo Creating .env file...

    if exist .env.example (
        copy /Y .env.example .env >nul
    ) else (
        (
            echo DB_HOST=localhost
            echo DB_NAME=railsblog
            echo DB_USER=postgres
            echo DB_PASS=postgres
        )> .env
    )

    echo Edit .env if needed.
    pause
)


REM ------------------------------------------------
REM 9. Setup DB safely (no crash if exists)
REM ------------------------------------------------
echo Creating database...

REM Try creating DB
bundle exec rails db:create 2>nul
if errorlevel 1 (
    echo [INFO] Database probably already exists. Continuing...
)


echo Running migrations...
bundle exec rails db:migrate

echo Running seed data...
bundle exec rails db:seed


REM ------------------------------------------------
REM 10. Start Rails Server
REM ------------------------------------------------
echo.
echo ================================================
echo Rails server starting on http://localhost:3000
echo Press CTRL + C to stop
echo ================================================
echo.

bundle exec rails server -b 0.0.0.0

pause
