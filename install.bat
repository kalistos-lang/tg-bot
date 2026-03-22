@echo off
title Telegram Login Bot - Installer
color 0A
echo.
echo  =========================================
echo   Telegram Login Bot - Windows Installer
echo  =========================================
echo.

:: Check Node.js
echo [1/5] Checking Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo  ERROR: Node.js not found.
    echo  Download from https://nodejs.org and install, then re-run this script.
    pause
    exit /b 1
)
echo  OK - Node.js found.

:: Check Python
echo [2/5] Checking Python...
python --version >nul 2>&1
if errorlevel 1 (
    echo  ERROR: Python not found.
    echo  Download from https://python.org and install ^(tick "Add to PATH"^), then re-run.
    pause
    exit /b 1
)
echo  OK - Python found.

:: Install Node packages
echo [3/5] Installing Node packages...
call npm install
if errorlevel 1 (
    echo  ERROR: npm install failed.
    pause
    exit /b 1
)
echo  OK - Node packages installed.

:: Install Python packages
echo [4/5] Installing Python packages ^(opentele + telethon^)...
python -m pip install opentele telethon --quiet
if errorlevel 1 (
    echo  WARNING: Python packages failed. tdata conversion may not work.
    echo  Try manually: python -m pip install opentele telethon
) else (
    echo  OK - Python packages installed.
)

:: Install PM2 globally
echo [5/5] Installing PM2 process manager...
call npm install -g pm2
if errorlevel 1 (
    echo  WARNING: PM2 install failed. You can still run manually with start.bat
) else (
    echo  OK - PM2 installed.
)

:: Create .env if it doesn't exist
if not exist .env (
    copy .env.example .env >nul
    echo.
    echo  Created .env file - please edit it before starting!
) else (
    echo  .env already exists - skipping.
)

echo.
echo  =========================================
echo   Installation complete!
echo   Next: edit .env with your credentials
echo   Then run: start.bat
echo  =========================================
echo.
pause
