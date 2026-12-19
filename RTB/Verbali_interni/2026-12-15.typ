#import "../../Templates/Verbali.typ": gloss, verbale

// Collegamento a una voce del glossario sul sito
#let g(id, termine) = link(
  "https://memoryleakersteam.github.io/glossario#" + id,
  text(fill: black, gloss(termine)),
)

#show: verbale.with(
  dati: yaml("2026-12-15.yml"),
  titolo: "Verbale interno del 2026-12-15",
  tipo-documento: "Verbale Interno",
  data: datetime(year: 2026, month: 12, day: 15),
  ora: "14:00 – 16:15",
  luogo: "Discord",
  file-nome: "2026-12-15.pdf",
  gruppo: "Memory Leakers",
  ordine-del-giorno: (
    [Retrospettiva dello sprint 3],
    [Rendicontazione delle ore produttive],
    [Rotazione dei ruoli per lo sprint 4],
    [Analisi dei Requisiti],
    [Utilizzo di strumenti di intelligenza artificiale],
    [Roadmap, milestone e avvio del PoC],
    [Competenze di responsabili e verificatori],
    [Pianificazione delle prossime attività e revisione delle stime],
    [Nuove grafiche per sito, documenti e presentazioni],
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
      [D71],
      [Stesura del verbale interno relativo all'odierna riunione.],
    ),
    (
      [D72],
      [Fino al 2026-12-18 Jacopo De Donà assume il ruolo di amministratore e Riccardo Peresson il ruolo di analista, poi si scambiano.],
    ),
    (
      [D73],
      [Documentare nelle Norme di Progetto i criteri di assegnazione dei ruoli.],
    ),
    (
      [D74],
      [Il Piano di Qualifica deve essere redatto esclusivamente dai verificatori in carica.],
    ),
    (
      [D75],
      [È consentito l'utilizzo di strumenti di intelligenza artificiale, purché sia normato.],
    ),
    (
      [D76],
      [Ad ogni registrazione delle ore produttive va associata almeno una issue oppure inserita una nota descrittiva.],
    ),
    (
      [D77],
      [La registrazione delle ore produttive deve avvenire al completamento delle attività e, in ogni caso, prima della retrospettiva.],
    ),
    (
      [D78],
      [Sostituire nel cruscotto del sito il campo relativo alla data con un campo che identifichi lo sprint.],
    ),
    (
      [D79],
      [Nella pianificazione delle issue va considerato il tempo necessario per la verifica, le eventuali correzioni e le successive verifiche.],
    ),
    (
      [D80],
      [Completare l'integrazione dell'Analisi dei Requisiti entro il 2026-12-18.],
    ),
    (
      [D81],
      [La redazione degli scenari di errore deve seguire le indicazioni fornite dal Prof. Cardin],
    ),
    (
      [D82],
      [Dopo la rotazione dei ruoli, per l'Analisi dei Requisiti Chiara Protopapa verifica la parte di Paolo Prevedello Ramirez e Jacopo Franco verifica la parte di Riccardo Peresson.],
    ),
    (
      [D83],
      [Il responsabile deve valutare la possibilità di organizzare un incontro con il Prof. Cardin dopo il completamento della bozza dell'Analisi dei Requisiti.],
    ),
    (
      [D84],
      [Il responsabile deve raccogliere le domande e le questioni ancora aperte da sottoporre a Var Group.],
    ),
    (
      [D85],
      [Il fork del PoC deve essere scollegato dal repository originale.],
    ),
    (
      [D86],
      [Il fork del PoC deve essere pulito da file non necessari al progetto.],
    ),
    (
      [D87],
      [Il programmatore deve avviare localmente #g("proxy", "proxy"), #g("database", "database") e dashboard del PoC e documentare i passaggi.],
    ),
    (
      [D88],
      [Il programmatore deve predisporre un dataset di conversazioni simulate.],
    ),
    (
      [D89],
      [Il responsabile si occupa di preparare una roadmap delle attività che copra almeno il periodo fino al 2027-01-31 per il diario di bordo del 2026-12-21.],
    ),
    (
      [D90],
      [Il Piano di Progetto deve essere aggiornato con le milestone relative a PB e MVP.],
    ),
    (
      [D91],
      [L'amministratore deve valutare una modalità per ottenere una vista complessiva delle milestone e dell'avanzamento tra i diversi repository.],
    ),
    (
      [D92],
      [L'amministratore deve valutare come indicare nelle issue dipendenze, priorità, scadenze e tempi di verifica.],
    ),
    (
      [D93],
      [Aggiornare la grafica del sito, dei documenti e delle presentazioni.],
    ),
    (
      [D94],
      [Accuratezza degli hit semantici: misurare almeno l'80% di hit corretti sul totale degli hit (domanda 1 su #g("microsoft-teams", "Teams") del 2026-12-14).],
    ),
    (
      [D95],
      [Il gruppo si occupa delle conversazioni a più turni, compreso il primo messaggio. È facoltativo valutare se riutilizzare il #g("reasoning", "reasoning") di una singola chiamata #g("llm", "LLM") senza riutilizzarne direttamente la risposta finale (domanda 2 su Teams del 2026-12-14).],
    ),
    (
      [D96],
      [Spostamento della prossima riunione interna al 2026-12-23 (in sostituzione del 2026-12-22).],
    ),
    (
      [D97],
      [Vengono approvate le proposte descritte nella issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/158")[\#158]],
    ),
    (
      [D98],
      [La rendicontazione delle ore dedicate da Matteo Arcandi alla redazione del Piano di Qualifica deve essere effettuata nel ruolo di verificatore, in coerenza con quanto stabilito dalla D74.],
    ),
    (
      [D99],
      [Tutte le issue devono essere aperte nel repository documenti. I programmatori possono aprire issue per segnalare bug, che l'amministratore completa.],
    ),
  ),

  // Ogni riga: (ID, Nome attività, Descrizione, Responsabile, Scadenza, ID Decisione, Issue GitHub)
  attivita-todo: (
    (
      [A45],
      [Verbale interno],
      [Stesura del verbale interno della riunione del 2026-12-15.],
      [Matteo Marcon],
      [2026-12-18],
      [D71],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/179")[\#179]],
    ),
    (
      [A46],
      [Diario di bordo],
      [Scrittura del diario di bordo del 2026-12-21.],
      [Paolo Prevedello Ramirez],
      [2026-12-20],
      [D89],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/181")[\#181]],
    ),
    (
      [A47],
      [Piano di Progetto: chiusura sprint 3 e apertura sprint 4],
      [Aggiornamento del Piano di Progetto con il consuntivo dello sprint 3 e la pianificazione dello sprint 4.],
      [Paolo Prevedello Ramirez],
      [2026-12-21],
      [D35, D72],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/182")[\#182]],
    ),
    (
      [A48],
      [Piano di Progetto: pianificazione PoC],
      [Scrittura della sottosezione sul PoC, pianificando all'indietro dalla scadenza.],
      [Paolo Prevedello Ramirez],
      [2026-12-22],
      [D35, D89],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/183")[\#183]],
    ),
    (
      [A49],
      [Analisi dei Requisiti: scenari di errore],
      [Spostare negli scenari di errore gli alternativi che fanno fallire il caso d'uso, e aggiungere quelli che mancano.],
      [Matteo Marcon],
      [2026-12-18],
      [D81],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/184")[\#184]],
    ),
    (
      [A50],
      [Analisi dei Requisiti: analisi d'insieme],
      [Analisi del documento completo a seguito dell'integrazione di tutte le sezioni.],
      [Jacopo De Donà],
      [2026-12-22],
      [D80, D81, D82],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/185")[\#185]],
    ),
    (
      [A51],
      [Stand-up],
      [Raccolta delle domande su interpretazioni ancora aperte da confermare con Var Group.],
      [Paolo Prevedello Ramirez],
      [2026-12-17],
      [D84],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/186")[\#186]],
    ),
    (
      [A52],
      [Repository PoC],
      [Scollegare il fork del PoC dal repository originale.],
      [Jacopo De Donà],
      [2026-12-17],
      [D85],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/188")[\#188]],
    ),
    (
      [A53],
      [Repository PoC],
      [Pulizia del fork da file non necessari al progetto.],
      [Jacopo De Donà],
      [2026-12-18],
      [D86],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/189")[\#189]],
    ),
    (
      [A54],
      [Norme di Progetto: intelligenza artificiale],
      [Aggiungere le norme sull'utilizzo dell'intelligenza artificiale per documenti e codice.],
      [Jacopo De Donà],
      [2026-12-18],
      [D75],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/191")[\#191]],
    ),
    (
      [A55],
      [PoC],
      [Avvio in locale del proxy, del database e della dashboard dalla versione 1.91.2 e descrizione dei passi.],
      [Matteo Arcandi],
      [2026-12-18],
      [D87],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/192")[\#192]],
    ),
    (
      [A56],
      [PoC],
      [Creazione di un dataset di conversazioni simulate.],
      [Matteo Arcandi],
      [2026-12-23],
      [D88],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/194")[\#194]],
    ),
    (
      [A57],
      [PoC],
      [Valutare il funzionamento sul nostro dataset della cache semantica di base rispetto alla cache esatta.],
      [Matteo Arcandi],
      [2026-12-28],
      [D88],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/195")[\#195]],
    ),
    (
      [A58],
      [Piano di Qualifica],
      [Aggiungere le misure dello sprint 3 e aggiornare le azioni di miglioramento.],
      [Jacopo Franco],
      [2026-12-22],
      [D74],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/196")[\#196]],
    ),
    (
      [A59],
      [Sito web],
      [Applicare al sito il sistema visivo comune.],
      [Jacopo De Donà],
      [2026-12-18],
      [D93],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/197")[\#197]],
    ),
    (
      [A60],
      [Diario di Bordo],
      [Modificare su Google Presentazioni il modello del diario di bordo.],
      [Jacopo De Donà],
      [2026-12-18],
      [D93],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/198")[\#198]],
    ),
    (
      [A61],
      [Template],
      [Definire colori, caratteri e tabelle in un solo file, usato dai due template.],
      [Jacopo De Donà],
      [2026-12-19],
      [D93],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/199")[\#199]],
    ),
    (
      [A62],
      [Sito Web: cruscotto],
      [Sostituire il campo data con un nuovo campo sprint.],
      [Riccardo Peresson],
      [2026-12-28],
      [D78],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/200")[\#200]],
    ),
    (
      [A63],
      [Norme di Progetto: stesura documenti],
      [Riportare nelle norme che il Piano di Qualifica lo scrive il verificatore e il Piano di Progetto lo scrive il responsabile.],
      [Jacopo De Donà],
      [2026-12-18],
      [D35, D74],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/201")[\#201]],
    ),
    (
      [A64],
      [Norme di Progetto: criterio di assegnazione dei ruoli],
      [Descrivere come scegliamo i ruoli ad ogni sprint.],
      [Riccardo Peresson],
      [2026-12-28],
      [D73],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/202")[\#202]],
    ),
    (
      [A65],
      [Issue: organizzazione],
      [Valutare come indicare dipendenze, priorità, scadenze, tempo di verifica.],
      [Riccardo Peresson],
      [2026-12-22],
      [D92],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/203")[\#203]],
    ),
    (
      [A66],
      [Incontro con il Prof. Cardin],
      [Valutare dubbi e questioni eventualmente da trattare.],
      [Paolo Prevedello Ramirez],
      [2026-12-23],
      [D83],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/204")[\#204]],
    ),
    (
      [A67],
      [Piano di Progetto: milestone],
      [Fissare milestone PB e MVP.],
      [Paolo Prevedello Ramirez],
      [2026-12-28],
      [D90],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/205")[\#205]],
    ),
    (
      [A68],
      [Rotazione dei ruoli],
      [Il 2026-12-18 Jacopo De Donà e Riccardo Peresson si scambiano i ruoli.],
      [Jacopo De Donà],
      [2026-12-18],
      [D72],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/206")[\#206]],
    ),
    (
      [A69],
      [Pianificazione],
      [Introdurre il modulo obiettivo per le issue padre e aggiornare le Norme di Progetto con le regole per issue padre, data di inizio, dipendenze e milestone.],
      [Riccardo Peresson],
      [2026-12-22],
      [D97],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/158")[\#158]],
    ),
    (
      [A70],
      [Norme di Progetto: apertura delle issue],
      [Aggiornare le Norme di Progetto specificando che tutte le issue vanno aperte nel repository documenti e che i programmatori possono aprire issue di bug.],
      [Riccardo Peresson],
      [2026-12-28],
      [D99],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/159")[\#159]],
    ),
  ),
  ora-fine-riunione: "16:15",
  data-prossima-riunione: "2026-12-23",
  ruoli-prossima-settimana: (
    ([*Responsabile*], [Paolo Prevedello Ramirez]),
    ([*Amministratore*], [Jacopo De Donà\*]),
    ([*Verificatori*], [Chiara Protopapa, Jacopo Franco]),
    ([*Analisti*], [Riccardo Peresson\*, Matteo Marcon]),
    ([*Programmatore*], [Matteo Arcandi]),
  ),
)

// I collegamenti al glossario non vanno sottolineati
#show underline: it => it.body

= Introduzione
Il presente documento attesta che, in data *2026-12-15* dalle ore 14:00 alle ore 16:15, abbiamo svolto, in modalità virtuale tramite la piattaforma #g("discord", "Discord"), la quattordicesima riunione interna del gruppo *Memory Leakers*.

Questo incontro lo abbiamo dedicato alla consueta #g("sprint-retrospective", "retrospettiva") sulle attività svolte, alla rendicontazione delle #g("ore-produttive", "ore produttive"), alla rotazione dei ruoli e alla pianificazione delle attività per il prossimo #g("sprint", "sprint"). Inoltre, abbiamo affrontato vari temi, tra cui l'utilizzo dell'#g("intelligenza-artificiale", "intelligenza artificiale") come strumento di supporto alle attività, lo stato di avanzamento dell'#g("analisi-dei-requisiti", "Analisi dei Requisiti"), l'organizzazione del #g("poc", "PoC") e alcune proposte di miglioramento dei processi di pianificazione e #g("verifica", "verifica").

= Resoconto

== Retrospettiva dello sprint 3
Durante il terzo sprint abbiamo aggiornato le #g("norme-di-progetto", "Norme di Progetto") con la formalizzazione delle attività non produttive, l'aggiornamento di alcuni #g("template", "template") e le modalità di stesura dell'Analisi dei Requisiti.

Abbiamo reso modulare il documento di Analisi dei Requisiti e completato la stesura della parte sul flusso della richiesta e sulla parte di #g("cache-semantica", "caching semantico") e restituzione della risposta. Rimangono in attesa di verifica la parte di salvataggio #g("asincrona", "asincrono"), #g("classificatore", "classificatore") e log e la parte di #g("dashboard-finops", "dashboard finops"), budget e previsioni.

Inoltre, abbiamo redatto la prima versione del #g("piano-di-qualifica", "Piano di Qualifica") e  aggiornato il #g("piano-di-progetto", "Piano di Progetto") a seguito della chiusura dello sprint 2.

Infine, nel corso di questo sprint si sono svolti due incontri formativi con Var Group, su #g("litellm", "LiteLLM") e sull'#g("modelli-di-embedding", "embedding"), tuttavia per un'incomprensione con la #g("proponente", "proponente") non si è svolto lo #g("stand-up", "stand-up") del 2026-12-04. 

Dall'andamento dei lavori, il gruppo rileva una concentrazione delle integrazioni e delle verifiche nella parte finale degli sprint e quindi la necessità di distribuire più uniformemente il lavoro, gestire con maggiore anticipo le attività e riservare più tempo alle attività di verifica.

== Rendicontazione delle ore produttive
Nel corso della riunione abbiamo discusso del #g("consuntivo", "consuntivo") delle ore produttive effettivamente erogate da ciascun membro nel corso dello sprint 3, confrontandole con i #g("preventivo", "preventivi"). Il nuovo #g("responsabile", "responsabile") integrerà i dati raccolti all'interno del Piano di Progetto durante la chiusura dello sprint 3 e l'apertura dello sprint 4.

L'#g("amministratore", "amministratore") uscente ha illustrato le modifiche apportate al sistema di rendicontazione delle ore produttive del sito che permettono ora di associare a una registrazione più #g("issues", "issue"), separate da virgole, oppure di inserire una nota descrittiva dell'attività svolta.

È stato ribadito che la registrazione delle ore deve avvenire sempre indicando le issue di riferimento oppure una nota. Durante la discussione abbiamo deciso di provvedere anche alla sostituzione del campo *data* con un nuovo campo *sprint*. 

== Ruoli dello sprint 4
Abbiamo analizzato le disponibilità di ogni componente del gruppo e, sulla base dello stato di avanzamento dei lavori, abbiamo deciso per questo nuovo sprint di avere un responsabile, un amministratore, due #g("analista", "analisti"), due #g("verificatore", "verificatori") e un #g("programmatore", "programmatore").
I dettagli delle assegnazioni sono riportati nella #context {
  let target = query(heading.where(body: [Tabella Ruoli per la Prossima Settimana])).first()
  link(target.location())[Tabella Ruoli per la Prossima Settimana]
}, tuttavia durante la discussione è emerso che Riccardo non può garantire sufficiente disponibilità per svolgere il ruolo di amministratore fino al 2026-12-18. 

\* Per non ritardare il passaggio dei ruoli e garantire comunque la continuità delle attività, abbiamo concordato un periodo transitorio: fino al 2026-12-18 Jacopo De Donà ricoprirà temporaneamente il ruolo di amministratore, mentre Riccardo continuerà come analista. Dal 2026-12-18 Riccardo assumerà il ruolo di amministratore e Jacopo De Donà tornerà al ruolo di analista.

== Analisi dei Requisiti
Abbiamo fatto il punto sullo stato di avanzamento dell'Analisi dei Requisiti: sono state verificate due parti su quattro, quindi risulta necessario completare le parti ancora mancanti. Questo compito viene assegnato ai nuovi verificatori.

Inoltre, si rende necessario integrare in tutte le sezioni gli scenari di errore secondo le indicazioni pubblicate dal Prof. Cardin su Moodle. Tale aggiornamento verrà svolto dai nuovi analisti.

Abbiamo discusso anche della possibilità di richiedere un incontro con il Prof. Cardin per eventuali dubbi o domande sull'Analisi dei Requisiti e sugli aspetti tecnici. Valuteremo se e quando richiedere l'incontro al termine dell'integrazione completa della bozza dell'Analisi dei Requisiti.

Tale richiesta non la consideriamo bloccante rispetto alla prosecuzione della #g("validazione", "validazione") con Var Group.

== Strumenti di intelligenza artificiale
A seguito della prima lezione sullo sviluppo agentico, durante la riunione abbiamo affrontato il tema dell'utilizzo degli strumenti di intelligenza artificiale a supporto delle attività del gruppo. 

Concordiamo sull'opportunità di inserire nelle Norme di Progetto le linee guida per l'utilizzo di questi strumenti, valutando la predisposizione di una base di conoscenza comune, alla quale gli strumenti possano fare riferimento per mantenere uniformità nelle modalità di lavoro, e di istruzioni specifiche per ciascun ruolo, in modo da fornire supporto coerente con le responsabilità ricoperte nel corso degli sprint.

Abbiamo ribadito che l'intelligenza artificiale deve rimanere uno strumento di supporto: le decisioni e la responsabilità del lavoro prodotto restano in capo ai membri del gruppo, che devono essere sempre in grado di comprendere e verificare quanto realizzato.

== Roadmap, milestone e avvio del PoC
Per il #g("diario-di-bordo", "diario di bordo") del 2026-12-21 ogni gruppo dovrà presentare un piano delle attività che copra almeno il periodo fino al 2027-01-31, indicando gli obiettivi da raggiungere e l'intensità di impegno prevista.

A tal fine, abbiamo concordato che il responsabile dovrà preparare una prima bozza della #g("roadmap", "roadmap") da condividere con il gruppo, che potrà discuterla e proporre eventuali modifiche anche in modalità asincrona.

Inoltre, in vista dell'avvio del PoC, abbiamo discusso della necessità di migliorare la visione complessiva dell'avanzamento del progetto, in quanto #g("github", "GitHub") permette di creare #g("milestone", "milestone") associate a singoli #g("repository", "repository"). L'amministratore è incaricato di valutare possibili soluzioni che consentano di rappresentare in modo immediato avanzamenti che comprendano documentazione, sito web e PoC. 

Infine, il responsabile è incaricato di aggiornare il Piano di Progetto inserendo le date delle milestone #g("pb", "PB") e #g("mvp", "MVP"). 

== Competenze di responsabili e verificatori
A seguito del diario di bordo del 2026-12-14 abbiamo stabilito che il Piano di Qualifica è competenza esclusiva dei verificatori, pertanto il responsabile continuerà ad occuparsi esclusivamente del Piano di Progetto. Tale regola dovrà essere recepita nelle Norme di Progetto.

== Pianificazione delle prossime attività e revisione delle stime
La pianificazione deve tenere conto non soltanto del tempo necessario all'autore per completare un'attività, ma anche del tempo richiesto al verificatore per esaminarla, richiedere eventuali modifiche e completare una seconda verifica.

A tal fine, il gruppo ha discusso della possibilità di distinguere, nella pianificazione delle issue, le ore previste per la realizzazione e quelle previste per la verifica, nonché di fissare le scadenze in modo da evitare che le attività di integrazione e verifica si concentrino alla fine dello sprint.

Inoltre, riteniamo opportuno rivedere la formula per stimare le ore in modo da tenere conto anche della complessità e della tipologia di lavoro richiesta. La formula fissa attualmente in uso potrà eventualmente essere mantenuta come riferimento indicativo. 

La pianificazione delle attività del prossimo sprint si è concentrata nel concludere la bozza dell'Analisi dei Requisiti e avviare le attività riguardanti il PoC.

== Nuove grafiche per sito, documenti e presentazioni
Attualmente, il sito, i documenti e le presentazioni hanno tre stili grafici diversi, inoltre sono presenti alcune ripetizioni o mancanze.
L'amministratore è incaricato di aggiornare sito, template e presentazioni per migliorarne lo stile, la cura e la presentazione.

= Decisioni e attività
A causa di impegni personali di alcuni membri del gruppo, abbiamo spostato la prossima riunione interna al giorno *2026-12-23*. Abbiamo infine ripartito le attività emerse durante l'incontro secondo la tabella seguente.