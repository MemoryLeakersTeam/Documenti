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
    [Metodo di lavoro del gruppo],
    [Issue del PoC e del sito],
    [Passaggio delle pull request al cambio dei ruoli],
    [Stato dell'Analisi dei Requisiti],
    [Risposte di Var Group sull'Analisi dei Requisiti],
    [Soglie e misure di qualità],
    [Aggiornamenti alle Norme di Progetto e al Piano di Qualifica],
    [Metodo di codifica e pianificazione del PoC],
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
      [Jacopo Franco],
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
      [Norme di Progetto: metodo di lavoro],
      [Aggiornare le Norme di Progetto con le modifiche approvate tra quelle proposte nella issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/203")[\#203].],
      [Riccardo Peresson],
      [2026-12-28],
      [D103],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/230")[\#230]],
    ),
    (
      [A74],
      [Norme di Progetto: passaggio delle pull request],
      [Specificare che il passaggio delle pull request al cambio dei ruoli è ammesso solo in caso di necessità, e come si comporta chi ha una pull request ancora aperta.],
      [Riccardo Peresson],
      [2026-12-28],
      [D104],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/232")[\#232]],
    ),
    (
      [A75],
      [Piano di Qualifica: criteri di verifica],
      [Specificare nel Piano di Qualifica che i criteri di verifica dei requisiti si scrivono insieme ai test di sistema.],
      [Jacopo Franco],
      [2026-12-23],
      [D105],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/196")[\#196]],
    ),
    (
      [A76],
      [Email al Prof. Cardin],
      [Inviare al Prof. Cardin una email con i dubbi di modellazione sull'Analisi dei Requisiti.],
      [Paolo Prevedello Ramirez],
      [2026-12-27],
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
      [Specificare che le ore vanno registrate prima della retrospettiva.],
      [Riccardo Peresson],
      [2026-12-28],
      [D110],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/234")[\#234]],
    ),
    (
      [A79],
      [Piano di Qualifica: registrazione delle ore],
      [Riportare nel Piano di Qualifica la regola sui tempi di registrazione delle ore.],
      [Jacopo Franco],
      [2026-12-28],
      [D110],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/235")[\#235]],
    ),
    (
      [A80],
      [Norme di Progetto: commenti alle pull request],
      [Eliminare l'indicazione di rimandare alle issue nei commenti alle pull request.],
      [Riccardo Peresson],
      [2026-12-28],
      [D111],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/236")[\#236]],
    ),
    (
      [A81],
      [Norme di Progetto: decisioni dei verbali],
      [Eliminare dalla procedura dei verbali la formula «Deciso X perché Y» per le decisioni.],
      [Riccardo Peresson],
      [2026-12-28],
      [D112],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/237")[\#237]],
    ),
    (
      [A82],
      [Moduli delle issue: due date],
      [Aggiungere ai moduli delle issue, tranne Obiettivo, la scadenza per chi svolge l'attività, distinta da quella della verifica.],
      [Riccardo Peresson],
      [2026-12-28],
      [D103],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/231")[\#231]],
    ),
    (
      [A83],
      [Moduli delle issue: PoC],
      [Creare il modulo delle issue dedicato al PoC.],
      [Riccardo Peresson],
      [2026-12-28],
      [D101],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/240")[\#240]],
    ),
    (
      [A84],
      [Analisi dei Requisiti: sotto-casi],
      [Dividere i casi d'uso in sotto-casi più specifici.],
      [Matteo Marcon],
      [2027-01-07],
      [D116],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/239")[\#239]],
    ),
    (
      [A85],
      [Analisi dei Requisiti: scenari di errore e risposte di Var Group],
      [Aggiungere gli scenari di errore ai casi d'uso e aggiornare i requisiti con le risposte di Var Group.],
      [Jacopo De Donà],
      [2026-12-28],
      [D115, D118],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/184")[\#184]],
    ),
  ),
  ora-fine-riunione: "12:15",
  data-prossima-riunione: "2026-12-28",
  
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
Il presente documento attesta che, in data *2026-12-23* dalle ore 10:00 alle ore 12:15, abbiamo svolto, in modalità virtuale tramite la piattaforma #g("discord", "Discord"), la quindicesima riunione interna del gruppo *Memory Leakers*.

Questo incontro lo abbiamo dedicato al metodo di lavoro del gruppo, allo stato delle #g("issues", "issue") aperte e alla revisione di alcune regole da riportare nelle #g("norme-di-progetto", "Norme di Progetto") e nel #g("piano-di-qualifica", "Piano di Qualifica"). Abbiamo inoltre discusso le risposte di Var Group sull'#g("analisi-dei-requisiti", "Analisi dei Requisiti") e come proseguire con il #g("poc", "PoC").

= Resoconto

== Metodo di lavoro del gruppo
Riccardo Peresson ha presentato le modifiche proposte nella issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/203")[\#203], perché oggi il lavoro si concentra alla fine degli #g("sprint", "sprint") e alcune scadenze non vengono rispettate. Abbiamo approvato questi punti:
- le riunioni di fine sprint seguono una scaletta, in cui le scadenze si fissano per ultime, dopo ruoli e assegnazioni;
- il verbale si scrive e si verifica entro il giorno successivo, tenendo conto di festività e imprevisti;
- dipendenze e priorità delle issue si indicano con i campi di #g("github", "GitHub")\; la maggior parte delle issue ha priorità media;
- ogni issue ha due date, una per chi la svolge e una per la verifica. Si aggiornano tutti i moduli tranne Obiettivo.

Abbiamo tralasciato la parte C, perché per condividere le conoscenze bastano i commenti nelle issue e il riepilogo a inizio riunione, e la parte E, perché la riunione sul PoC si svolge il 2026-12-28.

Il #g("responsabile", "responsabile") avvisa il gruppo al mattino delle issue che cominciano e delle verifiche ancora da fare.

== Issue del PoC e del sito
Le issue di tutti i #g("repository", "repository") si aprono in Documenti, così compaiono nella stessa bacheca. Per questo trasferiamo anche quelle del sito, aperte da tempo. I moduli attuali non sono adatti al codice: ne creiamo uno unico per il PoC, con i campi proposti nella issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/207")[\#207] (contesto e problema, soluzione proposta, #g("definition-of-done", "Definitio of Done") con i test da fare).

== Passaggio delle pull request al cambio dei ruoli
Il #g("committente", "committente") ha indicato che una #g("pull-request", "pull request") va chiusa da chi l'ha aperta, prima di cambiare ruolo. Se al cambio dei ruoli è ancora aperta, le persone coinvolte aspettano che venga chiusa, al massimo due giorni, mentre i ruoli non coinvolti ruotano subito. Le indicazioni delle Norme di Progetto sul passaggio ad altri restano solo per i casi di necessità.

== Analisi dei Requisiti
Aggiungiamo gli scenari di errore ai casi d'uso attuali entro la fine dello sprint 4. La issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/184")[\#184] si unisce subito dopo la #link("https://github.com/MemoryLeakersTeam/Documenti/issues/167")[\#167], perché tra le due il documento non compila.

La issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/204")[\#204] prevedeva di valutare un incontro con il Prof. Cardin: gli scriviamo invece una email, più rapida in questo periodo, con i dubbi raccolti e una domanda sul livello di dettaglio dei casi d'uso. Nel frattempo cominciamo a dividerli in sotto-casi, per non fermare il lavoro durante le festività.

Il Piano di Qualifica diceva che l'Analisi dei Requisiti riporta il criterio di verifica di ogni requisito, ma nel documento non c'è. Questi criteri si scrivono solo nel Piano di Qualifica, insieme ai test.

== Risposte di Var Group sull'Analisi dei Requisiti
Alessio Borgheresi ha risposto via email il 2026-12-22 e il 2026-12-23 ai punti da confermare (versione 0.7.0):
- UC1, RF8, RF26, RF27 e RF79 sono confermati;
- UC5 si elimina: resta una sola cache condivisa;
- RF6: si parte con la sola similarità; un secondo controllo si aggiunge in seguito, se serve;
- RF23: bastano al massimo cinque test tra prompt injection e jailbreak;
- RF25: la definizione di informazioni riservate va bene per iniziare; il #g("classificatore", "classificatore") deve essere facile da estendere;
- RF36: il sistema non fa nuovi tentativi, nemmeno verso il modello;
- RF39 e RF86: la rigenerazione delle risposte è esclusa;
- RF42: un ruolo limitato al proprio team non serve per la cache, ma serve per controllare il budget;
- la soglia dell'80% di accuratezza è indicativa, il limite di 0,5 s di latenza aggiunta è vincolante;
- UC16: oggi è attivo solo il prompt caching.

Lo stesso giorno, Alessio Borgheresi e Laura Ferretti hanno risposto su #g("microsoft-teams", "Teams") alle altre domande:
- i modelli usati sono Opus, Sonnet e Haiku, tutti alla versione 5.5 (issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/224")[\#224]);
- UC16: la cache delle risposte su #g("redis", "Redis") non è attiva;
- RV5 (Laura Ferretti): si conta il consumo della #g("chiave-api", "chiave API") personale di ogni utente; la divisione del costo tra più team è esclusa;
- per iniziare il PoC si può usare un #g("modelli-di-embedding", "modello di embedding") #g("open-source", "open source") in locale.

== Soglie e misure di qualità
Le soglie proposte da Matteo Arcandi nel Piano di Qualifica non sono ancora confermate. Sono molte, quindi Matteo le condivide su #g("telegram", "Telegram") con le motivazioni e il gruppo le valuta in modo asincrono.

Le misure oggi si calcolano a ogni sprint senza uno strumento comune, quindi scriviamo uno script unico. Jacopo Franco ne prova una prima versione in locale; l'#g("amministratore", "amministratore") dello sprint 5 la carica sul repository.

== Norme di Progetto e Piano di Qualifica
Abbiamo deciso di aggiornare queste regole:
- *stile*: i documenti non usano la maiuscola in modo uniforme. I ruoli del gruppo si scrivono in minuscolo, così si distinguono dagli attori dell'Analisi dei Requisiti;
- *#g("ore-produttive", "ore produttive")*: si registrano prima della #g("sprint-retrospective", "retrospettiva") (D77), anche se le Norme di Progetto e il Piano di Qualifica indicano ancora la fine dello sprint;
- *commenti della verifica*: si scrivono solo sulla pull request, come già facciamo;
- *decisioni dei verbali*: non serve più la formula «Deciso X perché Y», perché i motivi sono nel resoconto.

== Metodo di codifica e pianificazione del PoC
Jacopo De Donà ha presentato la procedura di codifica della issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/207")[\#207]. È adatta all'#g("mvp", "MVP"), ma per il PoC potrebbe rallentare troppo il lavoro. Matteo Arcandi valuta una versione più leggera, che mantenga i controlli del #g("gate", "gate"), e il gruppo ne discute in seguito.

Paolo Prevedello Ramirez completa la pianificazione del PoC (issue #link("https://github.com/MemoryLeakersTeam/Documenti/issues/183")[\#183]). La divisione del lavoro si discute il 2026-12-28.

= Decisioni e attività
Abbiamo fissato le prossime riunioni interne al giorno *2026-12-28*, dalle ore *9:00*: prima la retrospettiva dello sprint 4 e poi, dopo una pausa, la riunione sul PoC, che riguarda già lo sprint successivo. Ogni riunione ha il suo verbale. Le attività emerse durante l'incontro sono riportate nella tabella seguente.