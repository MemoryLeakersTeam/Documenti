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
  autore: "Paolo Prevedello Ramirez",
  file-nome: "2026-12-09.pdf",
  gruppo: "Memory Leakers",
  ordine-del-giorno: (
    [Gestione delle risposte ricevute su Teams e delle fonti nei Business Requirements],
    [Eliminazione delle user story],
    [Ruolo del Responsabile e aggiornamento delle Norme di Progetto],
    [Registrazione delle ore produttive e collegamento alle issue],
    [Glossario e diagrammi nell'Analisi dei Requisiti],
    [Organizzazione Git, documenti e sprint],
    [Repository del POC],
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
    ([D48], [Il prezzo del modello di embedding lo ricava il gruppo dai listini pubblici; il modello non è ancora scelto, ma sarà ospitabile su AWS Bedrock in Europa (domanda 3 del 2026-11-30).]),
    ([D49], [Al superamento del budget di un team il sistema blocca le richieste: il budget non va superato, salvo scarti di pochi euro. Avviso in dashboard obbligatorio, email e Teams desiderabili o opzionali, come proposto dal gruppo (domanda 5 del 2026-11-30).]),
    ([D50], [La dashboard permette di vedere gli hit per ogni combinazione (esatti e semantici), possibilmente in modo interattivo (domanda 7 del 2026-11-30).]),
    ([D51], [I costi registrati sono quelli effettivamente sostenuti: una variazione del prezzo per token vale solo dal giorno in cui ha effetto, senza ricalcolare i costi passati (domanda 8 del 2026-11-30).]),
    ([D52], [Per il classificatore dei dati sensibili si punta a un'accuracy di almeno l'80%, come riferimento indicativo e non come requisito forte; si tiene traccia di ciò che funziona e di ciò che non funziona, e idealmente si sceglie il punto di lavoro dalla curva precision-recall (domanda 9 del 2026-11-30).]),
    ([D53], [Le risposte di errore, cioè le conversazioni in cui l'agente non ha avuto un guasto tecnico ma non ha dato una risposta valida, non si salvano in cache (domanda 10 del 2026-11-30).]),
    // --- Risposte di Var Group su Teams del 2026-12-04 (Alessio Borgheresi, ore 21:57, issue #138) ---
    ([D54], [Si riusa il più possibile la dashboard già integrata in LiteLLM; solo se ha limiti che lo impediscono se ne realizza una indipendente (domanda 2 del 2026-12-04).]),
    ([D55], [Per gli Architecture Decision Records non serve un documento a parte: bastano le decisioni tracciate come il gruppo sta già facendo (domanda 3 del 2026-12-04).]),
    ([D56], [Budget e soglie di avviso usano ciò che LiteLLM già offre, senza duplicazioni: le nuove funzionalità si aggiungono a quelle esistenti (domanda 5 del 2026-12-04).]),
    // --- Decisione del gruppo ---
    ([D57], [Il gruppo propone di applicare agli hit semantici della cache lo stesso riferimento di D52 (accuracy di almeno l'80% e traccia di ciò che funziona e di ciò che non funziona), da confermare con Var Group.]),
    // --- Decisioni organizzative e di processo ---
    ([D58], [Le risposte ricevute da Var Group su Teams non valgono di per sé come verbale ufficiale: vengono riportate come decisioni nel verbale interno successivo. Per il futuro verrà aperta una issue dedicata a tale scopo.]),
    ([D59], [Nei Business Requirements le citazioni temporanee delle risposte su Teams vengono sostituite con i riferimenti alle decisioni dei verbali interni, non appena il presente verbale sarà disponibile.]),
    ([D60], [Eliminazione delle user story dall'Analisi dei Requisiti.]),
    ([D61], [Valutazione dell'aggiornamento delle Norme di Progetto riguardo al ruolo del Responsabile, che secondo le norme attuali non dovrebbe redigere documenti.]),
    ([D62], [Indicazione obbligatoria della issue di riferimento nella registrazione delle ore (o, in sua assenza, di una nota su quanto svolto), per uniformare Norme di Progetto, Piano di Progetto e sito.]),
    ([D63], [Conferma del collegamento al glossario alla sola prima occorrenza di ciascun termine (in continuità con D40), valutando caso per caso le eccezioni come il manuale utente.]),
    // --- Decisioni operative e documentali ---
    ([D64], [L'Analisi dei Requisiti viene suddivisa in più file per consentire il lavoro in parallelo; la PR \#149 è pronta per il merge sul main dopo la \#146. Le modifiche a parti già impostate partono dal main aggiornato e il merge avviene senza squash, per mantenere puliti i diff.]),
    ([D65], [Gli sprint hanno durata di due settimane, con cadenza martedì-lunedì; le Norme di Progetto vengono aggiornate dove indicano martedì-martedì.]),
    ([D66], [Creazione di una repository dedicata al POC (valutando un fork di LiteLLM), da cui partire nello sprint 4; la definizione formale delle convenzioni di dettaglio è rinviata al passaggio verso l'MVP.]),
    ([D67], [Conferma dell'incontro di stand-up del venerdì, con eventuali assenze o collegamenti in mobilità da segnalare in chat.]),
    ([D68], [Nomina di un presentatore ad interim per il diario di bordo del lunedì, in assenza di Matteo Arcandi per impegni lavorativi.]),
    ([D69], [Raccolta delle disponibilità settimanali (lun-ven) per la formazione front-end su React richiesta da Var Group, con proposta di fasce orarie per la settimana del 14 dicembre.]),
    ([D70], [Stesura del verbale interno relativo all'odierna riunione.]),
  ),

// Ogni riga: (ID, Nome attività, Descrizione, Responsabile, Scadenza, ID Decisione, Issue GitHub)
  attivita-todo: (
    (
      [A37],
      [Verbale interno],
      [Stesura del verbale interno della riunione del 2026-12-09.],
      [Paolo Prevedello Ramirez],
      [2026-12-11],
      [D70],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/151")[\#151]],
    ),
    (
      [A38],
      [Aggiornamento Business Requirements],
      [Sostituzione delle citazioni delle risposte su Teams con i riferimenti alle decisioni dei verbali interni.],
      [Chiara Protopapa],
      [N/D],
      [D58, D59],
      [N/D],
    ),
    (
      [A39],
      [Rimozione user story],
      [Eliminazione delle user story dall'Analisi dei Requisiti.],
      [Chiara Protopapa],
      [2026-12-15],
      [D60],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/140")[\#140]],
    ),
    (
      [A40],
      [Norme di Progetto: issue nelle ore produttive],
      [Aggiornamento delle Norme di Progetto con l'indicazione obbligatoria della issue (o di una nota) nella registrazione delle ore produttive.],
      [Jacopo Franco],
      [2026-12-14],
      [D62],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/139")[\#139]],
    ),
    (
      [A41],
      [Merge Analisi dei Requisiti],
      [Merge della PR \#149 sul main dopo la \#146.],
      [Jacopo De Donà],
      [2026-12-10],
      [D64],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/145")[\#145]],
    ),
    (
      [A42],
      [Repository POC],
      [Creazione della repository dedicata al POC (valutando un fork di LiteLLM).],
      [Jacopo Franco],
      [N/D],
      [D66],
      [N/D],
    ),
    (
      [A43],
      [Drive condiviso],
      [Completamento dell'invito e della cartella condivisa su Teams/Drive con l'altro gruppo per centralizzare i materiali.],
      [Matteo Arcandi],
      [N/D],
      [D69],
      [N/D],
    ),
    (
      [A44],
      [Disponibilità formazione React],
      [Comunicazione delle disponibilità settimanali per la formazione front-end.],
      [Matteo Arcandi],
      [N/D],
      [D69],
      [N/D],
    ),
    (
      [A45],
      [Norme di Progetto: ruolo del Responsabile e sprint],
      [Aggiornamento delle Norme di Progetto su ruolo del Responsabile e durata degli sprint.],
      [Jacopo Franco],
      [N/D],
      [D61, D65],
      [N/D],
    ),
  ),
  ora-fine-riunione: "15:40",
  data-prossima-riunione: "2026-12-16",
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

Con questo incontro abbiamo formalizzato le risposte ricevute dalla #g("proponente", "proponente") su Teams, definito alcune norme sulla gestione di documenti e ore produttive e pianificato le attività dello #g("sprint", "sprint") 3 fino alla #g("rtb", "RTB").

= Resoconto

== Gestione delle risposte su Teams e fonti dei Business Requirements
Le risposte ricevute da Var Group su Teams non valgono di per sé come #g("verbale", "verbale") ufficiale: abbiamo quindi deciso di riportarle come decisioni nel verbale interno successivo. A tale scopo è stata preparata la lista delle decisioni pregresse (D46–D57), che comprende le risposte del 2026-11-30 (issue \#129), quelle del 2026-12-04 (issue \#138) e una proposta del gruppo sugli hit semantici della cache, da confermare con la proponente. Per il futuro verrà aperta una issue dedicata alla gestione di questo tipo di comunicazioni.

Nei #g("business-requirements", "Business Requirements"), in particolare ai punti 6, 7 e 8, sono citate temporaneamente le risposte su Teams: tali riferimenti verranno aggiornati con quelli alle decisioni dei verbali interni non appena il presente verbale sarà disponibile.

== Eliminazione delle user story
Abbiamo deciso di eliminare le #g("user-story-mapping", "user story") dall'#g("analisi-dei-requisiti", "Analisi dei Requisiti"). La scelta è stata presa dal gruppo sulla base della risposta ricevuta da Var Group, e viene registrata nel presente verbale.

== Ruolo del Responsabile e Norme di Progetto
Dalla discussione è emerso che, secondo le attuali #g("norme-di-progetto", "Norme di Progetto"), il #g("responsabile", "responsabile") non dovrebbe redigere documenti. Abbiamo deciso di valutare un aggiornamento delle norme, eventualmente gestendo in un secondo momento il rilascio e l'approvazione dei documenti, tenendo conto anche delle tempistiche dello sprint e del mese di gennaio.

== Registrazione delle ore produttive
Per uniformare Norme di Progetto, #g("piano-di-progetto", "Piano di Progetto") e sito, abbiamo deciso di rendere obbligatoria l'indicazione della #g("issues", "issue") di riferimento nella registrazione delle #g("ore-produttive", "ore produttive") o, in sua assenza, di una nota su quanto svolto. In futuro valuteremo l'introduzione di filtri per ruolo e miglioramenti del sito per supportare più issue associate alla stessa registrazione.

== Glossario e diagrammi
Per quanto riguarda il #g("glossario", "glossario"), abbiamo confermato l'orientamento verso il collegamento alla sola prima occorrenza di ciascun termine, valutando caso per caso situazioni particolari come il manuale utente.

Per i diagrammi (ad esempio di sequenza, di flusso e delle attività) abbiamo valutato di inserirli o aggiornarli nell'Analisi dei Requisiti, confrontandoci anche con quanto presentato nel #g("diario-di-bordo", "diario di bordo").

== Organizzazione Git, documenti e sprint
L'Analisi dei Requisiti è stata suddivisa in più file, così da lavorare in parallelo condividendo requisiti e attori. La #g("pull-request", "pull request") \#149 è pronta per il merge sul main dopo la \#146. Chi deve estendere o modificare parti già impostate (ad esempio lo Use Case 2 per il salvataggio sincrono, il classificatore, i 7 giorni, i guardrail, i log e le metriche) partirà dal main aggiornato e coordinerà il merge senza squash, per mantenere puliti i diff.

Le issue della #g("milestone", "milestone") precedente sono state completate e vanno chiuse su #g("github", "GitHub"). Abbiamo impostato la vista roadmap degli sprint, di durata pari a due settimane, allineandoli su martedì-lunedì per evitare ambiguità e aggiornando le Norme di Progetto dove indicano martedì-martedì. Abbiamo inoltre pianificato le attività fino alla RTB, prevista intorno al 18: la chiusura e la stesura dell'Analisi dei Requisiti sono attese verso il 12-15, con validazione entro il 18.

== Repository del POC
Abbiamo previsto la creazione di una repository dedicata al #g("poc", "POC"), valutando un fork di LiteLLM, da cui partire nello sprint 4. La definizione formale delle linee guida e delle convenzioni di dettaglio è rimandata al passaggio verso l'#g("mvp", "MVP").

== Comunicazioni, formazione e calendario
Resta da completare l'invito alla cartella condivisa su Teams/Drive con l'altro gruppo (ad esempio Bitcrusher), per centralizzare i materiali.

Var Group ha chiesto le disponibilità settimanali (lun-ven) e un confronto con l'altro gruppo per fissare la formazione front-end su React, coerente con LiteLLM. Sono state proposte fasce orarie indicative per la settimana del 14 dicembre, prima delle chiusure natalizie, da verificare in base agli incastri di ciascuno.

Abbiamo confermato l'incontro di stand-up del venerdì, con eventuali assenze o collegamenti in mobilità da segnalare in chat. Per il diario di bordo del lunedì, in cui Matteo Arcandi non potrà essere presente per impegni lavorativi, nomineremo un suo sostituto ed inseriremo una timeline di avanzamento della milestone e del POC.

= Decisioni e attività
Abbiamo infine ripartito le attività emerse durante l'incontro secondo la tabella seguente.