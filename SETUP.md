# Karaokando App

## Setup Rapido

### Prerequisiti
- Android Studio (versione 2023.1 o superiore)
- Android SDK 34
- Java 17
- Git

### Installazione

1. **Clone del repository**
```bash
git clone https://github.com/albertogallo30-commits/Karaokando.git
cd Karaokando
```

2. **Apri in Android Studio**
   - File → Open → Seleziona la cartella Karaokando
   - Attendi la sincronizzazione Gradle

3. **Abilita Debug USB sul tuo dispositivo**
   - Impostazioni → Info telefono
   - Tocca "Numero build" 7 volte
   - Torna a Impostazioni → Opzioni sviluppatore
   - Abilita "Debug USB"

4. **Collega il dispositivo via USB**
   - Android Studio dovrebbe rilevare il dispositivo automaticamente

5. **Installa l'app**
   - Clicca il pulsante Run (▶️) in Android Studio
   - Seleziona il tuo dispositivo
   - Attendi il build e l'installazione

### Configurazione API (Opzionale)

Per usare Genius per i testi sincronizzati:

1. Vai su https://genius.com/api-clients
2. Accedi o crea un account
3. Crea una nuova API Client
4. Copia il token di accesso
5. Nel file `local.properties` aggiungi:
```
GENIUS_API_KEY=your_token_here
```

### Aggiungere Canzoni

1. Crea una cartella `Music` in:
   - `/sdcard/Android/data/com.karaokando/files/Music/`

2. Aggiungi file audio supportati:
   - MP3, FLAC, WAV, OGG, M4A

3. Per i testi sincronizzati, aggiungi accanto al file audio:
   - File .lrc (Lyric file)
   - File .srt (SubRip)
   - File .vtt (WebVTT)

### Uso dell'app

1. Apri Karaokando
2. Tocca il pulsante + per scansionare la cartella Music
3. Seleziona una canzone per riprodurla
4. I testi sincronizzati appariranno automaticamente
5. Usa i controlli per play/pausa e navigazione

### Troubleshooting

**Problema: "Dispositivo non rilevato"**
- Verifica che Debug USB sia abilitato
- Prova a scollegare e ricollegare il cavo
- Installa i driver USB appropriati

**Problema: "Build fallito"**
- Esegui `./gradlew clean build` da terminale
- Verifica che Java 17 sia installato: `java -version`

**Problema: "Nessuna canzone trovata"**
- Verifica il percorso della cartella Music
- Assicurati che i file audio siano in formato supportato
- Controlla i permessi di lettura/scrittura

## Licenza

MIT License - Vedi LICENSE.md per dettagli
