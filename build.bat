@echo off
echo ===================================
echo Snake Game with Docker Build Script
echo ===================================

REM Check if src directory exists
if not exist src (
    echo Error: src directory not found!
    exit /b 1
)

REM Check if Java files exist
if not exist src\SnakeGame.java (
    echo Error: Java files not found in src\ directory!
    exit /b 1
)

REM Build Docker image
echo Building Docker image...
docker-compose build

if %errorlevel% equ 0 (
    echo =^> Build successful!
    echo.
    echo To start the game:
    echo   docker-compose up
    echo.
    echo To access the game:
    echo   Browser: http://localhost:8080/vnc.html
    echo   VNC Client: localhost:5901 ^(password: password^)
    echo.
    echo To stop:
    echo   docker-compose down
) else (
    echo =^> Build failed!
    exit /b 1
)
