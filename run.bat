@echo off
setlocal
title Media Downloader

cd /d "%~dp0"
python app.py
if errorlevel 1 (
    echo.
    echo Uygulama baslatilirken bir hata olustu.
    pause
)
