#!/bin/bash

# Script di setup automatico per Karaokando

echo "🎤 Benvenuto in Karaokando Setup!"
echo ""

# Controlla se Android Studio è installato
if ! command -v adb &> /dev/null; then
    echo "❌ Android SDK non trovato. Installare Android Studio prima."
    echo "Scarica da: https://developer.android.com/studio"
    exit 1
fi

echo "✅ Android SDK trovato"
echo ""

# Controlla dispositivi connessi
echo "🔍 Ricerca dispositivi Android connessi..."
echo ""

devices=$(adb devices | tail -n +2 | awk '{print $1}' | grep -v '^$')

if [ -z "$devices" ]; then
    echo "❌ Nessun dispositivo trovato."
    echo "Per favore:"
    echo "1. Collega il dispositivo via USB"
    echo "2. Abilita Debug USB su Impostazioni → Opzioni sviluppatore"
    echo "3. Ripeti l'esecuzione dello script"
    exit 1
fi

echo "✅ Dispositivi trovati:"
echo "$devices"
echo ""

# Build del progetto
echo "🔨 Build del progetto..."
echo ""

if [ -f "gradlew" ]; then
    chmod +x gradlew
    ./gradlew clean build
else
    echo "❌ File gradlew non trovato. Esegui lo script dalla radice del progetto."
    exit 1
fi

if [ $? -eq 0 ]; then
    echo "✅ Build completato con successo"
else
    echo "❌ Build fallito. Controlla gli errori sopra."
    exit 1
fi

echo ""
echo "📦 Installazione dell'app sul dispositivo..."
echo ""

# Installa l'APK
adb install -r app/build/outputs/apk/debug/app-debug.apk

if [ $? -eq 0 ]; then
    echo "✅ App installata con successo!"
    echo ""
    echo "🚀 Avvio dell'app..."
    adb shell am start -n com.karaokando/.ui.MainActivity
    echo "✅ App avviata!"
else
    echo "❌ Installazione fallita."
    exit 1
fi

echo ""
echo "🎉 Setup completato!"
echo ""
echo "Prossimi passi:"
echo "1. Crea la cartella Music: /sdcard/Android/data/com.karaokando/files/Music/"
echo "2. Aggiungi file audio in formato MP3, FLAC, WAV, OGG o M4A"
echo "3. Aggiungi file testi (.lrc, .srt, .vtt) con lo stesso nome del file audio"
echo "4. Apri l'app e tocca il pulsante + per scansionare la cartella"
echo ""
echo "Divertiti con Karaokando! 🎤🎵"
