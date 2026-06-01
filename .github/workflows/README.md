# GitHub Actions Workflows

Questo progetto utilizza GitHub Actions per l'automazione CI/CD.

## Workflows disponibili

### 1. Build and Release APK (`build-apk.yml`)

**Cosa fa:**
- Compila automaticamente l'app Android
- Genera APK Debug e Release
- Crea Release su GitHub con gli APK allegati
- Disponibile per il download

**Trigger:**
- Push su `main`, `dev/initial-setup`, `develop`
- Pull request
- Manuale (workflow_dispatch)

**Output:**
- `karaokando-debug.apk` - APK per testing
- `karaokando-release.apk` - APK per distribuzione

---

### 2. Code Quality Check (`code-quality.yml`)

**Cosa fa:**
- Esegue Lint per controllare la qualità del codice
- Esegue unit test
- Genera report di qualità

**Trigger:**
- Push su `main`, `dev/initial-setup`, `develop`
- Pull request

**Output:**
- Lint results HTML
- Test results

---

## Come scaricare gli APK

### Opzione 1: Da GitHub Actions (Artifacts)

1. Vai su https://github.com/albertogallo30-commits/Karaokando/actions
2. Seleziona il workflow più recente
3. Scorri fino in fondo e troverai gli artefatti
4. Clicca su `karaokando-release` o `karaokando-debug`
5. Scarica il file APK

### Opzione 2: Da GitHub Releases

1. Vai su https://github.com/albertogallo30-commits/Karaokando/releases
2. Seleziona il release più recente
3. Scarica l'APK da lì

---

## Installazione dell'APK

### Windows
```bash
adb install -r karaokando-release.apk
```

### Mac/Linux
```bash
adb install -r karaokando-release.apk
```

Oppure usa gli script di installazione rapida:
```bash
./quick-install.sh karaokando-release.apk
```

---

## Variabili di ambiente

I seguenti secrets possono essere configurati in GitHub:

- `GENIUS_API_KEY` - API key per Genius (opzionale)
- `SPOTIFY_CLIENT_ID` - Spotify API ID (opzionale)
- `SPOTIFY_CLIENT_SECRET` - Spotify API Secret (opzionale)

---

## Troubleshooting

**"Build fallito"**
- Controlla i log del workflow su GitHub Actions
- Verifica che il codice sia sintatticamente corretto

**"APK non trovato"**
- Attendi il completamento del workflow
- Controlla che il branch sia corretto

**"Installazione fallita"**
- Verifica che adb sia installato
- Controlla che il dispositivo sia connesso
- Disinstalla versioni precedenti: `adb uninstall com.karaokando`

---

## Status Badge

Puoi aggiungere il badge di status nel README:

```markdown
[![Build APK](https://github.com/albertogallo30-commits/Karaokando/actions/workflows/build-apk.yml/badge.svg)](https://github.com/albertogallo30-commits/Karaokando/actions/workflows/build-apk.yml)
```

---

## Per ulteriori informazioni

- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Android Build Documentation](https://developer.android.com/build)
- [Gradle Documentation](https://docs.gradle.org/)
