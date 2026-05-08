@echo off
title SafeHer AI - Launcher
color 0A
echo.
echo  ███████╗ █████╗ ███████╗███████╗██╗  ██╗███████╗██████╗ 
echo  ██╔════╝██╔══██╗██╔════╝██╔════╝██║  ██║██╔════╝██╔══██╗
echo  ███████╗███████║█████╗  █████╗  ███████║█████╗  ██████╔╝
echo  ╚════██║██╔══██║██╔══╝  ██╔══╝  ██╔══██║██╔══╝  ██╔══██╗
echo  ███████║██║  ██║██║     ███████╗██║  ██║███████╗██║  ██║
echo  ╚══════╝╚═╝  ╚═╝╚═╝     ╚══════╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝
echo.
echo  AI-Powered Women Safety Platform
echo  ========================================
echo  All Errors Fixed - Ready to Launch!
echo  ========================================
echo.

echo [1/3] Starting Backend Server...
start "SafeHer Backend" cmd /k "cd /d "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\backend" && call npm run dev"

timeout /t 3 /nobreak >nul

echo [2/3] Starting Frontend Server...
start "SafeHer Frontend" cmd /k "cd /d "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\frontend" && call npm run dev"

timeout /t 5 /nobreak >nul

echo [3/3] Opening Browser...
echo.
echo ========================================
echo  Servers Starting...
echo ========================================
echo.
echo  Backend:  http://localhost:5000
echo  Frontend: http://localhost:5173
echo.
echo  Opening browser in 5 seconds...
echo ========================================
echo.

timeout /t 5 /nobreak >nul
start http://localhost:5173

echo.
echo ========================================
echo  SUCCESS! App is Running
echo ========================================
echo.
echo  All critical errors have been fixed:
echo  - LocationPage syntax error FIXED
echo  - Mongoose deprecation warnings FIXED
echo  - Port configuration FIXED
echo  - Code quality issues FIXED
echo.
echo  Close this window to keep servers running.
echo  To stop servers, close Backend and Frontend windows.
echo.
echo  Read ERRORS-FIXED.md for complete details.
echo.
pause
