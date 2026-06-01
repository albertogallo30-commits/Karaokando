@echo off
REM Karaokando - Script di Setup Automatico (Windows)

setlocal enabledelayedexpansion
cd /d "%~dp0"

color 0B
cls

echo.
echo ========================================
echo   Karaokando - Setup Automatico
echo ========================================
echo.

echo [INFO] Verifica dei prerequisiti...
echo.

where java >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERRORE] Java non trovato
    pause
    exit /b 1
)
echo [OK] Java trovato

where git >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERRORE] Git non trovato
    pause
    exit /b 1
)
echo [OK] Git trovato

if not defined ANDROID_HOME (
    if exist "%LOCALAPPDATA%\Android\Sdk" (
        set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
    ) else (
        echo [ERRORE] Android SDK non trovato
        pause
        exit /b 1
    )
)
echo [OK] Android SDK trovato

if not defined PATH_EXTENDED (
    set "PATH=!ANDROID_HOME!\platform-tools;!PATH!"
    set "PATH_EXTENDED=1"
)

where adb >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERRORE] ADB non trovato
    pause
    exit /b 1
)
echo [OK] ADB trovato

echo.
echo [INFO] Ricerca dispositivi Android...
echo.

adb devices

echo.
echo [INFO] Build del progetto...
echo.

if not exist "gradlew.bat" (
    echo [ERRORE] gradlew.bat non trovato
    pause
    exit /b 1
)

call gradlew.bat clean build -x test
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERRORE] Build fallito
    pause
    exit /b 1
)

echo.
echo [OK] Build completato
echo.
echo [INFO] Installazione dell'app...
echo.

set "APK_PATH=app\build\outputs\apk\debug\app-debug.apk"

if not exist "!APK_PATH!" (
    echo [ERRORE] APK non trovato
    pause
    exit /b 1
)

adb install -r "!APK_PATH!"
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERRORE] Installazione fallita
    pause
    exit /b 1
)

echo.
echo [OK] App installata
echo.
echo [INFO] Configurazione...
echo.

adb shell mkdir -p /sdcard/Android/data/com.karaokando/files/Music
adb shell pm grant com.karaokando android.permission.READ_EXTERNAL_STORAGE

echo.
echo [INFO] Avvio dell'app...
echo.

adb shell am start -n com.karaokando/.ui.MainActivity
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERRORE] Errore nell'avvio
    pause
    exit /b 1
)

echo.
echo ========================================
echo   Setup Completato!
echo ========================================
echo.
echo [OK] Karaokando installato e avviato!
echo.
echo Prossimi passi:
echo.
echo 1. Aggiungi file musicali in:
echo    /sdcard/Android/data/com.karaokando/files/Music/
echo.
echo 2. Formati: MP3, FLAC, WAV, OGG, M4A
echo.
echo 3. Aggiungi testi (.lrc, .srt, .vtt)
echo.
echo 4. Apri l'app e tocca '+' per scansionare
echo.
echo Buon Karaoke!
echo.

pause
