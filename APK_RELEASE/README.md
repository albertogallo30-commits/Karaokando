# Karaokando - APK Pre-compilato

## Download e Installazione Rapida

### Opzione 1: Installazione Automatica (Windows)

1. Scarica il file `karaokando-release.apk` da questa cartella
2. Collega il dispositivo Android via USB
3. Esegui il file `quick-install.bat`
4. L'app sarà installata automaticamente!

### Opzione 2: Installazione Automatica (Mac/Linux)

1. Scarica il file `karaokando-release.apk`
2. Collega il dispositivo Android via USB
3. Apri Terminal e vai nella cartella di download
4. Esegui:
```bash
chmod +x quick-install.sh
./quick-install.sh karaokando-release.apk
```

### Opzione 3: Installazione Manuale

1. Scarica `karaokando-release.apk`
2. Collega il dispositivo via USB
3. Abilita Debug USB:
   - Impostazioni > Info telefono
   - Tocca "Numero build" 7 volte
   - Torna a Impostazioni > Opzioni sviluppatore
   - Abilita "Debug USB"
4. Apri Terminal/Prompt e esegui:
```bash
adb install karaokando-release.apk
```

---

## Requisiti Minimi

- Android 7.0+ (API 24)
- 50 MB di spazio libero
- USB Debug abilitato

## Contenuto dell'APK

✅ Jetpack Compose UI moderna
✅ Media3 ExoPlayer
✅ Sincronizzazione testi in tempo reale
✅ Supporto MP3, FLAC, WAV, OGG, M4A
✅ Parser LRC, SRT, VTT
✅ Android Auto supportato
✅ Gestione licenze Creative Commons
✅ Database Room interno

---

## Dopo l'installazione

1. Apri l'app Karaokando
2. Aggiungi file musicali in:
   `/sdcard/Android/data/com.karaokando/files/Music/`
3. Aggiungi file testi sincronizzati (.lrc, .srt, .vtt)
4. Tocca il pulsante "+" per scansionare
5. Seleziona una canzone e inizia a cantare! 🎤

---

## Troubleshooting

**"Dispositivo non trovato"**
- Verifica che Debug USB sia abilitato
- Prova a scollegare e ricollegare

**"Installazione fallita"**
- Disinstalla versioni precedenti
- Prova: `adb install -r karaokando-release.apk`

**"Permessi negati"**
- Accetta i permessi quando richiesti
- Vai a Impostazioni > App > Karaokando > Permessi

---

## Versione

- **v1.0.0**
- Rilascio: 2026-06-01
- Build: Release

---

## Supporto

Per problemi o suggerimenti:
https://github.com/albertogallo30-commits/Karaokando/issues

🎤 **Buon Karaoke!**
