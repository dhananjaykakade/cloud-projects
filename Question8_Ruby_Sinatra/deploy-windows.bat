@echo off
setlocal enabledelayedexpansion

echo ==============================================
echo   Ruby Sinatra API - Windows Deployment
echo ==============================================

REM ---------- 0. Basic vars ----------
set SCRIPT_DIR=%~dp0
set APP_DIR=C:\ruby_lab15
set EXCLUDE_FILE=%TEMP%\sinatra_deploy_exclude.txt

REM ---------- 1. Find Ruby ----------
set RUBY_PATH=
for %%P in (
    "C:\Ruby30\bin\ruby.exe"
    "C:\Ruby31\bin\ruby.exe"
    "C:\Ruby32\bin\ruby.exe"
    "C:\Ruby33\bin\ruby.exe"
    "%ProgramFiles%\Ruby30\bin\ruby.exe"
    "%ProgramFiles(x86)%\Ruby30\bin\ruby.exe"
) do (
    if exist %%~fP set RUBY_PATH=%%~dpP
)

if defined RUBY_PATH (
    echo [INFO] Found Ruby at: %RUBY_PATH%
    set "PATH=%RUBY_PATH%;%PATH%"
)

where ruby >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Ruby is not installed or not in PATH!
    echo Install Ruby+Devkit (recommended) from https://rubyinstaller.org/
    echo After installing, re-open cmd and re-run this script.
    pause
    exit /b 1
)
echo [1/7] Ruby: 
ruby --version
echo.

REM ---------- 2. Check Gemfile ----------
if not exist "%SCRIPT_DIR%Gemfile" (
    echo [ERROR] Gemfile not found in script folder (%SCRIPT_DIR%).
    echo Run this script inside the Sinatra project root where Gemfile lives.
    pause
    exit /b 1
)

REM ---------- 3. Bundler ----------
where bundle >nul 2>&1
if errorlevel 1 (
    echo [2/7] Bundler not found — installing bundler...
    gem install bundler --no-document || (
        echo [ERROR] Failed to install bundler. If native gems fail, install MSYS2/DevKit.
        echo RubyInstaller + DevKit: https://rubyinstaller.org/
        pause
        exit /b 1
    )
) else (
    echo [2/7] Bundler found: 
    bundle --version
)
echo.

REM ---------- 4. Check MongoDB ----------
where mongod >nul 2>&1
if errorlevel 1 (
    echo [WARNING] MongoDB not found in PATH.
    echo If your app needs MongoDB, install it or use Atlas and update .env.
) else (
    echo [3/7] MongoDB found:
    mongod --version
)
echo.

REM ---------- 5. Prepare APP_DIR ----------
echo [4/7] Preparing application directory: %APP_DIR%
if not exist "%APP_DIR%" (
    mkdir "%APP_DIR%"
    if errorlevel 1 (
        echo [ERROR] Failed to create %APP_DIR%. Check permissions.
        pause
        exit /b 1
    )
)
echo [INFO] Copying project files (excluding common deploy scripts)...
(
    echo deploy-windows.bat
    echo deploy-linux.sh
    echo *.log
) > "%EXCLUDE_FILE%"

xcopy "%SCRIPT_DIR%*" "%APP_DIR%\" /E /I /Y /EXCLUDE:"%EXCLUDE_FILE%" >nul 2>&1
if errorlevel 1 (
    echo [WARNING] Some files failed to copy — continuing (check permissions).
) else (
    echo [OK] Files copied to %APP_DIR%
)
pushd "%APP_DIR%"

REM ---------- 6. Create .env if missing ----------
echo [5/7] Ensuring .env file...
if not exist ".env" (
    if exist ".env.example" (
        copy /Y ".env.example" ".env" >nul
        echo [OK] .env created from .env.example
    ) else (
        echo [INFO] .env.example not found — creating default .env
        (
            echo MONGO_URL=mongodb://localhost:27017
            echo MONGO_DB=products_db
        ) > ".env"
        echo [OK] default .env created
    )
) else (
    echo [INFO] .env already exists — not overwriting
)
echo.

REM ---------- 7. Install gems ----------
echo [6/7] Installing Ruby gems (bundle install) — may take a while...
call bundle install
if errorlevel 1 (
    echo [ERROR] bundle install failed.
    echo Common causes: missing MSYS2/DevKit for native gems.
    echo If you used RubyInstaller, run: ridk install  (then re-open shell) 
    echo See: https://rubyinstaller.org/
    popd
    pause
    exit /b 1
)
echo [OK] Gems installed
echo.

REM ---------- 8. Detect entry file and start command ----------
set ENTRY_CMD=
if exist "app.rb" (
    set ENTRY_FILE=app.rb
    set ENTRY_CMD=bundle exec ruby app.rb
) else if exist "main.rb" (
    set ENTRY_FILE=main.rb
    set ENTRY_CMD=bundle exec ruby main.rb
) else if exist "config.ru" (
    set ENTRY_FILE=config.ru
    set ENTRY_CMD=bundle exec rackup -p 4567
) else (
    echo [WARNING] No app.rb/main.rb/config.ru found. Starting instruction will be printed below.
)

echo [7/7] Deployment finished.

echo.
echo ==============================================
echo   Deployment completed successfully! ✅
echo ==============================================
echo.
echo MongoDB Configuration:
echo   Connection: mongodb://localhost:27017
echo   Database: products_db
echo.
echo Application directory: %APP_DIR%
echo.

if defined ENTRY_CMD (
    echo To start the application (dev):
    echo   cd %APP_DIR%
    echo   %ENTRY_CMD%
    echo.
    echo For production (Puma, recommended):
    if exist "config/puma.rb" (
        echo   bundle exec puma -C config/puma.rb
    ) else (
        echo   bundle exec puma -p 4567
    )
) else (
    echo No entry file auto-detected. Start manually, e.g.:
    echo   cd %APP_DIR%
    echo   bundle exec ruby app.rb
)

echo.
:ASKSTART
set /p START="Would you like to start the server now? (Y/N): "
if /I "%START%"=="Y" (
    if not defined ENTRY_CMD (
        echo [ERROR] No automatic start command detected. Start manually.
        goto END
    )
    echo Starting server — press Ctrl+C to stop.
    %ENTRY_CMD%
    goto END
) else if /I "%START%"=="N" (
    echo OK — not starting server now.
    goto END
) else (
    echo Please type Y or N.
    goto ASKSTART
)

:END
popd
if exist "%EXCLUDE_FILE%" del "%EXCLUDE_FILE%" >nul 2>&1
echo.
pause
endlocal
