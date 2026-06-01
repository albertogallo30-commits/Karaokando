@echo off
REM Quick Install Script - Windows
REM Installa rapidamente Karaokando sul dispositivo Android

setlocal enabledelayedexpansion

color 0B
cls

echo.
echo ========================================
echo   Karaokando - Quick Install
echo ========================================
echo.

if "%1"==" " (
    echo [ERRORE] File APK non specificato
    echo.
    echo Uso: quick-install.bat karaokando-release.apk
    pause
    exit /b 1
)

set "APK_FILE=%1"

if not exist "!APK_FILE!" (
    echo [ERRORE] File APK non trovato: !APK_FILE!
    pause
    exit /b 1
)

echo [INFO] File APK trovato: !APK_FILE!
echo.

echo [INFO] Verifica Android SDK...
if not defined ANDROID_HOME (
    if exist "%LOCALAPPDATA%\Android\Sdk" (
        set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
    ) else (
        echo [ERRORE] Android SDK non trovato
        pause
        exit /b 1
    )
)

if not defined PATH_EXTENDED (
    set "PATH=!ANDROID_HOME!\platform-tools;!PATH!"
    set "PATH_EXTENDED=1"
)

echo [OK] Android SDK trovato
echo.

echo [INFO] Ricerca dispositivi...
adb devices
echo.

echo [INFO] Installazione dell'app...
echo.

adb install -r "!APK_FILE!"

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERRORE] Installazione fallita
    pause
    exit /b 1
)

echo.
echo [OK] App installata con successo!
echo.

echo [INFO] Configurazione cartelle...
adb shell mkdir -p /sdcard/Android/data/com.karaokando/files/Music

echo [OK] Pronto!
echo.

echo [INFO] Avvio app...
adb shell am start -n com.karaokando/.ui.MainActivity

echo.
echo ========================================
echo   Installation Complete!
echo ========================================
echo.

echo [OK] Karaokando avviato sul dispositivo!
echo.
echo Prossimi passi:
echo 1. Collega il dispositivo al computer
echo 2. Aggiungi file musicali nella cartella Music
echo 3. Apri l'app e tocca '+' per scansionare
echo.

pause
