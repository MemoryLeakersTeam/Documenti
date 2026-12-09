#import "../../Templates/Verbali.typ": gloss, verbale

// Collegamento a una voce del glossario sul sito
#let g(id, termine) = link(
  "https://memoryleakersteam.github.io/glossario#" + id,
  text(fill: black, gloss(termine)),
)

#show: verbale.with(
  dati: yaml("2026-12-01.yml"),
  titolo: "Verbale interno del 2026-12-01",
  tipo-documento: "Verbale Interno",
  data: datetime(year: 2026, month: 12, day: 01),
  ora: "14:04 – 15:45",
  luogo: "Discord",
  autore: "Chiara Protopapa",
  file-nome: "2026-12-01.pdf",
  gruppo: "Memory Leakers",
  ordine-del-giorno: (
    [Retrospettiva dello sprint 2],
    [Rendicontazione delle ore produttive],
    [Rotazione ruoli per lo sprint 3],
    [Resoconto conclusione della prima milestone],
    [Valutazione issue proposte per le Norme di Progetto],
    [Definizione utilizzo link al glossario],
  ),
  partecipanti: (
    "Matteo Arcandi",
    "Jacopo De Donà",
    "Jacopo Franco",
    "Matteo Marcon",
    "Riccardo Peresson",
    "Paolo Prevedello Ramirez",
    "Chiara Protopapa",
  ),
  distribuzione: ("Memory Leakers", "Prof. Riccardo Cardin", "Prof. Tullio Vardanega"),

  // Ogni riga: (ID, Decisione presa)
  decisioni: (
    // --- Decisioni organizzative e di processo ---
    (
      [D35],
      [Il Piano di Progetto deve essere modificato esclusivamente dal Responsabile in carica.],
    ),
    (
      [D36],
      [Spostamento della prossima riunione interna a 2026-12-09 (in sostituzione di 2026-12-08).],
    ),
    (
      [D37],
      [Rotazione dei ruoli per lo sprint 3.],
    ),
    (
      [D38],
      [Chiusura delle issue in corso della prima milestone entro la fine della giornata prima di rendere effettiva la rotazione dei ruoli.],
    ),
    (
      [D39],
      [Il Responsabile deve monitorare la board Kanban del progetto e sollecitare gli assegnatari qualora una issue prossima alla scadenza non risulti ancora presa in carico.],
    ),
    (
      [D40],
      [Mantenere l'inserimento del pedice di collegamento al glossario esclusivamente alla prima occorrenza di ciascun termine all'interno del documento.],
    ),
    (
      [D41],
      [Rimozione dei campi relativi al ruolo e alla stima delle ore dal template delle issue dedicate ai verbali.],
    ),
    // --- Decisioni operative e documentali ---
    (
      [D42],
      [Avvio della stesura della prima bozza del Piano di Qualifica.],
    ),
    (
      [D43],
      [Prosecuzione della stesura delle Norme di Progetto (sezione ore produttive e norme per l'Analisi dei Requisiti).],
    ),
    (
      [D44],
      [Confronto con la proponente sui dubbi emersi per l'Analisi dei Requisiti e rinvio della creazione e assegnazione delle issue su use case e diagrammi UML al verbale esterno del 2026-12-04.],
    ),
    (
      [D45],
      [Stesura del verbale interno relativo all'odierna riunione.],
    ),
  ),

  // Ogni riga: (ID, Nome attività, Descrizione, Responsabile, Scadenza, ID Decisione, Issue GitHub)
  attivita-todo: (
    (
      [A30],
      [Verbale interno],
      [Stesura del verbale interno della riunione del 2026-12-01.],
      [Chiara Protopapa],
      [2026-12-07],
      [D45],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/130")[\#130]],
    ),
    (
      [A31],
      [Aggiornamento template issue verbali],
      [Rimozione dei campi ruolo e stima delle ore dal template delle issue dei verbali.],
      [Jacopo Franco],
      [2026-12-04],
      [D41],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/124")[\#124]],
    ),
    (
      [A32],
      [Norme di Progetto: ore produttive],
      [Stesura della sezione dedicata alla rendicontazione e gestione delle ore produttive nelle Norme di Progetto.],
      [Jacopo Franco],
      [2026-12-04],
      [D43],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/125")[\#125]],
    ),
    (
      [A33],
      [Norme di Progetto: norme AdR],
      [Completamento delle norme redazionali e metodologiche per l'Analisi dei Requisiti nelle Norme di Progetto.],
      [Jacopo Franco],
      [2026-12-06],
      [D43],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/113")[\#113]],
    ),
    (
      [A34],
      [Piano di Progetto: chiusura sprint 2 e apertura sprint 3],
      [Aggiornamento del Piano di Progetto con il consuntivo dello sprint 2 e la pianificazione dello sprint 3.],
      [Matteo Arcandi],
      [2026-12-07],
      [D35],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/131")[\#131]],
    ),
    (
      [A35],
      [Prima bozza Piano di Qualifica],
      [Avvio della stesura della prima bozza del Piano di Qualifica.],
      [Matteo Arcandi],
      [2026-12-09],
      [D42],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/133")[\#133]],
    ),
    (
      [A36],
      [Piano di Progetto: correzioni verifica \#106],
      [Applicazione delle correzioni al Piano di Progetto emerse durante l'attività di verifica \#106.],
      [Matteo Arcandi],
      [2026-12-11],
      [D35],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/132")[\#132]],
    ),
  ),
  ora-fine-riunione: "15:45",
  data-prossima-riunione: "2026-12-09",
  ruoli-prossima-settimana: (
    ([*Responsabile*], [Matteo Arcandi]),
    ([*Amministratore*], [Jacopo Franco]),
    ([*Verificatore*], [Matteo Marcon]),
    ([*Analisti*], [Jacopo De Donà, Riccardo Peresson, Paolo Prevedello Ramirez, Chiara Protopapa]),
  ),
)

// I collegamenti al glossario non vanno sottolineati
#show underline: it => it.body

= Introduzione
Il presente documento attesta che, in data *2026-12-01* dalle ore 14:04 alle ore 15:45, abbiamo tenuto, in modalità virtuale tramite la piattaforma #g("discord", "Discord"), la dodicesima riunione interna del gruppo *Memory Leakers*.

Con questo incontro abbiamo chiuso lo #g("sprint", "sprint") 2 tramite la consueta #g("sprint-retrospective", "retrospettiva") sulle attività svolte, verificato lo stato di avanzamento della prima #g("milestone", "milestone") e definito i nuovi ruoli e obiettivi per lo sprint 3.

= Resoconto

== Retrospettiva dello sprint 2
Durante il secondo sprint abbiamo redatto la prima stesura del #g("piano-di-progetto", "Piano di Progetto") con le sezioni di analisi dei rischi e i preventivi degli sprint; abbiamo inoltre aggiornato le #g("norme-di-progetto", "Norme di Progetto") con la regola sul merge delle #g("pull-request", "pull request"), l'esclusione dalla rendicontazione delle #g("ore-produttive", "ore produttive") del tempo dedicato alla stesura dei verbali e le norme per l'#g("analisi-dei-requisiti", "analisi dei requisiti").

Abbiamo inoltre proseguito, lavorando a coppie, la bozza dell'Analisi dei Requisiti definendo attori e #g("user-story-mapping", "user story"): Matteo Arcandi e Jacopo Franco hanno curato i requisiti obbligatori, opzionali e desiderabili relativi alla #g("dashboard", "dashboard"), mentre Chiara Protopapa e Paolo Prevedello Ramirez hanno sviluppato i requisiti obbligatori, opzionali e desiderabili per il caching semantico.

== Rendicontazione delle ore produttive
Abbiamo effettuato il #g("consuntivo", "consuntivo") delle ore produttive effettivamente erogate da ciascun membro nel corso dello sprint 2, confrontandole con i #g("preventivo", "preventivi"). Il nuovo #g("responsabile", "responsabile") integrerà i dati raccolti all'interno del Piano di Progetto durante la chiusura dello sprint 2 e l'apertura dello sprint 3.

== Proseguimento stesura documenti
Discutendo su come proseguire l'Analisi dei Requisiti, sono emersi alcuni dubbi che affronteremo durante la riunione con la #g("proponente", "proponente"): abbiamo quindi rimandato al #g("verbale", "verbale") esterno del 2026-12-04 la creazione e l'assegnazione delle #g("issues", "issue") relative a #g("use-case", "use case") e #g("uml", "diagrammi UML").

Abbiamo inoltre stabilito di proseguire con la stesura e l'aggiornamento del Piano di Progetto, delle Norme di Progetto e della prima bozza del #g("piano-di-qualifica", "Piano di Qualifica").

== Valutazione delle issue proposte per le Norme di Progetto
Durante la settimana abbiamo aperto due proposte di miglioramento sui processi documentali del gruppo:
- *Issue \#124*: riguarda la semplificazione del #g("template", "template") delle issue dedicate ai verbali. Poiché la stesura dei verbali non rientra nel conteggio delle ore produttive rendicontate, abbiamo deciso di rimuovere dal template i campi relativi al ruolo e alla stima oraria.
- *Issue \#125*: riguarda l'aggiunta di una sezione specifica nelle Norme di Progetto per formalizzare i criteri di calcolo, gestione e rendicontazione delle ore produttive.

== Ruoli dello sprint 3
Abbiamo ridefinito i ruoli dei componenti del team per lo sprint 3 ritenendo opportuno mantenere quattro #g("analista", "analisti"), un #g("verificatore", "verificatore"), un #g("amministratore", "amministratore") e un responsabile. I dettagli delle assegnazioni sono riportati nella #context {
  let target = query(heading.where(body: [Tabella Ruoli per la Prossima Settimana])).first()
  link(target.location())[Tabella Ruoli per la Prossima Settimana]
}.

== Valutazione delle occorrenze del glossario
Abbiamo discusso le modalità di inserimento dei collegamenti ipertestuali al #g("glossario", "glossario") nei documenti, valutando tre opzioni: mantenere il pedice solo alla prima occorrenza di ciascun termine nel documento, inserirlo ad ogni occorrenza oppure creare una pagina introduttiva dedicata ai termini tecnici ricorrenti. In via provvisoria, abbiamo scelto di confermare l'impostazione attuale — inserendo il rimando solo alla prima occorrenza — e di valutare un'eventuale modifica nella prossima riunione interna.

== Chiusura della milestone e gestione delle issue aperte
Analizzando lo stato di avanzamento della prima milestone appena conclusa, abbiamo rilevato diverse issue ancora aperte sulla #g("kanban", "board Kanban") di #g("github", "GitHub"). Abbiamo quindi stabilito che tutti gli assegnatari completino e chiudano le rispettive issue in corso entro la fine della giornata (2026-12-01), attivando la rotazione dei ruoli per lo sprint 3 solo dopo la chiusura.

Abbiamo inoltre constatato che molte attività risultavano già concluse, ma restavano aperte perché gli assegnatari non avevano spuntato la checklist della #g("definition-of-done", "Definition of Done") (DoD). Per evitare simili ritardi, abbiamo introdotto una nuova regola operativa: il responsabile di progetto dovrà monitorare regolarmente la board Kanban e sollecitare gli assegnatari qualora una issue prossima alla scadenza non risulti ancora presa in carico o aggiornata.

= Decisioni e attività
Considerando la festività del 2026-12-08, abbiamo fissato la prossima riunione interna per mercoledì *2026-12-09*. Abbiamo infine ripartito le attività emerse durante l'incontro secondo la tabella seguente.