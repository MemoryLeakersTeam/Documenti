#import "../../Templates/DocumentiGenerici.typ": *

// BOZZA (issue #87). Prima stesura di Chiara per il caching semantico, rivista nel testo; per la
// dashboard FinOps le fonti sono controllate su capitolato (numeri di pagina del PDF) e verbali.
// I punti segnati «da confermare» sono ancora aperti con Var Group.
// BR e US sono dati (sezioni «brs» e «storie»): le tabelle di tracciamento si calcolano da qui.

#show: documento.with(
  titolo: "Analisi dei Requisiti",
  tipo-documento: "Documento Esterno",
  autore: "Gruppo Memory Leakers",
  file-nome: "analisi-dei-requisiti.pdf",
  // Versione, stato, verificatore, firma e registro: li scrive l'automazione dopo il merge
  dati: yaml("analisi-dei-requisiti.yml"),
)

#set heading(numbering: "1.1.1")

// Collegamento a una voce del glossario sul sito
#let g(id, termine) = gloss(url: "https://memoryleakersteam.github.io/glossario#" + id)[#termine]

// Tabella con intestazione colorata, come nel resto della documentazione
#let tabella(colonne, intestazione, ..celle) = table(
  columns: colonne,
  inset: 7pt,
  stroke: 0.5pt + rgb("#49736a"),
  align: left + horizon,
  fill: (x, y) => if y == 0 { rgb("#305b57") } else if calc.even(y) { rgb("#eaf7f2") } else { none },
  table.header(..intestazione.map(t => [*#text(fill: white)[#t]*])),
  ..celle,
)

// Punto ancora da confermare con la proponente
#let dc = text(fill: rgb("#8a3b12"))[_(da confermare con Var Group)_]

// ---------------------------------------------------------------------------
// Dati: Business Requirements
// Ogni fonte è una coppia (sigla, dettaglio): il dettaglio è la pagina del capitolato, se serve
// ---------------------------------------------------------------------------

#let brs = (
  (n: 1, titolo: "Riduzione dei costi di inferenza",
   testo: [Il sistema riconosce le richieste semanticamente equivalenti a quelle già gestite e ne riutilizza le risposte memorizzate. Nelle scelte progettuali prevale il risparmio economico, nel rispetto del limite di extra-latenza.],
   fonti: (("Cap.", "pp. 13, 14"), ("VE 2026-10-26", none), ("DT 2026-11-18", none))),
  (n: 2, titolo: "Mantenimento dei tempi di risposta",
   testo: [Preparazione della richiesta, calcolo dell'embedding e ricerca in cache aggiungono al più 0,5 s rispetto al flusso privo di cache semantica; il salvataggio in cache non incide sul tempo di risposta percepito dall'utente.],
   fonti: (("DT 2026-11-18", none),)),
  (n: 3, titolo: "Estensione nativa di LiteLLM",
   testo: [Il sistema estende LiteLLM mediante un fork della versione 1.91.2, senza reimplementare il proxy e senza introdurre middleware esterni non necessari.],
   fonti: (("Cap.", "pp. 14, 17"), ("VE 2026-10-26", none))),
  (n: 4, titolo: "Protezione dei dati e controllo degli accessi",
   testo: [La cache condivisa non espone dati personali, informazioni riservate o contenuti ai quali l'utente non ha accesso, e non memorizza richieste che impiegano connettori autenticati.],
   fonti: (("Cap.", "pp. 4, 10"), ("DT 2026-11-18", none))),
  (n: 5, titolo: "Correttezza e freschezza delle risposte",
   testo: [Il sistema evita di memorizzare o servire risposte errate, affette da allucinazioni o obsolete. A tale scopo prevede il controllo qualitativo, la scadenza delle voci dopo 7 giorni e strumenti per la gestione e la segnalazione delle voci in cache.],
   fonti: (("Cap.", "p. 14"), ("VE 2026-10-26", none), ("DT 2026-11-18", none))),
  (n: 6, titolo: "Visibilità dettagliata di consumi e costi",
   testo: [Una dashboard separata e autenticata, riservata all'amministratore, aggrega token e costi per team, progetto e utente nel periodo selezionato. La dashboard conserva l'attribuzione storica dei costi al momento della richiesta e lo storico dei listini.],
   fonti: (("Cap.", "pp. 13, 14, 17"), ("VE 2026-10-26", none), ("DT 2026-11-18", none))),
  (n: 7, titolo: "Misurazione del risparmio netto",
   testo: [Il sistema registra esiti, token, latenze e costi per determinare il risparmio effettivo ottenuto con la cache semantica, calcolato sui listini pubblici dei modelli (Anthropic per il Layer 1, AWS Bedrock per il Layer 2) e al netto dei costi della cache e degli eventuali costi fissi.],
   fonti: (("Cap.", "pp. 13, 14"), ("VE 2026-10-26", none), ("DT 2026-11-18", none), ("RV 2026-11-30", none))),
  (n: 8, titolo: "Governo di budget, avvisi e previsione di spesa",
   testo: [Il sistema consente di definire budget e soglie di avviso per team e progetto, di segnalare il superamento delle soglie, di bloccare le richieste quando il budget è raggiunto e di stimare la spesa a fine mese solare.],
   fonti: (("Cap.", "pp. 13, 14"), ("RV 2026-11-30", none))),
  (n: 9, titolo: "Rispetto dei vincoli di architettura, qualità e licenza",
   testo: [La logica di cache e dashboard è originale del gruppo; le librerie di terze parti sono open source, documentate e verificabili; il prodotto è rilasciato con licenza open source. Il codice è mantenuto in un repository Git con ADR, la struttura è modulare e i test automatici coprono almeno il 70% del codice, con test deterministici separati dalle valutazioni probabilistiche.],
   fonti: (("Cap.", "pp. 15, 17"), ("VE 2026-10-26", none))),
)

// ---------------------------------------------------------------------------
// Dati: User Story
// U(numero, sezione, priorità, BR soddisfatti, testo, fonte, da confermare)
// ---------------------------------------------------------------------------

#let U(sez, p, br, t, f: none, dc: false, id: none) = (sez: sez, p: p, br: br, t: t, f: f, dc: dc, id: id)

#let storie-grezze = (
  // Intercettazione e pre-elaborazione
  // Intercettazione e pre-elaborazione
  U("interc", "Obbligatorio", (3,), [Il sistema deve estendere LiteLLM mediante un fork della versione 1.91.2, senza reimplementarne il proxy né introdurre middleware esterni non necessari, per integrare la cache semantica direttamente nell'orchestratore esistente.]),
  U("interc", "Obbligatorio", (1, 3), [Il sistema deve impiegare esclusivamente i messaggi dell'utente, con esclusione del system prompt, nella preparazione del testo da sottoporre a ricerca semantica e a salvataggio in cache.]),
  U("interc", "Opzionale", (4,), [Il sistema deve poter disporre di un modulo di anonimizzazione (Anonymizer) che mascheri o rimuova i dati personali e sensibili presenti nelle richieste, prima della loro elaborazione e dell'inserimento nella cache semantica.]),

  // Gestione del contesto multiturno
  U("multi", "Obbligatorio", (1, 2), [Il sistema deve estrarre direttamente il testo della domanda ai fini di embedding, ricerca in cache e salvataggio, quando la richiesta è una domanda singola e non appartiene a una conversazione multiturno.]),
  U("multi", "Obbligatorio", (1, 5), [Il sistema deve generare, per una richiesta appartenente a una conversazione multiturno, una riformulazione o un embedding dell'ultima domanda arricchita con il contesto dei turni precedenti, in modo che la domanda risulti comprensibile anche senza l'intera conversazione.]),
  U("multi", "Obbligatorio", (5,), [Il sistema deve attribuire maggiore rilevanza all'ultima domanda dell'utente nella costruzione della rappresentazione contestualizzata, in modo da gestire correttamente i cambi di argomento.]),
  U("multi", "Obbligatorio", (1, 2), [Il sistema deve limitare l'elaborazione del contesto multiturno a un massimo di $N$ messaggi per conversazione, con $N = 10$ come valore iniziale, da calibrare sulle statistiche dei log o del dataset.]),

  // Embedding e caching semantico
  U("emb", "Obbligatorio", (1, 2), [Il sistema deve convertire il testo della domanda in una rappresentazione vettoriale, mediante un modello di embedding rapido ed economico, prima di effettuare la ricerca semantica.]),
  U("emb", "Obbligatorio", (1,), [Il sistema deve confrontare la domanda corrente con quelle già memorizzate in cache prima di inoltrare la richiesta al modello LLM.]),
  U("emb", "Obbligatorio", (5,), [Come amministratore, voglio configurare la soglia minima di similarità vettoriale oltre la quale due domande sono considerate semanticamente equivalenti.]),
  U("emb", "Obbligatorio", (2,), [Il sistema deve fare in modo che preparazione, calcolo dell'embedding e ricerca nella cache semantica aggiungano al più 0,5 s al tempo di risposta del flusso privo di cache semantica.]),
  U("emb", "Obbligatorio", (1, 2), [Il sistema deve privilegiare il risparmio economico rispetto alla minimizzazione assoluta della latenza nei compromessi progettuali (scelta del modello di embedding, dell'algoritmo di ricerca per similarità, della modalità di lettura e scrittura dei token), purché resti rispettato il limite di 500 ms.]),
  U("emb", "Obbligatorio", (1,), [Il sistema deve mantenere un'unica cache semantica, condivisa tra tutti gli utenti dell'organizzazione.]),
  U("emb", "Desiderabile", (5,), [Il sistema deve calcolare un punteggio basato sul grado di similarità e sulla confidenza della ricerca, per validare la qualità dei risultati rispetto alla soglia configurata.]),
  U("emb", "Opzionale", (2, 4), [Il sistema deve poter suddividere la cache globale in sotto-cache isolate, per settori o gruppi con i medesimi permessi di accesso alle risorse, nel caso in cui le prestazioni della cache unica si degradino.]),

  // Restituzione e adattamento della risposta
  U("rest", "Obbligatorio", (1, 2), [Il sistema deve restituire immediatamente la risposta associata, senza invocare il modello LLM, quando la ricerca individua una domanda con similarità pari o superiore alla soglia configurata (o una corrispondenza esatta ammessa).]),
  U("rest", "Obbligatorio", (3,), [Il sistema deve inoltrare la richiesta al modello LLM configurato e restituire all'utente la risposta generata, quando nessuna domanda in cache raggiunge la soglia.]),
  U("rest", "Desiderabile", (4, 5), [Il sistema deve adattare la risposta prelevata dalla cache alla nuova richiesta prima di restituirla, per esempio eliminando i riferimenti specifici o personali a un altro utente.]),
  U("rest", "Desiderabile", (5,), [Come utente finale, voglio segnalare all'amministratore una risposta errata o non pertinente proveniente dalla cache semantica, per chiederne la revisione o la rimozione.]),
  U("rest", "Opzionale", (5,), [Come utente finale, voglio segnalare una risposta proveniente dalla cache semantica allegando una versione corretta, da me riscritta.]),

  // Salvataggio, sicurezza e governance
  U("salv", "Obbligatorio", (2,), [Il sistema deve eseguire l'inserimento in cache in modo asincrono, dopo l'invio della risposta all'utente, senza incidere sul tempo di risposta percepito.]),
  U("salv", "Obbligatorio", (1,), [Il sistema deve memorizzare l'embedding della domanda (o della sua rappresentazione contestualizzata, nel caso multiturno) associato alla risposta generata.]),
  U("salv", "Obbligatorio", (4,), [Il sistema deve sottoporre a un classificatore la richiesta e la risposta generata, prima del salvataggio, per stabilire se la coppia sia idonea alla condivisione (presenza di dati sensibili).]),
  U("salv", "Obbligatorio", (4,), [Il sistema deve evitare di memorizzare coppie domanda-risposta che contengano o riguardino informazioni riservate o sensibili.]),
  U("salv", "Desiderabile", (4, 5), [Il sistema deve fare in modo che il classificatore dei dati sensibili raggiunga un'accuracy non inferiore all'80%, tenendo traccia dei casi che il classificatore gestisce correttamente e di quelli che sbaglia. Il valore è indicativo e non costituisce un requisito stringente.], f: [RV 2026-11-30 (domanda 9)]),
  U("salv", "Opzionale", (4, 5), [Il sistema deve poter produrre la curva precision-recall del classificatore, per individuare il punto di lavoro ottimale.], f: [RV 2026-11-30 (domanda 9)]),
  U("salv", "Obbligatorio", (5,), [Il sistema deve verificare anche la risposta generata, nella valutazione che precede il salvataggio, per evitare di memorizzare o servire risposte errate, inaffidabili o affette da allucinazioni.], dc: true),
  U("salv", "Obbligatorio", (5,), [Il sistema non deve salvare nulla in cache quando la conversazione produce una risposta di errore.], f: [RV 2026-11-30 (domanda 10): confermato, ma va precisato che cosa si intende per risposta di errore], dc: true),
  U("salv", "Obbligatorio", (4,), [Il sistema deve evitare di memorizzare coppie che richiedono l'uso di tool, connettori o servizi esterni soggetti a login, password o autenticazione dell'utente.]),
  U("salv", "Obbligatorio", (4,), [Il sistema deve garantire che nessun utente ottenga dalla cache informazioni o risposte per le quali non possiede i permessi di accesso alle risorse collegate. Il grado di garanzia ottenibile è ancora da definire.], dc: true),
  U("salv", "Obbligatorio", (1,), [Il sistema deve memorizzare tutte le coppie domanda-risposta che superano i controlli di sicurezza, qualità e riservatezza.]),
  U("salv", "Obbligatorio", (1, 5), [Il sistema deve mantenere, per ogni voce in cache, l'associazione tra il vettore di embedding della domanda e la prima risposta valida, memorizzata in chiaro.]),
  U("salv", "Obbligatorio", (5,), [Il sistema deve assegnare a ogni voce una durata massima in cache di 7 giorni, per evitare risposte obsolete.]),
  U("salv", "Obbligatorio", (5,), [Il sistema non deve azzerare né prolungare la permanenza di una voce in cache quando si verifica un cache hit.]),
  U("salv", "Desiderabile", (1, 4), [Il sistema deve memorizzare e riutilizzare il solo passaggio di ragionamento (reasoning step) del modello, separatamente dalla risposta finale, in modo da condividerlo tra utenti diversi senza salvarne i dati personali.]),
  U("salv", "Desiderabile", (4, 5), [Il sistema deve applicare guardrail avanzati in ingresso e in uscita, che intercettino tentativi di prompt injection e jailbreak, impediscano il salvataggio di risposte con allucinazioni e verifichino la pertinenza della domanda rispetto al dominio aziendale.]),
  U("salv", "Opzionale", (4,), [Il sistema deve applicare filtri di affinamento che escludano dal salvataggio le domande eccessivamente specifiche o di uso strettamente personale.]),

  // Log e telemetria
  U("log", "Obbligatorio", (7,), [Il sistema deve registrare l'esito (hit o miss) di ogni ricerca effettuata nella cache semantica.]),
  U("log", "Obbligatorio", (1, 7), [Il sistema deve registrare token e tempi delle richieste servite dalla cache e di quelle servite dal modello, per calcolare il risparmio di token e di tempo.]),

  // Dashboard: accesso e configurazione
  U("d-acc", "Obbligatorio", (3, 6), [Come amministratore, voglio che la dashboard sia un servizio separato dal proxy LiteLLM.], f: [Cap. p. 14]),
  U("d-acc", "Obbligatorio", (4, 6), [Come amministratore, voglio che l'accesso alla dashboard richieda autenticazione e sia consentito esclusivamente all'amministratore.], f: [DT 2026-11-18 (dashboard rivolta all'amministratore)]),
  U("d-acc", "Obbligatorio", (6, 9), [Come amministratore, voglio che i prezzi dei modelli, compresi quelli di embedding, siano parametri modificabili senza intervenire sul codice.], f: [DT 2026-11-18, non nel verbale]),
  U("d-acc", "Obbligatorio", (6,), [Come amministratore, voglio che a ogni prezzo sia associata una data di inizio validità, in modo che ogni richiesta sia valorizzata al prezzo vigente nel momento in cui è stata effettuata e che un aggiornamento dei prezzi non modifichi i costi già calcolati.], f: [RV 2026-11-30 (domanda 8)]),
  U("d-acc", "Obbligatorio", (7,), [Come amministratore, voglio che i costi siano calcolati sui prezzi pubblici dei modelli Anthropic per il Layer 1 e sul listino pubblico di AWS Bedrock per il Layer 2, recuperati dal gruppo.], f: [RV 2026-11-30 (domanda 3); sostituisce il listino personalizzato citato nel VE 2026-10-26]),

  // Dashboard: metriche della cache
  U("d-met", "Obbligatorio", (6, 7), [Come amministratore, voglio visualizzare nella dashboard il numero di hit e di miss.], f: [Cap. p. 14; DT 2026-11-18]),
  U("d-met", "Obbligatorio", (6, 7), [Come amministratore, voglio che gli hit siano distinti in esatti e semantici e che le richieste non sottoposte alla cache siano conteggiate separatamente.], f: [RV 2026-11-30 (domanda 7)]),
  U("d-cons", "Desiderabile", (6,), [Come amministratore, voglio poter visualizzare ogni combinazione delle casistiche presenti nella dashboard (per esempio hit esatti e semantici, per modello, team e progetto), preferibilmente in modo interattivo.], f: [RV 2026-11-30 (domanda 7)]),
  U("d-met", "Obbligatorio", (6, 7), [Come amministratore, voglio visualizzare il numero di coppie domanda-risposta salvate in cache e di quelle scartate dal classificatore.], f: [DT 2026-11-18]),
  U("d-met", "Obbligatorio", (6, 7), [Come amministratore, voglio visualizzare i token consumati e quelli risparmiati grazie alla cache.], f: [Cap. p. 14; DT 2026-11-18]),
  U("d-met", "Obbligatorio", (6, 7), [Come amministratore, voglio visualizzare il tempo medio di risposta delle richieste servite dalla cache e di quelle servite dal modello.], f: [Cap. p. 14]),
  U("d-met", "Obbligatorio", (6, 7), [Come amministratore, voglio confrontare hit, miss, token e costi della cache semantica con quelli della cache attualmente presente in LiteLLM, sullo stesso insieme di chat.], f: [DT 2026-11-18]),
  U("d-met", "Obbligatorio", (6,), [Come amministratore, voglio filtrare i dati della dashboard per intervallo di date, modello, team e progetto.], f: [DT 2026-11-18 (filtri per modello e data); VE 2026-10-26 (team e progetto)]),
  U("d-met", "Obbligatorio", (6,), [Come amministratore, voglio che i dati della dashboard siano aggiornati con un ritardo massimo di 15 minuti.], f: [Cap. p. 14 («near real-time»); VE 2026-10-26 (ritardo accettabile di 10–15 minuti)]),

  // Dashboard: costi e risparmi
  U("d-costi", "Obbligatorio", (7,), [Come amministratore, voglio visualizzare il costo delle richieste servite dal modello.], f: [Cap. pp. 13, 14]),
  U("d-costi", "Obbligatorio", (7,), [Come amministratore, voglio visualizzare il costo delle operazioni della cache (calcolo degli embedding, ricerca e salvataggio).], f: [Cap. pp. 13, 14; DT 2026-11-18, non nel verbale]),
  U("d-costi", "Obbligatorio", (7,), [Come amministratore, voglio visualizzare il risparmio netto, ottenuto sottraendo il costo della cache al costo evitato grazie agli hit.], f: [Cap. pp. 13, 14]),
  U("d-costi", "Desiderabile", (7, 9), [Come amministratore, voglio visualizzare i costi fissi e infrastrutturali, inseriti come parametri e inclusi nel costo complessivo.], f: [VE 2026-10-26 (costi infrastrutturali, componenti fisse e variabili); RV 2026-11-30 (domanda 2: desiderabili)]),

  // Dashboard: gestione della cache
  U("d-cache", "Obbligatorio", (5,), [Come amministratore, voglio visualizzare l'elenco delle voci in cache, con domanda (o sua versione autonoma, nel multiturno), risposta, data di inserimento, data di scadenza e numero di riutilizzi.], f: [DT 2026-11-18, non nel verbale]),
  U("d-cache", "Obbligatorio", (5,), [Come amministratore, voglio eliminare una singola voce dalla cache.], f: [DT 2026-11-18]),

  // Dashboard: consumi, budget e previsione
  U("d-cons", "Obbligatorio", (6,), [Come amministratore, voglio visualizzare costi e token consumati nel periodo selezionato, per team e per progetto.], f: [Cap. pp. 13, 14; VE 2026-10-26], dc: true),
  U("d-cons", "Obbligatorio", (6,), [Come amministratore, voglio visualizzare costi e token consumati nel periodo selezionato, per utente.], f: [Cap. pp. 13, 14 (richiede che ogni richiesta riporti l'utente; la domanda 4 del 2026-11-30 è rinviata al meeting di formazione su LiteLLM)], dc: true),
  U("d-cons", "Obbligatorio", (6,), [Come amministratore, voglio che ogni richiesta sia attribuita all'utente, al team e al progetto a essa associati nel momento in cui viene effettuata.], f: [VE 2026-10-26 (attribuzione dei costi anche quando le persone cambiano progetto)], dc: true),
  U("d-cons", "Obbligatorio", (6,), [Come amministratore, voglio che una modifica successiva di team o progetto non alteri i costi già attribuiti.], f: [VE 2026-10-26], dc: true),
  U("d-cons", "Obbligatorio", (8,), [Come amministratore, voglio configurare budget e soglia di avviso per team e progetto.], f: [Cap. pp. 13, 14], dc: true),
  U("d-cons", "Desiderabile", (8,), [Come amministratore, voglio configurare budget e soglia di avviso direttamente dalla dashboard.], f: [Cap. p. 14 («gestisce budget + alert»)], dc: true),
  U("d-cons", "Obbligatorio", (8,), [Come amministratore, voglio visualizzare nella dashboard, per team e progetto, il budget, la soglia di avviso, la spesa corrente e la percentuale consumata.], f: [Cap. pp. 13, 14], dc: true),
  U("d-cons", "Obbligatorio", (8,), [Come amministratore, voglio che l'avviso di superamento della soglia sia mostrato nella dashboard.], f: [Cap. pp. 13, 14; RV 2026-11-30 (domanda 5)]),
  U("d-cons", "Opzionale", (8,), [Come amministratore, voglio ricevere l'avviso di superamento della soglia anche tramite email o Microsoft Teams, oltre che nella dashboard.], f: [RV 2026-11-30 (domanda 5); Cap. p. 13 («avvisi automatici»)], id: "notifica"),
  U("d-cons", "Obbligatorio", (8,), [Il sistema deve bloccare le richieste di un team o di un progetto quando ne raggiunge il budget, in modo che il budget non sia superato. Sono ammessi scostamenti dell'ordine di qualche euro.], f: [RV 2026-11-30 (domanda 5)]),
  U("d-cons", "Obbligatorio", (8,), [Come amministratore, voglio visualizzare nella dashboard la spesa prevista a fine mese solare, complessiva e per team e progetto.], f: [Cap. pp. 6, 13, 14], dc: true),
  U("d-cons", "Obbligatorio", (8,), [Come amministratore, voglio che, in presenza di meno di $N$ giorni di dati, la dashboard mostri «dati insufficienti» al posto della previsione, con $N$ fissato dal gruppo sulla base delle prove.], f: [proposta del gruppo], dc: true),
  U("d-cons", "Obbligatorio", (8, 9), [Come amministratore, voglio che l'errore della previsione, su dati storici o simulati, non sia superiore a quello della proiezione lineare di LiteLLM.], f: [proposta del gruppo], dc: true),
  U("d-cons", "Desiderabile", (8,), [Come amministratore, voglio che l'errore percentuale medio della previsione a metà mese non superi $X%$, con $X$ fissato dal gruppo sulla base delle prove.], f: [proposta del gruppo], dc: true),
  U("d-cons", "Obbligatorio", (1, 7), [Il sistema deve elaborare in ordine cronologico un insieme di 100–1000 chat simulate (domande singole e multiturno, utenti e giornate diverse, con orari), partendo da una cache vuota, per confrontare i risultati della cache semantica con quelli della cache attuale.], f: [proposta del gruppo; non è chiaro se sia un requisito del prodotto o solo uno strumento del PoC], dc: true),

  // Vincoli e qualità
  U("vinc", "Obbligatorio", (9,), [La logica della cache semantica e della dashboard FinOps deve essere originale del gruppo.], f: [Cap. p. 17]),
  U("vinc", "Obbligatorio", (9,), [Le librerie di terze parti per la ricerca vettoriale e la similarità devono essere open source, documentate e verificabili.], f: [VE 2026-10-26]),
  U("vinc", "Obbligatorio", (9,), [Il prodotto deve essere rilasciato con licenza open source.], f: [VE 2026-10-26]),
  U("vinc", "Obbligatorio", (9,), [Il codice deve essere versionato in un repository Git e le scelte di architettura devono essere documentate con ADR.], f: [Cap. pp. 15, 18]),
  U("vinc", "Obbligatorio", (9,), [Il prodotto deve essere coperto da test automatici, di unità e di integrazione, con copertura non inferiore al 70% del codice prodotto e relativo report di copertura.], f: [Cap. pp. 15, 17]),
  U("vinc", "Obbligatorio", (9,), [I test deterministici devono essere mantenuti separati dalle valutazioni probabilistiche, per esempio la qualità della similarità.], f: [Cap. p. 17]),
  U("vinc", "Obbligatorio", (9,), [La struttura del prodotto deve essere modulare e consentire di aggiungere funzioni senza modificare quelle esistenti.], f: [Cap. p. 17], dc: true),
)

// La numerazione segue l'ordine del documento
#let storie = storie-grezze.enumerate().map(((i, u)) => {
  let v = u
  v.n = i + 1
  v
})

// Numero di una US identificata con `id`
#let us-num(id) = storie.find(u => u.id == id).n

// Ogni BR deve essere soddisfatto da almeno una US (Norme di Progetto)
#assert(brs.all(b => storie.any(u => b.n in u.br)), message: "C'è un BR senza user story")

// ---------------------------------------------------------------------------
// Funzioni di composizione
// ---------------------------------------------------------------------------

#let fonte-str(f) = if f.at(1) == none { f.at(0) } else { f.at(0) + " " + f.at(1) }
#let br-str(a) = a.map(x => "BR." + str(x)).join(", ")

#let br-voce(b) = [*BR.#b.n — #b.titolo.* #b.testo \ _Fonte:_ #b.fonti.map(fonte-str).join("; ")]

#let us-voce(u) = [
  *US.#u.n (#u.p).* #u.t _(Soddisfa: #br-str(u.br))_#if u.dc [ #dc]#if u.f != none [ \ _Fonte:_ #u.f]
]

#let us-lista(sez) = list(..storie.filter(u => u.sez == sez).map(us-voce))

= Introduzione

== Scopo del documento

Il presente documento raccoglie i requisiti di un sistema di *Caching Semantico* e di una *Dashboard FinOps*, concepiti come estensioni del proxy open source LiteLLM, secondo quanto richiesto da Var Group S.p.A. nel Capitolato C6.

In conformità con le *Norme di Progetto*, questa prima stesura è limitata alla fase iniziale dell'analisi e comprende:
- l'analisi delle fonti, gli attori, i sistemi e la tabella delle macro-sezioni del progetto;
- i #g("business-requirements", "Business Requirements") (BR.n), ciascuno con la relativa fonte;
- lo #g("user-story-mapping", "User Story Mapping") (US.n), che sviluppa i requisiti di business in funzionalità osservabili dagli attori;
- il tracciamento tra requisiti e fonti.

La stesura degli #g("use-case", "Use Case") e dei diagrammi #g("uml", "UML") è rinviata a dopo la verifica interna e la #g("validazione", "validazione") di questa prima fase da parte della proponente.

== Riferimenti

=== Riferimenti normativi
- Capitolato C6 (*Sviluppare un Sistema IA di Caching Semantico e Dashboard FinOps*), Var Group S.p.A. (`C6-SCSDF.pdf`);
- *Norme di Progetto*, gruppo Memory Leakers (`norme-di-progetto.pdf`);
- Regolamento del progetto didattico, Ingegneria del Software, A.A. 2026/2027.

=== Riferimenti informativi
- Verbale esterno del 2026-10-26 con Var Group;
- Verbale esterno del 2026-11-13 con Var Group;
- Verbale esterno del 2026-11-18 con Var Group (sessione di #g("design-thinking", "design thinking"));
- documentazione di LiteLLM, versione 1.91.2.

=== Abbreviazioni delle fonti
#tabella(
  (auto, 1fr),
  ("Sigla", "Fonte"),
  [Cap. p. n], [Capitolato C6, pagina n del file PDF],
  [VE 2026-10-26], [Verbale esterno del 2026-10-26 con Var Group],
  [DT 2026-11-18], [Sessione di design thinking con Var Group del 2026-11-18],
  [RV 2026-11-30], [Risposte di Var Group del 2026-11-30, sul canale Teams condiviso, ai quesiti posti dopo lo stand-up del 2026-11-27; non sono ancora riportate in un verbale],
)

Una fonte indicata come _proposta del gruppo_ non proviene dalla proponente e deve essere confermata prima della validazione. Una fonte indicata come _non nel verbale_ riguarda un punto emerso a voce durante l'incontro e non riportato nel verbale firmato.

= Attori

#tabella(
  (auto, auto, 1fr),
  ("Attore", "Tipo", "Descrizione"),
  [Amministratore], [primario], [Usa la dashboard FinOps: consulta metriche e costi, gestisce le voci in cache, i prezzi, la soglia di similarità, i budget e le soglie di avviso.],
  [Utente finale], [primario], [Persona che pone le domande attraverso un'interfaccia conversazionale (per esempio Teams, WhatsApp o un client personalizzato) collegata a LiteLLM. Non usa direttamente il sistema, ma ne riceve le risposte e può segnalare quelle errate.],
  [Modello LLM], [secondario], [Modello su AWS Bedrock che genera la risposta quando la cache non contiene una risposta adeguata.],
  [Servizio di embedding], [secondario], [Trasforma una domanda in un vettore. Il modello non è ancora stato indicato: sarà un modello ospitabile su AWS Bedrock in Europa, messo a disposizione da Var Group.],
  [Classificatore], [secondario], [Decide se una coppia domanda-risposta può essere salvata. Costituisce un attore solo se è un servizio esterno (per esempio Jev); se è un modello sviluppato dal gruppo fa parte del sistema.],
  [Servizio di notifica], [secondario], [Recapita gli avvisi di superamento del budget tramite email o Microsoft Teams. Compare solo se la notifica esterna rientra nel perimetro (US.#us-num("notifica")).],
)

Il database della cache, il database delle metriche e le tecnologie scelte per realizzarli non sono attori: sono scelte di progettazione.

= Sistemi e confine

L'analisi distingue due sistemi. Per entrambi si considera che i servizi esterni indicati siano raggiungibili e funzionanti.

*Sistema A — Proxy con cache semantica.* Fork di LiteLLM, dalla versione 1.91.2, esteso con la cache semantica.
- Dentro il confine: ricezione delle richieste, ricerca in cache, inoltro al modello, salvataggio, scadenza delle voci, registrazione di hit, miss, token e tempi.
- Fuori dal confine: l'interfaccia conversazionale dell'utente, il modello LLM, il servizio di embedding e il classificatore, se esterno.

*Sistema B — Dashboard FinOps.* Servizio separato dal proxy (Cap. p. 14), che legge le metriche registrate dal sistema A.
- Dentro il confine: autenticazione, prezzi e listini, metriche della cache, costi e risparmi, gestione delle voci in cache, consumi, budget, avvisi e previsione.
- Fuori dal confine: LiteLLM, il modello LLM e il servizio di notifica, se esterno.

= Analisi delle fonti e macro-sezioni

Dall'analisi del capitolato, del verbale esterno del 2026-10-26 e della sessione di design thinking del 2026-11-18 sono state individuate le seguenti macro-sezioni del progetto.

#tabella(
  (auto, 1fr),
  ("Macro-sezione", "Descrizione"),
  [Intercettazione e Pre-elaborazione],
  [Estensione nativa di LiteLLM (fork dalla versione 1.91.2), utilizzo dei soli messaggi dell'utente con esclusione del system prompt, modulo opzionale di anonimizzazione.],

  [Gestione Contesto Multiturno],
  [Trattamento delle domande singole e delle conversazioni multiturno (fino a $N$ messaggi configurabili, inizialmente $N = 10$), con priorità semantica alle informazioni più recenti, per ottenere una rappresentazione autonoma dell'ultima domanda.],

  [Embedding e Caching Semantico],
  [Calcolo dell'embedding con un modello veloce ed economico e ricerca per similarità su una cache condivisa, con extra-latenza massima di 0,5 s. Priorità al risparmio economico, soglia configurabile, gestione di hit e miss; scoring desiderabile, partizionamento opzionale.],

  [Restituzione e Adattamento Risposta],
  [Restituzione immediata della risposta in caso di cache hit e inoltro al modello LLM in caso di cache miss. Desiderabili e opzionali: adattamento della risposta salvata e segnalazione da parte dell'utente, anche con riscrittura.],

  [Salvataggio, Sicurezza e Governance],
  [Salvataggio asincrono e non bloccante su cache condivisa, classificazione preventiva, esclusione di dati sensibili o riservati, di errori e di connettori autenticati, controllo degli accessi, scadenza a 7 giorni non rinnovabile. In aggiunta: reasoning step, guardrail avanzati e filtri selettivi.],

  [Log e Telemetria],
  [Registrazione dell'esito della ricerca (hit o miss) e di token, costi e latenze, ai fini del calcolo dei risparmi.],

  [Dashboard FinOps],
  [Servizio separato e autenticato, riservato all'amministratore: listini con data di validità, metriche della cache, costi e risparmio netto, gestione delle voci in cache, consumi per team, progetto e utente, budget, avvisi e previsione mensile della spesa.],

  [Vincoli e Qualità],
  [Logica originale per cache semantica e dashboard, librerie open source documentate e verificabili, licenza open source, repository Git con ADR, copertura dei test non inferiore al 70%, separazione dei test deterministici dalle valutazioni probabilistiche, struttura modulare.],
)

= Business Requirements

I *Business Requirements* (BR.n) illustrano le ragioni di esistenza del prodotto e il valore che esso apporta alla proponente, senza descrivere il comportamento interno del sistema.

#list(..brs.map(br-voce))

= User Story Mapping

Le #g("user-story", "User Story") (US.n) sviluppano i BR e trattano separatamente ciascun punto di *Caching Semantico*, *Dashboard FinOps* e *Vincoli e Qualità*. La priorità di ogni US è _Obbligatorio_, _Desiderabile_ oppure _Opzionale_. Le US scritte come «Come amministratore, voglio…» descrivono ciò che un attore umano ottiene dal sistema; quelle scritte come «Il sistema deve…» descrivono un comportamento del sistema o un vincolo.

== Intercettazione e Pre-elaborazione
#us-lista("interc")

== Gestione Contesto Multiturno
#us-lista("multi")

== Embedding e Caching Semantico
#us-lista("emb")

== Restituzione e Adattamento Risposta
#us-lista("rest")

== Salvataggio, Sicurezza e Governance
#us-lista("salv")

== Log e Telemetria
#us-lista("log")

== Dashboard FinOps

Per ogni US della dashboard è indicata la fonte. Le US contrassegnate _da confermare con Var Group_ derivano da un'interpretazione del gruppo oppure da punti sui quali la proponente non si è ancora espressa.

=== Accesso e configurazione
#us-lista("d-acc")

=== Metriche della cache
#us-lista("d-met")

=== Costi e risparmi
#us-lista("d-costi")

=== Gestione della cache
#us-lista("d-cache")

=== Consumi, budget e previsione
#us-lista("d-cons")

== Vincoli e Qualità
#us-lista("vinc")

= Tracciamento

Ogni BR è soddisfatto da almeno una US; le tabelle seguenti sono calcolate dai dati del documento.

== Business Requirement, fonti e user story

#tabella(
  (auto, 1fr, 1fr),
  ("BR", "Fonti", "User story che lo soddisfano"),
  ..brs.map(b => (
    "BR." + str(b.n),
    b.fonti.map(fonte-str).join("; "),
    storie.filter(u => b.n in u.br).map(u => "US." + str(u.n)).join(", "),
  )).flatten(),
)

== Fonte e Business Requirement

#let tipi-fonte = brs.map(b => b.fonti).join().map(f => f.at(0)).dedup()

#tabella(
  (auto, 1fr),
  ("Fonte", "Business Requirement che la citano"),
  ..tipi-fonte.map(tp => (
    tp,
    brs.filter(b => b.fonti.any(f => f.at(0) == tp)).map(b => {
      let f = b.fonti.find(f => f.at(0) == tp)
      "BR." + str(b.n) + if f.at(1) != none { " (" + f.at(1) + ")" } else { "" }
    }).join(", "),
  )).flatten(),
)
