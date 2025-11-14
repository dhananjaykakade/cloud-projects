@echo off
REM Docker Deployment Script for All Projects
REM Windows version

setlocal enabledelayedexpansion

REM Colors don't work in basic CMD, but we'll use echo for clarity
set "INFO=[INFO]"
set "ERROR=[ERROR]"
set "WARNING=[WARNING]"

:check_docker
echo %INFO% Checking Docker installation...
docker --version >nul 2>&1
if errorlevel 1 (
    echo %ERROR% Docker is not installed. Please install Docker Desktop for Windows.
    pause
    exit /b 1
)

docker-compose --version >nul 2>&1
if errorlevel 1 (
    echo %ERROR% Docker Compose is not installed. Please install Docker Desktop for Windows.
    pause
    exit /b 1
)

docker --version
docker-compose --version
echo.

:main_menu
cls
echo ======================================
echo   Docker Deployment Manager
echo ======================================
echo 1. Deploy All Projects
echo 2. Deploy Specific Project
echo 3. Stop All Projects
echo 4. Stop Specific Project
echo 5. Clean All Projects (remove volumes)
echo 6. Clean Specific Project
echo 7. Show Status
echo 8. Show Logs
echo 9. Rebuild All Projects
echo 0. Exit
echo ======================================
echo.

set /p choice="Enter your choice: "

if "%choice%"=="1" goto deploy_all
if "%choice%"=="2" goto deploy_specific
if "%choice%"=="3" goto stop_all
if "%choice%"=="4" goto stop_specific
if "%choice%"=="5" goto clean_all
if "%choice%"=="6" goto clean_specific
if "%choice%"=="7" goto show_status
if "%choice%"=="8" goto show_logs
if "%choice%"=="9" goto rebuild_all
if "%choice%"=="0" goto exit_script

echo %ERROR% Invalid choice. Please try again.
pause
goto main_menu

:deploy_all
echo.
echo ========================================
echo   Deploying All Projects
echo ========================================
echo.

for /d %%d in (Question*) do (
    if exist "%%d\docker-compose.yml" (
        call :deploy_project "%%d"
    )
)

echo.
echo %INFO% All projects deployed!
call :show_status
pause
goto main_menu

:deploy_project
set "proj_dir=%~1"
echo.
echo ========================================
echo   Deploying %proj_dir%
echo ========================================
echo.

cd "%proj_dir%"
echo %INFO% Building images...
docker-compose build --pull

echo %INFO% Starting services...
docker-compose up -d

echo %INFO% Waiting for services to be healthy...
timeout /t 5 /nobreak >nul

echo %INFO% Service status:
docker-compose ps

cd ..
echo %INFO% %proj_dir% deployed successfully!
goto :eof

:deploy_specific
call :list_projects
set /p proj_num="Enter project number: "
call :get_project_dir %proj_num%
if "!selected_proj!"=="" (
    echo %ERROR% Invalid project number
    pause
    goto main_menu
)
call :deploy_project "!selected_proj!"
pause
goto main_menu

:stop_all
echo.
echo ========================================
echo   Stopping All Projects
echo ========================================
echo.

for /d %%d in (Question*) do (
    if exist "%%d\docker-compose.yml" (
        call :stop_project "%%d"
    )
)

echo %INFO% All projects stopped!
pause
goto main_menu

:stop_project
set "proj_dir=%~1"
echo %INFO% Stopping %proj_dir%...
cd "%proj_dir%"
docker-compose down
cd ..
goto :eof

:stop_specific
call :list_projects
set /p proj_num="Enter project number: "
call :get_project_dir %proj_num%
if "!selected_proj!"=="" (
    echo %ERROR% Invalid project number
    pause
    goto main_menu
)
call :stop_project "!selected_proj!"
pause
goto main_menu

:clean_all
echo.
echo ========================================
echo   Cleaning All Projects
echo ========================================
echo.

set /p confirm="This will remove all data volumes. Are you sure? (Y/N): "
if /i not "%confirm%"=="Y" (
    echo %INFO% Operation cancelled.
    pause
    goto main_menu
)

for /d %%d in (Question*) do (
    if exist "%%d\docker-compose.yml" (
        call :clean_project "%%d"
    )
)

echo %INFO% All projects cleaned!
pause
goto main_menu

:clean_project
set "proj_dir=%~1"
echo %INFO% Cleaning %proj_dir% (removing volumes)...
cd "%proj_dir%"
docker-compose down -v
cd ..
goto :eof

:clean_specific
call :list_projects
set /p proj_num="Enter project number: "
call :get_project_dir %proj_num%
if "!selected_proj!"=="" (
    echo %ERROR% Invalid project number
    pause
    goto main_menu
)

set /p confirm="This will remove all data volumes for !selected_proj!. Are you sure? (Y/N): "
if /i not "%confirm%"=="Y" (
    echo %INFO% Operation cancelled.
    pause
    goto main_menu
)

call :clean_project "!selected_proj!"
pause
goto main_menu

:show_status
echo.
echo ========================================
echo   Docker Containers Status
echo ========================================
echo.
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

echo.
echo ========================================
echo   Docker Volumes
echo ========================================
echo.
docker volume ls

echo.
echo ========================================
echo   Docker Networks
echo ========================================
echo.
docker network ls | findstr /C:"app_network" /C:"NETWORK"

if "%1"=="" pause
if "%1"=="" goto main_menu
goto :eof

:show_logs
call :list_projects
set /p proj_num="Enter project number: "
call :get_project_dir %proj_num%
if "!selected_proj!"=="" (
    echo %ERROR% Invalid project number
    pause
    goto main_menu
)

cd "!selected_proj!"
echo.
echo %INFO% Showing logs for !selected_proj! (Ctrl+C to exit)...
echo.
docker-compose logs -f
cd ..
goto main_menu

:rebuild_all
echo.
echo ========================================
echo   Rebuilding All Projects
echo ========================================
echo.

for /d %%d in (Question*) do (
    if exist "%%d\docker-compose.yml" (
        echo %INFO% Rebuilding %%d...
        cd "%%d"
        docker-compose build --no-cache
        cd ..
    )
)

echo %INFO% All projects rebuilt!
pause
goto main_menu

:list_projects
echo.
echo Available Projects:
set count=1
for /d %%d in (Question*) do (
    if exist "%%d\docker-compose.yml" (
        echo !count!. %%d
        set /a count+=1
    )
)
echo.
goto :eof

:get_project_dir
set "target_num=%1"
set "count=1"
set "selected_proj="

for /d %%d in (Question*) do (
    if exist "%%d\docker-compose.yml" (
        if "!count!"=="%target_num%" (
            set "selected_proj=%%d"
            goto :eof
        )
        set /a count+=1
    )
)
goto :eof

:exit_script
echo %INFO% Exiting...
exit /b 0
