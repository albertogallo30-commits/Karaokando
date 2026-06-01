#!/bin/bash

################################################################################
# Karaokando - Script di Setup Completo Automatico (Linux/Mac)
################################################################################

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[OK]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERRORE]${NC} $1"
}

print_header() {
    echo ""
    echo -e "${BLUE}========================================${NC}"
    echo -e "${BLUE}  Karaokando - Setup Automatico${NC}"
    echo -e "${BLUE}========================================${NC}"
    echo ""
}

print_header

log_info "Verifica dei prerequisiti..."
echo ""

if ! command -v java &> /dev/null; then
    log_error "Java non trovato"
    exit 1
fi
log_success "Java trovato"

if ! command -v git &> /dev/null; then
    log_error "Git non trovato"
    exit 1
fi
log_success "Git trovato"

if [ -z "$ANDROID_HOME" ]; then
    if [ -d "$HOME/Library/Android/sdk" ]; then
        export ANDROID_HOME="$HOME/Library/Android/sdk"
    elif [ -d "$HOME/Android/Sdk" ]; then
        export ANDROID_HOME="$HOME/Android/Sdk"
    else
        log_error "Android SDK non trovato"
        exit 1
    fi
fi
log_success "Android SDK trovato: $ANDROID_HOME"

if ! command -v adb &> /dev/null; then
    export PATH="$ANDROID_HOME/platform-tools:$PATH"
fi

if ! command -v adb &> /dev/null; then
    log_error "ADB non trovato"
    exit 1
fi
log_success "ADB trovato"

echo ""
log_info "Ricerca dispositivi Android connessi..."
echo ""

DEVICES=$(adb devices | grep -v "List of" | grep -v "^$" | grep "device$" | awk '{print $1}')

if [ -z "$DEVICES" ]; then
    log_error "Nessun dispositivo trovato!"
    echo ""
    log_info "Assicurati che:"
    echo "  1. Il dispositivo sia connesso via USB"
    echo "  2. Debug USB sia abilitato"
    exit 1
fi

echo "Dispositivi:"
echo "$DEVICES" | nl
SELECTED_DEVICE=$(echo "$DEVICES" | head -n 1)
log_success "Dispositivo: $SELECTED_DEVICE"

echo ""
log_info "Build del progetto..."
echo ""

if [ ! -f "gradlew" ]; then
    log_error "gradlew non trovato"
    exit 1
fi

chmod +x gradlew

if ! ./gradlew clean build -x test; then
    log_error "Build fallito"
    exit 1
fi

log_success "Build completato"
echo ""

log_info "Installazione dell'app..."
echo ""

APK_PATH="app/build/outputs/apk/debug/app-debug.apk"

if [ ! -f "$APK_PATH" ]; then
    log_error "APK non trovato"
    exit 1
fi

if ! adb -s "$SELECTED_DEVICE" install -r "$APK_PATH"; then
    log_error "Installazione fallita"
    exit 1
fi

log_success "App installata"
echo ""

log_info "Configurazione cartelle e permessi..."
echo ""

adb -s "$SELECTED_DEVICE" shell mkdir -p /sdcard/Android/data/com.karaokando/files/Music
adb -s "$SELECTED_DEVICE" shell pm grant com.karaokando android.permission.READ_EXTERNAL_STORAGE 2>/dev/null || true
adb -s "$SELECTED_DEVICE" shell pm grant com.karaokando android.permission.ACCESS_MEDIA_LOCATION 2>/dev/null || true

log_success "Configurazione completata"
echo ""

log_info "Avvio dell'app..."
echo ""

if adb -s "$SELECTED_DEVICE" shell am start -n com.karaokando/.ui.MainActivity; then
    log_success "App avviata"
else
    log_error "Errore nell'avvio dell'app"
    exit 1
fi

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Setup Completato!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

log_success "Karaokando installato e avviato!"
echo ""
echo "Prossimi passi:"
echo ""
echo "1. Aggiungi file musicali in:"
echo "   /sdcard/Android/data/com.karaokando/files/Music/"
echo ""
echo "2. Formati supportati: MP3, FLAC, WAV, OGG, M4A"
echo ""
echo "3. Aggiungi testi sincronizzati (.lrc, .srt, .vtt)"
echo ""
echo "4. Apri l'app e tocca il pulsante '+' per scansionare"
echo ""
echo -e "${BLUE}Buon Karaoke! Divertiti!${NC}"
echo ""
