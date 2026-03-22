@echo off
title Stopping Telegram Login Bot
echo Stopping all processes...
call pm2 stop all
call pm2 delete all
echo Done. All processes stopped.
pause
