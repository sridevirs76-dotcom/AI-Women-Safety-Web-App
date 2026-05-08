@echo off
title SafeHer AI - Fix Blank Page Issue
color 0E
echo.
echo ========================================
echo  FIXING BLANK PAGE ISSUE
echo ========================================
echo.

echo Step 1: Checking Node.js...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js not found!
    echo Please install from: https://nodejs.org/
    pause
    exit /b 1
)
echo [OK] Node.js is installed
echo.

echo Step 2: Installing Frontend Dependencies...
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\frontend"
if not exist "node_modules" (
    echo Installing packages... This may take a few minutes.
    call npm install
    if %errorlevel% neq 0 (
        echo [ERROR] Frontend installation failed!
        pause
        exit /b 1
    )
) else (
    echo [OK] Dependencies already installed
)
echo.

echo Step 3: Checking Frontend .env file...
if not exist ".env" (
    echo [CREATING] .env file...
    echo VITE_API_BASE=http://localhost:5000/api > .env
    echo VITE_AI_BASE=http://localhost:8001 >> .env
    echo [OK] .env file created
) else (
    echo [OK] .env file exists
)
echo.

echo Step 4: Installing Backend Dependencies...
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\backend"
if not exist "node_modules" (
    echo Installing packages... This may take a few minutes.
    call npm install
    if %errorlevel% neq 0 (
        echo [ERROR] Backend installation failed!
        pause
        exit /b 1
    )
) else (
    echo [OK] Dependencies already installed
)
echo.

echo Step 5: Checking Backend .env file...
if not exist ".env" (
    echo [ERROR] Backend .env file missing!
    echo Creating with default values...
    echo MONGO_URI=mongodb://127.0.0.1:27017/safeher > .env
    echo JWT_SECRET=fc9096c85dba174ae72dc788170aa33aaa6ee67fa167c9468f06514102cca4ef >> .env
    echo EVIDENCE_KEY=60857ff762392a1ea77b754e4b4005bd94b165b8b247954cb9af86d088c77c6a >> .env
    echo FRONTEND_URL=http://localhost:5173 >> .env
    echo [OK] .env file created
) else (
    echo [OK] .env file exists
)
echo.

echo ========================================
echo  FIX COMPLETE!
echo ========================================
echo.
echo Next Steps:
echo 1. Make sure MongoDB is running
echo 2. Double-click: START-APP.cmd
echo 3. Wait for "ready in X ms" message
echo 4. Browser will open automatically
echo.
echo If page is still blank:
echo - Press F12 in browser
echo - Check Console tab for errors
echo - Read TROUBLESHOOTING.md
echo.
pause
