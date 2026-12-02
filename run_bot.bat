@echo off
setlocal
title Media Downloader - Telegram Botu

cd /d "%~dp0"
python bot.py
if errorlevel 1 (
    echo.
    echo Telegram botu baslatilirken bir hata olustu.
    pause
)
