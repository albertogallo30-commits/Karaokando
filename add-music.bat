@echo off

echo Karaokando - Aggiungi file musicali
echo.

if "%1"==" " (
    echo Uso: %0 file_musicale [file_testo]
    echo.
    echo Esempio:
    echo   %0 canzone.mp3
    echo   %0 canzone.mp3 canzone.lrc
    pause
    exit /b 1
)

set "MUSIC_FILE=%1"
set "LYRICS_FILE=%2"

if not exist "!MUSIC_FILE!" (
    echo Errore: File non trovato: !MUSIC_FILE!
    pause
    exit /b 1
)

echo Caricamento: !MUSIC_FILE!
adb push "!MUSIC_FILE!" /sdcard/Android/data/com.karaokando/files/Music/

if not "!LYRICS_FILE!"==" " if exist "!LYRICS_FILE!" (
    echo Caricamento: !LYRICS_FILE!
    adb push "!LYRICS_FILE!" /sdcard/Android/data/com.karaokando/files/Music/
)

echo Done!
pause
