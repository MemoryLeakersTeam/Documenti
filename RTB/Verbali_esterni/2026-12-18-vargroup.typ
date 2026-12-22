#import "../../Templates/Verbali.typ": gloss, verbale

// Collegamento a una voce del glossario sul sito
#let g(id, termine) = link(
  "https://memoryleakersteam.github.io/glossario#" + id,
  text(fill: black, gloss(termine)),
)

#show: verbale.with(
  dati: yaml("2026-12-18-vargroup.yml"),
  titolo: "Verbale riunione esterna con Var Group del 2026-12-18",
  tipo-documento: "Verbale Esterno",
  azienda: "Var Group",
  data: datetime(year: 2026, month: 12, day: 18),
  ora: "16:30 - 17:00",
  luogo: "Microsoft Teams",
  file-nome: "2026-12-18-vargroup.pdf",
  gruppo: "Memory Leakers",
  ordine-del-giorno: (
    [Versione di LiteLLM e requisiti della PR \#170],
    [Requisiti della PR \#171 e budget degli utenti],
    [Credenziali AWS, listino e ambiente dell'MVP],
    [Calendario delle festività e validazione dell'Analisi dei Requisiti],
  ),
  partecipanti: (
    "Alessio Borgheresi (Var Group)",
    "Michele Massaro (Var Group)",
    "Jacopo De Donà",
    "Jacopo Franco",
    "Matteo Marcon",
    "Chiara Protopapa",
    "Paolo Prevedello Ramirez"
  ),
  distribuzione: (
    "Memory Leakers",
    "Var Group",
    "Prof. Riccardo Cardin",
    "Prof. Tullio Vardanega"
  ),
  ora-fine-riunione: "17:00",
  data-prossima-riunione: "2027-01-08",
  mostra-conclusioni-automatiche: true,
  firma-esterna: "",

  decisioni: (
    (
      [DE26],
      [Confermata la versione 1.91.2 di LiteLLM come base del fork su cui è iniziato il PoC]
    ),
    (
      [DE27],
      [Salvare in cache semantica anche le risposte alle ricerche web effettuate senza login]
    ),
    (
      [DE28],
      [Ignorare il sistema di caching semantico quando un qualsiasi servizio coinvolto fallisce, senza ritentare le richieste]
    ),
    (
      [DE29],
      [Misurare l'extra-latenza al 90° percentile nel punto di proxy proposto, escludendo il tempo dei guardrail]
    ),
    (
      [DE30],
      [Preparare il dataset per misurare l'accuratezza degli hit semantici generandolo o reperendolo online, con 100-200 unità; se i dataset trovati sono più grandi, il gruppo seleziona le coppie migliori per i test. Le chat devono avere lunghezze diverse, fino a 5 domande]
    ),
    (
      [DE31],
      [Impedire all'utente con budget esaurito di accedere al servizio, anche per la sola verifica degli hit in cache]
    ),
    (
      [DE32],
      [Applicare una tolleranza di 5 € sul budget al raggiungimento del limite (ai soli fini di test), prima del blocco delle richieste]
    ),
    (
      [DE33],
      [Non interrompere la generazione di una risposta già in corso quando il budget raggiunge il limite]
    ),
    (
      [DE34],
      [Per l'MVP dare a Var Group l'accesso al repository GitHub, perché per la proponente è sufficiente]
    ),
    (
      [DE35],
      [Ignorare la risposta in cache e inoltrare la richiesta al modello LLM quando l'adattamento della risposta non si completa entro il timeout stabilito]
    ),
    (
      [DE36],
      [Invio dell'Analisi dei Requisiti via email entro il 2026-12-23]
    ),
    (
      [DE37],
      [Esclusione dallo sviluppo della gestione dei "Progetti" in LiteLLM]
    ),
    (
      [DE38],
      [Richiedere informazioni su Microsoft Teams a Laura Ferretti su quali modelli sono effettivamente impiegati dalla proponente]
    ),
  ),
  attivita-todo: (
    (
      [AE14],
      [Invio dell' Analisi dei Requisiti],
      [Inviare il documento via email a Var Group S.p.A.],
      [Paolo Prevedello Ramirez],
      [2026-12-22],
      [DE36],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/187")[\#187]],
    ),
     (
      [AE15],
      [Richiesta informazioni],
      [Richiedere informazioni su Microsoft Teams sui modelli che sono effettivamente impiegati],
      [Paolo Prevedello Ramirez],
      [2026-12-22],
      [DE38],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/224")[\#224]],
    ),
  ),
)

// I collegamenti al glossario non vanno sottolineati
#show underline: it => it.body

= Introduzione
Il presente documento riporta quanto abbiamo discusso durante lo #g("stand-up", "stand-up") con la #g("proponente", "proponente") Var Group S.p.A., tenutosi in data 2026-12-18 su #g("microsoft-teams", "Microsoft Teams").
L'incontro ha avuto l'obiettivo di ottenere le risposte ai punti ancora aperti sui requisiti delle PR #link("https://github.com/MemoryLeakersTeam/Documenti/pull/170")[\#170] e #link("https://github.com/MemoryLeakersTeam/Documenti/pull/171")[\#171] dell'#g("analisi-dei-requisiti", "Analisi dei Requisiti"), di chiarire le modalità di accesso agli strumenti e di concordare il calendario delle prossime settimane.

= Resoconto

== Versione di LiteLLM
Abbiamo chiesto conferma che la versione 1.91.2 di #g("litellm", "LiteLLM"), da cui abbiamo creato il fork per il PoC, fosse quella corretta. Var Group ha confermato la versione.

== Requisiti della PR \#170
Var Group ha risposto positivamente a tre dei punti proposti:
- le risposte alle ricerche web senza login si possono salvare in #g("cache-semantica", "cache semantica");
- se l'adattamento della risposta trovata in cache non si completa entro il timeout stabilito, si può ignorare la risposta in cache e inoltrare la richiesta al modello LLM;
- l'extra-#g("latenza", "latenza") si misura al 90° percentile nel punto di proxy proposto, escludendo il tempo dei guardrail.

Per il dataset con cui misurare l'accuratezza degli #g("cache-hit", "hit") semantici, Var Group ha indicato che si può generare oppure trovare online. Servono tra 100 e 200 unità; se i dataset trovati sono più grandi, il gruppo seleziona le coppie migliori per i test. Le chat del dataset devono avere lunghezze diverse, fino a 5 domande.

Sul numero di tentativi verso il Servizio di Embedding, Var Group ha indicato che nessun errore dei servizi per il caching va ritentato.
== Requisiti della PR \#171 e budget degli utenti
Ogni utente ha un budget totale, unico per persona, dato dalla somma di quelli che gli assegnano i suoi team. Per i dettagli dobbiamo rivolgerci a Laura Ferretti.

Quando il budget di un utente è esaurito, l'utente non può accedere al servizio, nemmeno per verificare se la cache contenga già una risposta (il test di hit). Abbiamo quindi chiarito che anche le richieste che la cache semantica potrebbe servire a costo zero vengono bloccate.

La tolleranza sul budget, prima che il proxy blocchi le richieste, è di 5 € sul raggiungimento del limite (ai soli fini di test, in realtà il budget per utente in produzione ammette tolleranze maggiori). Se il limite viene raggiunto mentre una risposta è in corso di generazione, la generazione non va interrotta.

Non è necessario implementare il ruolo "responsabile di team" che assegna i budget, oltre all'Amministratore globale.

Si esclude dallo sviluppo la gestione dei "Progetti" in LiteLLM, in quanto funzione di tipo enterprise.

== Credenziali AWS, listino e ambiente dell'MVP
Var Group ci darà le chiavi di accesso ad #g("aws", "AWS") prima di Natale.

Per le informazioni sui modelli impiegati in azienda ci ha chiesto di rivolgerci a Laura Ferretti su Microsoft Teams.

Per l'MVP è sufficiente dare a Var Group l'accesso al repository GitHub.

== Calendario e validazione dell'Analisi dei Requisiti
Var Group sarà chiusa dal 2026-12-24 al 2027-01-07; gli stand-up riprenderanno il 2027-01-08.

La verifica dell'Analisi dei Requisiti sarà asincrona: invieremo il documento entro il 2026-12-23.

= Decisioni e attività
Di seguito riportiamo le decisioni prese durante l'incontro.