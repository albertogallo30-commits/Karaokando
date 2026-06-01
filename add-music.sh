#!/bin/bash

echo "Karaokando - Aggiungi file musicali"
echo ""

if [ $# -eq 0 ]; then
    echo "Uso: $0 file_musicale [file_testo]"
    echo ""
    echo "Esempio:"
    echo "  $0 canzone.mp3"
    echo "  $0 canzone.mp3 canzone.lrc"
    exit 1
fi

MUSIC_FILE="$1"
LYRICS_FILE="$2"

if [ ! -f "$MUSIC_FILE" ]; then
    echo "Errore: File non trovato: $MUSIC_FILE"
    exit 1
fi

echo "Caricamento: $MUSIC_FILE"
adb push "$MUSIC_FILE" /sdcard/Android/data/com.karaokando/files/Music/

if [ ! -z "$LYRICS_FILE" ] && [ -f "$LYRICS_FILE" ]; then
    echo "Caricamento: $LYRICS_FILE"
    adb push "$LYRICS_FILE" /sdcard/Android/data/com.karaokando/files/Music/
fi

echo "Done!"
