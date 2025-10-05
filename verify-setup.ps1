# Setup Verification Script for Book Recommendation System

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Book Recommendation System" -ForegroundColor Cyan
Write-Host "Setup Verification" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$allPassed = $true

# Test 1: Check Node.js
Write-Host "1. Checking Node.js..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    Write-Host "   ✅ Node.js installed: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "   ❌ Node.js not found!" -ForegroundColor Red
    $allPassed = $false
}

# Test 2: Check npm
Write-Host "2. Checking npm..." -ForegroundColor Yellow
try {
    $npmVersion = npm --version
    Write-Host "   ✅ npm installed: v$npmVersion" -ForegroundColor Green
} catch {
    Write-Host "   ❌ npm not found!" -ForegroundColor Red
    $allPassed = $false
}

# Test 3: Check MongoDB
Write-Host "3. Checking MongoDB..." -ForegroundColor Yellow
try {
    $mongoService = Get-Service -Name MongoDB -ErrorAction SilentlyContinue
    if ($mongoService) {
        if ($mongoService.Status -eq 'Running') {
            Write-Host "   ✅ MongoDB service is running" -ForegroundColor Green
        } else {
            Write-Host "   ⚠️  MongoDB service exists but not running" -ForegroundColor Yellow
            Write-Host "      Starting MongoDB..." -ForegroundColor Yellow
            Start-Service MongoDB
            Write-Host "   ✅ MongoDB started" -ForegroundColor Green
        }
    } else {
        Write-Host "   ⚠️  MongoDB service not found (might be running manually)" -ForegroundColor Yellow
    }
} catch {
    Write-Host "   ⚠️  Could not check MongoDB service" -ForegroundColor Yellow
}

# Test 4: Test MongoDB Connection
Write-Host "4. Testing MongoDB connection..." -ForegroundColor Yellow
try {
    $result = node testConnection.js 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "   ✅ MongoDB connection successful" -ForegroundColor Green
    } else {
        Write-Host "   ❌ MongoDB connection failed!" -ForegroundColor Red
        Write-Host "      $result" -ForegroundColor Red
        $allPassed = $false
    }
} catch {
    Write-Host "   ❌ Could not test MongoDB connection" -ForegroundColor Red
    $allPassed = $false
}

# Test 5: Check .env file
Write-Host "5. Checking .env file..." -ForegroundColor Yellow
if (Test-Path ".env") {
    Write-Host "   ✅ .env file exists" -ForegroundColor Green
    $envContent = Get-Content .env
    if ($envContent -match "MONGODB_URI") {
        Write-Host "   ✅ MONGODB_URI configured" -ForegroundColor Green
    }
    if ($envContent -match "JWT_SECRET") {
        Write-Host "   ✅ JWT_SECRET configured" -ForegroundColor Green
    }
} else {
    Write-Host "   ❌ .env file not found!" -ForegroundColor Red
    $allPassed = $false
}

# Test 6: Check backend dependencies
Write-Host "6. Checking backend dependencies..." -ForegroundColor Yellow
if (Test-Path "node_modules") {
    Write-Host "   ✅ Backend dependencies installed" -ForegroundColor Green
} else {
    Write-Host "   ❌ Backend dependencies not installed!" -ForegroundColor Red
    Write-Host "      Run: npm install" -ForegroundColor Yellow
    $allPassed = $false
}

# Test 7: Check frontend dependencies
Write-Host "7. Checking frontend dependencies..." -ForegroundColor Yellow
if (Test-Path "client/node_modules") {
    Write-Host "   ✅ Frontend dependencies installed" -ForegroundColor Green
} else {
    Write-Host "   ❌ Frontend dependencies not installed!" -ForegroundColor Red
    Write-Host "      Run: cd client && npm install" -ForegroundColor Yellow
    $allPassed = $false
}

# Test 8: Check ports
Write-Host "8. Checking port availability..." -ForegroundColor Yellow
$port5000 = netstat -ano | findstr :5000
$port3000 = netstat -ano | findstr :3000

if (-not $port5000) {
    Write-Host "   ✅ Port 5000 (backend) is available" -ForegroundColor Green
} else {
    Write-Host "   ⚠️  Port 5000 is in use" -ForegroundColor Yellow
}

if (-not $port3000) {
    Write-Host "   ✅ Port 3000 (frontend) is available" -ForegroundColor Green
} else {
    Write-Host "   ⚠️  Port 3000 is in use" -ForegroundColor Yellow
}

# Test 9: Check key files
Write-Host "9. Checking key files..." -ForegroundColor Yellow
$keyFiles = @(
    "server.js",
    "client/src/App.js",
    "client/src/contexts/AuthContext.js",
    "client/src/pages/Login.js",
    "client/src/pages/Register.js",
    "models/User.js",
    "routes/auth.js"
)

$allFilesExist = $true
foreach ($file in $keyFiles) {
    if (Test-Path $file) {
        # File exists, don't print to keep output clean
    } else {
        Write-Host "   ❌ Missing: $file" -ForegroundColor Red
        $allFilesExist = $false
        $allPassed = $false
    }
}

if ($allFilesExist) {
    Write-Host "   ✅ All key files present" -ForegroundColor Green
}

# Test 10: Check react-toastify
Write-Host "10. Checking react-toastify..." -ForegroundColor Yellow
if (Test-Path "client/node_modules/react-toastify") {
    Write-Host "    ✅ react-toastify installed" -ForegroundColor Green
} else {
    Write-Host "    ❌ react-toastify not installed!" -ForegroundColor Red
    Write-Host "       Run: cd client && npm install react-toastify" -ForegroundColor Yellow
    $allPassed = $false
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan

if ($allPassed) {
    Write-Host "✅ ALL CHECKS PASSED!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Your system is ready to run!" -ForegroundColor Green
    Write-Host ""
    Write-Host "To start the application, run:" -ForegroundColor Cyan
    Write-Host "  .\start.ps1" -ForegroundColor White
    Write-Host ""
    Write-Host "Or:" -ForegroundColor Cyan
    Write-Host "  npm run dev" -ForegroundColor White
} else {
    Write-Host "❌ SOME CHECKS FAILED" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please fix the issues above before running the application." -ForegroundColor Yellow
    Write-Host "See SETUP_GUIDE.md for detailed instructions." -ForegroundColor Yellow
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""