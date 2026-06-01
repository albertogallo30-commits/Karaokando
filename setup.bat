@echo off
REM Script di setup automatico per Karaokando (Windows)

echo.
echo ========================
echo   Karaokando Setup
echo ========================
echo.

REM Controlla se adb è disponibile
where adb >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERRORE] Android SDK non trovato.
    echo Installa Android Studio da: https://developer.android.com/studio
    pause
    exit /b 1
)

echo [OK] Android SDK trovato
echo.

REM Controlla dispositivi connessi
echo [INFO] Ricerca dispositivi Android connessi...
echo.

adb devices

echo.
echo [INFO] Build del progetto...
echo.

if exist "gradlew.bat" (
    call gradlew.bat clean build
) else (
    echo [ERRORE] File gradlew.bat non trovato.
    echo Esegui lo script dalla radice del progetto.
    pause
    exit /b 1
)

if %ERRORLEVEL% NEQ 0 (
    echo [ERRORE] Build fallito.
    pause
    exit /b 1
)

echo.
echo [OK] Build completato
echo.
echo [INFO] Installazione dell'app...
echo.

adb install -r app\build\outputs\apk\debug\app-debug.apk

if %ERRORLEVEL% NEQ 0 (
    echo [ERRORE] Installazione fallita.
    pause
    exit /b 1
)

echo.
echo [OK] App installata
echo.
echo [INFO] Avvio dell'app...
echo.

adb shell am start -n com.karaokando/.ui.MainActivity

echo.
echo ========================
echo   Setup Completato!
echo ========================
echo.
echo Prossimi passi:
echo 1. Crea la cartella Music
echo 2. Aggiungi file audio (MP3, FLAC, WAV, OGG, M4A)
echo 3. Aggiungi file testi (.lrc, .srt, .vtt)
echo 4. Apri l'app e tocca il pulsante + per scansionare
echo.
pause
