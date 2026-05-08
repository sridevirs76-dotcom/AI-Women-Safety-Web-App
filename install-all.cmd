@echo off
title SafeHer AI - Install Dependencies
echo ========================================
echo Installing All Dependencies
echo ========================================
echo.

echo [1/2] Installing Backend Dependencies...
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\backend"
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Backend installation failed!
    pause
    exit /b 1
)
echo.

echo [2/2] Installing Frontend Dependencies...
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\frontend"
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Frontend installation failed!
    pause
    exit /b 1
)
echo.

echo ========================================
echo Installation Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Double-click: start-backend.cmd
echo 2. Double-click: start-frontend.cmd
echo 3. Open browser: http://localhost:5173
echo.
pause
