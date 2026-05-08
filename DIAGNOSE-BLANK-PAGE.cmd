@echo off
title SafeHer AI - Blank Page Diagnostic
color 0C
echo.
echo ========================================
echo  BLANK PAGE DIAGNOSTIC
echo ========================================
echo.

echo Checking servers...
echo.

echo [1/3] Backend Server (Port 5000):
netstat -ano | findstr ":5000" | findstr "LISTENING" >nul
if %errorlevel% equ 0 (
    echo [OK] Backend is running
) else (
    echo [ERROR] Backend is NOT running!
    echo Fix: Check the "SafeHer Backend" window for errors
)
echo.

echo [2/3] Frontend Server (Port 5173):
netstat -ano | findstr ":5173" | findstr "LISTENING" >nul
if %errorlevel% equ 0 (
    echo [OK] Frontend is running
) else (
    echo [ERROR] Frontend is NOT running!
    echo Fix: Check the "SafeHer Frontend" window for errors
)
echo.

echo [3/3] Checking Dependencies:
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\frontend"
if exist "node_modules" (
    echo [OK] Frontend dependencies installed
) else (
    echo [ERROR] Frontend dependencies NOT installed!
    echo Fix: Run install-all.cmd
)

cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\backend"
if exist "node_modules" (
    echo [OK] Backend dependencies installed
) else (
    echo [ERROR] Backend dependencies NOT installed!
    echo Fix: Run install-all.cmd
)
echo.

echo ========================================
echo  DIAGNOSIS COMPLETE
echo ========================================
echo.
echo Both servers are running, but page is blank?
echo.
echo MOST LIKELY CAUSE:
echo   JavaScript error in the React app
echo.
echo TO FIX:
echo   1. Open browser (http://localhost:5173)
echo   2. Press F12 key
echo   3. Click "Console" tab
echo   4. Look for RED error messages
echo   5. Take a screenshot or copy the error
echo.
echo Common errors:
echo   - "Failed to fetch module" = Dependencies issue
echo   - "Unexpected token" = Syntax error
echo   - "Cannot read property" = Runtime error
echo.
echo Opening test page...
start http://localhost:5173/test.html
echo.
echo If test page shows, server works!
echo If test page is blank too, reinstall dependencies.
echo.
pause
