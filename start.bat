@echo off
title Telegram Login Bot
color 0A
echo.
echo  =========================================
echo   Telegram Login Bot - Starting...
echo  =========================================
echo.

:: Check .env exists
if not exist .env (
    echo  ERROR: .env file not found!
    echo  Copy .env.example to .env and fill in your credentials.
    pause
    exit /b 1
)

:: Check API_ID is set
findstr /C:"API_ID=your" .env >nul 2>&1
if not errorlevel 1 (
    echo  ERROR: .env still has placeholder values!
    echo  Please edit .env with your real BOT_TOKEN, API_ID and API_HASH.
    pause
    exit /b 1
)

echo  Starting server + bot with PM2...
echo.

:: Start with PM2
call pm2 start pm2.config.js

echo.
echo  =========================================
echo   Both processes are running!
echo   Server: http://localhost:3000
echo   To view logs:   pm2 logs
echo   To stop all:    pm2 stop all
echo   To restart:     pm2 restart all
echo  =========================================
echo.

:: Open the log viewer
call pm2 logs
