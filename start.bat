@echo off
echo ========================================
echo Book Recommendation System
echo ========================================
echo.

echo Testing MongoDB connection...
node testConnection.js

if %errorlevel% neq 0 (
    echo.
    echo MongoDB is not running!
    echo.
    echo Please start MongoDB first:
    echo   Option 1: Start as Windows Service
    echo     net start MongoDB
    echo.
    echo   Option 2: Start manually
    echo     mongod
    echo.
    pause
    exit /b 1
)

echo.
echo MongoDB is running!
echo.

echo Starting application...
echo Backend will run on: http://localhost:5000
echo Frontend will run on: http://localhost:3000
echo.
echo Press Ctrl+C to stop the servers
echo.

npm run dev