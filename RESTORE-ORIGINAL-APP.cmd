@echo off
title SafeHer AI - Restore Original App
color 0A
echo.
echo ========================================
echo  RESTORING ORIGINAL APP
echo ========================================
echo.

cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\frontend\src"

if exist "App-original-backup.jsx" (
    echo Restoring original App.jsx...
    copy /Y App-original-backup.jsx App.jsx >nul
    echo [OK] Original App.jsx restored
    echo.
    echo Refresh your browser to see the full app.
) else (
    echo [ERROR] Backup file not found!
    echo The original App.jsx was not backed up.
)

echo.
pause
