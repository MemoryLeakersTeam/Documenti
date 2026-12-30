#import "../../Templates/Verbali.typ": gloss, verbale

// Collegamento a una voce del glossario sul sito
#let g(id, termine) = link(
  "https://memoryleakersteam.github.io/glossario#" + id,
  text(fill: black, gloss(termine)),
)
#let issue(n) = link("https://github.com/MemoryLeakersTeam/Documenti/issues/" + str(n))[\##n]
#let pr(n) = link("https://github.com/MemoryLeakersTeam/Documenti/pull/" + str(n))[\##n]

#show: verbale.with(
  dati: yaml("2026-12-28.yml"),
  titolo: "Verbale interno del 2026-12-28",
  tipo-documento: "Verbale Interno",
  data: datetime(year: 2026, month: 12, day: 28),
  ora: "09:00 – 11:45",
  luogo: "Discord",
  file-nome: "2026-12-28.pdf",
  gruppo: "Memory Leakers",
  ordine-del-giorno: (
    [Retrospettiva dello sprint 4],
    [Criteri di fine, issue e scadenze del PoC],
    [Scelte tecniche del PoC: modelli, classificatore, multi-turno e dashboard],
    [Metodo di codifica e soglie delle misure di qualità],
    [Ruoli e attività dello sprint 5],
    [Domande per Var Group],
  ),
  partecipanti: (
    "Matteo Arcandi, Jacopo De Donà, Jacopo Franco, Matteo Marcon, Riccardo Peresson, Paolo Prevedello Ramirez, Chiara Protopapa.",
  ),
  distribuzione: ("Memory Leakers", "Prof. Riccardo Cardin", "Prof. Tullio Vardanega"),

  decisioni: (
    ([D119], [Stesura di un unico verbale interno per le due parti della riunione odierna, al posto dei due previsti dalla D113.]),
    ([D120], [Assegnare i ruoli dello sprint 5, con lo scambio tra Matteo Marcon e Jacopo Franco il 2027-01-05.]),
    ([D121], [Avere il codice del PoC pronto entro il 2027-01-08 e concludere il PoC entro il 2027-01-12.]),
    ([D122], [Valutare il PoC su hit e miss, confronto con la cache esatta, classificatore, multi-turno e visualizzazione, con extra-latenza sotto 0,5 s al 90° percentile, almeno l'80% di hit corretti (valore indicativo) e il classificatore al 90%.]),
    ([D123], [Aprire una issue per ogni modifica al codice del PoC, con assegnatario e scadenza.]),
    ([D124], [Considerare un miss la domanda posta in una lingua diversa, con un controllo scritto dal gruppo.]),
    ([D125], [Non salvare in cache le risposte che dipendono dalla data o da chi le chiede.]),
    ([D126], [Realizzare in React, nella dashboard di LiteLLM, una pagina con hit esatti, hit semantici, miss, token risparmiati ed extra-latenza.]),
    ([D127], [Usare un modello di embedding in locale e risposte simulate dei modelli durante lo sviluppo.]),
    ([D128], [Valutare l'uso di un classificatore esterno, con altre prove e dopo il confronto con il gruppo e con Var Group. La scelta non è ancora presa.]),
    ([D129], [Unire `develop` in `main` del repository PoC, come versione 0.1.0, dopo la prima cache semantica e prima delle nuove issue.]),
    ([D130], [Adottare la procedura di codifica leggera per il PoC, mantenendo bloccanti i test della cache di LiteLLM tranne i due su S3, e quella completa per l'MVP.]),
    ([D131], [Aggiornare le soglie e i metodi di misura indicati nel resoconto e aggiungere una metrica sui giorni di ritardo delle issue.]),
    ([D132], [Il responsabile approva il rilascio del Piano di Progetto anche quando ne è autore.]),
    ([D133], [Negli sprint in cui si modifica il Piano di Qualifica i verificatori sono almeno due.]),
    ([D134], [Chiedere a Var Group, il 2027-01-08, un parere sull'uso di un classificatore esterno (Haiku o Jev) e sulla region di AWS Bedrock per i modelli di embedding.]),
  ),

  // (ID, Nome, Descrizione, Responsabile, Scadenza, ID Decisione, Issue)
  attivita-todo: (
    ([A86], [Verbale interno], [Stesura del verbale interno del 2026-12-28.], [Jacopo Franco], [2026-12-30], [D119], [#issue(256)]),
    ([A87], [PoC: struttura del codice e immagine], [Separare il codice del gruppo in una cartella, con un solo punto di aggancio a LiteLLM, e creare l'immagine Docker.], [Chiara Protopapa], [2026-12-30], [D123], [#issue(260)]),
    ([A88], [PoC: dataset], [Creare i dataset per il multi-turno e per il classificatore.], [Paolo Prevedello Ramirez], [2026-12-31], [D122, D123], [#issue(263)]),
    ([A89], [PoC: cache condivisa], [Condividere la cache semantica tra utenti e modelli.], [Jacopo De Donà], [2027-01-06], [D123], [#issue(264)]),
    ([A90], [PoC: lingua e soglia], [Aggiungere il controllo della lingua e scegliere la soglia di similarità.], [Matteo Arcandi], [2027-01-04], [D123, D124], [#issue(265)]),
    ([A91], [PoC: multi-turno], [Gestire le domande che dipendono dai messaggi precedenti.], [Jacopo De Donà], [2027-01-06], [D122, D123], [#issue(266)]),
    ([A92], [PoC: classificatore], [Aggiungere il classificatore prima del salvataggio in cache.], [Matteo Arcandi], [2027-01-05], [D123, D125, D128], [#issue(267)]),
    ([A93], [PoC: dati nei log], [Registrare nei log i dati della cache.], [Matteo Arcandi], [2027-01-04], [D123, D126], [#issue(268)]),
    ([A94], [PoC: visualizzazione], [Creare la pagina della dashboard con i dati della cache.], [Matteo Arcandi], [2027-01-08], [D123, D126], [#issue(269)]),
    ([A95], [PoC: misura e rapporto], [Misurare i risultati sui criteri di fine e scrivere il rapporto; prima versione entro il 2027-01-07.], [Jacopo De Donà], [2027-01-11], [D122, D123], [#issue(270)]),
    ([A96], [PoC: prova insieme], [Provare insieme tutte le parti del PoC.], [Chiara Protopapa], [2027-01-11], [D121, D123], [#issue(271)]),
    ([A97], [Norme di Progetto: codifica], [Riportare nella pull request #pr(218) la procedura leggera accanto a quella completa.], [Riccardo Peresson], [2026-12-28], [D130], [#issue(207)]),
    ([A98], [Piano di Qualifica: soglie e metriche], [Aggiornare soglie e metodi di misura e aggiungere la metrica sui giorni di ritardo delle issue.], [Paolo Prevedello Ramirez], [2027-01-04], [D131], [#issue(272)]),
    ([A99], [Versione 0.1.0 del PoC], [Unire `develop` in `main`.], [Chiara Protopapa], [2026-12-30], [D129], [#issue(261)]),
    ([A100], [Domande per Var Group], [Preparare le domande per lo stand-up del 2027-01-08.], [Riccardo Peresson], [2027-01-07], [D134], [#issue(273)]),
    ([A101], [Piano di Progetto: PoC], [Aggiornare la pianificazione del PoC con criteri di fine, multi-turno e nuove date.], [Paolo Prevedello Ramirez], [2026-12-30], [D121, D122], [#issue(183)]),
    ([A102], [PoC: gate leggero], [Aggiungere al gate i test del codice del gruppo e l'elenco dei test instabili, limitare i controlli strict al codice del prodotto e aggiornare `AGENTS.md`.], [Chiara Protopapa], [2026-12-31], [D130], [#issue(262)]),
  ),
  ora-fine-riunione: "11:45",
  data-prossima-riunione: "2027-01-05",

  ruoli-prossima-settimana: (
    ([*Responsabile*], [Riccardo Peresson]),
    ([*Amministratore*], [Chiara Protopapa]),
    ([*Verificatori*], [Paolo Prevedello Ramirez, Jacopo Franco\*]),
    ([*Analista*], [Matteo Marcon\*]),
    ([*Programmatori*], [Matteo Arcandi, Jacopo De Donà]),
  ),
)

// I collegamenti al glossario non vanno sottolineati
#show underline: it => it.body

= Introduzione
Il presente documento riporta la riunione interna del gruppo *Memory Leakers* del *2026-12-28*, svolta su #g("discord", "Discord") in due parti, dalle 09:00 alle 10:25 e dalle 10:35 alle 11:45: prima la #g("sprint-retrospective", "retrospettiva") dello #g("sprint", "sprint") 4, poi la pianificazione del #g("poc", "PoC"). Avevamo previsto due riunioni separate, con un verbale ciascuna, perché pensavamo che servisse più tempo. Abbiamo invece concluso tutto in mattinata, quindi scriviamo un verbale unico.

= Resoconto

== Retrospettiva dello sprint 4
- *Matteo Arcandi*: PoC, con l'avvio in locale di #g("litellm", "LiteLLM"), il #g("dataset", "dataset"), il confronto dei #g("modelli-di-embedding", "modelli di embedding") e la prima #g("cache-semantica", "cache semantica"). La soglia di 0,85 è provvisoria, perché il dataset è ancora piccolo: domande che cambiano di una sola parola, come «oggi» e «ieri», possono dare lo stesso #g("cache-hit", "hit").
- *Riccardo Peresson*: #g("norme-di-progetto", "Norme di Progetto"), organizzazione e moduli delle #g("issues", "issue") e verbale esterno del 2026-12-18. Restano da sistemare le scadenze e la #issue(242), da riscrivere.
- *Matteo Marcon*: #g("analisi-dei-requisiti", "Analisi dei Requisiti"), con la parte sulla #g("dashboard", "dashboard") e una modifica al primo caso d'uso ancora da verificare, e verbale interno del 2026-12-15. Prosegue con i #g("use-case", "sotto-casi") (#issue(239)).
- *Jacopo De Donà*: completamento dell'Analisi dei Requisiti con gli scenari di errore, preparazione del #g("repository", "repository") e del #g("gate", "gate") del PoC, nuova grafica di sito e documenti e prove sul #g("classificatore", "classificatore"). Ha superato di 2 ore quelle previste da analista: vanno ribilanciate nel #g("piano-di-progetto", "Piano di Progetto").
- *Paolo Prevedello Ramirez*: Piano di Progetto, con la chiusura dello sprint 3 e l'apertura del 4, comunicazioni con Var Group e con il Prof. Cardin, domande per lo #g("stand-up", "stand-up"), #g("diario-di-bordo", "diario di bordo") e bozza della pianificazione del PoC.
- *Chiara Protopapa*: verifiche dell'Analisi dei Requisiti (parte sulla dashboard), delle Norme di Progetto e del #g("piano-di-qualifica", "Piano di Qualifica").
- *Jacopo Franco*: verifiche di Analisi dei Requisiti, Piano di Progetto, PoC, grafica e organizzazione delle issue; aggiornamento del Piano di Qualifica e verbale interno del 2026-12-23. Segnala come difficoltà le molte #g("pull-request", "pull request") da chiudere negli ultimi giorni dello sprint.

== Criteri di fine, issue e scadenze del PoC
Paolo Prevedello Ramirez ha presentato una bozza della pianificazione del PoC (#issue(183)), che non era pronta entro la scadenza. Va aggiornata con i criteri di fine, il multi-turno e le nuove date. I criteri sono quelli concordati con Var Group il 2026-11-18. La cache semantica di base e il confronto con la #g("cache-esatta", "cache esatta") ci sono già. La scadenza del 2027-01-03 per il codice è troppo vicina, con le festività in mezzo: la spostiamo al 2027-01-08, per mostrare qualcosa a Var Group nello stand-up.

Prima delle nuove issue uniamo `develop` in `main`, così abbiamo una versione stabile da cui ripartire per l'#g("mvp", "MVP").

L'obiettivo della #g("rtb", "RTB") resta il 2027-01-18. Diversi membri lo ritengono difficile ed è stato proposto fine gennaio: lo valutiamo dopo lo stand-up con Var Group.

== Scelte tecniche del PoC
Nelle prove di Jacopo De Donà il classificatore basato su Haiku ha dato il 97% di risultati corretti, molto più del modello locale provato, e per questo propone di usarne uno esterno. La scelta resta da valutare. #g("jev", "Jev") è interessante, ma i suoi server sono fuori dall'Europa: ne parliamo con Var Group. Se il classificatore sarà esterno, andrà aggiunto come #g("attore", "attore") nell'Analisi dei Requisiti. Per il #g("conversazioni-multi-turno", "multi-turno") resta da scegliere tra un #g("llm", "LLM") e un approccio misto.

Una domanda in un'altra lingua è un #g("cache-miss", "miss"): serve un controllo scritto da noi. Una risposta che dipende dalla data o da chi la chiede non vale per gli altri, quindi non si salva. Durante lo sviluppo usiamo un modello di embedding in locale, perché non conosciamo ancora i limiti delle chiavi di #g("aws-bedrock", "AWS Bedrock").

Per la dashboard scegliamo #g("react", "React") invece di Python: quella di LiteLLM è già in React, quindi basta aggiungere una pagina, e ci serve come prova in vista dell'MVP.

== Metodo di codifica e soglie delle misure di qualità
La procedura completa rallenterebbe troppo il PoC. In quella leggera, proposta da Matteo Arcandi, il #g("programmatore", "programmatore") scrive la specifica nella issue e comincia; il #g("verificatore", "verificatore") la controlla insieme alla pull request, oppure prima solo per i compiti oltre le 4 ore. Per l'MVP si torna alla procedura completa. Entrambe vanno riportate nelle Norme di Progetto. Il codice non si comincia finché la pull request #pr(218) non è approvata.

Abbiamo confermato le modifiche alle misure discusse su #g("telegram", "Telegram") (D107):
- MPD-09: soglia dal 95% al 100%, esclusi i test che falliscono per cause non nostre, segnati in una issue;
- MPR-04: soglia dall'80% al 70%, calcolata sulla _#g("target-date", "Target date")_\;
- MPR-02: soglia da 0,9 a 0,8;
- MPR-13: stesse soglie, sulla mediana;
- MPR-07 e MPR-11: non più misurate a ogni sprint;
- MPD-09, MPD-10, MPD-11 e MPD-13: solo sul codice scritto dal gruppo.

Su proposta di Chiara Protopapa aggiungiamo una metrica sui giorni di ritardo con cui si chiudono le issue. MPR-04 dice solo quante si chiudono entro la scadenza: nello sprint 3 erano il 25%, ma molte delle altre si sono chiuse il giorno dopo la fine dello sprint.

== Ruoli e attività dello sprint 5
Confermiamo a verbale due regole già presenti nelle Norme di Progetto: il #g("responsabile", "responsabile") approva il rilascio del Piano di Progetto anche se ne è autore, e i verificatori sono almeno due negli sprint in cui si modifica il Piano di Qualifica.

\* Matteo Marcon prosegue con i sotto-casi come analista e Jacopo Franco resta verificatore fino alla riunione del 2027-01-05, poi si scambiano i ruoli. Jacopo Franco prende i sotto-casi rimasti e le correzioni dopo le risposte del Prof. Cardin e di Var Group.

Il passaggio a sprint di una settimana si valuta alla fine dello sprint 5.

La #issue(217) passa a Chiara Protopapa.

== Domande per Var Group
Nello stand-up del 2027-01-08 chiediamo a Var Group:
- un parere sull'uso di un classificatore esterno, Haiku o Jev, anche per la posizione dei server;
- se per i modelli di embedding la #g("region", "region") di AWS Bedrock deve essere Francoforte o se vanno bene anche l'Irlanda e Milano, dove i costi sono più bassi.

= Decisioni e attività
Le decisioni e le attività emerse sono riportate nelle tabelle seguenti.
