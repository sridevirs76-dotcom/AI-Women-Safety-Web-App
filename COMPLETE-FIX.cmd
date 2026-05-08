@echo off
title SafeHer AI - Complete Fix
color 0E
echo.
echo ========================================
echo  COMPLETE FIX FOR BLANK PAGE
echo ========================================
echo.
echo This will:
echo 1. Stop all running servers
echo 2. Clear Vite cache
echo 3. Reinstall dependencies
echo 4. Restart servers
echo.
echo This may take 5-10 minutes.
echo.
pause

echo.
echo [1/6] Stopping any running Node processes...
taskkill /F /IM node.exe >nul 2>&1
timeout /t 2 /nobreak >nul
echo [OK] Processes stopped

echo.
echo [2/6] Clearing Vite cache...
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\frontend"
if exist ".vite" (
    rmdir /s /q .vite
    echo [OK] Vite cache cleared
) else (
    echo [SKIP] No cache found
)

if exist "dist" (
    rmdir /s /q dist
    echo [OK] Dist folder cleared
) else (
    echo [SKIP] No dist folder
)

echo.
echo [3/6] Reinstalling frontend dependencies...
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\frontend"
call npm install
if %errorlevel% neq 0 (
    echo [ERROR] Frontend installation failed!
    pause
    exit /b 1
)
echo [OK] Frontend dependencies installed

echo.
echo [4/6] Reinstalling backend dependencies...
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\backend"
call npm install
if %errorlevel% neq 0 (
    echo [ERROR] Backend installation failed!
    pause
    exit /b 1
)
echo [OK] Backend dependencies installed

echo.
echo [5/6] Starting backend server...
start "SafeHer Backend" cmd /k "cd /d "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\backend" && call npm run dev"
timeout /t 3 /nobreak >nul
echo [OK] Backend starting...

echo.
echo [6/6] Starting frontend server...
start "SafeHer Frontend" cmd /k "cd /d "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\frontend" && call npm run dev"
timeout /t 5 /nobreak >nul
echo [OK] Frontend starting...

echo.
echo ========================================
echo  FIX COMPLETE
echo ========================================
echo.
echo Opening browser in 5 seconds...
timeout /t 5 /nobreak >nul
start http://localhost:5173

echo.
echo If page is still blank:
echo 1. Wait 10 more seconds for server to fully start
echo 2. Press F12 in browser
echo 3. Check Console tab for errors
echo 4. Run: SWITCH-TO-TEST-MODE.cmd
echo.
pause
