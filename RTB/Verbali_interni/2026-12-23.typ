#import "../../Templates/Verbali.typ": gloss, verbale

// Collegamento a una voce del glossario sul sito
#let g(id, termine) = link(
  "https://memoryleakersteam.github.io/glossario#" + id,
  text(fill: black, gloss(termine)),
)

#show: verbale.with(
  dati: yaml("2026-12-23.yml"),
  titolo: "Verbale interno del 2026-12-23",
  tipo-documento: "Verbale Interno",
  data: datetime(year: 2026, month: 12, day: 23),
  ora: "10:00 – 12:15",
  luogo: "Discord",
  file-nome: "2026-12-23.pdf",
  gruppo: "Memory Leakers",
  ordine-del-giorno: (
    [Efficientamento del metodo di lavoro del team],
    [Nuovo modulo delle issue per il PoC],
    [Trasferimento delle issue sul repository Documenti],
    [Passaggio delle pull request al cambio dei ruoli],
    [Scenari di errore e dettaglio dei casi d'uso],
    [Posizione dei criteri di verifica dell'Analisi dei Requisiti],
    [Email al Prof. Cardin],
    [Soglie per i test di qualità],
    [Risposta parziale di Var Group sull'Analisi dei Requisiti],
    [Aggiornamenti alle Norme di Progetto e al Piano di Qualifica],
    [Organizzazione e metodo di codifica del PoC],
  ),
  partecipanti: (
    "Matteo Arcandi, Jacopo De Donà, Jacopo Franco, Matteo Marcon, Riccardo Peresson, Paolo Prevedello Ramirez, Chiara Protopapa.",
  ),
  distribuzione: ("Memory Leakers", "Prof. Riccardo Cardin", "Prof. Tullio Vardanega"),

  // Ogni riga: (ID, Decisione presa)
  decisioni: (
    // --- Decisioni organizzative e di processo ---
    (
      [D100],
      [Stesura del verbale interno relativo all'odierna riunione.],
    ),
    (
      [D101],
      [Creare un modulo unico delle issue per il PoC, valido per bug e funzionalità, con i campi proposti nella issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/207")[\#207].],
    ),
    (
      [D102],
      [Trasferire le issue dal repository del sito web al repository Documenti.],
    ),
    (
      [D103],
      [Approvare le modifiche al metodo di lavoro proposte nella issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/203")[\#203], tranne le parti C ed E.],
    ),
    (
      [D104],
      [Una pull request la chiude chi l'ha aperta. Se è ancora aperta al cambio dei ruoli, le persone coinvolte cambiano ruolo appena viene chiusa, al massimo due giorni dopo.],
    ),
    (
      [D105],
      [Scrivere i criteri di verifica dei requisiti solo nel Piano di Qualifica, insieme ai test di sistema.],
    ),
    (
      [D106],
      [La issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/204")[\#204] diventa l'invio di una email al Prof. Cardin con i dubbi di modellazione, al posto della richiesta di un incontro.],
    ),
    (
      [D107],
      [Valutare su Telegram le soglie per i test di qualità proposte da Matteo Arcandi nel Piano di Qualifica e riportare l'esito a verbale.],
    ),
    (
      [D108],
      [Redigere uno script unico che calcoli a ogni sprint le misure di qualità, da caricare sul repository nello sprint 5.],
    ),
    (
      [D109],
      [Aggiungere alle Norme di Progetto una sezione sullo stile: l'iniziale maiuscola si usa solo per i nomi propri, i nomi dei documenti e gli attori dell'Analisi dei Requisiti.],
    ),
    (
      [D110],
      [Registrare le ore produttive prima della retrospettiva (D77) e aggiornare di conseguenza le Norme di Progetto e il Piano di Qualifica.],
    ),
    (
      [D111],
      [Scrivere i commenti della verifica solo sulla pull request, senza rimandare alla issue.],
    ),
    (
      [D112],
      [Eliminare dalle Norme di Progetto la formula «Deciso X perché Y» per le decisioni dei verbali.],
    ),
    (
      [D113],
      [Fissare per il 2026-12-28, dalle ore 9:00, due riunioni interne: prima la retrospettiva dello sprint 4 e, dopo una pausa, quella sul PoC.],
    ),
    (
      [D114],
      [Il responsabile avvisa il gruppo, al mattino, delle issue che cominciano e delle verifiche ancora da fare.],
    ),
    (
      [D115],
      [Aggiungere gli scenari di errore ai casi d'uso attuali entro la fine dello sprint 4 (issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/167")[\#167], #link("https://github.com/MemoryLeakersTeam/Documenti/issues/168")[\#168] e #link("https://github.com/MemoryLeakersTeam/Documenti/issues/184")[\#184]).],
    ),
    (
      [D116],
      [Cominciare a dettagliare i casi d'uso in sotto-casi, in parallelo alla richiesta di parere al Prof. Cardin.],
    ),
    (
      [D117],
      [Valutare per il PoC una versione più leggera della procedura di codifica proposta nella issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/207")[\#207].],
    ),
    (
      [D118],
      [Aggiornare l'Analisi dei Requisiti con le risposte di Var Group riportate nel resoconto.],
    ),
  ),

  // Ogni riga: (ID, Nome attività, Descrizione, Responsabile, Scadenza, ID Decisione, Issue GitHub)
  attivita-todo: (
    (
      [A71],
      [Verbale interno],
      [Stesura del verbale interno della riunione del 2026-12-23.],
      [Riccardo Peresson],
      [2026-12-24],
      [D100],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/228")[\#228]],
    ),
    (
      [A72],
      [Trasferimento delle issue],
      [Trasferire le issue dal repository del sito web al repository Documenti.],
      [Riccardo Peresson],
      [2026-12-28],
      [D102],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/229")[\#229]],
    ),
    (
      [A73],
      [Norme di Progetto: efficientamento del gruppo],
      [Aggiornare le Norme di Progetto con le modifiche approvate tra quelle proposte nella issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/203")[\#203].],
      [Riccardo Peresson],
      [2026-12-28],
      [D103],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/230")[\#230]],
    ),
    (
      [A74],
      [Norme di Progetto: passaggio delle pull request],
      [Specificare che il passaggio delle pull request tra membri al cambio dei ruoli non dovrebbe avvenire, lasciando le indicazioni solo in caso di necessità.],
      [Riccardo Peresson],
      [2026-12-28],
      [D104],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/232")[\#232]],
    ),
    (
      [A75],
      [Piano di Qualifica: criteri di verifica],
      [Modificare la issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/196")[\#196] in modo che solo il Piano di Qualifica contenga i criteri di verifica dell'Analisi dei Requisiti.],
      [Riccardo Peresson],
      [2026-12-23],
      [D105],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/196")[\#196]],
    ),
    (
      [A76],
      [Email al Prof. Cardin],
      [Invio di una email al Prof. Cardin con le informazioni già disponibili, rivalutate (modifica issue).],
      [Ricardo Peresson],
      [2026-12-23],
      [D106],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/204")[\#204]],
    ),
    (
      [A77],
      [Norme di Progetto: stile],
      [Aggiungere la sezione sullo stile, con la regola sull'iniziale maiuscola.],
      [Riccardo Peresson],
      [2026-12-28],
      [D109],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/233")[\#233]],
    ),
    (
      [A78],
      [Norme di Progetto: registrazione delle ore],
      [Specificare che le ore vanno registrate prima della riunione o subito dopo la conclusione della issue.],
      [Riccardo Peresson],
      [2026-12-28],
      [D110],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/234")[\#234]],
    ),
    (
      [A79],
      [Piano di Qualifica: registrazione delle ore],
      [Riportare nel Piano di Qualifica la modifica sui tempi di registrazione delle ore.],
      [2026-12-28],
      [Chaira Protopapa],
      [D110],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/235")[\#235]],
    ),
    (
      [A80],
      [Norme di Progetto: commenti alle pull request],
      [Eliminare l'indicazione di rimandare alle issue nei commenti alle pull request.],
      [2026-12-28],
      [Riccardo Peresson],
      [D111],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/236")[\#236]],
    ),
    (
      [A81],
      [Norme di Progetto: decisioni dei verbali],
      [Eliminare dalla procedura dei verbali la formula «Deciso X perché Y» per le decisioni.],
      [2026-12-28],
      [Riccardo Peresson],
      [D112],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/237")[\#237]],
    ),
     (
      [A73],
      [Template issue: data completamento vs verifica],
      [Come descritto nella issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/203")[\#203] si modificano i template delle issue.],
      [Riccardo Peresson],
      [2026-12-28],
      [D103],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/231")[\#231]],
    ),
  ),
  ora-fine-riunione: "12:00",
  data-prossima-riunione: "2026-12-28",
  // TODO(dato): verificare i ruoli (qui quelli dello sprint 4 dopo lo scambio del 2026-12-18)
  ruoli-prossima-settimana: (
    ([*Responsabile*], [Paolo Prevedello Ramirez]),
    ([*Amministratore*], [Riccardo Peresson]),
    ([*Verificatori*], [Chiara Protopapa, Jacopo Franco]),
    ([*Analisti*], [Jacopo De Donà, Matteo Marcon]),
    ([*Programmatore*], [Matteo Arcandi]),
  ),
)

// I collegamenti al glossario non vanno sottolineati
#show underline: it => it.body

= Introduzione
Il presente documento attesta che, in data *2026-12-23* dalle ore 10:00 alle ore 12:00, abbiamo svolto, in modalità virtuale tramite la piattaforma #g("discord", "Discord"), la quindicesima riunione interna del gruppo *Memory Leakers*.

Questo incontro lo abbiamo dedicato all'organizzazione delle #g("issues", "issue") tra i #g("repository", "repository"), alla revisione di alcune regole di lavoro da riportare nelle #g("norme-di-progetto", "Norme di Progetto") e nel #g("piano-di-qualifica", "Piano di Qualifica"), e alla definizione delle soglie per i test di qualità. Abbiamo inoltre discusso del nuovo modulo delle issue per il #g("poc", "PoC") e dell'invio di una email al Prof. Cardin. Infine abbiamo preso visione delle risposte pervenute via email da parte di Var Group riguardo all' Analisi dei Requisiti. 

= Resoconto

== Nuovo modulo delle issue per il PoC
Abbiamo deciso di creare un nuovo modulo delle issue dedicato alle attività del PoC, conseguente alle modifiche alle NdP che verranno apportate dalla issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/218")[\#218]. La discussione sulla metodologia di codifica e quindi delle informazioni da inserire nel modulo è stata rimandata al prossimo incontro, perciò per il momento non è stata assegnata alcuna attività.

== Trasferimento delle issue sul repository Documenti
Abbiamo deciso di trasferire le issue dal repository del sito web al repository Documenti, come già fatto per le issue del PoC.

== Modifiche alle Norme di Progetto proposte nella issue \#203
Abbiamo discusso i cambiamenti alle Norme di Progetto proposti nella issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/203")[\#203], finalizzati a rendere più efficiente il lavoro del gruppo, e ne abbiamo approvato una parte, come descritto nel commento della issue. Si procede quindi all'aggiornamento delle NdP.

== Passaggio delle pull request al cambio dei ruoli
Abbiamo deciso di specificare nelle Norme di Progetto che il passaggio delle #g("pull-request", "pull request") tra i membri al cambio dei ruoli non dovrebbe avvenire, come indicato dal committente. Le indicazioni sul passaggio restano nelle norme solo per i casi di necessità.

== Criteri di verifica dell'Analisi dei Requisiti
Abbiamo deciso di modificare la issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/196")[\#196] in modo che solo il Piano di Qualifica contenga i criteri di verifica dell'#g("analisi-dei-requisiti", "Analisi dei Requisiti"), e non viceversa.

== Invio della email al Prof. Cardin
La issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/204")[\#204], che prevedeva l'organizzazione di un incontro con il Prof. Cardin, diventa l'invio di una email contenente le informazioni già raccolte, rivalutate secondo le ultime evvoluzioni inerenti all'AdR.

== Soglie per i test di qualità
Abbiamo preso in esame le soglie per i test di qualità proposte da Matteo Arcandi. Il gruppo le valuterà in modo asincrono tramite un sondaggio su #g("telegram", "Telegram").

Abbiamo inoltre deciso di redigere degli script che calcolino le soglie di volta in volta, sia per il completamento delle issue sia per il codice. Per ora non è stata assegnata alcuna attività.

== Comunicazioni decise per email
Da completare.

== Aggiornamenti alle Norme di Progetto e al Piano di Qualifica
Abbiamo stabilito di aggiungere alle Norme di Progetto una sezione sullo stile, che specifica che l'iniziale maiuscola si usa solo per i nomi dei documenti e per gli attori dell'Analisi dei Requisiti.

Abbiamo precisato che le #g("ore-produttive", "ore produttive") vanno registrate prima della riunione oppure subito dopo la conclusione della issue. La stessa modifica va riportata sia nelle Norme di Progetto sia nel Piano di Qualifica.

Nelle Norme di Progetto non è più necessario rimandare alle issue nei commenti alle pull request, perché i commenti si scrivono solo sulla pull request.

Infine, abbiamo eliminato dalle decisioni dei verbali la formula «Deciso X perché Y», poiché le motivazioni sono già riportate nel resoconto.

= Decisioni e attività
Abbiamo fissato la prossima riunione interna al giorno *2026-12-28* alle ore *9:00*. Le attività emerse durante l'incontro sono riportate nella tabella seguente; le informazioni non ancora disponibili, comprese le issue da aprire, sono indicate come «Da completare».