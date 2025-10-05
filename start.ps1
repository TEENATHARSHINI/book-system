# Book Recommendation System - Startup Script

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Book Recommendation System" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Test MongoDB connection
Write-Host "Testing MongoDB connection..." -ForegroundColor Yellow
node testConnection.js

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "❌ MongoDB is not running!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please start MongoDB first:" -ForegroundColor Yellow
    Write-Host "  Option 1: Start as Windows Service" -ForegroundColor White
    Write-Host "    Start-Service MongoDB" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  Option 2: Start manually" -ForegroundColor White
    Write-Host "    mongod" -ForegroundColor Gray
    Write-Host ""
    exit 1
}

Write-Host ""
Write-Host "✅ MongoDB is running!" -ForegroundColor Green
Write-Host ""

# Start the application
Write-Host "Starting application..." -ForegroundColor Yellow
Write-Host "Backend will run on: http://localhost:5000" -ForegroundColor Cyan
Write-Host "Frontend will run on: http://localhost:3000" -ForegroundColor Cyan
Write-Host ""
Write-Host "Press Ctrl+C to stop the servers" -ForegroundColor Yellow
Write-Host ""

npm run dev