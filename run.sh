#!/bin/bash

echo "========================================"
echo "   Zain PyPOS V1.0 2026 - Quick Start"
echo "========================================"
echo

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "ERROR: Docker is not installed!"
    echo "Please install Docker from: https://docs.docker.com/get-docker/"
    exit 1
fi

# Check if Docker Compose is available
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    echo "ERROR: Docker Compose is not available!"
    echo "Please install Docker Compose or use Docker Desktop"
    exit 1
fi

echo "Docker is installed. Starting Zain PyPOS..."
echo

# Navigate to project directory
cd "$(dirname "$0")"

# Stop any existing containers
echo "Stopping existing containers..."
docker-compose down >/dev/null 2>&1

# Start the application
echo "Starting all services (this may take a few minutes)..."
if command -v docker-compose &> /dev/null; then
    docker-compose up --build -d
else
    docker compose up --build -d
fi

if [ $? -ne 0 ]; then
    echo
    echo "ERROR: Failed to start the application!"
    echo "Please check the logs with: docker-compose logs"
    exit 1
fi

echo
echo "========================================"
echo "      Application Started Successfully!"
echo "========================================"
echo
echo "Access URLs:"
echo "- Frontend (React):  http://localhost:3000"
echo "- Backend API:       http://localhost:8000"
echo "- Admin Panel:       http://localhost:8000/admin"
echo
echo "Useful commands:"
echo "- View logs:    docker-compose logs -f"
echo "- Stop app:     docker-compose down"
echo "- Restart app:  docker-compose restart"
echo
echo "Opening application in browser..."
if command -v xdg-open &> /dev/null; then
    xdg-open http://localhost:3000
elif command -v open &> /dev/null; then
    open http://localhost:3000
elif command -v start &> /dev/null; then
    start http://localhost:3000
fi

echo
echo "Application is running in the background."
echo "You can close this terminal now."