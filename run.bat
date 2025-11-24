@echo off
echo ========================================
echo    Zain PyPOS V1.0 2026 - Quick Start
echo ========================================
echo.

REM Check if Docker is installed
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Docker is not installed or not running!
    echo Please install Docker Desktop from: https://www.docker.com/products/docker-desktop
    pause
    exit /b 1
)

echo Docker is installed. Starting Zain PyPOS...
echo.

REM Navigate to project directory
cd /d "%~dp0"

REM Stop any existing containers
echo Stopping existing containers...
docker-compose down >nul 2>&1

REM Start the application
echo Starting all services (this may take a few minutes)...
docker-compose up --build -d

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Failed to start the application!
    echo Please check the logs with: docker-compose logs
    pause
    exit /b 1
)

echo.
echo ========================================
echo        Application Started Successfully!
echo ========================================
echo.
echo Access URLs:
echo - Frontend (React):  http://localhost:3000
echo - Backend API:       http://localhost:8000
echo - Admin Panel:       http://localhost:8000/admin
echo.
echo To view logs: docker-compose logs -f
echo To stop: docker-compose down
echo.
echo Press any key to open the application in your browser...
pause >nul

REM Open browser
start http://localhost:3000

echo.
echo Application is running in the background.
echo You can close this window now.