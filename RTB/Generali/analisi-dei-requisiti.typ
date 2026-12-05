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

// ---------------------------------------------------------------------------

#let U(n, sez, p, br, t, f: none, dc: false, id: none, a: "FUN", v: none) = (n: n, sez: sez, p: p, a: a, br: br, t: t, f: f, dc: dc, id: id, v: v)

#let storie = (
  // Intercettazione e pre-elaborazione
  // Intercettazione e pre-elaborazione
  U(1, "interc", "Obbligatorio", (3,), [Il sistema deve estendere LiteLLM mediante un fork della versione 1.91.2, senza reimplementarne il proxy né introdurre middleware esterni non necessari, per integrare la cache semantica direttamente nell'orchestratore esistente.], a: "VIN", v: [Ispezione del repository: il codice deriva dal fork di LiteLLM 1.91.2 e le nuove funzioni sono estensioni, senza middleware esterno.]),
  U(2, "interc", "Obbligatorio", (1, 3), [Il sistema deve impiegare esclusivamente i messaggi dell'utente, con esclusione del system prompt, nella preparazione del testo da sottoporre a ricerca semantica e a salvataggio in cache.], a: "FUN", v: [Test di unità: il testo sottoposto a ricerca e salvataggio non contiene il system prompt, su richieste di prova con e senza system prompt.]),
  U(3, "interc", "Opzionale", (4,), [Il sistema deve poter disporre di un modulo di anonimizzazione (Anonymizer) che mascheri o rimuova i dati personali e sensibili presenti nelle richieste, prima della loro elaborazione e dell'inserimento nella cache semantica.], a: "FUN", v: [Test di unità: i dati personali e sensibili di prova risultano mascherati o rimossi prima dell'embedding e del salvataggio.]),

  // Gestione del contesto multiturno
  U(4, "multi", "Obbligatorio", (1, 2), [Il sistema deve estrarre direttamente il testo della domanda ai fini di embedding, ricerca in cache e salvataggio, quando la richiesta è una domanda singola e non appartiene a una conversazione multiturno.], a: "FUN", v: [Test di unità: per una domanda singola il testo estratto coincide con la domanda dell'utente.]),
  U(5, "multi", "Obbligatorio", (1, 5), [Il sistema deve generare, per una richiesta appartenente a una conversazione multiturno, una riformulazione o un embedding dell'ultima domanda arricchita con il contesto dei turni precedenti, in modo che la domanda risulti comprensibile anche senza l'intera conversazione.], a: "FUN", v: [Test su conversazioni di prova: la riformulazione risulta comprensibile senza il resto della chat, valutata a campione dal gruppo.]),
  U(6, "multi", "Obbligatorio", (5,), [Il sistema deve attribuire maggiore rilevanza all'ultima domanda dell'utente nella costruzione della rappresentazione contestualizzata, in modo da gestire correttamente i cambi di argomento.], a: "FUN", v: [Test su conversazioni di prova con cambio di argomento: la rappresentazione prodotta segue l'ultima domanda.]),
  U(7, "multi", "Obbligatorio", (1, 2), [Il sistema deve limitare l'elaborazione del contesto multiturno a un massimo di $N$ messaggi per conversazione, con $N = 10$ come valore iniziale, da calibrare sulle statistiche dei log o del dataset.], a: "FUN", v: [Test di unità: con più di N messaggi si considerano solo gli ultimi N, e N è un parametro configurabile.]),

  // Embedding e caching semantico
  U(8, "emb", "Obbligatorio", (1, 2), [Il sistema deve convertire il testo della domanda in una rappresentazione vettoriale, mediante un modello di embedding rapido ed economico, prima di effettuare la ricerca semantica.], a: "FUN", v: [Test di unità: ogni domanda di prova produce un vettore di dimensione costante.]),
  U(9, "emb", "Obbligatorio", (1,), [Il sistema deve confrontare la domanda corrente con quelle già memorizzate in cache prima di inoltrare la richiesta al modello LLM.], a: "FUN", v: [Test di integrazione: la ricerca in cache avviene prima di ogni inoltro al modello LLM, verificato nei log.]),
  U(10, "emb", "Obbligatorio", (5,), [Come amministratore, voglio configurare la soglia minima di similarità vettoriale oltre la quale due domande sono considerate semanticamente equivalenti.], a: "FUN", v: [Test di integrazione: la modifica della soglia cambia l'esito della ricerca su coppie di domande di prova.]),
  U(11, "emb", "Obbligatorio", (2,), [Il sistema deve fare in modo che preparazione, calcolo dell'embedding e ricerca nella cache semantica aggiungano al più 0,5 s al tempo di risposta del flusso privo di cache semantica.], a: "PRE", v: [Prova di prestazioni sullo stesso insieme di chat con e senza cache semantica: l'extra-latenza resta entro 0,5 s (percentile e punto di misura da definire nelle Norme di Progetto).]),
  U(12, "emb", "Obbligatorio", (1, 2), [Il sistema deve privilegiare il risparmio economico rispetto alla minimizzazione assoluta della latenza nei compromessi progettuali (scelta del modello di embedding, dell'algoritmo di ricerca per similarità, della modalità di lettura e scrittura dei token), purché resti rispettato il limite di 500 ms.], a: "QUA", v: [Revisione delle ADR: ogni scelta di embedding, ricerca e salvataggio riporta il confronto dei costi e la verifica del limite di 500 ms.]),
  U(13, "emb", "Obbligatorio", (1,), [Il sistema deve mantenere un'unica cache semantica, condivisa tra tutti gli utenti dell'organizzazione.], a: "FUN", v: [Test di integrazione: una risposta salvata per un utente viene restituita a un altro utente dell'organizzazione.]),
  U(14, "emb", "Desiderabile", (5,), [Il sistema deve calcolare un punteggio basato sul grado di similarità e sulla confidenza della ricerca, per validare la qualità dei risultati rispetto alla soglia configurata.], a: "FUN", v: [Test di unità: a coppie con similarità e confidenza note corrisponde il punteggio atteso.]),
  U(15, "emb", "Opzionale", (2, 4), [Il sistema deve poter suddividere la cache globale in sotto-cache isolate, per settori o gruppi con i medesimi permessi di accesso alle risorse, nel caso in cui le prestazioni della cache unica si degradino.], a: "FUN", v: [Test di integrazione: con la partizione attiva, un gruppo non riceve risposte salvate da un altro gruppo.]),

  // Restituzione e adattamento della risposta
  U(16, "rest", "Obbligatorio", (1, 2), [Il sistema deve restituire immediatamente la risposta associata, senza invocare il modello LLM, quando la ricerca individua una domanda con similarità pari o superiore alla soglia configurata (o una corrispondenza esatta ammessa).], a: "FUN", v: [Test di integrazione: con una domanda equivalente a una salvata il modello LLM non viene invocato, verificato nei log.]),
  U(17, "rest", "Obbligatorio", (3,), [Il sistema deve inoltrare la richiesta al modello LLM configurato e restituire all'utente la risposta generata, quando nessuna domanda in cache raggiunge la soglia.], a: "FUN", v: [Test di integrazione: con una domanda nuova il modello viene invocato e la sua risposta è restituita all'utente.]),
  U(18, "rest", "Desiderabile", (4, 5), [Il sistema deve adattare la risposta prelevata dalla cache alla nuova richiesta prima di restituirla, per esempio eliminando i riferimenti specifici o personali a un altro utente.], a: "FUN", v: [Test su risposte di prova con riferimenti personali: nella risposta restituita non compaiono riferimenti ad altri utenti.]),
  U(19, "rest", "Desiderabile", (5,), [Come utente finale, voglio segnalare all'amministratore una risposta errata o non pertinente proveniente dalla cache semantica, per chiederne la revisione o la rimozione.], a: "FUN", v: [Prova funzionale: l'utente invia una segnalazione e l'amministratore la visualizza.]),
  U(20, "rest", "Opzionale", (5,), [Come utente finale, voglio segnalare una risposta proveniente dalla cache semantica allegando una versione corretta, da me riscritta.], a: "FUN", v: [Prova funzionale: l'utente invia una segnalazione con la versione corretta e l'amministratore la visualizza.]),

  // Salvataggio, sicurezza e governance
  U(21, "salv", "Obbligatorio", (2,), [Il sistema deve eseguire l'inserimento in cache in modo asincrono, dopo l'invio della risposta all'utente, senza incidere sul tempo di risposta percepito.], a: "PRE", v: [Test di integrazione: il tempo di risposta all'utente non cambia attivando il salvataggio, che si completa dopo l'invio della risposta.]),
  U(22, "salv", "Obbligatorio", (1,), [Il sistema deve memorizzare l'embedding della domanda (o della sua rappresentazione contestualizzata, nel caso multiturno) associato alla risposta generata.], a: "FUN", v: [Test di integrazione: dopo il salvataggio la voce contiene embedding e risposta.]),
  U(23, "salv", "Obbligatorio", (4,), [Il sistema deve sottoporre a un classificatore la richiesta e la risposta generata, prima del salvataggio, per stabilire se la coppia sia idonea alla condivisione (presenza di dati sensibili).], a: "FUN", v: [Test di unità: ogni coppia di prova passa dal classificatore prima del salvataggio.]),
  U(24, "salv", "Obbligatorio", (4,), [Il sistema deve evitare di memorizzare coppie domanda-risposta che contengano o riguardino informazioni riservate o sensibili.], a: "FUN", v: [Test su coppie di prova riservate o sensibili: nessuna viene salvata.]),
  U(25, "salv", "Desiderabile", (4, 5), [Il sistema deve fare in modo che il classificatore dei dati sensibili raggiunga un'accuracy non inferiore all'80%, tenendo traccia dei casi che il classificatore gestisce correttamente e di quelli che sbaglia. Il valore è indicativo e non costituisce un requisito stringente.], f: [RV 2026-11-30 (domanda 9)], a: "QUA", v: [Misura dell'accuracy del classificatore su un insieme di coppie etichettate: almeno 80%, valore indicativo.]),
  U(26, "salv", "Opzionale", (4, 5), [Il sistema deve poter produrre la curva precision-recall del classificatore, per individuare il punto di lavoro ottimale.], f: [RV 2026-11-30 (domanda 9)], a: "FUN", v: [Prova funzionale: il sistema produce la curva precision-recall sull'insieme di coppie etichettate.]),
  U(27, "salv", "Obbligatorio", (5,), [Il sistema deve verificare anche la risposta generata, nella valutazione che precede il salvataggio, per evitare di memorizzare o servire risposte errate, inaffidabili o affette da allucinazioni.], dc: true, a: "FUN", v: [Test su risposte di prova errate o con allucinazioni: nessuna viene salvata (criterio da concordare con Var Group).]),
  U(28, "salv", "Obbligatorio", (5,), [Il sistema non deve salvare nulla in cache quando la conversazione produce una risposta di errore.], f: [RV 2026-11-30 (domanda 10): confermato, ma va precisato che cosa si intende per risposta di errore], dc: true, a: "FUN", v: [Test su conversazioni di prova che producono una risposta di errore: nessuna viene salvata.]),
  U(29, "salv", "Obbligatorio", (4,), [Il sistema deve evitare di memorizzare coppie che richiedono l'uso di tool, connettori o servizi esterni soggetti a login, password o autenticazione dell'utente.], a: "FUN", v: [Test su richieste di prova che usano connettori autenticati: nessuna viene salvata.]),
  U(30, "salv", "Obbligatorio", (4,), [Il sistema deve fare in modo che nessun utente ottenga dalla cache informazioni a cui non ha accesso, salvando in cache soltanto coppie classificate come condivisibili: ciò che è riservato non viene salvato e quindi non può essere restituito.], f: [DT 2026-11-18 (le informazioni riservate non vengono mai salvate)], dc: true, a: "FUN", v: [Test su coppie di prova riservate: dopo la classificazione nessuna è presente in cache, quindi non può essere restituita a un altro utente. La garanzia coincide con la qualità del classificatore.]),
  U(31, "salv", "Obbligatorio", (1,), [Il sistema deve memorizzare tutte le coppie domanda-risposta che superano i controlli di sicurezza, qualità e riservatezza.], a: "FUN", v: [Test di integrazione: ogni coppia che supera i controlli è presente in cache.]),
  U(32, "salv", "Obbligatorio", (1, 5), [Il sistema deve mantenere, per ogni voce in cache, l'associazione tra il vettore di embedding della domanda e la prima risposta valida, memorizzata in chiaro.], a: "FUN", v: [Ispezione della cache: ogni voce collega l'embedding alla prima risposta valida, in chiaro.]),
  U(33, "salv", "Obbligatorio", (5,), [Il sistema deve assegnare a ogni voce una durata massima in cache di 7 giorni, per evitare risposte obsolete.], a: "FUN", v: [Test di integrazione con orologio simulato: dopo 7 giorni la voce non viene più restituita.]),
  U(34, "salv", "Obbligatorio", (5,), [Il sistema non deve azzerare né prolungare la permanenza di una voce in cache quando si verifica un cache hit.], a: "FUN", v: [Test di integrazione: un cache hit non modifica la data di scadenza della voce.]),
  U(35, "salv", "Desiderabile", (1, 4), [Il sistema deve memorizzare e riutilizzare il solo passaggio di ragionamento (reasoning step) del modello, separatamente dalla risposta finale, in modo da condividerlo tra utenti diversi senza salvarne i dati personali.], a: "FUN", v: [Test di integrazione: il reasoning step è salvato separatamente dalla risposta finale e riutilizzato per un altro utente.]),
  U(36, "salv", "Desiderabile", (4, 5), [Il sistema deve applicare guardrail avanzati in ingresso e in uscita, che intercettino tentativi di prompt injection e jailbreak, impediscano il salvataggio di risposte con allucinazioni e verifichino la pertinenza della domanda rispetto al dominio aziendale.], a: "FUN", v: [Test su richieste di prova di prompt injection e jailbreak: le richieste vengono intercettate, con le percentuali di rilevamento riportate.]),
  U(37, "salv", "Opzionale", (4,), [Il sistema deve applicare filtri di affinamento che escludano dal salvataggio le domande eccessivamente specifiche o di uso strettamente personale.], a: "FUN", v: [Test su domande di prova troppo specifiche o personali: non vengono salvate.]),

  // Log e telemetria
  U(38, "log", "Obbligatorio", (7,), [Il sistema deve registrare l'esito (hit o miss) di ogni ricerca effettuata nella cache semantica.], a: "FUN", v: [Test di integrazione: ogni ricerca produce nei log un record di hit o di miss.]),
  U(39, "log", "Obbligatorio", (1, 7), [Il sistema deve registrare token e tempi delle richieste servite dalla cache e di quelle servite dal modello, per calcolare il risparmio di token e di tempo.], a: "FUN", v: [Test di integrazione: per ogni richiesta il log riporta token e tempi, distinti tra cache e modello.]),

  // Dashboard: accesso e configurazione
  U(40, "d-acc", "Obbligatorio", (3, 6), [Come amministratore, voglio che la dashboard sia un servizio separato dal proxy LiteLLM.], f: [Cap. p. 14], a: "VIN", v: [Ispezione dell'architettura: la dashboard è un servizio con codice e avvio indipendenti dal proxy.]),
  U(41, "d-acc", "Obbligatorio", (4, 6), [Come amministratore, voglio che l'accesso alla dashboard richieda autenticazione e sia consentito esclusivamente all'amministratore.], f: [DT 2026-11-18 (dashboard rivolta all'amministratore)], a: "FUN", v: [Prova funzionale: senza autenticazione la dashboard non mostra dati e l'accesso riesce solo con le credenziali dell'amministratore.]),
  U(42, "d-acc", "Obbligatorio", (6, 9), [Come amministratore, voglio che i prezzi dei modelli, compresi quelli di embedding, siano parametri modificabili senza intervenire sul codice.], f: [DT 2026-11-18, non nel verbale], a: "FUN", v: [Prova funzionale: dopo la modifica di un prezzo il nuovo valore è usato senza cambiare il codice.]),
  U(43, "d-acc", "Obbligatorio", (6,), [Come amministratore, voglio che a ogni prezzo sia associata una data di inizio validità, in modo che ogni richiesta sia valorizzata al prezzo vigente nel momento in cui è stata effettuata e che un aggiornamento dei prezzi non modifichi i costi già calcolati.], f: [RV 2026-11-30 (domanda 8)], a: "FUN", v: [Test di unità: dopo un cambio di prezzo, le richieste precedenti mantengono il costo calcolato con il prezzo allora valido.]),
  U(44, "d-acc", "Obbligatorio", (7,), [Come amministratore, voglio che i costi siano calcolati sui prezzi pubblici dei modelli Anthropic per il Layer 1 e sul listino pubblico di AWS Bedrock per il Layer 2, recuperati dal gruppo.], f: [RV 2026-11-30 (domanda 3); sostituisce il listino personalizzato citato nel VE 2026-10-26], a: "FUN", v: [Test di unità: il costo calcolato su richieste di prova coincide con il calcolo manuale sui listini pubblici.]),

  // Dashboard: metriche della cache
  U(45, "d-met", "Obbligatorio", (6, 7), [Come amministratore, voglio visualizzare nella dashboard il numero di hit e di miss.], f: [Cap. p. 14; DT 2026-11-18], a: "FUN", v: [Prova funzionale: i valori mostrati coincidono con i record di hit e miss dei log, su un insieme di chat di prova.]),
  U(46, "d-met", "Obbligatorio", (6, 7), [Come amministratore, voglio che gli hit siano distinti in esatti e semantici e che le richieste non sottoposte alla cache siano conteggiate separatamente.], f: [RV 2026-11-30 (domanda 7)], a: "FUN", v: [Prova funzionale: su un insieme di chat di prova, hit esatti, hit semantici e richieste non sottoposte alla cache sono contati separatamente.]),
  U(47, "d-met", "Desiderabile", (6,), [Come amministratore, voglio poter visualizzare ogni combinazione delle casistiche presenti nella dashboard (per esempio hit esatti e semantici, per modello, team e progetto), preferibilmente in modo interattivo.], f: [RV 2026-11-30 (domanda 7)], a: "QUA", v: [Prova di usabilità: l'amministratore ottiene qualsiasi combinazione delle casistiche senza ricaricare la pagina.]),
  U(48, "d-met", "Obbligatorio", (6, 7), [Come amministratore, voglio visualizzare il numero di coppie domanda-risposta salvate in cache e di quelle scartate dal classificatore.], f: [DT 2026-11-18], a: "FUN", v: [Prova funzionale: i conteggi di coppie salvate e scartate coincidono con i log del classificatore.]),
  U(49, "d-met", "Obbligatorio", (6, 7), [Come amministratore, voglio visualizzare i token consumati e quelli risparmiati grazie alla cache.], f: [Cap. p. 14; DT 2026-11-18], a: "FUN", v: [Prova funzionale: token consumati e risparmiati coincidono con il calcolo manuale sui log.]),
  U(50, "d-met", "Obbligatorio", (6, 7), [Come amministratore, voglio visualizzare il tempo medio di risposta delle richieste servite dalla cache e di quelle servite dal modello.], f: [Cap. p. 14], a: "FUN", v: [Prova funzionale: i tempi medi mostrati coincidono con il calcolo sui log.]),
  U(51, "d-met", "Obbligatorio", (6, 7), [Come amministratore, voglio confrontare hit, miss, token e costi della cache semantica con quelli della cache attualmente presente in LiteLLM, sullo stesso insieme di chat.], f: [DT 2026-11-18], a: "FUN", v: [Prova funzionale: lo stesso insieme di chat eseguito con le due cache produce due serie confrontabili nella dashboard.]),
  U(52, "d-met", "Obbligatorio", (6,), [Come amministratore, voglio filtrare i dati della dashboard per intervallo di date, modello, team e progetto.], f: [DT 2026-11-18 (filtri per modello e data); VE 2026-10-26 (team e progetto)], a: "FUN", v: [Prova funzionale: ogni filtro limita i dati mostrati e il totale coincide con il calcolo sui log.]),
  U(53, "d-met", "Obbligatorio", (6,), [Come amministratore, voglio che i dati della dashboard siano aggiornati con un ritardo massimo di 15 minuti.], f: [Cap. p. 14 («near real-time»); VE 2026-10-26 (ritardo accettabile di 10–15 minuti)], a: "PRE", v: [Test di integrazione: il ritardo tra l'invio di una richiesta e la sua comparsa nella dashboard, misurato su almeno 100 richieste, non supera 15 minuti nel caso peggiore.]),

  // Dashboard: costi e risparmi
  U(54, "d-costi", "Obbligatorio", (7,), [Come amministratore, voglio visualizzare il costo delle richieste servite dal modello.], f: [Cap. pp. 13, 14], a: "FUN", v: [Prova funzionale: il costo mostrato coincide con il calcolo sui token e sui listini.]),
  U(55, "d-costi", "Obbligatorio", (7,), [Come amministratore, voglio visualizzare il costo delle operazioni della cache (calcolo degli embedding, ricerca e salvataggio).], f: [Cap. pp. 13, 14; DT 2026-11-18, non nel verbale], a: "FUN", v: [Prova funzionale: il costo delle operazioni della cache coincide con il calcolo manuale su un insieme di prova.]),
  U(56, "d-costi", "Obbligatorio", (7,), [Come amministratore, voglio visualizzare il risparmio netto, ottenuto sottraendo il costo della cache al costo evitato grazie agli hit.], f: [Cap. pp. 13, 14], a: "FUN", v: [Test di unità: il risparmio netto è uguale al costo evitato meno il costo della cache, su dati di prova.]),
  U(57, "d-costi", "Desiderabile", (7, 9), [Come amministratore, voglio visualizzare i costi fissi e infrastrutturali, inseriti come parametri e inclusi nel costo complessivo.], f: [VE 2026-10-26 (costi infrastrutturali, componenti fisse e variabili); RV 2026-11-30 (domanda 2: desiderabili)], a: "FUN", v: [Prova funzionale: i costi fissi inseriti compaiono nel costo complessivo.]),

  // Dashboard: gestione della cache
  U(58, "d-cache", "Obbligatorio", (5,), [Come amministratore, voglio visualizzare l'elenco delle voci in cache, con domanda (o sua versione autonoma, nel multiturno), risposta, data di inserimento, data di scadenza e numero di riutilizzi.], f: [DT 2026-11-18, non nel verbale], a: "FUN", v: [Prova funzionale: l'elenco mostra tutti i campi per ogni voce presente in cache.]),
  U(59, "d-cache", "Obbligatorio", (5,), [Come amministratore, voglio eliminare una singola voce dalla cache.], f: [DT 2026-11-18], a: "FUN", v: [Prova funzionale: dopo l'eliminazione la voce non è più presente né restituibile dalla cache.]),

  // Dashboard: consumi, budget e previsione
  U(60, "d-cons", "Obbligatorio", (6,), [Come amministratore, voglio visualizzare costi e token consumati nel periodo selezionato, per team e per progetto.], f: [Cap. pp. 13, 14; VE 2026-10-26], dc: true, a: "FUN", v: [Prova funzionale: i totali per team e progetto coincidono con la somma dei record dei log.]),
  U(61, "d-cons", "Obbligatorio", (6,), [Come amministratore, voglio visualizzare costi e token consumati nel periodo selezionato, per utente.], f: [Cap. pp. 13, 14 (richiede che ogni richiesta riporti l'utente; la domanda 4 del 2026-11-30 è rinviata al meeting di formazione su LiteLLM)], dc: true, a: "FUN", v: [Prova funzionale: i totali per utente coincidono con la somma dei record dei log; richiede che le richieste riportino l'utente.]),
  U(62, "d-cons", "Obbligatorio", (6,), [Come amministratore, voglio che ogni richiesta sia attribuita all'utente, al team e al progetto a essa associati nel momento in cui viene effettuata.], f: [VE 2026-10-26 (attribuzione dei costi anche quando le persone cambiano progetto)], dc: true, a: "FUN", v: [Test di integrazione: ogni richiesta registrata riporta utente, team e progetto del momento in cui è effettuata.]),
  U(63, "d-cons", "Obbligatorio", (6,), [Come amministratore, voglio che una modifica successiva di team o progetto non alteri i costi già attribuiti.], f: [VE 2026-10-26], dc: true, a: "FUN", v: [Test di integrazione: dopo lo spostamento di un utente di team, le richieste precedenti restano attribuite al team di origine.]),
  U(64, "d-cons", "Obbligatorio", (8,), [Come amministratore, voglio configurare budget e soglia di avviso per team e progetto.], f: [Cap. pp. 13, 14], dc: true, a: "FUN", v: [Prova funzionale: budget e soglia impostati per un team e un progetto risultano salvati e applicati.]),
  U(65, "d-cons", "Desiderabile", (8,), [Come amministratore, voglio configurare budget e soglia di avviso direttamente dalla dashboard.], f: [Cap. p. 14 («gestisce budget + alert»)], dc: true, a: "FUN", v: [Prova funzionale: budget e soglia si modificano dalla dashboard.]),
  U(66, "d-cons", "Obbligatorio", (8,), [Come amministratore, voglio visualizzare nella dashboard, per team e progetto, il budget, la soglia di avviso, la spesa corrente e la percentuale consumata.], f: [Cap. pp. 13, 14], dc: true, a: "FUN", v: [Prova funzionale: la dashboard mostra budget, soglia, spesa corrente e percentuale coerenti con i dati.]),
  U(67, "d-cons", "Obbligatorio", (8,), [Come amministratore, voglio che l'avviso di superamento della soglia sia mostrato nella dashboard.], f: [Cap. pp. 13, 14; RV 2026-11-30 (domanda 5)], a: "FUN", v: [Test di integrazione: al superamento della soglia compare l'avviso nella dashboard.]),
  U(68, "d-cons", "Opzionale", (8,), [Come amministratore, voglio ricevere l'avviso di superamento della soglia anche tramite email o Microsoft Teams, oltre che nella dashboard.], f: [RV 2026-11-30 (domanda 5); Cap. p. 13 («avvisi automatici»)], id: "notifica", a: "FUN", v: [Test di integrazione: al superamento della soglia arriva anche l'email o il messaggio su Microsoft Teams.]),
  U(69, "d-cons", "Obbligatorio", (8,), [Il sistema deve bloccare le richieste di un team o di un progetto quando ne raggiunge il budget, in modo che il budget non sia superato. Sono ammessi scostamenti dell'ordine di qualche euro.], f: [RV 2026-11-30 (domanda 5)], a: "FUN", v: [Test di integrazione: al raggiungimento del budget le richieste successive sono bloccate, con scostamento nell'ordine di qualche euro.]),
  U(70, "d-cons", "Obbligatorio", (8,), [Come amministratore, voglio visualizzare nella dashboard la spesa prevista a fine mese solare, complessiva e per team e progetto.], f: [Cap. pp. 6, 13, 14], dc: true, a: "FUN", v: [Prova su dati storici o simulati: la previsione di fine mese solare è mostrata, complessiva e per team e progetto.]),
  U(71, "d-cons", "Obbligatorio", (8,), [Come amministratore, voglio che, in presenza di meno di $N$ giorni di dati, la dashboard mostri «dati insufficienti» al posto della previsione, con $N$ fissato dal gruppo sulla base delle prove.], f: [proposta del gruppo], dc: true, a: "FUN", v: [Test di unità: con meno di N giorni di dati compare «dati insufficienti» al posto della previsione.]),
  U(72, "d-cons", "Obbligatorio", (8, 9), [Come amministratore, voglio che l'errore della previsione, su dati storici o simulati, non sia superiore a quello della proiezione lineare di LiteLLM.], f: [proposta del gruppo], dc: true, a: "FUN", v: [Confronto su dati storici: l'errore percentuale medio della previsione, calcolato giorno per giorno, non è maggiore di quello della proiezione lineare di LiteLLM.]),
  U(73, "d-cons", "Desiderabile", (8,), [Come amministratore, voglio che l'errore percentuale medio della previsione a metà mese non superi $X%$, con $X$ fissato dal gruppo sulla base delle prove.], f: [proposta del gruppo], dc: true, a: "QUA", v: [Confronto su dati storici: l'errore percentuale medio a metà mese non supera il valore X fissato dal gruppo.]),
  U(74, "d-cons", "Obbligatorio", (1, 7), [Il sistema deve elaborare in ordine cronologico un insieme di 100–1000 chat simulate (domande singole e multiturno, utenti e giornate diverse, con orari), partendo da una cache vuota, per confrontare i risultati della cache semantica con quelli della cache attuale.], f: [proposta del gruppo; non è chiaro se sia un requisito del prodotto o solo uno strumento del PoC], dc: true, a: "FUN", v: [Prova funzionale: le chat simulate sono elaborate in ordine cronologico partendo da cache vuota e i risultati dei due sistemi sono confrontabili.]),

  // Vincoli e qualità
  U(75, "vinc", "Obbligatorio", (9,), [La logica della cache semantica e della dashboard FinOps deve essere originale del gruppo.], f: [Cap. p. 17], a: "VIN", v: [Revisione del codice: la logica di cache e dashboard è sviluppata dal gruppo, senza copia di soluzioni esistenti.]),
  U(76, "vinc", "Obbligatorio", (9,), [Le librerie di terze parti per la ricerca vettoriale e la similarità devono essere open source, documentate e verificabili.], f: [VE 2026-10-26], a: "VIN", v: [Ispezione delle dipendenze: ogni libreria ha licenza open source e documentazione consultabile.]),
  U(77, "vinc", "Obbligatorio", (9,), [Il prodotto deve essere rilasciato con licenza open source.], f: [VE 2026-10-26], a: "VIN", v: [Ispezione del repository: è presente un file di licenza open source.]),
  U(78, "vinc", "Obbligatorio", (9,), [Il codice deve essere versionato in un repository Git e le scelte di architettura devono essere documentate con ADR.], f: [Cap. pp. 15, 18], a: "VIN", v: [Ispezione del repository: il codice è su Git e a ogni scelta di architettura corrisponde una ADR.]),
  U(79, "vinc", "Obbligatorio", (9,), [Il prodotto deve essere coperto da test automatici, di unità e di integrazione, con copertura non inferiore al 70% del codice prodotto e relativo report di copertura.], f: [Cap. pp. 15, 17], a: "QUA", v: [Report di copertura nella pipeline: almeno 70% del codice prodotto.]),
  U(80, "vinc", "Obbligatorio", (9,), [I test deterministici devono essere mantenuti separati dalle valutazioni probabilistiche, per esempio la qualità della similarità.], f: [Cap. p. 17], a: "QUA", v: [Ispezione della suite di test: test deterministici e valutazioni probabilistiche in cartelle e job separati.]),
  U(81, "vinc", "Obbligatorio", (9,), [La struttura del prodotto deve essere modulare: l'aggiunta di una nuova funzione, per esempio una metrica della dashboard o un controllo di salvataggio, non deve richiedere modifiche ai moduli esistenti oltre alla loro registrazione.], f: [Cap. p. 17], dc: true, a: "QUA", v: [Prova di estensione: l'aggiunta di una metrica alla dashboard o di un controllo al salvataggio non richiede modifiche ai moduli esistenti oltre alla loro registrazione.]),
)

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
  *US.#u.n (#u.p, #u.a).* #u.t _(Soddisfa: #br-str(u.br))_#if u.dc [ #dc]#if u.f != none [ \ _Fonte:_ #u.f]#if u.v != none [ \ _Verifica:_ #u.v]
]

// Dentro ogni sezione le US sono ordinate per rilevanza: obbligatorie, desiderabili, opzionali
#let rango = (Obbligatorio: 0, Desiderabile: 1, Opzionale: 2)
#let us-lista(sez) = list(..storie.filter(u => u.sez == sez).sorted(key: u => rango.at(u.p)).map(us-voce))

= Introduzione

== Scopo del documento

Il presente documento raccoglie i requisiti di un sistema di *Caching Semantico* e di una *Dashboard FinOps*, concepiti come estensioni del proxy open source #g("litellm", "LiteLLM"), secondo quanto richiesto da Var Group S.p.A. nel Capitolato C6.

In conformità con le *Norme di Progetto*, questa prima stesura è limitata alla fase iniziale dell'analisi e comprende:
- l'analisi delle fonti, gli attori, i sistemi e la tabella delle macro-sezioni del progetto;
- i #g("business-requirements", "Business Requirements") (BR.n), ciascuno con la relativa fonte;
- lo #g("user-story-mapping", "User Story Mapping") (US.n), che sviluppa i requisiti di business in funzionalità osservabili dagli attori;
- il tracciamento tra requisiti e fonti.

L'analisi procede dall'esterno verso l'interno del sistema: prima gli attori e il confine, poi i Business Requirements, infine le User Story. Le US descrivono gli scenari d'uso e sono raggruppate per affinità in macro-sezioni che seguono il percorso di una richiesta, dalla ricezione al salvataggio e alla registrazione, fino alla dashboard. All'interno di ogni macro-sezione sono ordinate per rilevanza: prima le obbligatorie, poi le desiderabili e le opzionali.

Ogni requisito è una voce autonoma, che si modifica senza intervenire sulle altre: BR, US e tabelle di tracciamento derivano da un unico elenco di dati. I numeri di BR e US non si riusano, nemmeno se una voce viene eliminata.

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
  [Utente finale], [primario], [Persona che pone le domande attraverso un'interfaccia conversazionale (per esempio #g("microsoft-teams", "Teams"), WhatsApp o un client personalizzato) collegata a LiteLLM. Non usa direttamente il sistema, ma ne riceve le risposte e può segnalare quelle errate.],
  [Modello LLM], [secondario], [Modello su AWS Bedrock che genera la risposta quando la cache non contiene una risposta adeguata.],
  [Servizio di #g("modelli-di-embedding", "embedding")], [secondario], [Trasforma una domanda in un vettore. Il modello non è ancora stato indicato: sarà un modello ospitabile su AWS Bedrock in Europa, messo a disposizione da Var Group.],
  [#g("classificatore", "Classificatore")], [secondario], [Decide se una coppia domanda-risposta può essere salvata. Costituisce un attore solo se è un servizio esterno (per esempio Jev); se è un modello sviluppato dal gruppo fa parte del sistema.],
  [Servizio di notifica], [secondario], [Recapita gli avvisi di superamento del budget tramite email o Microsoft Teams. Compare solo se la notifica esterna rientra nel perimetro (US.#us-num("notifica")).],
)

Il database della cache, il database delle metriche e le tecnologie scelte per realizzarli non sono attori: sono scelte di progettazione.

= Sistemi e confine

L'analisi distingue due sistemi. Per entrambi si considera che i servizi esterni indicati siano raggiungibili e funzionanti.

*Sistema A — Proxy con cache semantica.* Fork di LiteLLM, dalla versione 1.91.2, esteso con la #g("cache-semantica", "cache semantica").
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
  [Estensione nativa di LiteLLM (fork dalla versione 1.91.2), utilizzo dei soli messaggi dell'utente con esclusione del #g("system-prompt", "system prompt"), modulo opzionale di anonimizzazione.],

  [Gestione Contesto Multiturno],
  [Trattamento delle domande singole e delle #g("conversazioni-multi-turno", "conversazioni multiturno") (fino a $N$ messaggi configurabili, inizialmente $N = 10$), con priorità semantica alle informazioni più recenti, per ottenere una rappresentazione autonoma dell'ultima domanda.],

  [Embedding e Caching Semantico],
  [Calcolo dell'embedding con un modello veloce ed economico e ricerca per similarità su una cache condivisa, con extra-latenza massima di 0,5 s. Priorità al risparmio economico, soglia configurabile, gestione di hit e miss; scoring desiderabile, partizionamento opzionale.],

  [Restituzione e Adattamento Risposta],
  [Restituzione immediata della risposta in caso di cache hit e inoltro al modello LLM in caso di cache miss. Desiderabili e opzionali: adattamento della risposta salvata e segnalazione da parte dell'utente, anche con riscrittura.],

  [Salvataggio, Sicurezza e Governance],
  [Salvataggio asincrono e non bloccante su cache condivisa, classificazione preventiva, esclusione di dati sensibili o riservati, di errori e di connettori autenticati, controllo degli accessi, scadenza a 7 giorni non rinnovabile. In aggiunta: #g("reasoning", "reasoning step"), #g("guardrail", "guardrail") avanzati e filtri selettivi.],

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

Le #g("user-story", "User Story") (US.n) sviluppano i BR e trattano separatamente ciascun punto di *Caching Semantico*, *Dashboard FinOps* e *Vincoli e Qualità*. La priorità di ogni US è _Obbligatorio_, _Desiderabile_ oppure _Opzionale_; per ciascuna sono indicati ambito, BR soddisfatti, fonte e criterio di verifica. Le US scritte come «Come amministratore, voglio…» descrivono ciò che un attore umano ottiene dal sistema; quelle scritte come «Il sistema deve…» descrivono un comportamento del sistema o un vincolo.

#tabella(
  (auto, auto, 1fr),
  ("Ambito", "Sigla", "Significato"),
  [Funzionale], [FUN], [Cosa il sistema fa: servizi offerti e reazioni agli input],
  [Performance], [PRE], [Prestazioni misurabili del sistema: tempi, carico, risorse],
  [Qualità], [QUA], [Qualità del prodotto e del processo: affidabilità, usabilità, manutenibilità, copertura dei test],
  [Vincolo di dominio], [VIN], [Condizioni imposte dal dominio applicativo, dalle leggi, dagli standard e dal capitolato],
)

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
