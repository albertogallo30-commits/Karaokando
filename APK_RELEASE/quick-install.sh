#!/bin/bash

echo ""
echo "========================================"
echo "  Karaokando - Quick Install"
echo "========================================"
echo ""

if [ $# -eq 0 ]; then
    echo "[ERRORE] File APK non specificato"
    echo ""
    echo "Uso: ./quick-install.sh karaokando-release.apk"
    exit 1
fi

APK_FILE="$1"

if [ ! -f "$APK_FILE" ]; then
    echo "[ERRORE] File APK non trovato: $APK_FILE"
    exit 1
fi

echo "[INFO] File APK trovato: $APK_FILE"
echo ""

echo "[INFO] Verifica Android SDK..."
if [ -z "$ANDROID_HOME" ]; then
    if [ -d "$HOME/Library/Android/sdk" ]; then
        export ANDROID_HOME="$HOME/Library/Android/sdk"
    elif [ -d "$HOME/Android/Sdk" ]; then
        export ANDROID_HOME="$HOME/Android/Sdk"
    else
        echo "[ERRORE] Android SDK non trovato"
        exit 1
    fi
fi

if ! command -v adb &> /dev/null; then
    export PATH="$ANDROID_HOME/platform-tools:$PATH"
fi

echo "[OK] Android SDK trovato"
echo ""

echo "[INFO] Ricerca dispositivi..."
adb devices
echo ""

echo "[INFO] Installazione dell'app..."
echo ""

if ! adb install -r "$APK_FILE"; then
    echo ""
    echo "[ERRORE] Installazione fallita"
    exit 1
fi

echo ""
echo "[OK] App installata con successo!"
echo ""

echo "[INFO] Configurazione cartelle..."
adb shell mkdir -p /sdcard/Android/data/com.karaokando/files/Music

echo "[OK] Pronto!"
echo ""

echo "[INFO] Avvio app..."
adb shell am start -n com.karaokando/.ui.MainActivity

echo ""
echo "========================================"
echo "  Installation Complete!"
echo "========================================"
echo ""

echo "[OK] Karaokando avviato sul dispositivo!"
echo ""
echo "Prossimi passi:"
echo "1. Collega il dispositivo al computer"
echo "2. Aggiungi file musicali nella cartella Music"
echo "3. Apri l'app e tocca '+' per scansionare"
echo ""
