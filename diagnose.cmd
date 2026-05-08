@echo off
echo ========================================
echo SafeHer AI - Diagnostic Script
echo ========================================
echo.

echo [1/5] Checking Node.js installation...
node --version 2>nul
if %errorlevel% neq 0 (
    echo ERROR: Node.js is not installed!
    echo Download from: https://nodejs.org/
    goto :end
) else (
    echo OK: Node.js is installed
)
echo.

echo [2/5] Checking npm installation...
call npm --version 2>nul
if %errorlevel% neq 0 (
    echo ERROR: npm is not available!
    goto :end
) else (
    echo OK: npm is available
)
echo.

echo [3/5] Checking backend dependencies...
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\backend"
if exist "node_modules" (
    echo OK: Backend node_modules exists
) else (
    echo WARNING: Backend dependencies not installed
    echo Run: npm install
)
echo.

echo [4/5] Checking frontend dependencies...
cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\frontend"
if exist "node_modules" (
    echo OK: Frontend node_modules exists
) else (
    echo WARNING: Frontend dependencies not installed
    echo Run: npm install
)
echo.

echo [5/5] Checking environment files...
if exist ".env" (
    echo OK: Frontend .env exists
) else (
    echo ERROR: Frontend .env is missing!
)

cd "c:\Users\sride\OneDrive\Desktop\AI Women Safety Web App\backend"
if exist ".env" (
    echo OK: Backend .env exists
) else (
    echo ERROR: Backend .env is missing!
)
echo.

echo ========================================
echo Diagnostic Complete
echo ========================================
echo.
echo Next Steps:
echo 1. If dependencies are missing, run: npm install
echo 2. Start backend: npm run dev (in backend folder)
echo 3. Start frontend: npm run dev (in frontend folder)
echo 4. Open: http://localhost:5173
echo.

:end
pause
