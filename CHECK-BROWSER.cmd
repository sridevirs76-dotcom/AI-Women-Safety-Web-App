@echo off
title SafeHer AI - Browser Diagnostic
color 0E
echo.
echo ========================================
echo  BROWSER DIAGNOSTIC
echo ========================================
echo.

echo Opening test page...
start http://localhost:5173/test.html

timeout /t 3 /nobreak >nul

echo.
echo ========================================
echo  INSTRUCTIONS
echo ========================================
echo.
echo If you see the test page:
echo   - Server is working correctly
echo   - The issue is with the React app
echo   - Press F12 in browser
echo   - Check Console tab for errors
echo.
echo If test page is also blank:
echo   - Frontend server may not be running
echo   - Check the "SafeHer Frontend" window
echo   - Look for "ready in X ms" message
echo.
echo Common Issues:
echo   1. Dependencies not installed
echo      Fix: Run install-all.cmd
echo.
echo   2. Build error in React
echo      Fix: Check frontend terminal for errors
echo.
echo   3. Port 5173 blocked
echo      Fix: Close other apps using port 5173
echo.
pause
