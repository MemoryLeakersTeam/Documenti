#import "../../Templates/Verbali.typ": gloss, verbale

// Collegamento a una voce del glossario sul sito
#let g(id, termine) = link(
  "https://memoryleakersteam.github.io/glossario#" + id,
  text(fill: black, gloss(termine)),
)

#show: verbale.with(
  dati: yaml("2026-12-09.yml"),
  titolo: "Verbale interno del 2026-12-09",
  tipo-documento: "Verbale Interno",
  data: datetime(year: 2026, month: 12, day: 09),
  ora: "14:00 - 15:40",
  luogo: "Discord",
  file-nome: "2026-12-09.pdf",
  gruppo: "Memory Leakers",
  ordine-del-giorno: (
    [Gestione delle risposte ricevute su Teams e delle fonti nei buisness requirements],
    [Eliminazione delle user story],
    [Ruolo del responsabile e aggiornamento delle Norme di Progetto],
    [Registrazione delle ore produttive e collegamento alle issue],
    [Glossario e diagrammi nell'Analisi dei Requisiti],
    [Organizzazione Git, documenti e sprint],
    [Repository del PoC],
    [Comunicazioni, formazione front-end e calendario],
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
    // --- Risposte di Var Group su Teams del 2026-11-30 (Alessio Borgheresi, issue #129) ---
    ([D46], [Var Group ha fornito via mail il dataset CSV con gli storici di consumo (domanda 1 del 2026-11-30).]),
    ([D47], [Nella dashboard i costi fissi e di infrastruttura sono desiderabili (domanda 2 del 2026-11-30).]),
    (
      [D48],
      [Il prezzo del modello di embedding lo ricava il gruppo dai listini pubblici; il modello non è ancora scelto, ma sarà ospitabile su AWS Bedrock in Europa (domanda 3 del 2026-11-30).],
    ),
    (
      [D49],
      [Al superamento del budget di un team il sistema blocca le richieste: il budget non va superato, salvo scarti di pochi euro. Avviso in dashboard obbligatorio, email e Teams desiderabili o opzionali, come proposto dal gruppo (domanda 5 del 2026-11-30).],
    ),
    (
      [D50],
      [La dashboard permette di vedere gli hit per ogni combinazione (esatti e semantici), possibilmente in modo interattivo (domanda 7 del 2026-11-30).],
    ),
    (
      [D51],
      [I costi registrati sono quelli effettivamente sostenuti: una variazione del prezzo per token vale solo dal giorno in cui ha effetto, senza ricalcolare i costi passati (domanda 8 del 2026-11-30).],
    ),
    (
      [D52],
      [Per il classificatore dei dati sensibili si punta a un'accuracy di almeno l'80%, come riferimento indicativo e non come requisito forte; si tiene traccia di ciò che funziona e di ciò che non funziona, e idealmente si sceglie il punto di lavoro dalla curva precision-recall (domanda 9 del 2026-11-30).],
    ),
    (
      [D53],
      [Le risposte di errore, cioè le conversazioni in cui l'agente non ha avuto un guasto tecnico ma non ha dato una risposta valida, non si salvano in cache (domanda 10 del 2026-11-30).],
    ),
    // --- Risposte di Var Group su Teams del 2026-12-04 (Alessio Borgheresi, ore 21:57, issue #138) ---
    (
      [D54],
      [Si riusa il più possibile la dashboard già integrata in LiteLLM; solo se ha limiti che lo impediscono se ne realizza una indipendente (domanda 2 del 2026-12-04).],
    ),
    (
      [D55],
      [Per gli Architecture Decision Records non serve un documento a parte: bastano le decisioni tracciate come il gruppo sta già facendo (domanda 3 del 2026-12-04).],
    ),
    (
      [D56],
      [Budget e soglie di avviso usano ciò che LiteLLM già offre, senza duplicazioni: le nuove funzionalità si aggiungono a quelle esistenti (domanda 5 del 2026-12-04).],
    ),
    (
      [D57],
      [Il gruppo propone di applicare agli hit semantici della cache lo stesso riferimento di D52 (accuracy di almeno l'80% e traccia di ciò che funziona e di ciò che non funziona), da confermare con Var Group.],
    ),
    (
      [D58],
      [Nei buisness requirements le citazioni temporanee delle risposte su Teams vengono sostituite con i riferimenti alle decisioni dei verbali interni, non appena il presente verbale sarà disponibile.],
    ),
    ([D59], [Eliminazione delle user story dall'Analisi dei Requisiti.]),
    (
      [D60],
      [Valutazione dell'aggiornamento delle Norme di Progetto riguardo al ruolo del responsabile, che secondo le norme attuali non dovrebbe redigere documenti.],
    ),
    (
      [D61],
      [Indicazione obbligatoria delle issue di riferimento nella registrazione delle ore (o, in loro assenza, di una nota su quanto svolto), per uniformare Norme di Progetto, Piano di Progetto e sito.],
    ),
    (
      [D62],
      [Conferma del collegamento al glossario alla sola prima occorrenza di ciascun termine (in continuità con D40), valutando caso per caso le eccezioni come il manuale utente.],
    ),
    // --- Decisioni operative e documentali ---
    (
      [D63],
      [L'Analisi dei Requisiti viene suddivisa in più file per consentire il lavoro in parallelo],
    ),
    (
      [D64],
      [Gli sprint hanno durata di due settimane, con cadenza martedì-lunedì; le Norme di Progetto vengono aggiornate dove indicano martedì-martedì.],
    ),
    (
      [D65],
      [Creazione di una repository dedicata al PoC],
    ),
    (
      [D66],
      [Confermati gli incontri di stand-up del 2026-12-11 e 2026-12-18],
    ),
    (
      [D67],
      [Nomina di un presentatore ad interim per il diario di bordo del lunedì, in assenza di Matteo Arcandi per impegni lavorativi.],
    ),
    (
      [D68],
      [Fornire a Var Group le disponibilità],
    ),
    ([D69], [Stesura del verbale interno relativo all'odierna riunione.]),
    (
      [D70],
      [Si conferma l'utilizzo delle regole dell'Adr #link("https://github.com/MemoryLeakersTeam/Documenti/issues/113")[\#113]],
    ),
  ),

  // Ogni riga: (ID, Nome attività, Descrizione, responsabile, Scadenza, ID Decisione, Issue GitHub)
  attivita-todo: (
    (
      [A37],
      [Verbale interno],
      [Stesura del verbale interno della riunione del 2026-12-09.],
      [Paolo Prevedello Ramirez],
      [2026-12-11],
      [D69],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/151")[\#151]],
    ),
    (
      [A38],
      [Aggiornamento buisness requirements],
      [Sostituzione delle citazioni delle risposte su Teams con i riferimenti alle decisioni dei verbali interni.],
      [Chiara Protopapa],
      [2026-12-11],
      [D58],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/153")[\#153]],
    ),
    (
      [A39],
      [Rimozione user story],
      [Eliminazione delle user story dall'Analisi dei Requisiti.],
      [Chiara Protopapa],
      [2026-12-12],
      [D59],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/140")[\#140]],
    ),
    (
      [A40],
      [Norme di Progetto: issue nelle ore produttive],
      [Aggiornamento delle Norme di Progetto con l'indicazione obbligatoria delle issue (o di una nota) nella registrazione delle ore produttive.],
      [Jacopo Franco],
      [2026-12-14],
      [D61],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/139")[\#139]],
    ),
    (
      [A41],
      [Repository PoC],
      [Creazione della repository dedicata al PoC (valutando un fork di LiteLLM).],
      [Jacopo Franco],
      [2026-12-13],
      [D65],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/154")[\#154]],
    ),
    (
      [A42],
      [Drive condiviso],
      [Completamento dell'invito e della cartella condivisa su Teams/Drive con l'altro gruppo per centralizzare i materiali.],
      [Matteo Arcandi],
      [2026-12-11],
      [D68],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/155")[\#155]],
    ),
    (
      [A43],
      [Disponibilità formazione React],
      [Comunicazione delle disponibilità settimanali per la formazione front-end.],
      [Matteo Arcandi],
      [2026-12-11],
      [D68],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/156")[\#156]],
    ),
    (
      [A44],
      [Norme di Progetto: ruolo del responsabile e sprint],
      [Aggiornamento delle Norme di Progetto su ruolo del responsabile e durata degli sprint.],
      [Jacopo Franco],
      [2026-12-12],
      [D60, D64],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/157")[\#157]],
    ),
  ),
  ora-fine-riunione: "15:40",
  data-prossima-riunione: "2026-12-15",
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
Il presente documento attesta che, in data *2026-12-09* dalle ore 14:00 alle ore 15:40, abbiamo tenuto, in modalità virtuale tramite la piattaforma #g("discord", "Discord"), la tredicesima riunione interna del gruppo *Memory Leakers*.

Con questo incontro abbiamo formalizzato le risposte ricevute dalla #g("proponente", "proponente") su Teams, definito alcune norme sulla gestione di documenti e ore produttive e pianificato le attività dello #g("sprint", "sprint") 3 e definito in linea di massima un calendario delle attività ancora da svolgere fino all'#g("rtb", "RTB").

= Resoconto

== Gestione delle risposte su Teams e fonti dei buisness requirements
Le risposte ricevute da Var Group su Teams non valgono di per sé come decisioni ufficiali, lo diventano quando vengono riportate come decisioni in un verbale interno successivo: abbiamo quindi deciso di riportarle come decisioni nel #g("verbale", "verbale") interno successivo. A tale scopo è stata preparata la lista delle decisioni pregresse (D46–D57), che comprende le risposte del 2026-11-30 (issue \#129), quelle del 2026-12-04 (issue \#138) e una proposta del gruppo sugli hit semantici della cache, da confermare con la proponente.

Nei #g("business-requirements", "buisness requirements"), in particolare ai punti BR.6, BR.7 e BR.8 sono citate temporaneamente le risposte su Teams: tali riferimenti verranno aggiornati con quelli alle decisioni dei verbali interni non appena il presente verbale sarà disponibile.

== Eliminazione delle user story
Abbiamo deciso di eliminare le #g("user-story-mapping", "user story") dall'#g("analisi-dei-requisiti", "Analisi dei Requisiti"). Sebbene il #g("capitolato", "capitolato") prevedesse inizialmente l'adozione dello user story mapping, a seguito di un confronto e dell'analisi di questa richiesta con Var Group, il gruppo ha concordato che per questo #g("progetto", "progetto") è sufficiente redigere i casi d'uso e i requisiti.

== Ruolo del responsabile e Norme di Progetto
Dalla discussione è emerso che, nelle attuali #g("norme-di-progetto", "Norme di Progetto"), avevamo definito erroneamente che il #g("responsabile", "responsabile") non potesse redigere documenti. Il documento necessita quindi di un aggiornamento per specificare che questo ruolo può invece occuparsi della stesura del #g("piano-di-progetto", "Piano di Progetto") e del #g("piano-di-qualifica", "Piano di Qualifica").

== Registrazione delle ore produttive
Per uniformare Norme di Progetto, Piano di Progetto e sito, abbiamo deciso di rendere obbligatoria l'indicazione delle #g("issues", "issue") di riferimento nella registrazione delle #g("ore-produttive", "ore produttive") o, in loro assenza, di una nota su quanto svolto. In futuro valuteremo l'introduzione di filtri per ruolo e miglioramenti del sito per supportare più issue associate alla stessa registrazione.

== Glossario e diagrammi
Per il #g("glossario", "glossario"), abbiamo confermato il collegamento alla sola prima occorrenza di ogni termine, riservandoci di valutare caso per caso eventuali eccezioni (come il manuale utente).

Per quanto riguarda i diagrammi (ad esempio di sequenza, di flusso e delle attività), abbiamo deciso di inserirli o aggiornarli nell'Analisi dei Requisiti.

== Organizzazione Git, documenti e sprint
L'Analisi dei Requisiti è stata suddivisa in più file, così da poter lavorare in parallelo. La #g("pull-request", "pull request") \#149 è pronta per il merge sul main dopo la \#146. Chi deve estendere o modificare parti già impostate (ad esempio lo #g("use-case", "Use Case") 2 per il salvataggio sincrono, il #g("classificatore", "classificatore"), i 7 giorni, i #g("guardrail", "guardrail"), i log e le metriche) partirà dal main aggiornato e coordinerà il merge senza squash, per mantenere puliti i diff.

Su #g("github", "GitHub"), le issue della #g("milestone", "milestone") *Base analisi e conoscenze delle tecnologie* risultano tutte completate, quindi l'#g("amministratore", "amministratore") ha il compito di chiudere ufficialmente la milestone. Inoltre, abbiamo configurato la vista roadmap degli sprint, ciascuno della durata di due settimane, adottando una pianificazione da martedì a lunedì. È tuttavia emerso che nelle Norme di Progetto è riportata erroneamente una pianificazione da martedì a martedì; l'amministratore è incaricato di provvedere alla correzione. Infine, abbiamo pianificato in linea di massima le attività da svolgere fino alla RTB, prevista intorno al `2027-01-18`: la chiusura e la stesura dell'Analisi dei Requisiti sono attese entro il `2027-01-12`.

== Repository del PoC
Abbiamo deciso di creare una #g("repository", "repository") dedicata al #g("poc", "PoC"), che prevediamo di iniziare a realizzare dallo sprint 4, a partire da un #g("fork", "fork") di #g("litellm", "LiteLLM").

== Comunicazioni, formazione e calendario
Resta da completare l'invito alla cartella condivisa su Teams/Drive con l'altro gruppo (ad esempio Bitcrusher), per centralizzare i materiali.

Var Group ha chiesto le disponibilità settimanali (lun-ven) e un confronto con l'altro gruppo per fissare la formazione front-end su React, coerente con LiteLLM. Sono state proposte fasce orarie indicative per la settimana del 14 dicembre, prima delle chiusure natalizie, da verificare in base agli incastri di ciascuno.

Il responsabile è incaricato di completare la creazione della cartella condivisa su #g("google-drive", "Google Drive") e di darne l'accesso a Var Group e al gruppo Bit Crusher.

Per quanto riguarda l'incontro di formazione front-end su React che abbiamo previsto, Var Group ha chiesto le disponibilità di entrambi i gruppi per poter fissare una data. Il responsabile è incaricato di comunicare su Teams le disponibilità del gruppo.

A causa di un'incomprensione tra il gruppo e la proponente a seguito dell'incontro di formazione del 2026-12-02, l'incontro di #g("stand-up", "stand-up") del 2026-12-04 non si è svolto. È stato confermato, invece, l'incontro di stand-up del 2026-12-11 a seguito dell'incontro di formazione del 2026-12-10.

Infine, il responsabile in carica ha informato il gruppo che, per impegni lavorativi, non potrà essere presente al prossimo #g("diario-di-bordo", "diario di bordo"). Il gruppo concorda sulla possibilità di individuare un sostituto, fermo restando che la stesura del documento rimane in capo al responsabile.

= Decisioni e attività
Abbiamo infine ripartito le attività emerse durante l'incontro secondo la tabella seguente.