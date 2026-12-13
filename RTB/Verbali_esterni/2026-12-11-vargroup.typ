#import "../../Templates/Verbali.typ": gloss, verbale

// Collegamento a una voce del glossario sul sito
#let g(id, termine) = link(
  "https://memoryleakersteam.github.io/glossario#" + id,
  text(fill: black, gloss(termine)),
)

#show: verbale.with(
  dati: yaml("2026-12-11-vargroup.yml"),
  titolo: "Verbale riunione esterna con Var Group del 2026-12-11",
  tipo-documento: "Verbale Esterno",
  azienda: "Var Group",
  data: datetime(year: 2026, month: 12, day: 11),
  ora: "16:30 - 16:55",
  luogo: "Microsoft Teams",
  file-nome: "2026-12-11-vargroup.pdf",
  gruppo: "Memory Leakers",
  ordine-del-giorno: (
    [Riuso delle risposte e controllo sul loro contenuto],
    [Segnalazioni, privacy e conservazione delle richieste],
    [Latenza e modello di embedding],
    [Validazione dell'Analisi dei Requisiti e accesso ad AWS],
  ),
  partecipanti: (
    "Alessio Borgheresi (Var Group)",
    "Laura Ferretti (Var Group)",
    "Michele Massaro (Var Group)",
    "Federico Pivetta (Var Group)",
    "Jacopo De Donà",
    "Jacopo Franco",
    "Matteo Marcon",
    "Riccardo Peresson",
  ),
  distribuzione: (
    "Memory Leakers",
    "Var Group",
    "Prof. Riccardo Cardin",
    "Prof. Tullio Vardanega"
  ),
  ora-fine-riunione: "16:55",
  data-prossima-riunione: "2026-12-18",
  mostra-conclusioni-automatiche: true,
  firma-esterna: "",

  decisioni: (
    (
      [DE16],
      [Non distinguere le risposte in cache in base al modello che le ha generate, perché per Var Group conta la bontà del contenuto della risposta e non il modello di provenienza]
    ),
    (
      [DE17],
      [Introdurre un controllo obbligatorio sul contenuto delle risposte, perché Var Group vuole riconoscere anche le risposte inutili prive di errore tecnico; il metodo del controllo lo sceglie il gruppo]
    ),
    (
      [DE18],
      [Ritentare la generazione della risposta quando restituisce un errore e non ritentare il salvataggio in cache quando fallisce, come indicato da Var Group]
    ),
    (
      [DE19],
      [Predisporre nell'architettura la cancellazione delle voci errate dalla cache senza collegarla a Claude Desktop, perché oggi Claude Desktop non permette di inviare segnalazioni: l'utente comunica l'errore all'amministratore del servizio, che cancella la voce]
    ),
    (
      [DE20],
      [Non salvare in cache i contenuti con problemi di privacy e, come funzionalità opzionale, ripulire a runtime la risposta dai dati personali, come indicato da Var Group]
    ),
    (
      [DE21],
      [Conservare il testo delle richieste per poter contare gli hit errati, perché Var Group lo consente]
    ),
    (
      [DE22],
      [Misurare l'extra-latenza come il solo tempo aggiunto dal lavoro del gruppo, perché il carico di LiteLLM non è di competenza del gruppo]
    ),
    (
      [DE23],
      [Scegliere il modello di embedding provando quelli disponibili su AWS Bedrock in una region europea e adottando il migliore, come indicato da Var Group]
    ),
    (
      [DE24],
      [Inviare l'Analisi dei Requisiti su Microsoft Teams ad Alessio Borgheresi, che la valida in modo asincrono]
    ),
    (
      [DE25],
      [Considerare opzionali l'indicazione all'utente se la risposta proviene dalla cache o è stata generata e la rigenerazione in background, con il modello più potente, delle risposte alle domande più frequenti]
    )
  ),
  attivita-todo: (
    (
      [AE9],
      [Analisi dei Requisiti: flusso della richiesta],
      [Aggiornare la parte dell'Analisi dei Requisiti su impostazione generale, attori e flusso della richiesta con le risposte dell'incontro.],
      [Chiara Protopapa],
      [2026-12-12],
      [DE17, DE20],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/140")[\#140]],
    ),
    (
      [AE10],
      [Analisi dei Requisiti: caching e restituzione],
      [Aggiornare la parte dell'Analisi dei Requisiti su caching semantico e restituzione della risposta con le risposte dell'incontro.],
      [Jacopo De Donà],
      [2026-12-12],
      [DE16, DE19, DE20, DE21, DE22],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/141")[\#141]],
    ),
    (
      [AE11],
      [Analisi dei Requisiti: salvataggio e classificatore],
      [Aggiornare la parte dell'Analisi dei Requisiti su salvataggio in cache, classificatore e log con le risposte dell'incontro.],
      [Riccardo Peresson],
      [2026-12-12],
      [DE17, DE18, DE20, DE25],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/142")[\#142]],
    ),
    (
      [AE12],
      [Analisi dei Requisiti: dashboard FinOps],
      [Aggiornare la parte dell'Analisi dei Requisiti su dashboard FinOps, budget e previsioni con le risposte dell'incontro.],
      [Paolo Prevedello Ramirez],
      [2026-12-12],
      [DE19],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/143")[\#143]],
    ),
    (
      [AE13],
      [Conferma dell'attribuzione dei consumi],
      [Chiedere a Var Group su Microsoft Teams la conferma dell'attribuzione dei consumi tramite una chiave API per utente, aggregata in team e progetti in LiteLLM.],
      [Matteo Arcandi],
      [2026-12-15],
      [DE15],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/165")[\#165]],
    ),
  ),
)

// I collegamenti al glossario non vanno sottolineati
#show underline: it => it.body

= Introduzione
Il presente documento riporta quanto abbiamo discusso durante lo #g("stand-up", "stand-up") con la #g("proponente", "proponente") *Var Group S.p.A.*, tenutosi in data *2026-12-11* su #g("microsoft-teams", "Microsoft Teams").
L'incontro ha avuto l'obiettivo di chiarire i punti ancora aperti della bozza dell'*#g("analisi-dei-requisiti", "Analisi dei Requisiti")*, sul funzionamento della *#g("cache-semantica", "cache semantica")* e sulla sua misura, e di concordare le modalità di validazione del documento.

= Resoconto

== Riuso delle risposte e controllo sul loro contenuto
Abbiamo chiesto se una risposta generata da un modello si possa restituire anche a chi ne ha richiesto un altro. Secondo Var Group non conta quale modello abbia generato la risposta, ma la *bontà del suo contenuto*: le risposte in cache non vanno quindi distinte per modello. È emersa anche l'idea di far rigenerare in background, con il modello più potente, le risposte alle domande più frequenti.

Var Group vuole che si riconoscano non solo le risposte con un errore tecnico, ma anche le *risposte inutili*, che non presentano un guasto ma non rispondono davvero alla domanda. Il *controllo sul contenuto* delle risposte è quindi necessario; il metodo con cui svolgerlo lo sceglie il gruppo.

Per gli errori, Var Group ha indicato di *ritentare la generazione* della risposta quando questa restituisce un errore, mentre non va ritentato il salvataggio in cache quando fallisce.

== Segnalazione delle risposte errate
Oggi #g("claude-desktop", "Claude Desktop") non permette all'utente di segnalare una risposta errata. Per Var Group basta predisporre l'architettura, cioè la possibilità di *cancellare le voci errate* dalla cache, senza collegarla a Claude Desktop: l'utente che si accorge di un errore lo comunica a mano all'amministratore del servizio, che cancella la voce.

== Privacy e conservazione delle richieste
Per i dati personali Var Group ha indicato due passaggi: prima non salvare in cache ciò che presenta problemi di privacy, poi ripulire la risposta dai dati personali, per esempio dal nome di una persona. Il secondo passaggio è *opzionale*; secondo la proponente la pulizia va fatta *a runtime*.

Var Group ha inoltre confermato che il testo delle richieste *si può conservare*: ci servirà per contare gli #g("cache-hit", "hit") errati della cache.

== Latenza e modello di embedding
Il carico di #g("litellm", "LiteLLM") non è di nostra competenza: per il vincolo di #g("latenza", "latenza") basta misurare il *tempo aggiunto* dal nostro lavoro.

Il #g("modelli-di-embedding", "modello di embedding") lo sceglie il gruppo, provando i modelli disponibili e adottando il migliore, come già indicato da Var Group durante la formazione sugli embedding. L'unico vincolo è che il modello sia ospitabile su *#g("aws-bedrock", "AWS Bedrock")* in una #g("region", "region") europea.

== Attribuzione dei consumi
Durante la formazione su LiteLLM Var Group ci ha mostrato che LiteLLM permette di impostare team e progetti. Abbiamo quindi proposto di attribuire i consumi tramite una *chiave #g("api", "API") per utente*, aggregata in team e progetti in LiteLLM. Durante l'incontro la proponente non ha confermato la proposta: chiederemo la conferma su Microsoft Teams.

== Funzionalità opzionali
Var Group ha indicato come opzionale mostrare all'utente se la risposta proviene dalla cache o è stata generata dal modello. Consideriamo opzionale anche la rigenerazione delle risposte alle domande più frequenti, emersa come idea durante l'incontro.

== Validazione dell'Analisi dei Requisiti e accesso ad AWS
Invieremo la bozza dell'Analisi dei Requisiti su Microsoft Teams: Alessio Borgheresi la leggerà e la validerà in modo *#g("asincrona", "asincrono")*.

Var Group ci fornirà le chiavi di accesso ad #g("aws", "AWS") nei prossimi giorni; se ne occupa Laura Ferretti.

= Decisioni e attività
Di seguito riportiamo le decisioni prese durante l'incontro e le relative attività individuate per darne seguito.

Le attività che danno seguito a DE17 (metodo del controllo sul contenuto), DE23 (scelta del modello di embedding) e DE24 (invio dell'Analisi dei Requisiti ad Alessio Borgheresi) le assegneremo nella riunione interna del 2026-12-15, con la rotazione dei ruoli dello sprint successivo: le riporterà il verbale di quella riunione.
