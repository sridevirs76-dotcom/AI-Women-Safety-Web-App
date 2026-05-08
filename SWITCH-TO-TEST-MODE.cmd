@echo off
title SafeHer AI - Switch to Test Mode
color 0B
echo.
echo ========================================
echo  SWITCHING TO TEST MODE
echo ========================================
echo.
echo This will temporarily replace App.jsx with a simple test version
echo to verify React is working.
echo.
pause

cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\frontend\src"

echo Creating backup of original App.jsx...
copy App.jsx App-original-backup.jsx >nul
echo [OK] Backup created: App-original-backup.jsx

echo.
echo Switching to test version...
copy /Y App-test.jsx App.jsx >nul
echo [OK] Test version activated

echo.
echo ========================================
echo  TEST MODE ACTIVATED
echo ========================================
echo.
echo Now:
echo 1. Go to your browser
echo 2. Refresh the page (Ctrl+R or F5)
echo 3. You should see a purple gradient page with a button
echo.
echo If you see the test page:
echo   - React is working correctly
echo   - The issue is in one of the page components
echo   - Press F12 and check Console for which component fails
echo.
echo If page is still blank:
echo   - There's a deeper issue
echo   - Check browser console (F12)
echo.
echo To restore original:
echo   Run: RESTORE-ORIGINAL-APP.cmd
echo.
pause
