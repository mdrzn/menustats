<p align="center"><img src="docs/logo.png" width="96" alt="Logo di MenuStats"></p>

<h1 align="center"><a href="https://github.com/mdrzn/menustats/releases"><img align="right" height="20" src="https://img.shields.io/github/downloads/mdrzn/menustats/total?color=2ea44f" alt="Download delle release"></a> <a href="README.it.md" title="Italiano"><img align="right" width="22" height="22" src="https://github.githubassets.com/images/icons/emoji/unicode/1f1ee-1f1f9.png?v8" alt="IT"></a><a href="README.md" title="English"><img align="right" width="22" height="22" src="https://github.githubassets.com/images/icons/emoji/unicode/1f1ec-1f1e7.png?v8" alt="EN"></a>&nbsp; MenuStats</h1>

<p align="center">Un monitor di sistema gratuito e open source per la barra dei menu di macOS, pensato per chi sviluppa.<br>
Risorse, app, porte, agenti AI, volume per app e controllo dello stop del Mac in un solo pannello.</p>

<p align="center"><img src="docs/tour.webp" width="420" alt="Panoramica di MenuStats"></p>

## Funzionalità

| | |
|---|---|
| ![System](docs/tab-system.png) | **Sistema** — CPU per core (utente/sistema), dettaglio della memoria e pressione, swap, GPU, disco, batteria, stato termico, con **storia in tempo reale, 1 ora e 24 ore** (salvata tra riavvii). Temperature di chip/SSD, velocità ventole e consumo energetico (sperimentale). Batteria di periferiche Bluetooth (toppi Apple, AirPods). |
| ![Apps](docs/tab-apps.png) | **App** — una riga per app: helper, renderer e servizi XPC si raggruppano nell'app che le possiede. Espandere per vedere ogni processo, ispezionarne la firma del codice (firmatario, Team ID, runtime hardizzato, sandbox, Rosetta), e **riavviare**, chiudere o forzare la chiusura di un'app — oppure lasciare a MenuStats il compito di **riavviarla automaticamente** quando supera un limite di memoria. |
| ![Ports](docs/tab-ports.png) | **Porte** — ogni porta in ascolto con ciò che serve (`next dev`, `vite`…), la cartella del progetto, chi l'ha avviata (Claude Code, Codex, Terminale, Docker), locale vs rete, e **server di sviluppo orfani**. Aprire o copiare l'URL, fermare il processo. Container Docker con le loro mappature delle porte. |
| ![Agents](docs/tab-agents.png) | **Agenti AI** — sessioni in esecuzione di Claude Code, Codex, Gemini CLI, Aider, OpenCode, Cursor Agent, Amp e Goose: progetto, terminale, tempo di attività, CPU/memoria dell'albero del processo completo, porte aperte, occupate o in attesa. Per Claude Code anche il **modello, uso dei token e ultimo messaggio**, letto dai suoi log locali. |
| ![Network](docs/tab-network.png) | **Rete** — download/upload in tempo reale, storia 1 h / 24 h, **dati usati oggi e questo mese**, traffico per app, segnale Wi-Fi e velocità di collegamento, VPN attiva (es. Tailscale), e un **test di velocità** usando il `networkQuality` integrato da Apple. |
| ![Volume](docs/volume.webp) | **Volume** — selettore dispositivo output/input, volume master, *"microfono usato da..."*, e un **volume per app sperimentale** (0–150 %, ricordato per app, nessun driver audio). |
| ![Mac sempre attivo](docs/tab-awake.png) | **Mantieni attivo** — impedisci al Mac di andare in stop per 15 minuti, per 1–4 ore o a tempo indeterminato. Puoi anche farlo **automaticamente** mentre un agente AI lavora, un server di sviluppo è attivo o il Mac è collegato alla corrente. Controlla quali app impediscono lo stop. |

<p align="center"><img src="docs/overview.webp" width="420" alt="Panoramica con grafici in tempo reale"></p>

La scheda **Sintesi** mostra una card *"Attenzione necessaria"* per la pressione della memoria, un disco quasi pieno, il throttling termico, le app che consumano troppo la CPU e i server di sviluppo orfani — ognuno con una correzione in un clic.

### Notifiche

Ricevi una notifica quando **un agente AI finisce o ti aspetta**, un **server di sviluppo si spegne** da solo, un'app viene **riavviata automaticamente**, il disco è quasi pieno, la memoria è sotto pressione o il Mac è molto caldo. Ogni tipo può essere disattivato; cliccando su una notifica apri la scheda corrispondente.

### Personalizza la barra dei menu

<p><img src="docs/menubar.webp" width="560" alt="Stili della barra dei menu"></p>

- **Elementi:** CPU, memoria, rete, GPU, temperatura, alimentazione, spazio disco usato o libero, batteria, porte, agenti AI, ora e data, indirizzo IP pubblico, ping, uptime, oltre agli indicatori *keep-awake* e *microfono* che appaiono solo quando attivi.
- **Un elemento o molti:** mostra tutto in un unico elemento, o un elemento per voce — cliccando su ciascuno apri il pannello sulla scheda corrispondente (⌘-trascina per riordinare).
- **Dieci look:** impilati, compatto, grafico, colonne, anello, barra, gauges, pill, contorno, icone.
- **Colori e etichette:** valori nella barra dei menu nel tuo colore di accento, o verde → rosso in base al carico con le tue soglie; etichette personalizzate o nascoste; cifre di sistema, arrotondate o monospaziato.
- **Modalità minimale:** solo un'icona che diventa gialla o rossa quando qualcosa richiede attenzione.

### Temi

| Graphite | Midnight | Paper | Alto contrasto |
|---|---|---|---|
| ![Graphite](docs/theme-graphite.png) | ![Midnight](docs/theme-midnight.png) | ![Paper](docs/theme-paper.png) | ![Alto contrasto](docs/theme-contrast.png) |

*Automatico* segue l'aspetto chiaro/scuro di macOS. Inoltre: sette colori di accento o qualsiasi colore che ti piace, colori per area (CPU, memoria, rete…), testo compatto/normale/grande, pannello opaco o traslucido.

<p><img src="docs/settings.png" width="560" alt="Impostazioni"></p>

**Inglese e italiano**. Segui la lingua del sistema oppure sceglila tu. **⌥⌘M** apre il pannello e **⌥⌘1…8** passa alla scheda corrispondente. Non servono permessi di Accessibilità.

## Installa

### Opzione 1 — Homebrew

```sh
brew tap mdrzn/tap && brew trust mdrzn/tap      # once: Homebrew asks you to trust third-party taps
brew install --cask --no-quarantine mdrzn/tap/menustats
```

Aggiorna con `brew upgrade --cask menustats`.

`--no-quarantine` salta il blocco Gatekeeper al primo avvio descritto di seguito (MenuStats non è notarizzato). Senza di esso, Homebrew installa l'app normalmente e devi consentirla una volta come nell'Opzione 2.

### Opzione 2 — Scarica l'app

1. Scarica `MenuStats.zip` dall’[ultima release](https://github.com/mdrzn/menustats/releases/latest) ed estrai l’archivio.
2. Sposta `MenuStats.app` nella cartella **Applicazioni** e aprilo. L'icona appare nella barra dei menu.

Apple Silicon e Intel, macOS 14.2 o versioni successive.

#### "MenuStats non può essere aperto" — consentilo comunque

MenuStats è gratuito e open source, ma non è notarizzato da Apple (ci vuole un account sviluppatore a pagamento), quindi **Gatekeeper** lo blocca la prima volta. L'app non è rotta o dannosa: puoi leggere e costruire il codice sorgente da solo (Opzione 3).

1. Fai doppio clic su `MenuStats.app`. Quando appare l'avviso, clicca su **Fatto** (non "Sposta nel Cestino").
2. Apri **Impostazioni di sistema → Privacy e sicurezza**.
3. Nella sezione **Sicurezza**, vedrai *"MenuStats è stato bloccato per proteggere il tuo Mac"*. Clicca su **Apri comunque**.
4. Conferma con la tua password o Touch ID, poi clicca su **Apri**.

Servito solo una volta. Oppure, da Terminal: `xattr -dr com.apple.quarantine /Applications/MenuStats.app`

### Opzione 3 — Compilazione dai sorgenti

Serve macOS 14.2+ e gli Xcode Command Line Tools (`xcode-select --install`), senza progetto Xcode. Un'app costruita localmente non viene bloccata da Gatekeeper.

```sh
git clone https://github.com/mdrzn/menustats.git
cd menustats
./build.sh              # builds MenuStats.app for this Mac
open MenuStats.app
```

- `./build.sh --universal` costruisce un'app Apple Silicon + Intel e `MenuStats.zip`.
- `./make-screenshots.sh` e `./make-demos.sh` rigenerano le immagini e le animazioni sopra con dati di dimostrazione (`make-demos.sh` richiede `img2webp`: `brew install webp`).
- `./make-icon.sh` rigenera l'icona dell'app.

## Aggiornamenti automatici

Sparkle controlla GitHub ogni giorno e verifica le firme del feed e dell'archivio. Apri Impostazioni → Generale per modificare le preferenze o controllare ora.

MenuStats può ora riavviarsi per installare un aggiornamento verificato dopo 30 secondi senza input di tastiera o mouse, una volta chiusi il pannello e le impostazioni, con Keep Awake spento e nessun tocco audio per app attivo. Disattiva il riavvio inattivo per installare all'uscita, o disabilita i download automatici per revisionare gli aggiornamenti prima.

Il primo build scarica lo Sparkle SDK fissato e controlla il digest SHA-256. Per pubblicare, commit il nuovo `VERSION` ed esegui `./prepare-release.sh` con la chiave originale in Keychain (`app.menustats`). Allega sia `MenuStats.zip` che `appcast.xml` da `dist/vX.Y.Z` all'ultimo rilascio stabile GitHub etichettato `vX.Y.Z`. Tieni una copia privata della chiave fuori dal repository.

## Funzionalità sperimentali — leggi prima

- **Sensori (temperature, ventole, alimentazione)** usano interfacce private macOS (IOHIDEventSystem e SMC), come fanno altri monitor open-source. Sono solo lettura, ma un aggiornamento macOS potrebbe romperli; MenuStats nasconde quindi semplicemente i valori.
- **Volume per app** è **spento di default**. macOS non ha volume per app, quindi MenuStats usa Core Audio *process taps* (macOS 14.2+): il suono dell'app viene catturato, silenziato alla fonte e riprodotto al volume che scegli. Questo richiede il permesso **Registrazione Audio Sistema**. L'audio non viene mai registrato o salvato. Chiudere MenuStats restituisce il suono alle app.
- **Nome rete Wi-Fi**: macOS rivela solo ai permessi di posizione, quindi MenuStats mostra segnale e velocità ma solitamente non il nome.

## Privacy

Tutto viene calcolato localmente: nessun analytics, nessun account. Le informazioni porta e processo provengono da `lsof`, `nettop` e `libproc`; i dati Docker dal tuo proprio `docker` CLI se installato; i dettagli Claude Code dai suoi log in `~/.claude/projects`, solo lettura.

MenuStats contatta Internet solo per cose che puoi vedere e spegnere:

| Cosa | Dove | Quando |
|---|---|---|
| Controllo aggiornamenti e download | `github.com`, `release-assets.githubusercontent.com` | una volta al giorno; *Impostazioni → Generale* |
| Indirizzo IP pubblico | `api.ipify.org` | solo se aggiungi l'elemento *Indirizzo IP pubblico* |
| Ping | il host che scegli (predefinito `1.1.1.1`) | solo se aggiungi l'elemento *Ping* |
| Test velocità | server di Apple tramite `networkQuality` | solo quando clicchi su *Esegui test* |

## Note

- Ispirato dall'idea dietro [Stat Space](https://statspace.app/), un monitor commerciale della barra dei menu. MenuStats è un progetto open-source indipendente creato da zero e non condivide codice o asset con esso.

## Crediti

Realizzato da [mdrzn](https://github.com/mdrzn). GPL-3.0-or-later, vedi [LICENSE](LICENSE).
