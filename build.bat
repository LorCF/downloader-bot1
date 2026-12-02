@echo off
setlocal
title Media Downloader - Derleme

cd /d "%~dp0"

echo ==============================================
echo   Media Downloader - Derleme ve Kurulum
echo ==============================================
echo.

python -m PyInstaller --clean -y MediaDownloader.spec
if errorlevel 1 (
    echo.
    echo [HATA] PyInstaller derlemesi tamamlanamadi.
    pause
    exit /b 1
)

echo.
echo [2/2] Inno Setup kurulum dosyasi olusturuluyor...
set "ISCC="
for %%P in (
    "%LOCALAPPDATA%\Programs\Inno Setup 6\ISCC.exe"
    "C:\Program Files (x86)\Inno Setup 6\ISCC.exe"
    "C:\Program Files\Inno Setup 6\ISCC.exe"
    "%LOCALAPPDATA%\Programs\Antigravity IDE\resources\app\node_modules\innosetup\bin\ISCC.exe"
) do (
    if exist %%P set "ISCC=%%~P"
)

if not defined ISCC (
    echo.
    echo [HATA] Inno Setup bulunamadi.
    echo Kurulum paketi olusturulmadi. ISCC.exe yolu ekleyin veya Inno Setup kurun.
    pause
    exit /b 1
)

"%ISCC%" "installer.iss"
if errorlevel 1 (
    echo.
    echo [HATA] Inno Setup kurulumu tamamlanamadi.
    pause
    exit /b 1
)

echo.
echo ==============================================
echo   ISLEM TAMAMLANDI
echo   Kurulum: dist\MediaDownloader_Setup.exe
echo ==============================================
pause
