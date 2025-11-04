# Sistema Percorsi Ottimali - Algoritmo A*

Sistema per il calcolo di percorsi ottimali tra luoghi di interesse (POI) in diverse città utilizzando l'algoritmo A* con vincolo romboidale adattivo.

## 📋 Requisiti

Prima di avviare il progetto, assicurati di avere installati:

- **Python 3.6 o superiore**
- **SWI-Prolog** (versione recente)
- **Flask** e **Flask-CORS** (verranno installati automaticamente se necessario)

### Installazione SWI-Prolog

#### Windows
Scarica l'installer da [SWI-Prolog](https://www.swi-prolog.org/download/stable) ed esegui l'installazione.

#### macOS
```bash
brew install swi-prolog
```

#### Linux (Ubuntu/Debian)
```bash
sudo apt-get update
sudo apt-get install swi-prolog
```

## 🚀 Installazione e Avvio

### 1. Clona o scarica il progetto

Assicurati di trovarti nella directory del progetto:
```bash
cd <nome-directory-progetto>
```

### 2. Installa le dipendenze Python

Le dipendenze necessarie sono specificate in `requirements.txt`. Per installarle:

```bash
pip install -r requirements.txt
```

Oppure installa manualmente:
```bash
pip install flask flask-cors
```

### 3. Verifica SWI-Prolog

Verifica che SWI-Prolog sia installato correttamente:
```bash
swipl --version
```

Dovresti vedere la versione installata (es: `SWI-Prolog version 9.x.x`).

### 4. Avvia il server

Hai due opzioni per avviare il server:

#### Opzione A: Script automatico (Consigliato)

Esegui lo script di avvio che verifica automaticamente i requisiti:

```bash
python avvia_server.py
```

Lo script:
- Verifica che Python 3.6+ sia installato
- Verifica che SWI-Prolog sia installato
- Installa Flask automaticamente se mancante
- Avvia il server API

#### Opzione B: Avvio manuale

Avvia direttamente il server Flask:

```bash
python api_server.py
```

### 5. Accedi all'interfaccia

Una volta avviato il server, vedrai un messaggio come:
```
🚀 Avvio API Server per Percorsi Ottimali
📊 Knowledge Base: kb_clean.pl
🌐 Server disponibile su: http://127.0.0.1:8000
🗺️ Interfaccia disponibile in: Interfaccia/
```

Apri il browser e vai all'interfaccia HTML della città desiderata. Esempi disponibili:
- `Interfaccia/mappaRoma.html`
- `Interfaccia/mappaBarcellona.html`

Oppure apri direttamente i file HTML dal file manager.

## 📁 Struttura del Progetto

```
<nome-directory-progetto>/
│
├── kb_clean.pl                    # Knowledge Base Prolog (dati e algoritmi)
├── api_server.py                  # Server Flask API
├── avvia_server.py                # Script di avvio automatico
├── requirements.txt                # Dipendenze Python
├── README.md                       # Questo file
│
├── Interfaccia/
│   ├── mappaRoma.html             # Interfaccia web per Roma
│   ├── mappaBarcellona.html       # Interfaccia web per Barcellona
│   ├── Immagini/                  # Immagini dei POI
│   │   ├── Roma/
│   │   └── Barcellona/
│   └── ...
│
└── CSSFolder/
    └── stilecitta.css             # Stili CSS
```

## 🎯 Utilizzo

### Interfaccia Web

1. Apri l'interfaccia HTML della città desiderata dal browser (es. `Interfaccia/mappaRoma.html` o `Interfaccia/mappaBarcellona.html`)
2. Clicca su un punto di partenza (marker verde) sulla mappa
3. Clicca su un punto di arrivo (marker rosso) sulla mappa
4. Clicca sul pulsante "Calcola Percorso"
5. Il sistema calcolerà il percorso ottimale utilizzando l'algoritmo A*
6. Il percorso verrà visualizzato sulla mappa con i punti intermedi

### Caratteristiche

- **Algoritmo A*** con funzione euristica euclidea
- **Vincolo romboidale adattivo** per ridurre la complessità computazionale
- **Calcolo del costo** basato su distanza e valutazione media dei POI
- **Percorsi ottimali** tra qualsiasi coppia di POI nella città selezionata
- **Supporto multi-città**: il sistema può essere utilizzato con diverse città configurate nella knowledge base

## ⚙️ Configurazione

### Modifica della Porta

Se la porta 8000 è già in uso, modifica `api_server.py`:

```python
app.run(host='127.0.0.1', port=8000)  # Cambia 8000 con una porta libera
```

### Timeout Query Prolog

Il timeout di default per le query Prolog è 30 secondi. Per modificarlo, edita `api_server.py`:

```python
result = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=30)
```

## 🔧 Risoluzione Problemi

### Il server non si avvia

1. Verifica che Python sia installato: `python --version`
2. Verifica che SWI-Prolog sia installato: `swipl --version`
3. Installa le dipendenze: `pip install flask flask-cors`

### Errore "SWI-Prolog non trovato"

- Assicurati che SWI-Prolog sia installato correttamente
- Su Windows, aggiungi SWI-Prolog al PATH di sistema
- Riavvia il terminale dopo l'installazione

### Il browser non si connette al server

1. Verifica che il server sia avviato (dovresti vedere i log nel terminale)
2. Verifica che la porta 8000 non sia bloccata dal firewall
3. Controlla l'URL nella console del browser per errori

### Le query Prolog vanno in timeout

Per percorsi molto lunghi, il calcolo può richiedere più tempo. Il sistema utilizza un'ottimizzazione automatica per percorsi lunghi, ma se il problema persiste:

1. Aumenta il timeout in `api_server.py`
2. Verifica che la Knowledge Base (`kb_clean.pl`) sia corretta

## 📝 Note Tecniche

- **Knowledge Base**: Contiene tutti i dati dei POI (coordinate, valutazioni, categorie, orari) e l'implementazione dell'algoritmo A*
- **API REST**: Il server Flask espone endpoint per calcolare percorsi e recuperare informazioni sui POI
- **Frontend**: Interfaccia HTML/JavaScript che interagisce con l'API tramite fetch
- **Algoritmo**: A* con vincolo romboidale adattivo che limita l'area di ricerca per ottimizzare le performance

## 🛑 Arresto del Server

Per fermare il server, premi `Ctrl+C` nel terminale dove è in esecuzione.

## 📄 Licenza

Questo progetto è stato sviluppato per scopi didattici/accademici.

## 👨‍💻 Autore

**Simone Cea**

---

**Versione**: 1.0  
**Ultima modifica**: 2025

