@echo off
rem -------------------------------------------------
rem  setup_and_build.bat  –  full install + build
rem -------------------------------------------------

rem ==== 1. Go to the project folder
cd /d "C:\Users\SDC29\Desktop\pluzme-main\pluzme-main"
if %errorlevel% neq 0 (
    echo [ERROR] Could not change to project directory.
    pause
    exit /b 1
)

rem ==== 2. Verify Node / npm are available
echo.
node -v >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not installed or not on PATH.
    echo Please download the LTS installer from https://nodejs.org and reinstall.
    pause
    exit /b 1
)
npm -v >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] npm is not available. Re‑install Node.js (adds npm automatically).
    pause
    exit /b 1
)

echo [INFO] Node and npm are present:
node -v
npm -v

rem ==== 3. Clean any previous install artefacts
echo.
echo [INFO] Cleaning old node_modules and lock files...
npm cache clean --force >nul 2>&1
rd /s /q node_modules 2>nul
if exist package-lock.json del /f package-lock.json
if exist yarn.lock del /f yarn.lock

rem ==== 4. Install dependencies (skip optional, allow legacy peers)
echo.
echo [INFO] Installing project dependencies…
npm install --no-optional --legacy-peer-deps
if %errorlevel% neq 0 (
    echo [ERROR] npm install failed. See the messages above.
    pause
    exit /b 1
)

rem ==== 5. Build the Vite app
echo.
echo [INFO] Building the production bundle…
npm run build
if %errorlevel% neq 0 (
    echo [ERROR] Build failed. Review the error output above.
    pause
    exit /b 1
)

rem ==== 6. Show resulting bundle size
echo.
if exist dist (
    echo [SUCCESS] Build completed. Contents of the "dist" folder:
    dir /s /b dist
) else (
    echo [WARN] No "dist" folder found – something may have gone wrong.
)

echo.
echo =========================================================
echo All done! You can now deploy with:
echo   vercel --prod
echo =========================================================
pause