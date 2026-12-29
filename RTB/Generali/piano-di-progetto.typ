#import "../../Templates/DocumentiGenerici.typ": *

// BOZZA (issue #106). Le parti segnate TODO sono da completare o da decidere.
// Le tabelle delle ore si calcolano dai CSV in dati/ore/ (radice del repo), scaricati dalla pagina /ore del sito:
// a ogni sprint si aggiunge il suo CSV e una voce in `sprint`.

#show: documento.with(
  titolo: "Piano di Progetto",
  sottotitolo: "Capitolato C6 - SCSDF",
  tipo-documento: "Documento Esterno",
  autore: "Jacopo Franco",
  file-nome: "piano-di-progetto.pdf",
  dati: yaml("piano-di-progetto.yml"),
)

#set heading(numbering: "1.1.1")

// Collegamento a una voce del glossario sul sito
#let g(id, termine) = gloss(url: "https://memoryleakersteam.github.io/glossario#" + id)[#termine]

// Scheda di un rischio: titolo con codice e nome, poi la tabella
#let scheda-rischio(r) = block(breakable: false)[
  === #r.codice - #r.nome
  #scheda(
    (1fr, 3.5fr),
    [*Descrizione*], r.descrizione,
    [*Probabilità*], r.probabilita,
    [*Impatto*], r.impatto,
    [*Mitigazione*], r.mitigazione,
    [*Contingenza*], r.contingenza,
    [*Indicatore*], r.indicatore,
  )
]

// ---------------------------------------------------------------------------
// Dichiarazione degli impegni
// ---------------------------------------------------------------------------

// Ruoli con costo orario, nell'ordine usato in tutte le tabelle
#let ruoli = (
  (id: "responsabile", nome: "Responsabile", sigla: "Resp", tariffa: 30),
  (id: "amministratore", nome: "Amministratore", sigla: "Amm", tariffa: 20),
  (id: "analista", nome: "Analista", sigla: "Anal", tariffa: 25),
  (id: "progettista", nome: "Progettista", sigla: "Prog", tariffa: 25),
  (id: "programmatore", nome: "Programmatore", sigla: "Prgm", tariffa: 15),
  (id: "verificatore", nome: "Verificatore", sigla: "Verif", tariffa: 15),
)

// Ore preventivate per persona e ruolo, nello stesso ordine di `ruoli`
#let membri = (
  (login: "ttteo", nome: "Matteo Arcandi", preventivo: (9, 8, 11, 16, 26, 23)),
  (login: "jeidi19", nome: "Jacopo De Donà", preventivo: (8, 8, 12, 16, 26, 23)),
  (login: "JJ-jacopo24", nome: "Jacopo Franco", preventivo: (8, 8, 12, 16, 26, 23)),
  (login: "Matteomarcon", nome: "Matteo Marcon", preventivo: (9, 8, 11, 16, 26, 23)),
  (login: "Ric02P", nome: "Riccardo Peresson", preventivo: (8, 8, 12, 16, 26, 23)),
  (login: "paolopreve", nome: "Paolo Prevedello Ramirez", preventivo: (9, 8, 11, 16, 26, 23)),
  (login: "Kyara-Prot", nome: "Chiara Protopapa", preventivo: (9, 8, 11, 16, 26, 23)),
)

// Ore da amministratore di Jacopo De Donà nello sprint 4 (registrate sul sito nella pagina /ore).
#let ore-amm-s4-jeidi = 8
// Ore già svolte da amministratore prima dello sprint 4 e ore previste in candidatura
#let amm-jeidi-svolte = 5
#let amm-jeidi-previste = 8
#let ore-spostate = if ore-amm-s4-jeidi == none { 0 } else { calc.max(0, amm-jeidi-svolte + ore-amm-s4-jeidi - amm-jeidi-previste) }
// Ore tolte ai due ruoli per compensare lo spostamento: 3 da progettista e le restanti (2) da programmatore
#let ore-spostate-prog = calc.min(3, ore-spostate)
#let ore-spostate-prgm = ore-spostate - ore-spostate-prog
// Variazione del preventivo di un componente: le ore in più passano da progettista e programmatore ad amministratore
#let spostamento(login, ruolo) = if login != "jeidi19" { 0 } else if ruolo == "amministratore" { ore-spostate } else if ruolo == "progettista" { -ore-spostate-prog } else if ruolo == "programmatore" { -ore-spostate-prgm } else { 0 }

// Vista della bacheca del gruppo (GitHub Projects) filtrata per sprint
#let bacheca(nome) = "https://github.com/orgs/MemoryLeakersTeam/projects/2/views/1?filterQuery=sprint%3A%22" + nome.replace(" ", "+") + "%22"


// Ore di verifica preventivate per ogni ora stimata nelle issue (le issue non stimano la verifica)
#let rapporto-verifica = 0.6

// Ore di gestione dell'amministratore per ogni issue dello sprint (apertura con la descrizione)
#let ore-per-issue = 0.3

// Ore di gestione del responsabile per sprint (proponente, email, coordinamento del gruppo)
#let gestione-responsabile = 2

// Arrotonda alla mezz'ora più vicina, perché le ore si registrano solo a mezz'ore: 3.3 -> 3.5, 7.2 -> 7
#let mezz-ora(x) = calc.round(x * 2) / 2

// Collegamento a una issue: issue(62) -> "#62" (repository Documenti);
// issue(4, repo: "MemoryLeakersTeam.github.io") -> "sito #4" (repository del sito)
#let issue(n, repo: "Documenti") = link(
  "https://github.com/MemoryLeakersTeam/" + repo + "/issues/" + str(n),
  (if repo == "Documenti" { "" } else { "sito " }) + "#" + str(n),
)

// ---------------------------------------------------------------------------
// Sprint: una voce per sprint, con il CSV delle ore scaricato da /ore
// ---------------------------------------------------------------------------
#let sprint = (
  (
    codice: "S1", numero: 1, inizio: "2026-11-03", fine: "2026-11-16", stato: "Concluso",
    file: "../../dati/ore/ore-S1.csv",
    ruoli: (
      "Kyara-Prot": "Responsabile", "jeidi19": "Amministratore", "JJ-jacopo24": "Verificatore",
      "ttteo": "Analista", "Matteomarcon": "Analista", "Ric02P": "Analista", "paolopreve": "Analista",
    ),
    bacheca: "Sprint 1",
    obiettivo: [Organizzare il modo di lavorare del gruppo (Norme di Progetto, template, modelli delle issue, automazioni del registro delle modifiche), fissare le milestone fino alla RTB e avviare i contatti con il proponente.],
    attivita: (
      (issue: 53, titolo: [Verbale interno del 2026-11-03], stato: "Svolta"),
      (issue: 54, titolo: [Modifica dei template], stato: "Svolta"),
      (issue: 55, titolo: [Diario di bordo del 2026-11-09], stato: "Svolta"),
      (issue: 60, titolo: [Moduli delle issue per classe di attività, con campi obbligatori e checklist di verifica], stato: "Svolta", ruolo: "amministratore", ore: 1),
      (issue: 62, titolo: [Data della RTB e milestone intermedie, create su GitHub], stato: "Svolta", ruolo: "responsabile", ore: 2),
      (issue: 63, titolo: [Verbale interno del 2026-11-10], stato: "Svolta"),
      (issue: 64, titolo: [Diario di bordo del 2026-11-16], stato: "Svolta"),
      (issue: 65, titolo: [Versionamento automatico al merge: versione, stato, verificatore e registro delle modifiche nei file YAML], stato: "Svolta", ruolo: "amministratore", ore: 4),
      (issue: 66, titolo: [Rilascio avviato dal responsabile: versione definitiva, stato «Approvato» e firma], stato: "Svolta", ruolo: "amministratore", ore: 2),
      (issue: 67, titolo: [Prima stesura delle Norme di Progetto, organizzate per processi], stato: "Svolta", ruolo: "amministratore", ore: 2),
      (issue: 73, titolo: [Migrazione del verbale interno del 2026-11-03 e correzione delle date], stato: "Svolta"),
      (issue: 1, repo: "MemoryLeakersTeam.github.io", titolo: [Sincronizzazione automatica dei documenti approvati dal repository Documenti], stato: "Svolta"),
      (issue: 4, repo: "MemoryLeakersTeam.github.io", titolo: [Registrazione delle ore produttive, con riepilogo per persona e per ruolo], stato: "Svolta", ruolo: "analista", ore: 1),
      (issue: 5, repo: "MemoryLeakersTeam.github.io", titolo: [Date nel formato AAAA-MM-GG], stato: "Svolta", ruolo: "analista", ore: 1),
      (issue: 7, repo: "MemoryLeakersTeam.github.io", titolo: [Documenti in revisione mantenuti all'ultima versione approvata], stato: "Svolta", ruolo: "amministratore", ore: 1),
    ),
    rischi-attesi: ("RT1", "RO1", "RO2"),
    retrospettiva: (
      bene: (
        [Nel primo sprint il gruppo ha definito e automatizzato il proprio modo di lavorare: moduli delle issue, versionamento e rilascio automatici dei documenti, prima stesura delle Norme di Progetto (#issue(60), #issue(65), #issue(66), #issue(67)).],
        [La rendicontazione delle ore produttive è attiva dal primo sprint (#issue(4, repo: "MemoryLeakersTeam.github.io")), quindi preventivo e consuntivo si possono confrontare da subito.],
        [Le domande preparate in anticipo hanno reso utile l'incontro del 2026-11-13 con Var Group.],
      ),
      migliorare: (
        [*Stima delle ore.* Le issue aperte prima dei moduli non hanno una stima e le ore di verifica e di gestione non erano stimate, quindi il preventivo dello sprint è stato ricostruito a sprint concluso. Dallo sprint 2 ogni issue ha la sua stima all'inizio dello sprint.],
        [*Ore registrate senza issue.* 8,5 delle 11,5 ore registrate nello sprint non indicano l'issue a cui si riferiscono, quindi è servito ricostruire a mano su quali attività sono state spese. Chi registra le ore indica sempre l'issue.],
        [*#g("definition-of-done", "Definition of Done") e checklist di verifica.* Alcune issue sono state chiuse con la Definition of Done o la checklist di verifica non compilate (#issue(65), #issue(66)). Ogni issue si chiude solo con entrambe compilate e l'esito spuntato; se la verifica richiede 
        prima il merge della pull request, si compilano subito dopo il merge.],
        [*Divisione del lavoro.* Alcuni componenti non hanno ore produttive nello sprint, mentre le ore si sono concentrate su pochi ruoli. Il responsabile distribuisce le attività in modo più equilibrato tra i componenti.],
        [*Template dei documenti.* Non usano ancora il formato AAAA-MM-GG e la tabella «Controllo Documentale» ridotta, decisi il 2026-11-10: l'amministratore li aggiorna nello sprint 2.],
      ),
    ),
    rischi-occorsi: (
      (
        codice: "RO6",
        descrizione: [La risposta di Var Group alla prima mail del gruppo dopo l'aggiudicazione (verbale interno del 2026-11-03, A1) è arrivata in ritardo per un problema nell'invio programmato della loro email (diario di bordo del 2026-11-09). Con la risposta Var Group 
        ha proposto l'incontro conoscitivo del 2026-11-13, in cui si è fissata la sessione di design thinking al 2026-11-18, poi confermata dal gruppo per email.],
        efficacia: [Il rischio non era ancora tra quelli individuati. Le domande preparate in anticipo hanno reso utile l'incontro del 2026-11-13; in seguito a questo episodio è stato aggiunto il rischio RO6, con il canale Microsoft Teams per le comunicazioni rapide.],
      ),
    ),
    raggiunto: [in parte. Le Norme di Progetto hanno una prima stesura, le milestone fino alla RTB sono fissate e i contatti con il proponente sono avviati; l'aggiornamento dei template è rimasto allo sprint 2.],
    nota: [Alcuni componenti si sono occupati della stesura dei verbali, che non è ora produttiva. Per l'amministratore il gruppo ha riconosciuto 5 ore produttive, tenendo conto di tutto il lavoro svolto nello sprint.
    Il preventivo dello sprint è stato ricostruito a posteriori.],
    a-finire: (
    ristima: (:),
    nota: [A fine sprint 1 il gruppo non ha ristimato le ore per ruolo (decisione della riunione interna del 2026-12-01). Nello sprint sono state svolte 11,5 ore contro le 29 preventivate, e per nessun ruolo le ore svolte superano quelle preventivate: analista 2 su 2, responsabile 1,5 su 4, verificatore 3 su 8,5, amministratore 5 su 14,5 (ore riconosciute dal gruppo per tutto il lavoro dello sprint). Nessun ruolo ha quindi bisogno di più ore del previsto, e le ore non usate restano disponibili negli sprint successivi: per questo la stima a finire coincide con le ore residue. Le ore svolte sono l'1,8% delle 651 del progetto, troppo poche per spostare ore tra i ruoli. Più avanti il gruppo valuterà se ridistribuire le ore tra i ruoli di ciascun componente, senza superare il costo totale. Il calendario rimanente (@calendario) non cambia.],
    ),
  ),
  (
    codice: "S2", numero: 2, inizio: "2026-11-17", fine: "2026-11-30", stato: "Concluso",
    file: "../../dati/ore/ore-S2.csv",
    ruoli: (
      "Matteomarcon": "Responsabile", "Ric02P": "Amministratore", "jeidi19": "Verificatore",
      "Kyara-Prot": "Analista", "JJ-jacopo24": "Analista", "ttteo": "Analista", "paolopreve": "Analista",
    ),
    bacheca: "Sprint 2",
    obiettivo: [Svolgere la sessione di design thinking con Var Group e avviare l'Analisi dei Requisiti e un primo studio delle tecnologie, fino alla milestone del 2026-11-30 (base di analisi e conoscenza delle tecnologie); redigere la prima bozza del #g("piano-di-progetto", "Piano di Progetto") e completare l'aggiornamento dei template.],
    attivita: (
      (issue: 71, titolo: [Verbale esterno del 2026-11-13], stato: "Svolta"),
      (issue: 78, titolo: [Conferma alla proponente della data del design thinking e della fascia degli stand-up (mail del 2026-11-13, issue aperta nello sprint 2 per tracciabilità)], stato: "Svolta"),
      (issue: 79, titolo: [Formato AAAA-MM-GG nei template], stato: "Svolta", ruolo: "amministratore", ore: 0.15),
      (issue: 81, titolo: [Rimozione delle voci ridondanti dalla tabella «Controllo documentale»], stato: "Svolta", ruolo: "amministratore", ore: 0.15),
      (issue: 87, titolo: [Stesura dell'Analisi dei Requisiti in Typst], stato: "Svolta", ruolo: "analista", ore: 3),
      (issue: 88, titolo: [Diario di bordo del 2026-11-23], stato: "Svolta"),
      (issue: 89, titolo: [Verbale interno del 2026-11-17], stato: "Svolta"),
      (issue: 90, titolo: [Verbale esterno del 2026-11-18], stato: "Svolta"),
      (issue: 91, titolo: [Prima bozza del Piano di Progetto], stato: "Svolta", ruolo: "analista", ore: 1),
      (issue: 93, titolo: [Formato AAAA-MM-GG anche per la data della prossima riunione nei verbali], stato: "Svolta", ruolo: "amministratore", ore: 0.15),
      (issue: 97, titolo: [Diagramma di flusso della chat e similarità nelle conversazioni multiturno], stato: "Svolta", ruolo: "analista", ore: 1),
      (issue: 98, titolo: [Invio del diagramma di flusso alla proponente sul canale Teams], stato: "Svolta"),
      (issue: 99, titolo: [Scelta delle tecnologie per le sessioni di formazione], stato: "Svolta", ruolo: "analista", ore: 0.3),
      (issue: 101, titolo: [Link alla voce del glossario anche nel template dei verbali], stato: "Svolta", ruolo: "amministratore", ore: 0.15),
      (issue: 106, titolo: [Prosecuzione del Piano di Progetto dopo la verifica della prima bozza], stato: "Svolta", ruolo: "analista", ore: 1),
      (issue: 107, titolo: [Revisione delle Norme di Progetto: verbali e merge delle pull request], stato: "Svolta", ruolo: "amministratore", ore: 0.3),
      (issue: 108, titolo: [Verbale interno del 2026-11-24], stato: "Svolta"),
      (issue: 110, titolo: [Diario di bordo del 2026-11-30], stato: "Svolta"),
      (issue: 113, titolo: [Norme di Progetto: regole per l'Analisi dei Requisiti], stato: "In corso", ruolo: "amministratore", ore: 1),
      (issue: 114, titolo: [Requisiti obbligatori della cache semantica], stato: "Svolta", ruolo: "analista", ore: 2),
      (issue: 115, titolo: [Requisiti opzionali della cache semantica], stato: "Svolta", ruolo: "analista", ore: 1),
      (issue: 116, titolo: [Requisiti desiderabili della cache semantica], stato: "Svolta", ruolo: "analista", ore: 1),
      (issue: 117, titolo: [Requisiti obbligatori della dashboard FinOps], stato: "Svolta", ruolo: "analista", ore: 2),
      (issue: 118, titolo: [Requisiti opzionali della dashboard FinOps], stato: "Svolta", ruolo: "analista", ore: 1),
      (issue: 119, titolo: [Requisiti desiderabili della dashboard FinOps], stato: "Svolta", ruolo: "analista", ore: 1),
      (issue: 121, titolo: [Verbale esterno del 2026-11-27], stato: "Svolta"),
      (issue: 10, repo: "MemoryLeakersTeam.github.io", titolo: [Vista delle ore per ruolo e per persona], stato: "Svolta", ruolo: "analista", ore: 1),
    ),
    rischi-attesi: ("RT1", "RO2", "RO3", "RO4", "RO6"),
    rischi-occorsi: (
      (
        codice: "RP2",
        descrizione: [Un componente non ha potuto partecipare alla sessione di design thinking con Var Group del 2026-11-18 per impegni di lavoro (diario di bordo del 2026-11-23).],
        efficacia: [Il rischio non era tra quelli attesi per lo sprint. Gli appunti della sessione sono stati condivisi con tutto il gruppo, così chi era assente ha potuto aggiornarsi su quanto discusso.],
      ),
      (
        codice: "RO2",
        descrizione: [Nella verifica della prima stesura dell'Analisi dei Requisiti (#issue(123), 2026-12-01) sono emerse contraddizioni tra requisiti, requisiti non misurabili e 35 user story senza fonte. Il documento non era ancora stato inviato a Var Group.],
        efficacia: [La mitigazione ha funzionato in parte. La verifica ha intercettato i difetti prima dell'invio e le domande raccolte in anticipo hanno avuto risposta da Var Group il 2026-11-30 (#issue(129)). Non tutti i requisiti riportavano però la fonte. Le correzioni passano da una nuova issue.],
      ),
      (
        codice: "RO4",
        descrizione: [Le coppie hanno scritto i requisiti per area dal 2026-11-24 (verbale interno del 2026-11-24) in un documento Google condiviso (dalla #issue(114) alla #issue(119)), mentre l'Analisi dei Requisiti in Typst (#issue(87)) ha seguito la struttura delle Norme di Progetto del 2026-11-29, con business requirements, user story e casi d'uso. Nella prima stesura (#issue(123), 2026-12-01) il testo del caching semantico è stato rivisto per adeguarlo alla struttura.],
        efficacia: [Il rischio era atteso. Ogni attività aveva la sua issue e il suo assegnatario, e non risultano lavoro doppio né conflitti tra branch. Gli autori sono stati informati della revisione e della nuova numerazione, ma la struttura non era stata comunicata prima: la mitigazione ha funzionato in parte.],
      ),
    ),
    raggiunto: [in parte. La sessione di design thinking si è svolta, i template sono aggiornati e la prima bozza del Piano di Progetto è stata verificata. La prima stesura dell'Analisi dei Requisiti e la scelta delle tecnologie sono state consegnate il 2026-12-01, un giorno dopo la milestone del 2026-11-30, e le Norme sull'Analisi dei Requisiti (#issue(113)) sono ancora aperte.],
    nota: [La #issue(113) compare anche nello sprint 3, con le ore che restano da svolgere.

    Indicatori dello sprint, provvisori: li definisce il Piano di Qualifica.
    #tabella(
      (1.5fr, 2.2fr, 1.1fr, 1fr),
      ("Indicatore", "Come si calcola", "Sprint 2", "Sprint 1"),
      [Puntualità delle issue], [issue chiuse entro la scadenza su issue chiuse], [8 su 25 (32%)], [-],
      [Tempestività delle ore], [ore registrate entro la fine dello sprint su ore svolte], [3 su 18,5 (16%)], [-],
      [Tracciabilità delle ore], [ore con issue o nota su ore registrate], [15,5 su 18,5 (84%)], [-],
      [Rapporto tra le ore], [ore svolte su ore preventivate], [49%], [40%],
    )],
    a-finire: (
      ristima: (:),
      nota: [A fine sprint 2 il gruppo non ha ristimato le ore per ruolo. Nello sprint sono state svolte 18,5 ore contro le 38 preventivate: responsabile 1,5 su 2, amministratore 3 su 10, analista 11 su 15,5, verificatore 3 su 10,5. Le ore di amministratore e verificatore si stimano con parametri fissi (0,3 ore per issue e 60% delle ore stimate), non con una stima per ogni issue, e nello sprint 1 lo scarto era analogo. Nessun ruolo ha quindi bisogno di più ore del previsto: all'analista restano 67 ore delle 80 preventivate. Quanto manca all'Analisi dei Requisiti è stimato nelle issue dello sprint 3: 25 ore da analista (#issue(140), #issue(141), #issue(142), #issue(143) e #issue(145)), a cui si aggiungono 10 ore provvisorie per lo sprint 4 (tracciamento finale, verifica interna e correzioni dopo la validazione con Var Group). Restano 32 ore per le attività successive. Il costo finale previsto resta 12.865 €. Il calendario rimanente (@calendario) cambia in un punto: la chiusura della stesura dell'Analisi dei Requisiti passa dal 2026-12-11 al 2026-12-15; la validazione resta al 2026-12-18.],
    ),
    retrospettiva: (
      bene: (
        [La prima stesura dell'Analisi dei Requisiti è nel repository (#issue(123), 2026-12-01): attori, 9 business requirements e 81 user story con la fonte, con il tracciamento calcolato dal documento. La verifica l'ha letta prima dell'invio a Var Group.],
        [Le domande raccolte in anticipo hanno avuto risposta da Var Group il 2026-11-30 (#issue(129)) e gli incontri di formazione sono fissati (verbale esterno del 2026-11-27).],
        [Gli impegni dello sprint 1 sono stati rispettati: i template hanno il formato AAAA-MM-GG e la tabella «Controllo documentale» ridotta (#issue(79), #issue(81), #issue(93)) e ogni issue produttiva ha la sua stima.],
        [Tutti e sette i componenti hanno ore produttive registrate; nello sprint 1 alcuni non ne avevano.],
      ),
      migliorare: (
        [*Scadenze.* 17 issue su 25 si sono chiuse dopo la scadenza, da 1 a 11 giorni. Le sei issue sui requisiti (dalla #issue(114) alla #issue(119)) si sono chiuse il 2026-12-01 con la verifica, quattro giorni dopo; i cinque verbali e i due diari di bordo si sono chiusi con 1-5 giorni di ritardo. La scadenza della #issue(99) era stata spostata al 2026-11-30 (verbale interno del 2026-11-24).],
        [*Registrazione delle ore.* Solo 3 delle 18,5 ore dello sprint sono state registrate sul sito entro il 2026-11-30; le altre tra il 2026-12-01 e il 2026-12-04.],
        [*Ore e issue.* 7,5 delle 18,5 ore registrate non indicano l'issue (40%); nello sprint 1 erano 8,5 su 11,5 (74%).],
        [*Preventivo.* Sono state svolte 18,5 ore contro le 38 preventivate (49%). Per l'amministratore e il verificatore ne sono state registrate 3 su 10 e 3 su 10,5, perché il loro preventivo si calcola con parametri fissi e non con una stima per issue. *Azione:* dallo sprint 4 la formula fissa resta solo un riferimento; il responsabile adatta le ore di gestione e di verifica alla complessità e al tipo di lavoro di ogni issue (retrospettiva del verbale interno del 2026-12-15).],
        [*Analisi dei Requisiti e Norme.* I requisiti sono stati scritti prima che le Norme sull'Analisi dei Requisiti (#issue(113)) fossero pronte: la struttura con business requirements, user story e casi d'uso è del 2026-11-29, quando le coppie avevano già cominciato (verbale interno del 2026-11-24).],
        [*Incontri con Var Group.* Il gruppo ha avuto difficoltà a coordinare le disponibilità per gli incontri oltre agli stand-up (diario di bordo del 2026-11-30). *Azione:* il responsabile raccoglie in anticipo le disponibilità dei componenti e le invia a Var Group (D68, verbale interno del 2026-12-09); quando un incontro non serve, chiede una risposta asincrona.],
      ),
    ),
  ),
  (
    codice: "S3", numero: 3, inizio: "2026-12-01", fine: "2026-12-14", stato: "Concluso",
    file: "../../dati/ore/ore-S3.csv",
    ruoli: (
      "ttteo": "Responsabile", "JJ-jacopo24": "Amministratore", "Matteomarcon": "Verificatore",
      "Ric02P": "Analista", "jeidi19": "Analista", "Kyara-Prot": "Analista", "paolopreve": "Analista",
    ),
    bacheca: "Sprint 3",
    obiettivo: [Correggere la prima stesura dell'Analisi dei Requisiti e completarla con casi d'uso, diagrammi UML e requisiti entro il 2026-12-15, per la validazione con Var Group del 2026-12-18. Scrivere la prima bozza del Piano di Qualifica. Chiudere lo sprint 2 nel Piano di Progetto e correggerlo dopo la verifica. Aggiornare le Norme di Progetto con le regole per l'Analisi dei Requisiti e per le ore produttive.],
    attivita: (
      (issue: 113, titolo: [Norme di Progetto: regole per l'Analisi dei Requisiti (prosecuzione dallo sprint 2)], stato: "Svolta", ruolo: "amministratore", ore: 0.5),
      (issue: 124, titolo: [Rimozione di ruolo e stima dalle issue dei verbali], stato: "Svolta", ruolo: "amministratore", ore: 0.15),
      (issue: 125, titolo: [Sezione delle Norme di Progetto sulle attività non produttive], stato: "Svolta", ruolo: "amministratore", ore: 0.3),
      (issue: 129, titolo: [Domande a Var Group su dashboard FinOps e cache semantica], stato: "Svolta"),
      (issue: 130, titolo: [Verbale interno del 2026-12-01], stato: "Svolta"),
      (issue: 131, titolo: [Chiusura dello sprint 2 e apertura dello sprint 3 nel Piano di Progetto], stato: "Svolta", ruolo: "responsabile", ore: 0.5),
      (issue: 132, titolo: [Correzioni del Piano di Progetto dopo la verifica della #issue(106)], stato: "Svolta", ruolo: "responsabile", ore: 1),
      (issue: 133, titolo: [Prima bozza del Piano di Qualifica], stato: "Svolta", ruolo: "responsabile", ore: 2),
      (issue: 138, titolo: [Risposte di Var Group su Teams per l'Analisi dei Requisiti], stato: "Svolta"),
      (issue: 139, titolo: [Norme di Progetto: ore produttive con issue o nota], stato: "Svolta", ruolo: "amministratore", ore: 0.3),
      (issue: 13, repo: "MemoryLeakersTeam.github.io", titolo: [Modulo delle ore: issue o nota obbligatoria], stato: "Svolta"),
      (issue: 140, titolo: [Analisi dei Requisiti: impostazione generale, attori e flusso della richiesta], stato: "Svolta", ruolo: "analista", ore: 6),
      (issue: 141, titolo: [Analisi dei Requisiti: caching semantico e restituzione della risposta], stato: "Svolta", ruolo: "analista", ore: 6),
      (issue: 142, titolo: [Analisi dei Requisiti: salvataggio in cache, classificatore e log], stato: "In revisione", ruolo: "analista", ore: 6),
      (issue: 143, titolo: [Analisi dei Requisiti: dashboard FinOps, budget e previsioni], stato: "In revisione", ruolo: "analista", ore: 6),
      (issue: 144, titolo: [Template dei documenti: funzioni e controlli dell'Analisi dei Requisiti], stato: "Svolta", ruolo: "amministratore", ore: 1),
      (issue: 145, titolo: [Analisi dei Requisiti: struttura modulare del documento], stato: "Svolta", ruolo: "analista", ore: 1),
    ),
    rischi-attesi: ("RT1", "RO1", "RO2", "RO3", "RO4"),
    rischi-occorsi: (
      (
        codice: "RO4",
        descrizione: [Integrazioni e verifiche si sono concentrate alla fine dello sprint (verbale interno del 2026-12-15). I quattro blocchi dell'Analisi dei Requisiti dipendevano dal template (#issue(144)) e dalla struttura modulare (#issue(145)), integrati il 2026-12-09.],
        efficacia: [Il rischio era atteso. La divisione per area ha permesso di scrivere i blocchi in parallelo, ma la mitigazione non ha coperto le dipendenze e il tempo di verifica.],
      ),
      (
        codice: "RO1",
        descrizione: [Le issue non stimavano il tempo di verifica e di correzione. Gli analisti hanno registrato 27 ore contro le 25 preventivate e a fine sprint due blocchi su quattro non erano ancora verificati.],
        efficacia: [Il rischio era atteso. Il confronto tra preventivo e consuntivo ha mostrato lo scostamento, che il gruppo ha affrontato con la decisione D79 del 2026-12-15.],
      ),
      (
        codice: "RO5",
        descrizione: [Con la rotazione dei ruoli l'Analisi dei Requisiti è passata a nuovi analisti a metà lavoro (diario di bordo del 2026-12-14).],
        efficacia: [Il rischio non era tra quelli attesi. La divisione in blocchi, ognuno con la sua issue, ha permesso il passaggio di consegne.],
      ),
      (
        codice: "RO6",
        descrizione: [Lo stand-up del 2026-12-04 non si è svolto per un'incomprensione con la proponente (verbale interno del 2026-12-15). Le risposte su Teams si sono potute usare come fonte solo dopo averle riportate a verbale (diario di bordo del 2026-12-14).],
        efficacia: [Il rischio non era tra quelli attesi. Var Group ha risposto su Teams e il 2026-12-11 lo stand-up si è svolto: la mitigazione ha funzionato in parte.],
      ),
    ),
    raggiunto: [in parte. La prima bozza del Piano di Qualifica è scritta, lo sprint 2 è chiuso nel Piano di Progetto e le Norme di Progetto hanno le regole per l'Analisi dei Requisiti. L'Analisi dei Requisiti non era completa alla fine dello sprint: due blocchi su quattro erano ancora da verificare.],
    nota: [Gli stati delle attività seguono la bacheca. Le #issue(139), #issue(141), #issue(13, repo: "MemoryLeakersTeam.github.io") e le correzioni della #issue(133) sono state integrate il 2026-12-15, primo giorno dello sprint 4. Le #issue(142) e #issue(143) proseguono nello sprint 4. Le issue aperte durante lo sprint (#issue(151), #issue(153), #issue(154), #issue(155), #issue(156), #issue(157), #issue(162), #issue(163) e #issue(165)) non entrano nel preventivo. Tutte le 47 ore hanno una issue o una nota.],
    a-finire: (
      ristima: (:),
      nota: [Le ore per ruolo non sono ristimate: nessun ruolo ha esaurito le ore del progetto, quindi il costo finale previsto resta invariato. Il ritardo dello sprint 3 cambia ore e date così.
      - *Ore.* Gli analisti hanno usato 27 ore nello sprint 3, 2 più del preventivo, e ne restano 40. Completamento dei blocchi, scenari di errore (#issue(184)) e analisi d'insieme (#issue(185)) si prevede di coprirli con queste ore. La verifica dei due blocchi rimasti passa ai verificatori dello sprint 4.
      - *Date.* La chiusura della stesura passa dal 2026-12-15 al 2026-12-18 (D80, verbale interno del 2026-12-15) e l'analisi d'insieme scade il 2026-12-22. L'invio a Var Group (#issue(187)) è previsto entro il 2026-12-23 (stand-up del 2026-12-18). La validazione, prevista il 2026-12-18, diventa asincrona. Var Group è chiusa dal 2026-12-24 al 2027-01-07: se non risponde prima, la risposta e le correzioni passano allo sprint 5, insieme al lavoro per il PoC. Il PoC (2027-01-12) e la RTB (2027-01-18) restano gli obiettivi, con un margine ridotto.],
    ),
    retrospettiva: (
      bene: (
        [Le Norme di Progetto hanno le regole per l'Analisi dei Requisiti, per le attività non produttive e per la registrazione delle ore (#issue(113), #issue(125), #issue(139)).],
        [L'Analisi dei Requisiti è divisa in file e quattro analisti l'hanno scritta in parallelo (#issue(145)); le parti sul flusso della richiesta e sul caching semantico sono complete.],
        [Il gruppo ha scritto la prima versione del Piano di Qualifica (#issue(133)) e ha svolto con Var Group due incontri di formazione, su LiteLLM e sui modelli di embedding.],
        [Tutti e sette i componenti hanno ore registrate, ognuna con una issue o una nota.],
      ),
      migliorare: (
        [*Lavoro concentrato a fine sprint.* Integrazioni e verifiche si sono accumulate negli ultimi giorni. *Azione:* dallo sprint 4 il responsabile distribuisce le scadenze lungo lo sprint, con una data di inizio per le attività (D92 e D97, verbale interno del 2026-12-15).],
        [*Dipendenze tra issue.* I blocchi dell'Analisi dei Requisiti hanno aspettato template e struttura modulare. *Azione:* l'amministratore definisce come indicare dipendenze e priorità nelle issue (#issue(203), #issue(158)); il responsabile pianifica per prime le issue da cui dipendono le altre.],
        [*Verifica senza tempo proprio.* Le stime coprivano solo la stesura. *Azione:* dallo sprint 4 ogni issue prevede il tempo per verifica, correzioni e nuova verifica, con scadenza compatibile (D79, verbale interno del 2026-12-15).],
      ),
    ),
  ),
  (
    codice: "S4", numero: 4, inizio: "2026-12-15", fine: "2026-12-28", stato: "In corso",
    file: "../../dati/ore/ore-S4.csv",
    ruoli: (
      "paolopreve": "Responsabile", "Ric02P": "Amministratore (analista fino al 2026-12-18)", "jeidi19": "Analista (amministratore fino al 2026-12-18)",
      "Matteomarcon": "Analista", "Kyara-Prot": "Verificatore", "JJ-jacopo24": "Verificatore", "ttteo": "Programmatore",
    ),
    bacheca: "Sprint 4",
    obiettivo: [Concludere la bozza dell'Analisi dei Requisiti entro il 2026-12-18, verificarla nel suo insieme e inviarla a Var Group entro il 2026-12-23. Avviare il PoC: esecuzione in locale di LiteLLM, dataset di conversazioni simulate e primo confronto tra cache semantica ed esatta.],
    attivita: (
      (issue: 142, titolo: [Analisi dei Requisiti: salvataggio in cache, classificatore e log (prosecuzione dallo sprint 3)], stato: "Svolta", ruolo: "analista", ore: 2),
      (issue: 143, titolo: [Analisi dei Requisiti: dashboard FinOps, budget e previsioni (prosecuzione dallo sprint 3)], stato: "Svolta", ruolo: "analista", ore: 3),
      (issue: 184, titolo: [Analisi dei Requisiti: scenari di errore], stato: "Da fare", ruolo: "analista", ore: 2),
      (issue: 185, titolo: [Analisi dei Requisiti: analisi d'insieme], stato: "Da fare", ruolo: "analista", ore: 2),
      (issue: 182, titolo: [Piano di Progetto: chiusura dello sprint 3 e apertura dello sprint 4], stato: "In corso", ruolo: "responsabile", ore: 1),
      (issue: 183, titolo: [Piano di Progetto: pianificazione del PoC], stato: "Da fare", ruolo: "responsabile", ore: 1.5),
      (issue: 205, titolo: [Piano di Progetto: milestone PB e MVP], stato: "Da fare", ruolo: "responsabile", ore: 0.5),
      (issue: 186, titolo: [Domande aperte per lo stand-up con Var Group], stato: "Svolta", ruolo: "responsabile", ore: 0.5),
      (issue: 204, titolo: [Domande per l'incontro con il Prof. Cardin], stato: "Da fare", ruolo: "responsabile", ore: 0.5),
      (issue: 188, titolo: [Repository del PoC: fork scollegato dall'originale], stato: "Svolta", ruolo: "amministratore", ore: 0.2),
      (issue: 189, titolo: [Repository del PoC: pulizia dei file non necessari], stato: "In corso", ruolo: "amministratore", ore: 2),
      (issue: 191, titolo: [Norme di Progetto: uso dell'intelligenza artificiale], stato: "Svolta", ruolo: "amministratore", ore: 1),
      (issue: 197, titolo: [Sito web: sistema visivo comune], stato: "In corso"),
      (issue: 198, titolo: [Modello del diario di bordo], stato: "Svolta"),
      (issue: 199, titolo: [Template: colori, caratteri e tabelle in un solo file], stato: "Svolta"),
      (issue: 201, titolo: [Norme di Progetto: autori del Piano di Progetto e del Piano di Qualifica], stato: "Svolta", ruolo: "amministratore", ore: 0.5),
      (issue: 206, titolo: [Scambio dei ruoli del 2026-12-18], stato: "Svolta", ruolo: "amministratore", ore: 0.2),
      (issue: 158, titolo: [Issue padre, data di inizio, dipendenze e milestone], stato: "In corso", ruolo: "amministratore", ore: 1.5),
      (issue: 159, titolo: [Norme di Progetto: apertura delle issue], stato: "Da fare", ruolo: "amministratore", ore: 1),
      (issue: 200, titolo: [Cruscotto del sito: campo sprint al posto della data], stato: "Da fare", ruolo: "amministratore", ore: 1),
      (issue: 202, titolo: [Norme di Progetto: criterio di assegnazione dei ruoli], stato: "Da fare", ruolo: "amministratore", ore: 0.5),
      (issue: 203, titolo: [Dipendenze, priorità, scadenze e tempo di verifica nelle issue], stato: "In corso", ruolo: "amministratore", ore: 1),
      (issue: 192, titolo: [PoC: avvio in locale di proxy, database e dashboard], stato: "Svolta", ruolo: "programmatore", ore: 1),
      (issue: 194, titolo: [PoC: dataset di conversazioni simulate], stato: "Da fare", ruolo: "programmatore", ore: 3),
      (issue: 195, titolo: [PoC: confronto tra cache semantica ed esatta], stato: "Da fare", ruolo: "programmatore", ore: 4),
      (issue: 196, titolo: [Piano di Qualifica: misure dello sprint 3], stato: "Da fare", ruolo: "verificatore", ore: 2),
      (issue: 187, titolo: [Analisi dei Requisiti: invio a Var Group], stato: "Da fare", ruolo: "responsabile", ore: 0.5),
      (issue: 208, titolo: [Analisi dei Requisiti: adattamento della risposta salvata (UC1)], stato: "Da fare", ruolo: "analista", ore: 1),
      (issue: 167, titolo: [Norme di Progetto: scenari di errore nei casi d'uso], stato: "In corso", ruolo: "amministratore", ore: 1),
      (issue: 168, titolo: [Template: scenari di errore nell'Analisi dei Requisiti], stato: "Da fare", ruolo: "amministratore", ore: 1),
      (issue: 207, titolo: [Norme di Progetto: codifica, test e gate], stato: "In corso", ruolo: "amministratore", ore: 1),
      (issue: 190, titolo: [PoC: gate e istruzioni per gli agenti], stato: "Da fare", ruolo: "amministratore", ore: 2),
      (issue: 221, titolo: [Creazione delle issue Obiettivo], stato: "Da fare", ruolo: "amministratore", ore: 0.5),
      (issue: 193, titolo: [PoC: confronto dei modelli di embedding], stato: "Da fare", ruolo: "programmatore", ore: 2),
      (issue: 3, repo: "MemoryLeakersTeam.github.io", titolo: [Sito web: versione accanto ai documenti], stato: "Da fare"),
      (issue: 179, titolo: [Verbale interno del 2026-12-15], stato: "Svolta"),
      (issue: 180, titolo: [Verbale esterno del 2026-12-18], stato: "In corso"),
      (issue: 181, titolo: [Diario di bordo del 2026-12-21], stato: "Da fare"),
    ),
    rischi-attesi: ("RT1", "RT2", "RO2", "RO4", "RO6", "RP2", "RP3"),
    nota: [Per le #issue(142) e #issue(143) sono indicate solo le ore residue da svolgere nello sprint 4 (stime da rivedere alla retrospettiva con le ore effettive); le stime intere di 6 ore ciascuna sono già conteggiate nello sprint 3. Le ore di gestione delle issue dell'amministratore per lo sprint 4 sono da concordare con Riccardo Peresson senza cambiare il parametro degli sprint già chiusi.],
  ),
)

// ---------------------------------------------------------------------------
// Calcoli
// ---------------------------------------------------------------------------

// Righe del CSV di uno sprint, senza righe vuote
#let ore-di(s) = csv(s.file, row-type: dictionary).filter(r => r.at("ore", default: "") != "")

#let somma(righe) = righe.map(r => float(r.ore)).sum(default: 0.0)
#let ore-persona-ruolo(righe, login, ruolo) = somma(righe.filter(r => r.persona == login and lower(r.ruolo) == ruolo))
#let ore-ruolo(righe, ruolo) = somma(righe.filter(r => lower(r.ruolo) == ruolo))
#let ore-persona(righe, login) = somma(righe.filter(r => r.persona == login))
#let costo-ruolo(righe, r) = ore-ruolo(righe, r.id) * r.tariffa
#let costo(righe) = ruoli.map(r => costo-ruolo(righe, r)).sum()

// Tutte le ore registrate finora
#let tutte = sprint.map(ore-di).flatten()

#let preventivo-ruolo(i) = membri.map(m => m.preventivo.at(i)).sum()
#let preventivo-ore = membri.map(m => m.preventivo.sum()).sum()
#let preventivo-costo = ruoli.enumerate().map(((i, r)) => preventivo-ruolo(i) * r.tariffa).sum()

// Formati: 3.5 -> "3,5"; 12865 -> "12.865 €"; 7.5 -> "7,50 €"
#let num(x) = {
  let v = calc.round(x, digits: 1)
  if v == calc.trunc(v) { str(int(v)) } else { str(v).replace(".", ",") }
}
#let migliaia(n) = {
  let cifre = str(n).clusters()
  let out = ""
  for (i, c) in cifre.enumerate() {
    if i > 0 and calc.rem(cifre.len() - i, 3) == 0 { out += "." }
    out += c
  }
  out
}
#let euro(x) = {
  let centesimi = int(calc.round(x * 100))
  let segno = if centesimi < 0 { "-" } else { "" }
  let c = calc.abs(centesimi)
  let intero = migliaia(int(c / 100))
  let resto = calc.rem(c, 100)
  if resto == 0 { segno + intero + " €" } else {
    segno + intero + "," + (if resto < 10 { "0" } else { "" }) + str(resto) + " €"
  }
}

// Tabella delle ore per persona e ruolo di un insieme di righe
#let tabella-ore(righe) = tabella(
  (2.4fr,) + ruoli.map(_ => 1fr) + (1fr,),
  ("Componente",) + ruoli.map(r => r.sigla) + ("Totale",),
  ..membri.map(m => (
    m.nome,
    ..ruoli.map(r => num(ore-persona-ruolo(righe, m.login, r.id))),
    [*#num(ore-persona(righe, m.login))*],
  )).flatten(),
  [*Totale ore*], ..ruoli.map(r => [*#num(ore-ruolo(righe, r.id))*]), [*#num(somma(righe))*],
  [*Costo*], ..ruoli.map(r => euro(costo-ruolo(righe, r))), [*#euro(costo(righe))*],
)

= Introduzione

== Scopo del documento

Il documento descrive come il gruppo Memory Leakers pianifica e controlla il #g("progetto", "progetto") del #g("capitolato", "capitolato") C6 «SCSDF» di Var Group S.p.A.: rischi, calendario, #g("preventivo", "preventivo") e, 
per ogni #g("sprint", "sprint"), le ore e i costi preventivati, quelli effettivi (#g("consuntivo", "consuntivo")) e il budget che resta.

Il documento si aggiorna alla fine di ogni sprint (@redazione).

== Redazione del documento <redazione>

Il Piano si aggiorna alla fine di ogni sprint, con questa #g("procedura", "procedura"):
+ ogni componente registra le proprie #g("ore-produttive", "ore produttive") sul sito, nella pagina `/ore`, entro la fine dello sprint;
+ il #g("responsabile", "responsabile") scarica il CSV delle ore dello sprint dalla pagina `/ore` e lo salva in `dati/ore/` con il nome `ore-Sn.csv`, dove `n` è il numero dello sprint;
+ nella voce dello sprint concluso imposta lo stato «Concluso» e inserisce rischi occorsi, preventivo a finire e #g("sprint-retrospective", "retrospettiva"), discussi nella riunione di fine sprint a partire dalle difficoltà riportate nei #g("diario-di-bordo", "diari di bordo") dello sprint;
+ aggiunge la voce dello sprint nuovo: date, ruoli, file delle ore, nome dello sprint sulla bacheca, rischi attesi e preventivo;
+ rivede l'analisi dei rischi (rischi nuovi, probabilità e impatto) e il calendario;
+ segue la procedura dei documenti delle #g("norme-di-progetto", "Norme di Progetto") (#g("issues", "issue"), #g("branch", "branch"), #g("pull-request", "pull request") e #g("verifica", "verifica")); dopo la verifica, il responsabile approva il rilascio.

Consuntivo e budget residuo si calcolano dai file delle ore, quindi non si scrivono a mano.

== Scopo del prodotto

Var Group S.p.A., #g("proponente", "proponente") del capitolato, usa #g("litellm", "LiteLLM"), un #g("proxy", "proxy") che smista le richieste verso diversi modelli di intelligenza artificiale. 
Oggi LiteLLM riconosce solo le richieste identiche a una già servita, non mostra i costi divisi per team e progetto e non prevede la spesa futura.

Il prodotto estende LiteLLM con due componenti:
- una #g("cache-semantica", "cache semantica"), che riconosce le richieste con lo stesso significato di una già servita e restituisce la risposta salvata, risparmiando costi e tempo;
- una #g("dashboard-finops", "dashboard FinOps"), che mostra consumi e costi per team, progetto e utente, il risparmio ottenuto con la cache, i budget con i relativi avvisi e la previsione della spesa mensile.

Il capitolato chiede di partire da LiteLLM senza reimplementarlo e di coprire con i test almeno il 70% del codice prodotto. Il gruppo si è impegnato a completare il progetto entro il 2027-03-23 (Dichiarazione degli impegni).

== Glossario

I termini con pedice #sub[G] rimandano alla voce corrispondente del #g("glossario", "glossario") sul sito del gruppo.

== Riferimenti

=== Riferimenti normativi
- Regolamento del progetto didattico, Ingegneria del Software, A.A. 2026/2027: #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/PD1.pdf") (consultato dal 2026-10-06 al 2026-12-01);
- Norme di Progetto, Memory Leakers: #link("https://github.com/MemoryLeakersTeam/Documenti/blob/main/RTB/Generali/norme-di-progetto.typ").

=== Riferimenti informativi
- Capitolato C6 «SCSDF», Var Group S.p.A.: #link("https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C6-SCSDF.pdf") (consultato dal 2026-10-13 al 2026-12-01);
- Presentazione del capitolato C6 «SCSDF», Var Group S.p.A.: #link("https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C6p.pdf") (consultata dal 2026-10-13 al 2026-12-01);
- Gestione di progetto (T4), Ingegneria del Software, A.A. 2026/2027: #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T04.pdf") (consultato dal 2026-10-19 al 2026-12-01);
- Dichiarazione degli impegni, Memory Leakers: #link("https://memoryleakersteam.github.io/pdf/candidatura/generali/Dichiarazione-degli-impegni.pdf")\;
- #g("verbale", "Verbale") interno del 2026-11-17: #link("https://memoryleakersteam.github.io/pdf/rtb/verbali_interni/2026-11-17.pdf")\;
- Verbale interno del 2026-11-24: #link("https://memoryleakersteam.github.io/pdf/rtb/verbali_interni/2026-11-24.pdf")\;
- Diari di bordo, Memory Leakers:
  - 2026-11-09: #link("https://memoryleakersteam.github.io/pdf/rtb/diario_di_bordo/2026-11-09.pdf")\;
  - 2026-11-16: #link("https://memoryleakersteam.github.io/pdf/rtb/diario_di_bordo/2026-11-16.pdf")\;
  - 2026-11-23: #link("https://memoryleakersteam.github.io/pdf/rtb/diario_di_bordo/2026-11-23.pdf")\;
  - 2026-11-30: #link("https://memoryleakersteam.github.io/pdf/rtb/diario_di_bordo/2026-11-30.pdf").

= Modello di sviluppo

Il gruppo segue un modello #g("agile", "agile"), a sprint di due settimane, dal martedì al lunedì.
- *Pianificazione.* Nella riunione interna di inizio sprint il gruppo decide le attività. Ogni attività diventa una issue sulla bacheca, con scadenza, ruolo, stima delle ore e verificatore. Dalle stime nasce il preventivo dello sprint.
- *Svolgimento.* Il gruppo si aggiorna nelle riunioni interne e negli #g("stand-up", "stand-up") del venerdì con Var Group. Ogni modifica passa da una pull request approvata da un verificatore. Le attività non concluse proseguono nello sprint successivo.
- *Retrospettiva.* All'inizio dello sprint successivo il gruppo discute difficoltà e rischi occorsi, confronta preventivo e consuntivo e decide le azioni di miglioramento. Ogni componente registra le ore produttive prima della retrospettiva (D77).
- *Rotazione.* I ruoli ruotano a ogni sprint, in base alle disponibilità e al lavoro da fare. Uno stesso ruolo può avere più componenti, e due componenti possono scambiarsi il ruolo a metà sprint (per esempio D72).

Il progetto ha due revisioni di avanzamento, che sono le #g("milestone", "milestone") principali:
- #g("rtb", "RTB") (Requirements and Technology Baseline): #g("analisi-dei-requisiti", "Analisi dei Requisiti") concordata con il proponente e #g("poc", "PoC") che dimostra la fattibilità delle tecnologie scelte. Il gruppo punta a presentarsi il 2027-01-18;
- #g("pb", "PB") (Product Baseline): Specifica Tecnica e prodotto che il proponente valuta come #g("mvp", "MVP"). Il gruppo punta a presentare l'MVP il 2027-03-08 e la PB il 2027-03-19, con consegna finale entro il 2027-03-23 (@calendario, @pianificazione-pb).

Ogni revisione ha due parti. Nella prima il Prof. Riccardo Cardin valuta i documenti «a semaforo»: Analisi dei Requisiti e PoC per la RTB, Specifica Tecnica per la PB. Se il semaforo è rosso servono correzioni. Con il semaforo verde il gruppo passa alla seconda parte, la presentazione al Prof. Tullio Vardanega. Per la PB, tra le due parti il gruppo presenta il prodotto al proponente, che lo valuta come MVP.

L'accesso alle revisioni è «a sportello»: il gruppo si candida quando è pronto. Per questo le date delle revisioni sono obiettivi del gruppo, non date fissate (Regolamento del progetto didattico).

Le milestone intermedie sono nel calendario (@calendario).

= Risorse e ruoli

Il gruppo è composto da sette componenti. Il Regolamento del progetto didattico prevede sei ruoli: responsabile, #g("amministratore", "amministratore"), #g("analista", "analista"), #g("progettista", "progettista"), 
#g("programmatore", "programmatore") e #g("verificatore", "verificatore"). Ognuno ricopre un solo ruolo alla volta e i ruoli ruotano a ogni sprint secondo le Norme di Progetto, così che ogni componente li ricopra tutti (Regolamento del progetto didattico).

#let compiti = (
  responsabile: [Coordina il gruppo e le sue attività, elabora piani e scadenze, rappresenta il gruppo verso proponente e #g("committente", "committente") e approva il rilascio dei prodotti.],
  amministratore: [Assicura l'efficienza di procedure, strumenti e tecnologie del modo di lavorare del gruppo (#g("repository", "repository"), automazioni, sito) e ne descrive l'uso nelle Norme di Progetto.],
  analista: [Svolge l'analisi dei requisiti: studia il problema e il dominio e ne ricava i requisiti del prodotto.],
  progettista: [Svolge la progettazione: definisce l'architettura del prodotto a partire dai requisiti.],
  programmatore: [Svolge la codifica: realizza il prodotto secondo la progettazione, con il codice e i test.],
  verificatore: [Svolge la verifica: controlla che documenti e codice rispettino le Norme di Progetto e i requisiti.],
)

#tabella(
  (auto, 1fr, auto),
  ("Ruolo", "Compiti", "Costo orario"),
  ..ruoli.map(r => (r.nome, align(left, compiti.at(r.id)), [#r.tariffa €/h])).flatten(),
)

Le ore preventivate e rendicontate sono ore produttive: ore di lavoro su un'attività del progetto, svolte nel ruolo assegnato nello sprint e registrate sul sito (@sprint-sez). Per regolamento ogni 
componente ne dedica tra 80 e 95, contate solo dopo l'aggiudicazione del 2026-11-03; il gruppo ne ha dichiarate 93 a testa. Lo studio individuale su strumenti e metodi non è ora produttiva (Norme di Progetto; dispensa «Gestione di progetto»).

La ripartizione delle ore tra ruoli e componenti del preventivo iniziale è un obiettivo verso cui tendere, non un vincolo: il responsabile la rivede a ogni sprint in base al consuntivo. Il costo totale accettato 
all'aggiudicazione, #euro(preventivo-costo), è invece un limite che non si può superare: se il costo sostenuto si avvicina a quel limite, il gruppo rinegozia al ribasso i requisiti con il proponente (Regolamento del progetto didattico).

= Analisi dei rischi

// TODO: rivedere a ogni sprint (rischi nuovi, probabilità e impatto aggiornati)

I rischi sono divisi in tre categorie, ognuna con la sua sigla:

#let categorie = (
  (sigla: "RT", nome: "Rischi tecnologici", descrizione: [legati alle tecnologie e ai servizi usati dal prodotto]),
  (sigla: "RO", nome: "Rischi organizzativi", descrizione: [legati alla pianificazione, al modo di lavorare del gruppo e al rapporto con il proponente]),
  (sigla: "RP", nome: "Rischi personali", descrizione: [legati alla disponibilità dei componenti del gruppo e ai rapporti tra loro]),
)

#for c in categorie [
  - *#c.sigla* - #c.nome: #c.descrizione.
]

Per ogni rischio si indicano:
- *probabilità*: quanto è probabile che il rischio si verifichi (Bassa, Media, Alta);
- *impatto*: quanto pesa su tempi e costi se si verifica (Basso: ritardo recuperabile nello sprint; Medio: ritardo di uno sprint o più ore del previsto; Alto: mette a rischio una milestone o il budget);
- *mitigazione*: cosa fa il gruppo per evitarlo o ridurlo;
- *contingenza*: cosa fa il gruppo se il rischio si verifica;
- *indicatore*: che cosa il gruppo osserva per accorgersi che il rischio si sta verificando e per valutare se la mitigazione funziona. Le soglie degli indicatori sono nel #g("piano-di-qualifica", "Piano di Qualifica") (#issue(133)).

#let rischi = (
  (
    codice: "RT1", nome: "Tecnologie nuove per il gruppo",
    descrizione: [Il capitolato propone tecnologie sconosciute alla maggior parte del gruppo, in particolare quelle legate alla cache semantica: LiteLLM, i #g("modelli-di-embedding", "modelli di embedding"), 
    i #g("vector-store", "vector store") e #g("redis", "Redis"). Il tempo per impararle potrebbe rallentare progettazione e sviluppo.],
    probabilita: "Alta", impatto: "Medio",
    mitigazione: [Studio delle tecnologie fin dalle prime settimane (che non è ora produttiva), condivisione delle conoscenze nel gruppo e confronto con il proponente in caso di dubbi.],
    contingenza: [Il responsabile sposta allo sprint successivo le attività che dipendono dalla tecnologia e il gruppo chiede a Var Group un incontro di formazione o un esempio di riferimento.],
    indicatore: [Attività sulle tecnologie chiuse oltre la scadenza e domande sulle tecnologie ancora aperte a fine sprint (consuntivo e retrospettiva di sprint).],
  ),
  (
    codice: "RT2", nome: "Dipendenza da servizi esterni",
    descrizione: [Sviluppo e test dipendono da servizi che il gruppo non controlla: le chiavi fornite da Var Group per i modelli e per l'embedding, #g("aws-bedrock", "AWS Bedrock") e l'eventuale 
    #g("classificatore", "classificatore") esterno #g("jev", "Jev"). Un ritardo nel rilascio delle chiavi, un servizio non disponibile o un limite di utilizzo potrebbero bloccare il lavoro.],
    probabilita: "Media", impatto: "Alto",
    mitigazione: [Il gruppo chiede le chiavi con anticipo rispetto alle attività che le usano e tiene sotto controllo il consumo dei servizi.],
    contingenza: [Il responsabile segnala subito il problema al proponente. Nel frattempo il gruppo prosegue con risposte simulate o con modelli #g("open-source", "open source") in locale.],
    indicatore: [Richieste di chiavi o accessi senza risposta, errori o limiti di utilizzo dei servizi durante i test.],
  ),
  (
    codice: "RO1", nome: "Stima errata delle risorse",
    descrizione: [La ripartizione delle ore tra i ruoli e nel tempo potrebbe rivelarsi errata, per l'inesperienza del gruppo nella pianificazione di progetti di queste dimensioni, rischiando di restare con poche ore per alcune attività.],
    probabilita: "Alta", impatto: "Alto",
    mitigazione: [Il responsabile confronta a ogni sprint le ore svolte con quelle preventivate (@sprint-sez). Gli scostamenti si discutono nella riunione successiva, per ridistribuire le attività o recuperare il ritardo nello sprint successivo.],
    contingenza: [Il responsabile ridistribuisce le ore tra ruoli e sprint e aggiorna il preventivo a finire. Se il budget complessivo è a rischio, il gruppo concorda con il proponente quali requisiti desiderabili e opzionali rimandare.],
    indicatore: [Scostamento tra ore preventivate e ore registrate nel consuntivo di sprint, per ruolo e per componente (pagina `/ore`).],
  ),
  (
    codice: "RO2", nome: "Incomprensione dei requisiti",
    descrizione: [Se l'analisi non è abbastanza approfondita o il confronto con il proponente è insufficiente, i requisiti possono risultare incompleti o sbagliati e correggerli più avanti costa molto.],
    probabilita: "Media", impatto: "Alto",
    mitigazione: [Analisi dei requisiti attenta, raccogliendo le domande in anticipo su un documento condiviso per chiarirle con Var Group negli incontri periodici. Ogni requisito riporta la sua fonte e il gruppo sottopone i requisiti al proponente per la #g("validazione", "validazione").],
    contingenza: [Gli analisti correggono i requisiti con una nuova issue appena il proponente segnala l'errore. Il responsabile valuta l'impatto sulle attività e sulle ore già pianificate.],
    indicatore: [Requisiti segnalati dal verificatore o da Var Group come errati, ambigui o senza fonte; domande sui requisiti ancora aperte a fine sprint.],
  ),
  (
    codice: "RO3", nome: "Requisiti che cambiano",
    descrizione: [Il proponente potrebbe cambiare o precisare le richieste durante il progetto. Per esempio, le funzioni della dashboard FinOps richieste dal capitolato (budget, avvisi, previsione della spesa) 
    sono ancora da confermare con Var Group.],
    probabilita: "Media", impatto: "Medio",
    mitigazione: [Il gruppo porta le domande aperte agli incontri periodici con il proponente. Ogni modifica ai requisiti passa da un verbale esterno o da una riunione con il proponente, e da una nuova issue.],
    contingenza: [Il responsabile stima le ore della modifica. Se non rientra nel budget, il gruppo concorda con il proponente cosa rimandare o rendere opzionale.],
    indicatore: [Modifiche ai requisiti richieste da Var Group dopo la loro stesura (verbali esterni, stand-up) e issue sui requisiti non previste nello sprint.],
  ),
  (
    codice: "RO4", nome: "Coordinamento insufficiente nel lavoro in parallelo",
    descrizione: [Più componenti lavorano in parallelo sugli stessi documenti e sulle stesse parti del prodotto. Senza coordinamento si rischiano lavoro doppio, conflitti tra branch e incoerenze, per esempio due 
    analisti che usano lo stesso codice per requisiti diversi.],
    probabilita: "Media", impatto: "Medio",
    mitigazione: [Il lavoro si divide per area, ogni attività ha la sua issue con un assegnatario e il gruppo segue le procedure delle Norme di Progetto. Chi introduce un codice nuovo lo comunica prima agli altri.],
    contingenza: [Chi nota il problema lo segnala al gruppo. Gli assegnatari coinvolti concordano la correzione e la svolgono con una nuova issue.],
    indicatore: [Conflitti tra branch, codici di requisiti o #g("use-case", "casi d'uso") duplicati e correzioni di coordinamento richieste dal verificatore.],
  ),
  (
    codice: "RO5", nome: "Rotazione dei ruoli e verifica indipendente",
    descrizione: [Il regolamento chiede che ogni componente ricopra tutti i ruoli per un tempo congruo e che ogni attività abbia una verifica indipendente. Con la rotazione ogni due settimane, un componente potrebbe ricoprire un ruolo nella 
    fase in cui quel ruolo ha poco lavoro, oppure verificare un lavoro a cui ha partecipato.],
    probabilita: "Media", impatto: "Medio",
    mitigazione: [I ruoli ruotano secondo le regole delle Norme di Progetto. Il responsabile controlla a ogni sprint le ore per componente e ruolo rispetto al preventivo. Il verificatore non verifica il proprio lavoro 
    e non apre pull request nello sprint in cui verifica.],
    contingenza: [Il responsabile assegna il ruolo mancante al componente negli sprint in cui quel ruolo ha più lavoro. Se una verifica non è indipendente, la ripete un altro componente.],
    indicatore: [Verifiche svolte da chi ha partecipato al lavoro e ore per ruolo e componente lontane dal preventivo (pagina `/ore`).],
  ),
  (
    codice: "RO6", nome: "Difficoltà di comunicazione con il proponente",
    descrizione: [Le risposte del proponente potrebbero arrivare in ritardo e gli incontri, fissati in orari concordati con l'azienda, potrebbero cadere in momenti in cui non tutti riescono a partecipare. Domande senza risposta e componenti assenti agli incontri rallentano l'analisi e le decisioni.],
    probabilita: "Media", impatto: "Medio",
    mitigazione: [Il gruppo raccoglie le domande in anticipo in un documento condiviso e usa il canale #g("microsoft-teams", "Microsoft Teams") concordato con Var Group per le comunicazioni rapide. Chi partecipa a un incontro ne riporta l'esito agli assenti.],
    contingenza: [Se una risposta tarda, il responsabile sollecita il proponente. Nel frattempo il gruppo prosegue sulle parti che non dipendono dalla risposta e segna come da confermare i requisiti coinvolti.],
    indicatore: [Domande a Var Group ancora senza risposta dopo lo stand-up successivo e componenti assenti agli incontri.],
  ),
  (
    codice: "RP1", nome: "Esami e sessione",
    descrizione: [Durante la sessione invernale, dal 2027-01-18 al 2027-02-19, e nelle settimane prima degli appelli i componenti hanno meno tempo per il progetto. La sessione inizia lo stesso giorno fissato come obiettivo per la RTB.],
    probabilita: "Alta", impatto: "Medio",
    mitigazione: [Le milestone critiche (Analisi dei Requisiti e PoC) cadono prima della sessione. Ogni componente comunica in anticipo i propri appelli e il preventivo dello sprint tiene conto della disponibilità ridotta.],
    contingenza: [Il responsabile ridistribuisce le attività tra i componenti disponibili e sposta agli sprint successivi quelle non urgenti.],
    indicatore: [Appelli comunicati dai componenti per lo sprint e calo delle ore registrate rispetto al preventivo dello sprint.],
  ),
  (
    codice: "RP2", nome: "Impegni personali e lavorativi",
    descrizione: [Alcuni componenti sono studenti lavoratori e tutti hanno impegni personali: trovare orari adatti a tutto il gruppo e al proponente è difficile, quindi a riunioni e incontri potrebbe mancare qualcuno.],
    probabilita: "Alta", impatto: "Basso",
    mitigazione: [Chi prevede un'assenza la comunica in anticipo. Gli appunti degli incontri si condividono con tutto il gruppo. Ogni attività ha un'issue con assegnatario e stato aggiornato, così un altro componente può subentrare.],
    contingenza: [Il responsabile riassegna le attività bloccate e aggiorna il preventivo dello sprint.],
    indicatore: [Assenze alla riunione del martedì e issue chiuse dopo la scadenza (consuntivo di sprint).],
  ),
  (
    codice: "RP3", nome: "Periodo natalizio",
    descrizione: [Nel periodo natalizio, dal 2026-12-24 al 2027-01-01, la disponibilità dei componenti si riduce. Il periodo cade negli sprint 4 e 5, tra la validazione dell'Analisi dei Requisiti (2026-12-18) e il PoC (2027-01-12).],
    probabilita: "Alta", impatto: "Medio",
    mitigazione: [La validazione dell'Analisi dei Requisiti è fissata prima del periodo. Ogni componente comunica in anticipo i giorni in cui non è disponibile e il preventivo degli sprint 4 e 5 tiene conto della disponibilità ridotta.],
    contingenza: [Il responsabile ridistribuisce le attività tra i componenti disponibili e sposta agli sprint successivi quelle non urgenti, dando la precedenza a quelle necessarie per il PoC.],
    indicatore: [Giorni di indisponibilità comunicati per il periodo natalizio e ore previste per gli sprint 4 e 5 non coperte.],
  ),
  (
    codice: "RP4", nome: "Rapporti tra i componenti",
    descrizione: [I componenti lavorano a distanza e in fasce orarie diverse (RP2). Disaccordi non risolti, incomprensioni nei messaggi o carichi di lavoro percepiti come ingiusti possono rallentare decisioni e verifiche e ridurre l'impegno.],
    probabilita: "Bassa", impatto: "Medio",
    mitigazione: [Le decisioni si prendono nella riunione del martedì e si scrivono a verbale con la loro motivazione. I ruoli ruotano a ogni sprint e le ore sono pubbliche sul sito, così il carico di ognuno è visibile a tutti. Chi non è d'accordo lo dice nella riunione e nelle verifiche motiva ogni richiesta di modifica.],
    contingenza: [Il responsabile porta il tema alla riunione successiva e il gruppo decide. Se serve, ridistribuisce le attività.],
    indicatore: [Disaccordi non risolti dopo la riunione del martedì, richieste di verifica o risposte lasciate senza risposta oltre la scadenza dell'issue e componenti che non partecipano agli incontri.],
  ),
)

== Riepilogo

#tabella(
  (auto, 1fr, auto, auto),
  ("Codice", "Rischio", "Probabilità", "Impatto"),
  ..rischi.map(r => (r.codice, r.nome, r.probabilita, r.impatto)).flatten(),
)

#for c in categorie [
  == #c.nome
  #for r in rischi.filter(r => r.codice.starts-with(c.sigla)) {
    scheda-rischio(r)
  }
]

= Calendario <calendario>

Il gruppo lavora a sprint di due settimane, dal martedì al lunedì di due settimane dopo, con le date della pagina `/ore` del sito. La tabella riporta per ogni sprint le milestone e i periodi di disponibilità ridotta. La consegna finale è prevista entro il 2027-03-23 (Dichiarazione degli impegni).


#tabella(
  (auto, auto, auto, 1fr),
  ("Sprint", "Inizio", "Fine", "Milestone e note"),
  [S1], [2026-11-03], [2026-11-16], [],
  [S2], [2026-11-17], [2026-11-30], [2026-11-30: base di analisi e conoscenza delle tecnologie],
  [S3], [2026-12-01], [2026-12-14], [Stesura dell'Analisi dei Requisiti per area, completata nello sprint 4],
  [S4], [2026-12-15], [2026-12-28], [2026-12-18: chiusura della stesura dell'Analisi dei Requisiti (prima era il 2026-12-15); 2026-12-23: invio a Var Group per la validazione asincrona; avvio del PoC; dal 2026-12-24 periodo natalizio e chiusura di Var Group fino al 2027-01-07],
  [S5], [2026-12-29], [2027-01-11], [fino al 2027-01-01 periodo natalizio],
  [S6], [2027-01-12], [2027-01-25], [2027-01-12: PoC; 2027-01-18: RTB (obiettivo); dal 2027-01-18 sessione d'esame; avvio progettazione PB],
  [S7], [2027-01-26], [2027-02-08], [sessione d'esame; 2027-02-08: prima stesura della Specifica Tecnica; sviluppo cache semantica (@pianificazione-pb)],
  [S8], [2027-02-09], [2027-02-22], [sessione d'esame fino al 2027-02-19; sviluppo dashboard FinOps (@pianificazione-pb)],
  [S9], [2027-02-23], [2027-03-08], [2027-03-08: MVP e Specifica Tecnica completa per Var Group; chiusura requisiti obbligatori (@pianificazione-pb)],
  [S10], [2027-03-09], [2027-03-22], [2027-03-19: PB (obiettivo); correzioni post-MVP e copertura test ≥ 70%; consegna finale entro il 2027-03-23],
)

Milestone fino alla RTB dal verbale interno del 2026-11-17; milestone dopo la RTB (MVP e PB) proposte nella #issue(205) (riunione interna del 2026-12-15); periodi di rallentamento dalla Dichiarazione degli impegni.

= Pianificazione della RTB <pianificazione-rtb>

Per la RTB servono l'Analisi dei Requisiti, concordata con il proponente, e il PoC (@poc). Le date principali sono nel calendario (@calendario).

== Analisi dei Requisiti

L'Analisi dei Requisiti stabilisce che cosa deve fare il prodotto, in accordo con il proponente: individua gli #g("attore", "attori"), i #g("business-requirements", "business requirements"), i casi d'uso e specifica i requisiti, ciascuno con la propria fonte e i riferimenti per il #g("tracciamento", "tracciamento"). Su questa analisi si baseranno la progettazione e la verifica del prodotto. Le regole per scriverla sono nelle Norme di Progetto (#issue(113)).

Il gruppo la redige con queste attività:
+ raccolta delle informazioni dal capitolato e dagli incontri con Var Group (verbali esterni, sessione di #g("design-thinking", "design thinking") del 2026-11-18, stand-up settimanali);
+ definizione degli attori e dei business requirements, ognuno con la sua fonte;
+ individuazione dei casi d'uso per area del prodotto, con i diagrammi #g("uml", "UML")\;
+ specifica dei #g("requisiti-funzionali", "requisiti funzionali"), #g("requisiti-non-funzionali", "non funzionali") e di vincolo, con codice, priorità, fonte e casi d'uso di origine;
+ tracciamento e controllo di coerenza;
+ verifica interna;
+ una sola validazione finale con Var Group.

Il capitolato chiedeva di sviluppare i requisiti con lo #g("user-story-mapping", "User Story Mapping"). Analizzata questa richiesta con Var Group, che ha risposto che le ripetizioni tra user story e casi d'uso non servono (2026-12-04), il gruppo ha deciso che bastano casi d'uso e requisiti e non scrive user story (riunione interna del 2026-12-09, D60). La prima stesura (#issue(123)) le conteneva e va corretta.

Gli analisti si dividono il lavoro per area del prodotto, cache semantica e dashboard FinOps (riunione interna del 2026-11-24, D29). Con la rotazione dei ruoli del 2026-12-01 proseguono l'analisi gli analisti dello sprint 3: Chiara Protopapa, Jacopo De Donà, Riccardo Peresson e Paolo Prevedello Ramirez. Ognuno scrive un blocco: impostazione generale e flusso della richiesta (#issue(140)), caching semantico (#issue(141)), salvataggio in cache e classificatore (#issue(142)), dashboard FinOps (#issue(143)). Prima si fissano il #g("template", "template") dei documenti (#issue(144)) e la struttura modulare dell'Analisi dei Requisiti (#issue(145)).

#tabella(
  (auto, auto, 1fr, auto),
  ("Sprint", "Periodo", "Attività", "Ore da analista"),
  [S2], [2026-11-17 → 2026-11-30], [Design thinking, prima stesura dei requisiti nel documento condiviso, domande allo stand-up del 2026-11-27, prima stesura in #g("typst", "Typst") (#issue(123), 2026-12-01)], [11 (svolte)],
  [S3], [2026-12-01 → 2026-12-14], [Correzioni della prima stesura (#issue(123)), struttura modulare, attori, casi d'uso e requisiti per area], [27 (svolte)],
  [S4], [2026-12-15 → 2026-12-28], [Chiusura della stesura il 2026-12-18, scenari di errore, verifica, analisi d'insieme e invio a Var Group il 2026-12-23], [da stimare],
)

Milestone e avvio dell'analisi dopo il design thinking: verbale interno del 2026-11-17.

Alla fine dello sprint 3 la stesura non era completa. Il gruppo ha spostato la chiusura al 2026-12-18 (D80). Nello sprint 4 lavorano all'analisi Matteo Marcon, Riccardo Peresson fino al 2026-12-18 e poi Jacopo De Donà. La validazione, prevista il 2026-12-18, diventa asincrona: il gruppo invia il documento a Var Group entro il 2026-12-23. Le correzioni non concluse entro lo sprint 4 passano allo sprint 5, insieme alle attività per il PoC.

= Pianificazione della PB e dell'MVP <pianificazione-pb>

Il gruppo fissa le milestone dopo la RTB. Le date proposte sono coerenti con la consegna finale del 2027-03-23 (Dichiarazione degli impegni) e restano provvisorie fino alla conferma del gruppo dopo il riscontro definitivo di Var Group, il cui stand-up riprende il 2027-01-08.

Per la PB il Prof. Riccardo Cardin valuta la Specifica Tecnica «a semaforo»; il gruppo presenta il prodotto a Var Group, che lo valuta come MVP con i test di accettazione; con il semaforo verde il gruppo presenta il lavoro al Prof. Tullio Vardanega. Gli 11 giorni tra MVP (2027-03-08) e PB (2027-03-19) coprono le correzioni dopo la valutazione del proponente e lasciano quattro giorni di margine prima del 2027-03-23.

== Milestone dopo la RTB

#tabella(
  (auto, 1.3fr, 2.2fr),
  ("Data", "Milestone", "Criterio di uscita"),
  [2027-02-08], [Prima stesura della Specifica Tecnica], [Architettura della cache semantica e della dashboard FinOps definita alla fine dello sprint 7, durante la sessione d'esame.],
  [2027-03-08], [MVP], [Prodotto completo per tutti i requisiti obbligatori, test di accettazione pronti e Specifica Tecnica completa per la valutazione di Var Group.],
  [2027-03-19], [PB (obiettivo)], [Correzioni post-MVP concluse, copertura dei test almeno al 70% (capitolato), documentazione verificata e candidatura pronta entro il 2027-03-23.],
)

== Assegnazione dei requisiti agli sprint

Il gruppo applica le priorità dell'Analisi dei Requisiti: realizza prima i requisiti obbligatori (inclusi nell'MVP entro lo sprint 9), poi gli eventuali requisiti desiderabili e infine quelli opzionali, se il tempo e il budget residuo lo consentono.

La tabella assegna provvisoriamente agli sprint dal 6 al 10 le sole aree di lavoro, in attesa dello stand-up con Var Group del 2027-01-08 sui punti ancora aperti dell'Analisi dei Requisiti (v0.8.1 su `main`, dopo la #issue(187)). Dopo tale confronto il gruppo completerà la tabella con l'elenco integrale dei codici e delle priorità definitive.

#tabella(
  (auto, auto, 1.5fr, 1.9fr),
  ("Sprint", "Periodo", "Obiettivi principali", "Requisiti assegnati"),
  [S6], [2027-01-12 → 2027-01-25], [Consegna del PoC (2027-01-12), presentazione alla RTB (2027-01-18), eventuali correzioni e avvio della progettazione della PB (inizio sessione d'esame il 2027-01-18).], [Vincoli architetturali e di qualità del PoC.],
  [S7], [2027-01-26 → 2027-02-08], [Sessione d'esame (RP1). Prima stesura della Specifica Tecnica e sviluppo del nucleo della cache semantica.], [Cache semantica (requisiti obbligatori e vincoli).],
  [S8], [2027-02-09 → 2027-02-22], [Sessione d'esame fino al 2027-02-19. Sviluppo della dashboard FinOps, dei budget e degli avvisi; avvio dei test di unità e integrazione.], [Dashboard FinOps (requisiti obbligatori e vincoli).],
  [S9], [2027-02-23 → 2027-03-08], [Piena disponibilità dopo la sessione. Chiusura dei requisiti obbligatori, test di sistema e di accettazione, Specifica Tecnica completa e MVP (2027-03-08).], [Requisiti obbligatori rimasti (funzionali, non funzionali e vincoli); avvio dei desiderabili solo a obbligatori conclusi.],
  [S10], [2027-03-09 → 2027-03-22], [Correzioni post-MVP con Var Group, copertura dei test almeno al 70% (capitolato), verifica finale e candidatura alla PB (2027-03-19, entro il 2027-03-23).], [Correzioni sui requisiti obbligatori emerse dai test di accettazione; eventuali requisiti desiderabili e opzionali residui solo se restano ore e budget.],
)

== PoC <poc>

Il PoC scade il 2027-01-12 e serve alla presentazione della RTB, fissata come obiettivo al 2027-01-18 (@calendario). Il gruppo avvia la preparazione nello sprint 4, in parallelo alla chiusura dell'Analisi dei Requisiti, e svolge realizzazione, misure e rilascio nello sprint 5, prima della sessione d'esame.

=== Che cosa deve dimostrare il PoC e con quali misure

Il PoC dimostra che le tecnologie scelte reggono l'estensione di LiteLLM prevista dal capitolato e dai vincoli dell'Analisi dei Requisiti. Il gruppo verifica sei punti:

- *Estensione di LiteLLM senza reimplementazione (RV2, DE26):* il prototipo estende un fork di LiteLLM 1.91.2, confermato come base dal verbale esterno del 2026-12-18 (DE26), con il codice del gruppo isolato in una cartella dedicata e un solo punto di aggancio in LiteLLM, senza riscrivere il proxy e senza middleware esterni.
- *Funzionamento della cache semantica (RV1, RV3, RV4, RV10, RF2, RF3, RF6, DE16–DE21 del verbale esterno del 2026-12-11):* il prototipo calcola gli embedding tramite AWS Bedrock in una region europea, confronta le domande con librerie open source consolidate e un vector store e restituisce in chiaro le risposte equivalenti in una sola cache condivisa fra utenti e modelli. Applica un controllo sul contenuto delle risposte (DE17), non salva ciò che è riservato o ha risposta variabile (DE20, RF25, RF38, RF78, RF83), conserva il testo delle richieste per contare gli hit errati (DE21) e prevede la cancellazione manuale delle voci errate (DE19).
- *Conversazioni multiturno (RF16–RF20, DE7 del verbale esterno del 2026-11-18, D95 del verbale interno del 2026-12-15):* il prototipo gestisce anche le conversazioni a più turni, compreso il primo messaggio. Esclude il system prompt dal testo cercato e salvato, costruisce una rappresentazione autonoma dell'ultima domanda con il contesto dei turni precedenti (al più N turni, N configurabile con valore iniziale 10) e dà più peso all'ultima domanda. La richiesta a turno singolo è un caso del multiturno con storico vuoto. Il riuso del ragionamento di una singola chiamata al modello è facoltativo (D95).
- *Gestione degli errori (RF36, RF79, D28 del verbale interno del 2026-11-24, DE18, DE28 del verbale esterno del 2026-12-18):* se il modello di generazione o il classificatore fallisce o non risponde, la risposta non viene salvata in cache; se fallisce un servizio coinvolto nel caching, il sistema ignora la cache semantica e non ritenta (DE28). Per la chiamata al modello di generazione, nella revisione via email del capitolo 9 Var Group ha chiesto di evitare nuovi tentativi anche in caso di timeout, modificando DE18: il punto resta da formalizzare a verbale.
- *Modello di embedding (RV4, DE23 del verbale esterno del 2026-12-11):* il gruppo ha confrontato i modelli di embedding disponibili e propone per il PoC Cohere Embed Multilingual v3 (`cohere.embed-multilingual-v3`) su AWS Bedrock in eu-central-1 (Francoforte), a 1024 dimensioni. Come ripiego locale, senza chiavi AWS, propone Snowflake Arctic Embed L v2.0 servito da Ollama (`ollama/snowflake-arctic-embed2`), anch'esso a 1024 dimensioni. La scelta scritta chiude la #issue(193).
- *Visualizzazione dei dati e fattibilità della dashboard FinOps (RF8, RF32–RF34, RV5–RV8, RV14, D54 del verbale interno del 2026-12-09):* il prototipo registra nei log tipo di hit, punteggio, token risparmiati, motivo del miss e tempo massimo e mostra una prima pagina con hit e miss, punteggio, token risparmiati ed extra-latenza. Il gruppo verifica inoltre i limiti della dashboard integrata di LiteLLM rispetto al budget (RV5 confermato dal verbale interno del 2026-12-23; resta aperto solo RV8).

Il gruppo documenta le scelte architetturali con Architecture Decision Records (ADR), tiene il codice originale in un repository Git con licenza open source (RV9, RV11, RV12) e separa i test deterministici dalla valutazione probabilistica della cache semantica (RV13). I criteri di fine del PoC restano tracciati nella Definition of Done della #issue(183). La copertura di almeno il 70% richiesta dal capitolato vale per il prodotto finale.

Il gruppo valuta il PoC con le misure seguenti.

#tabella(
  (1.5fr, 2.3fr, 1.2fr),
  ("Misura", "Che cosa rileva il gruppo", "Riferimento"),
  [Extra-latenza della cache], [Solo tempo aggiunto dal codice del gruppo (embedding, ricerca vettoriale, controllo sul contenuto e salvataggio), misurato al 90° percentile nel punto del proxy ed escluso il tempo delle guardrail, anche per le chat a più turni. Limite vincolante: meno di 0,5 s.], [DE22, DE29, RNF1],
  [Accuratezza degli hit], [Su un dataset di 100–200 unità, con chat fino a cinque domande, generato o reperito online: confronto da cache vuota tra cache esatta, di base e nostra (hit corretti, hit errati e mancati hit). Soglia indicativa non vincolante: almeno l'80% di hit corretti.], [D94 (verbale interno del 2026-12-15), DE30, RNF2, RNF7],
  [Conversazioni multiturno], [Su un dataset di chat di più turni (fino a cinque domande, DE30), comprese le coppie `contesto_diverso`: hit corretti e mancati hit sulle domande che dipendono dal contesto precedente. Il tempo di costruzione della rappresentazione rientra nell'extra-latenza.], [RF16–RF20, D95, DE7, DE30],
  [Controllo sul contenuto e privacy], [Quota di risposte riservate o variabili intercettate dal classificatore prima del salvataggio in cache; verifica che, se il classificatore non risponde, la voce non venga salvata.], [DE17, DE20, RF25, RF38, RF78, RF83],
  [Modello di embedding scelto], [Conferma della scelta già scritta nella #issue(193): accuratezza degli hit e latenza di calcolo dell'embedding sul dataset del PoC.], [DE23, RV4],
  [Dati nei log e risparmio stimato], [Tipo di hit, punteggio, token risparmiati, motivo del miss e tempo massimo, riportati nella pagina iniziale dei dati. Riduzione stimata indicativa sui listini Claude Enterprise (Layer 1) e AWS Bedrock Europa (Layer 2, da confermare).], [RF8, RF32–RF34, RV7, RV8],
  [Limiti nativi di LiteLLM], [Esito della verifica su fork 1.91.2, budget, avvisi, blocchi, log e adeguatezza della dashboard integrata; limiti aperti scritti nel rapporto.], [RV2, RV5, RV6, RV14],
  [Test deterministici], [Esito dei test su errore o timeout del modello (RF79), servizi di caching e classificatore in errore senza salvataggio e senza retry (DE28), privacy e controllo lingua/soglia (RF6), separati dalla valutazione probabilistica.], [D28, DE18–DE20, RV13],
)

=== Pianificazione all'indietro dal 2027-01-12

La pianificazione parte dalla scadenza del PoC (2027-01-12) e risale fino all'inizio dello sprint 4 (2026-12-15). Gli uffici di Var Group sono chiusi dal 2026-12-24 al 2027-01-07 e gli stand-up riprendono il 2027-01-08 (verbale esterno del 2026-12-18): le attività del gruppo non dipendono da risposte di Var Group prima di quella data. Le chiavi AWS sono arrivate su Teams il 2026-12-21, ma il gruppo sviluppa con modelli locali (RT2). UC16 e RF59 verranno aperte dopo la risposta di Var Group, presumibilmente nello sprint 6.

#tabella(
  (auto, 1fr, 1.2fr),
  ("Data", "Traguardo verso il PoC", "Sprint"),
  [2027-01-12], [Consegna della milestone PoC (dopo la chiusura delle issue 9 e 10 il 2027-01-11).], [S6 (inizio)],
  [2027-01-09 → 2027-01-11], [Esecuzione della versione definitiva della misura completa e rapporto (issue 9, scadenza 2027-01-11) e prova di tutte le parti insieme (issue 10, amministratore, scadenza 2027-01-11).], [S5 (fine)],
  [2027-01-08], [Visualizzazione iniziale dei dati (issue 8) e primo giro della misura completa (issue 9) pronti per lo stand-up con Var Group (issue dedicata per domande e demo, verbale esterno).], [S5],
  [2027-01-07], [Scadenza delle modifiche non bloccanti della PoC#3 (#issue(242)).], [S5],
  [2027-01-06], [Completamento delle issue 3 (cache condivisa) e 5 (contesto multiturno).], [S5],
  [2027-01-05], [Completamento della issue 6 (classificatore prima del salvataggio).], [S5],
  [2027-01-04], [Completamento delle issue 4 (controllo della lingua e scelta della soglia) e 7 (dati della cache nei log).], [S5],
  [2026-12-31], [Completamento della issue 2 (dataset per multiturno e classificatore) e del gate leggero (issue 11, amministratore); avvio delle issue 3, 5, 6 e 7 dopo il merge della struttura modulare (issue 1).], [S5],
  [2026-12-29 → 2026-12-30], [Chiusura delle issue aperte (#issue(195)/PoC#5, #issue(193), #issue(183), #issue(217) scaduta il 2026-12-28). Unione di PoC#5, poi issue 1 (scadenza 2026-12-30); avvio in parallelo delle issue 2 (scadenza 2026-12-31) e 4 (scadenza 2027-01-04).], [S5 (inizio)],
  [2026-12-30], [Unione di `develop` in `main` (versione 0.1.0), attività a parte dell'amministratore prima delle nuove issue.], [S5 (inizio)],
  [2026-12-28], [Fine dello sprint 4: fork, avvio locale, dataset (#issue(194)), confronto embedding (#issue(193)) e cache semantica di base (#issue(195)) lavorati; restano aperte le verifiche e il merge di PoC#5.], [S4 (fine)],
  [2026-12-23], [Dataset di prova pronto (#issue(194), A56).], [S4],
  [2026-12-18], [Fork del PoC scollegato e pulito (#issue(188), #issue(189)); avvio locale del PoC (#issue(192)).], [S4],
  [2026-12-15], [Inizio dello sprint 4 e avvio delle attività preparatorie del PoC.], [S4 (inizio)],
)

=== Attività degli sprint 4 e 5

Lo sprint 4 usa le issue già aperte per il PoC. Per lo sprint 5 il gruppo ha definito 11 nuove issue numerate provvisoriamente da `1` a `11`: l'amministratore le apre su GitHub con i rispettivi numeri e assegna i componenti secondo la rotazione dello sprint 5 (2 programmatori, 2 verificatori, 1 analista, 1 amministratore e 1 responsabile; 0 progettisti).

*Sprint 4 (2026-12-15 → 2026-12-28) — Preparazione e ambiente*

#tabella(
  (auto, 2.5fr, 1fr, 1fr, auto, auto),
  ("Issue", "Attività", "Dipendenze", "Ruolo", "Ore", "Scadenza"),
  [#issue(188)], [Repository del PoC: fork scollegato dall'originale (D85).], [Nessuna], [amministratore], [0,2], [2026-12-17],
  [#issue(189)], [Repository del PoC: pulizia dei file non necessari (D86).], [#issue(188)], [amministratore], [2], [2026-12-18],
  [#issue(192)], [Avvio in locale di proxy, database e dashboard del PoC (D87).], [#issue(189)], [programmatore], [1], [2026-12-18],
  [#issue(190)], [Gate e istruzioni per gli agenti nel repository del PoC (chiusa).], [#issue(189)], [programmatore], [2], [2026-12-28],
  [#issue(194)], [Dataset di conversazioni simulate (D88, DE30).], [#issue(192)], [programmatore], [3], [2026-12-23],
  [#issue(195)], [Cache semantica di base e prima misura (PoC#5, da verificare e unire).], [#issue(194)], [programmatore], [4], [2026-12-28],
  [#issue(193)], [Confronto dei modelli di embedding e scelta del modello (DE23, da chiudere con la scelta scritta).], [#issue(192)], [programmatore], [2], [2026-12-28],
  [*Totale*], [*Attività PoC nello sprint 4 (stime)*], [-], [-], [*14,2*], [-],
)

Dal consuntivo `ore-S4.csv`, sulle sole issue del PoC risultano registrate 12 ore isolate: 7 ore da programmatore (`#192`: 1 ora, `#193`: 2 ore, `#195`: 4 ore; nessuna registrazione da programmatore su `#190` e `#194`) e 5 ore da verificatore (`#188`, `#189` e `#192`: 2 ore; `#190` e `#194`: 3 ore). Le ore da amministratore su `#188`, `#189` e `#190` sono registrate insieme ad altre issue del repository `Documenti` e non sono scomponibili per singola issue. Restano da chiudere all'avvio dello sprint 5 le issue #issue(195) (PoC#5), #issue(193), #issue(183), #issue(217) (scaduta il 2026-12-28) e #issue(242) (scadenza 2027-01-07). 

*Sprint 5 (2026-12-29 → 2027-01-11) — Realizzazione, misure e rilascio*

Prima delle nuove issue (scadenza 2026-12-30), l'amministratore svolge come attività a parte l'unione di `develop` in `main` (versione 0.1.0). Vanno inoltre previste le attività ricorrenti (verbale del 2026-12-28, chiusura dello sprint 4 e apertura del 5 nel Piano di Progetto, diario di bordo, verbale esterno del 2027-01-08) e una issue per domande e demo dello stand-up del 2027-01-08. Le issue `1`–`11` riguardano il PoC:

#tabella(
  (auto, 2.5fr, 1fr, 1fr, auto, auto),
  ("ID", "Attività", "Dipendenze", "Ruolo", "Ore", "Finestra"),
  [1], [`chore(poc): struttura del codice nostro e immagine costruita dal fork` — Cartella separata per il codice del gruppo, un solo punto di aggancio in LiteLLM, immagine Docker dal codice del gruppo, glossario del dominio.], [PoC#5 (#issue(195))], [amministratore], [2], [2026-12-29 → 2026-12-30],
  [2], [`test(poc): dataset per multiturno e classificatore` — Conversazioni fino a 5 domande (DE30), coppie multiturno che devono dare hit, casi riservati e con risposta variabile.], [Nessuna], [verificatore], [2], [2026-12-29 → 2026-12-31],
  [3], [`feat(poc): cache condivisa fra utenti e modelli` — La parafrasi di un altro utente, con un altro modello, è un hit (RF2, RF3).], [1], [programmatore], [4], [2026-12-31 → 2027-01-06],
  [4], [`feat(poc): controllo della lingua e scelta della soglia` — «Strada A», soglia scelta sul dataset e decisione sulle domande che cambiano per una parola (RF6).], [PoC#5 (#issue(195))], [programmatore], [2], [2026-12-29 → 2027-01-04],
  [5], [`feat(poc): contesto multiturno` — Modulo che prepara il testo da confrontare, misurato sulle coppie `contesto_diverso` (RF16–RF20).], [1, 2], [programmatore], [4], [2026-12-31 → 2027-01-06],
  [6], [`feat(poc): classificatore prima del salvataggio` — Non si salva ciò che è riservato o ha risposta variabile; se il classificatore non risponde, non si salva (RF25, RF38, RF78, RF83).], [1, 2], [programmatore], [3], [2026-12-31 → 2027-01-05],
  [7], [`feat(poc): dati della cache nei log` — Tipo di hit, punteggio, token risparmiati, motivo del miss, tempo massimo (RF8, RF32–RF34).], [1], [programmatore], [2], [2026-12-31 → 2027-01-04],
  [8], [`feat(poc): visualizzazione iniziale dei dati` — Una pagina con hit e miss, punteggio, token risparmiati, extra-latenza.], [7], [programmatore], [4], [2027-01-05 → 2027-01-08],
  [9], [`test(poc): misura completa e rapporto` — Un comando, da cache vuota: cache esatta, di base e nostra; latenza al p90; dati grezzi; limiti scritti (primo giro entro il 2027-01-08, versione definitiva dopo).], [3–7], [programmatore], [3], [2027-01-05 → 2027-01-11],
  [10], [`chore(poc): prova di tutte le parti insieme` — Verifica del funzionamento con tutte le parti integrate (l'unione di `develop` in `main`, versione 0.1.0, è un'attività a parte dell'amministratore con scadenza 2026-12-30).], [9], [amministratore], [2], [2027-01-09 → 2027-01-11],
  [11], [`chore(poc): gate leggero` — Predisposizione del gate leggero nel repository del PoC.], [Nessuna], [amministratore], [2], [2026-12-29 → 2026-12-31],
  [*Totale*], [*Nuove issue PoC nello sprint 5 (stime dirette)*], [-], [-], [*30*], [-],
)

Nota di pianificazione: l'ordine operativo prevede di eseguire le issue 3, 5, 6 e 7 in parallelo, ma la ripartizione dello sprint 5 prevede 2 programmatori (per un totale di 13 ore su quelle quattro issue); senza derogare alla regola di un solo ruolo per persona, i due programmatori se le suddividono in due flussi (per esempio 3 e 5 da 8 ore, 6 e 7 da 5 ore). Sull'issue 2, assegnata a un verificatore, la verifica indipendente va affidata al secondo verificatore dello sprint (RO5).

Il PoC impegna quindi 19,2 ore nello sprint 4 (14,2 di stima più 5 di verifica registrate) e 30 ore di stima diretta nello sprint 5, così ripartite tra i ruoli. Il costo diretto complessivo è di 779 € sulle tariffe del progetto e non include le quote di gestione né le ore di verifica di sprint 5.

#tabella(
  (1.5fr, 1fr, 1fr, 1fr),
  ("Ruolo", "Ore sprint 4", "Ore sprint 5", "Totale PoC"),
  [Responsabile], [0], [0], [0],
  [Amministratore], [2,2], [6], [8,2],
  [Progettista], [0], [0], [0],
  [Programmatore], [12], [22], [34],
  [Verificatore], [5], [2], [7],
  [*Totale*], [*19,2*], [*30*], [*49,2*],
)

Applicando alle sole 11 issue dello sprint 5 la formula standard del preventivo (@sprint-sez), si aggiungono 3,5 ore di gestione dell'amministratore (11 × 0,3 = 3,3, arrotondato alla mezz'ora), 2 ore di gestione del responsabile e 18 ore di verifica (60% delle 30 ore stimate), portando il preventivo dello sprint 5 per il solo PoC a 53,5 ore e 880 € (escluse l'unione di `develop` in `main`, le issue aperte dallo sprint 4 e quelle documentali).

=== Rischi del PoC

I rischi del PoC derivano dal catalogo nella sezione «Analisi dei rischi». La tabella riporta l'impatto sul PoC e la risposta del gruppo, con attenzione prioritaria all'uso delle chiavi AWS, arrivate su Teams il 2026-12-21.

#tabella(
  (auto, 1.5fr, 1.7fr, 1.7fr),
  ("Codice", "Rischio per il PoC", "Mitigazione", "Contingenza"),
  [RT2], [Il budget delle chiavi AWS Bedrock (region europea), arrivate su Teams il 2026-12-21, è limitato e non va consumato per sviluppare. Limiti d'uso o quote possono bloccare la misura completa su Bedrock (issue 9), e Var Group è chiusa fino al 2027-01-07.], [Il gruppo sviluppa e testa le issue 3–8 con il modello locale Snowflake Arctic Embed L v2.0 su Ollama (stesse 1024 dimensioni di Cohere) e usa le chiavi AWS solo per le misure finali con Cohere (issue 9), stimando prima il numero di chiamate.], [Se le chiavi non funzionano o il budget non basta, il gruppo completa la misura sul modello locale, scrive a Var Group su Teams e riporta il limite aperto nel rapporto dell'issue 9.],
  [RT1], [Tecnologie nuove (LiteLLM 1.91.2, embedding, vector store) rallentano il PoC.], [La issue 1 isola il codice del gruppo in una cartella separata con un solo punto di aggancio in LiteLLM; il gruppo documenta le scelte negli ADR e nei limiti del rapporto.], [Il responsabile riduce la portata delle funzioni non bloccanti (a partire dalla pagina iniziale dei dati, issue 8) e chiede chiarimenti mirati allo stand-up del 2027-01-08.],
  [RP3], [Il periodo natalizio (fino al 2027-01-01) riduce la disponibilità all'avvio dello sprint 5.], [Ogni componente comunica in anticipo i giorni di assenza. Il gruppo anticipa l'unione di `develop` in `main` (2026-12-30), il merge di PoC#5 e l'issue 1 tra il 2026-12-29 e il 2026-12-30, e avvia in parallelo le issue 2 (scadenza 2026-12-31) e 4 (scadenza 2027-01-04).], [Il responsabile concentra le ore sulle issue critiche (1, 3, 5, 6 e 9) e rinvia dopo il 2027-01-12 le correzioni documentali non bloccanti.],
  [RO1], [Stima errata delle risorse (lo sprint 5 impegna 22 ore dirette di programmazione con 2 soli programmatori) o verifica compressa a fine sprint.], [Il gruppo chiude prima un giro della misura completa entro il 2027-01-08 e riserva dal 2027-01-09 al 2027-01-11 alla misura definitiva e alla prova di tutte le parti insieme (issue 9 e 10).], [Se le issue 3, 5 o 6 superano la stima, il gruppo semplifica la pagina dell'issue 8 e aggiorna il preventivo a finire a fine sprint.],
  [RO4], [Modifiche in parallelo sullo stesso file di LiteLLM generano conflitti tra le issue 3, 5, 6 e 7.], [La issue 1 separa il codice del gruppo in una cartella dedicata con un solo punto di aggancio in LiteLLM prima dell'avvio delle issue 3, 5, 6 e 7. Ogni issue ha un branch dedicato.], [Gli assegnatari non avviano le issue 3, 5, 6 e 7 finché la issue 1 non è unita; in caso di conflitto si coordinano subito con il responsabile.],
  [RO5], [L'issue 2 (`test(poc): dataset`) è assegnata al ruolo verificatore e il team dello sprint 5 ha 2 verificatori e 0 progettisti.], [Il verificatore che redige l'issue 2 non può verificare il proprio lavoro: la verifica indipendente spetta al secondo verificatore dello sprint 5.], [Se serve maggiore indipendenza o tempo di verifica, il responsabile riassegna la scrittura del dataset a un programmatore o all'analista.],
  [RP1], [La sessione d'esame inizia il 2027-01-18, obiettivo della RTB.], [Il gruppo chiude il PoC entro il 2027-01-12, lasciando sei giorni di margine prima della sessione e della presentazione RTB.], [Se un componente ha un appello a ridosso del 2027-01-12, il responsabile riassegna le issue 9 o 10 all'altro programmatore o a un membro disponibile.],
)

= Preventivo iniziale

Il preventivo presentato in candidatura prevede #num(preventivo-ore) ore produttive, 93 per componente, per un costo di #euro(preventivo-costo).

#tabella(
  (1fr, auto, auto, auto),
  ("Ruolo", "Ore", "Costo orario", "Costo"),
  ..ruoli.enumerate().map(((i, r)) => (
    r.nome, str(preventivo-ruolo(i)), [#r.tariffa €/h], euro(preventivo-ruolo(i) * r.tariffa),
  )).flatten(),
  [*Totale*], [*#num(preventivo-ore)*], [-], [*#euro(preventivo-costo)*],
)

Ore preventivate per componente e ruolo:

#tabella(
  (2.4fr,) + ruoli.map(_ => 1fr) + (1fr,),
  ("Componente",) + ruoli.map(r => r.sigla) + ("Totale",),
  ..membri.map(m => (m.nome, ..m.preventivo.map(str), [*#m.preventivo.sum()*])).flatten(),
)

= Sprint <sprint-sez>

Per ogni sprint si riportano i ruoli, l'obiettivo, le attività con la loro stima, i rischi attesi, il preventivo confrontato con le ore effettive, il consuntivo per componente, i rischi occorsi, il preventivo a finire e la retrospettiva. 
Le attività di ogni sprint sono le issue della bacheca del gruppo in #g("github-projects", "GitHub Projects"), filtrate per sprint.

Le ore sono quelle produttive registrate sul sito nella pagina `/ore`. Riunioni e stesura dei verbali non sono ore produttive: le riunioni sono escluse dalle Norme di Progetto, la stesura dei verbali su indicazione del 
committente nel diario di bordo del 2026-11-23. Ogni membro registra le proprie ore entro la fine dello sprint: per uno sprint in corso il consuntivo è parziale.

// Nome di un rischio a partire dal suo codice, per esempio "RT1"
#let nome-rischio(codice) = {
  let r = rischi.find(r => r.codice == codice)
  assert(r != none, message: "Rischio sconosciuto: " + codice)
  r.nome
}

#for s in sprint {
  let righe = ore-di(s)
  [
    == Sprint #s.numero (#s.inizio → #s.fine)

    *Stato:* #s.stato

    === Ruoli
    #tabella(
      (1fr, 1fr),
      ("Componente", "Ruolo"),
      ..membri.map(m => (m.nome, s.ruoli.at(m.login, default: "-"))).flatten(),
    )

    === Obiettivo
    #s.at("obiettivo", default: [Da definire all'inizio dello sprint.])

    === Attività
    #let attivita = s.at("attivita", default: ())
    #if attivita.len() == 0 [
      Da compilare.
    ] else [
      #tabella(
        (auto, 1fr, auto, auto),
        ("Issue", "Attività", "Stima (ore)", "Stato"),
        ..attivita.map(a => (issue(a.issue, repo: a.at("repo", default: "Documenti")), align(left, a.titolo), if "ore" in a { str(a.ore).replace(".", ",") } else { "-" }, a.stato)).flatten(),
      )
    ]
    Le attività previste sono le issue con il campo Sprint «#s.bacheca» sulla #link(bacheca(s.bacheca))[bacheca del gruppo]; quelle svolte hanno stato «Svolta».

    === Rischi attesi
    #let attesi = s.at("rischi-attesi", default: ())
    #if attesi.len() == 0 [
      Da definire all'inizio dello sprint.
    ] else [
      #tabella(
        (auto, 1fr),
        ("Codice", "Rischio"),
        ..attesi.map(c => (c, nome-rischio(c))).flatten(),
      )
    ]

    === Preventivo
    #let stimate = attivita.filter(a => "ore" in a)
    #if s.at("stime-mancanti", default: false) [
      Da completare: nelle attività mancano le stime scritte nelle issue.
    ] else if stimate.len() == 0 [
      Da definire.
    ] else [
      #let stima-issue(r) = stimate.filter(a => a.ruolo == r.id).map(a => a.ore).sum(default: 0)
      #let ore-da-verificare = stimate.map(a => a.ore).sum()
      #let gestione-amm = s.at("gestione-amm", default: none)
      #let gestione(r) = if r.id == "amministratore" {
        if gestione-amm != none { gestione-amm } else { attivita.len() * ore-per-issue }
      } else if r.id == "responsabile" { gestione-responsabile } else { 0 }
      #let verifica(r) = if r.id == "verificatore" { ore-da-verificare * rapporto-verifica } else { 0 }
      #let prev(r) = mezz-ora(stima-issue(r) + gestione(r) + verifica(r))
      #let usati = ruoli.filter(r => prev(r) > 0 or ore-ruolo(righe, r.id) > 0)
      #tabella(
        (1.4fr, 1fr, 1fr, 1fr, 1fr),
        ("Ruolo", "Ore preventivate", "Ore effettive", "Costo preventivato", "Costo effettivo"),
        ..usati.map(r => (
          r.nome, num(prev(r)), num(ore-ruolo(righe, r.id)),
          euro(prev(r) * r.tariffa), euro(costo-ruolo(righe, r)),
        )).flatten(),
        [*Totale*],
        [*#num(usati.map(prev).sum())*],
        [*#num(somma(righe))*],
        [*#euro(usati.map(r => prev(r) * r.tariffa).sum())*],
        [*#euro(costo(righe))*],
      )
      Il preventivo è la somma delle stime scritte nelle issue dello sprint. Non entrano nel preventivo le issue dei verbali e dei diari di bordo, che non sono ore produttive, le comunicazioni del responsabile, già comprese nelle sue ore di gestione, e le attività più piccole non stimate. L'esclusione dei verbali è la decisione D31 del verbale interno del 2026-11-24.
      Le issue non stimano la verifica: le ore del verificatore sono stimate come il #num(rapporto-verifica * 100)% delle ore stimate per le attività da verificare.
      #if gestione-amm != none [
        All'amministratore si aggiungono #num(gestione-amm) ore per aprire e aggiornare le issue dello sprint, impostate senza usare la formula fissa di #num(ore-per-issue) ore per issue: queste ore non passano dalla verifica.
      ] else [
        All'amministratore si aggiungono #num(ore-per-issue) ore per ogni issue dello sprint, per aprirla con la sua descrizione: queste ore non passano dalla verifica.
      ]
      Al responsabile si aggiungono #num(gestione-responsabile) ore per sprint per i rapporti con il proponente, le email e il coordinamento del gruppo, anche queste senza verifica.
      Le ore preventivate di ogni ruolo sono arrotondate alla mezz'ora più vicina, come quelle registrate. Le ore dedicate alle seguenti attività dello sprint 4 non vengono conteggiate come ore produttive, quindi non hanno stima e non entrano nel preventivo: #issue(197), #issue(198) e #issue(199).
    ]

    #if s.codice == "S4" [
      *Ore da amministratore di Jacopo De Donà.* Il preventivo iniziale prevede #amm-jeidi-previste ore, di cui #amm-jeidi-svolte già svolte nello sprint 1. Le ore oltre le #amm-jeidi-previste passano su di lui ad amministratore, ruolo che ha ricoperto fino allo scambio del 2026-12-18, togliendole da progettista e programmatore: il totale resta di 93 ore e il costo non aumenta.
      #if ore-amm-s4-jeidi == none [
        La quantità da spostare è da completare con le ore registrate nello sprint 4.
      ] else [
        #let variazione-costo = 20 * ore-spostate - 25 * ore-spostate-prog - 15 * ore-spostate-prgm
        Con #num(ore-amm-s4-jeidi) ore registrate sul sito nello sprint 4 se ne spostano #num(ore-spostate) (#num(ore-spostate-prog) da progettista e #num(ore-spostate-prgm) da programmatore): il preventivo di Jacopo De Donà diventa di #num(8 + ore-spostate) ore da amministratore, #num(16 - ore-spostate-prog) da progettista e #num(26 - ore-spostate-prgm) da programmatore, mentre quelle da analista restano 12. Il costo totale #if variazione-costo < 0 [scende di #euro(-variazione-costo)] else if variazione-costo > 0 [sale di #euro(variazione-costo)] else [resta invariato].
      ]
    ]

    === Consuntivo
    #if righe.len() == 0 [
      Nessuna ora registrata finora.
    ] else [
      #tabella-ore(righe)
    ]
    #let senza-ore = membri.filter(m => ore-persona(righe, m.login) == 0).map(m => m.nome)
    #if s.stato == "Concluso" and senza-ore.len() > 0 [
      Non hanno ore produttive registrate nello sprint: #senza-ore.join(", ", last: " e ").
    ]
    #if s.at("nota", default: none) != none [ #s.nota ]

    #let n-svolte = attivita.filter(a => a.stato == "Svolta").len()
    Attività svolte: #n-svolte su #attivita.len().
    #if s.at("raggiunto", default: none) != none [ Obiettivo dello sprint raggiunto: #s.raggiunto ]

    === Rischi occorsi
    #let occorsi = s.at("rischi-occorsi", default: none)
    #if occorsi == none [
      Da compilare a fine sprint.
    ] else if occorsi.len() == 0 [
      Nessun rischio si è verificato nello sprint.
    ] else [
      #tabella(
        (auto, 1fr, 1.5fr, 1.5fr),
        ("Codice", "Rischio", "Cosa è successo", "Efficacia della mitigazione"),
        ..occorsi.map(o => (
          o.codice, nome-rischio(o.codice), align(left, o.descrizione), align(left, o.efficacia),
        )).flatten(),
      )
    ]

    === Preventivo a finire
    #let fine = s.at("a-finire", default: none)
    #if s.stato != "Concluso" or fine == none [
      Da compilare a fine sprint.
    ] else [
      #let fino-qui = sprint.filter(x => x.numero <= s.numero).map(ore-di).flatten()
      #let svolte(r) = ore-ruolo(fino-qui, r.id)
      #let residue(i, r) = preventivo-ruolo(i) - svolte(r)
      #let stima(i, r) = fine.ristima.at(r.id, default: residue(i, r))
      #let finale(i, r) = svolte(r) + stima(i, r)
      #let segno(x) = if x > 0 { "+" + num(x) } else { num(x) }
      #let costo-finale = ruoli.enumerate().map(((i, r)) => finale(i, r) * r.tariffa).sum()

      Ore rimanenti di ciascun componente per ogni ruolo: preventivo iniziale meno le ore svolte fino alla fine dello sprint. Tra parentesi le ore svolte nello sprint.
      #tabella(
        (2.4fr,) + ruoli.map(_ => 1fr) + (1fr,),
        ("Componente",) + ruoli.map(r => r.sigla) + ("Totale",),
        ..membri.map(m => (
          m.nome,
          ..ruoli.enumerate().map(((i, r)) => {
            let nello-sprint = ore-persona-ruolo(righe, m.login, r.id)
            num(m.preventivo.at(i) - ore-persona-ruolo(fino-qui, m.login, r.id)) + if nello-sprint > 0 { "\u{a0}(-" + num(nello-sprint) + ")" } else { "" }
          }),
          [*#num(m.preventivo.sum() - ore-persona(fino-qui, m.login))*],
        )).flatten(),
      )

      Stima a finire per ruolo: le ore che il gruppo prevede di usare ancora fino alla fine del progetto.
      #tabella(
        (1.4fr, 1fr, 1fr, 1fr, 1fr, 1.2fr),
        ("Ruolo", "Ore svolte", "Ore residue", "Stima a finire", "Scostamento", "Costo finale previsto"),
        ..ruoli.enumerate().map(((i, r)) => (
          r.nome, num(svolte(r)), num(residue(i, r)), num(stima(i, r)),
          segno(finale(i, r) - preventivo-ruolo(i)), euro(finale(i, r) * r.tariffa),
        )).flatten(),
        [*Totale*],
        [*#num(somma(fino-qui))*],
        [*#num(preventivo-ore - somma(fino-qui))*],
        [*#num(ruoli.enumerate().map(((i, r)) => stima(i, r)).sum())*],
        [*#segno(ruoli.enumerate().map(((i, r)) => finale(i, r)).sum() - preventivo-ore)*],
        [*#euro(costo-finale)*],
      )
      Lo scostamento è la differenza tra ore svolte più stima a finire e il preventivo iniziale del ruolo: è positivo se servono più ore del previsto. Il costo finale previsto è #euro(costo-finale), contro il limite di #euro(preventivo-costo).

      #fine.nota
    ]

    === Retrospettiva
    #let retro = s.at("retrospettiva", default: none)
    #if retro == none [
      Da compilare a fine sprint.
    ] else [
      *Cosa è andato bene*
      #for p in retro.bene [- #p]

      *Cosa migliorare*
      #for p in retro.migliorare [- #p]
    ]
  ]
}

= Budget residuo

// TODO: confronto tra avanzamento e costi attesi e conseguiti (Regolamento del progetto didattico, p. 13): da inserire con WBS, Gantt ed Earned Value (issue successiva) e con le metriche del Piano di Qualifica (#133)

Ore e costi svolti dall'inizio del progetto, confrontati con il preventivo iniziale. La nuova stima delle ore che servono per finire il progetto è nel preventivo a finire di ogni sprint concluso (@sprint-sez).

== Per ruolo

#tabella(
  (1.4fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  ("Ruolo", "Ore prev.", "Ore svolte", "Ore residue", "Costo prev.", "Costo sostenuto", "Costo residuo"),
  ..ruoli.enumerate().map(((i, r)) => {
    let prev = preventivo-ruolo(i)
    let svolte = ore-ruolo(tutte, r.id)
    (r.nome, str(prev), num(svolte), num(prev - svolte),
     euro(prev * r.tariffa), euro(svolte * r.tariffa), euro((prev - svolte) * r.tariffa))
  }).flatten(),
  [*Totale*], [*#num(preventivo-ore)*], [*#num(somma(tutte))*], [*#num(preventivo-ore - somma(tutte))*],
  [*#euro(preventivo-costo)*], [*#euro(costo(tutte))*], [*#euro(preventivo-costo - costo(tutte))*],
)

== Per componente e ruolo

Ore residue di ciascun componente per ogni ruolo, con gli spostamenti di ore tra ruoli decisi negli sprint (@sprint-sez).

#tabella(
  (2.4fr,) + ruoli.map(_ => 1fr) + (1fr,),
  ("Componente",) + ruoli.map(r => r.sigla) + ("Totale",),
  ..membri.map(m => (
    m.nome,
    ..ruoli.enumerate().map(((i, r)) => num(m.preventivo.at(i) + spostamento(m.login, r.id) - ore-persona-ruolo(tutte, m.login, r.id))),
    [*#num(m.preventivo.sum() - ore-persona(tutte, m.login))*],
  )).flatten(),
)