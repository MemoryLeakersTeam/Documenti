// Analisi dei Requisiti, parte dell'Analista 3: Salvataggio in cache, classificatore e log (issue #142).
// Contiene solo dati, scritti con le funzioni di Templates/AdR.typ: il documento
// analisi-dei-requisiti.typ la stampa e la controlla. Si modifica solo questo file.
// I numeri degli identificativi (n) sono quelli prenotati nel documento Google condiviso;
// un identificativo non ancora prenotato si lascia senza n e mostra la sua chiave.

#import "../../../Templates/AdR.typ": *

#let ve1118 = "verbale esterno del 2026-11-18"
#let vi1124 = "verbale interno del 2026-11-24"
#let vi1209 = "verbale interno del 2026-12-09"
#let ve1211 = "verbale esterno del 2026-12-11"
#let ve1218 = "verbale esterno del 2026-12-18"

// Sezioni del verbale esterno del 2026-11-18, citate dove manca il codice di una decisione
#let sezione-cache = "Funzionamento della cache semantica e similarità"
#let sezione-sicurezza = "Classificazione, sicurezza e permessi"
#let sezione-opzionali = "Dashboard, perimetro PoC / MVP e funzionalità opzionali"

// Diagrammi esportati da draw.io (sorgenti .drawio nella stessa cartella)
#let diagramma(nome) = "/RTB/Generali/analisi-dei-requisiti/diagrammi/" + nome + ".svg"

#let parte-salvataggio-classificatore-log = parte(
  "Salvataggio in cache, classificatore e log",
  analista: 3,
  introduzione: [
    Questa sezione descrive che cosa succede a una richiesta inoltrata al modello e quali dati il sistema registra. Stabilisce quali coppie domanda-risposta un classificatore esclude dalla cache, quando e come si salvano le altre, quando una voce scade e quali dati finiscono nei log letti dalla dashboard FinOps. Comprende anche due funzionalità opzionali: il controllo dell'input con i guardrail e la rigenerazione delle risposte più richieste.

    Sono tutti comportamenti interni del sistema: per questo la sezione non contiene casi d'uso. I requisiti derivano da UC1 e UC2, oppure da un diagramma di attività.
  ],

  casi: (),

  attivita: (
    attivita(
      "controllo-input",
      "Controllo dell'input",
      caso: "inoltro",
      passi-caso: "il passo 1 e lo scenario 1a",
      descrizione: [Si svolge solo se i guardrail sono abilitati, e solo per le richieste che vanno al modello: se la risposta viene dalla cache il modello non è invocato e il controllo non serve.],
      passi: (
        [Il sistema verifica che la richiesta non contenga un tentativo di #g("prompt-injection", "prompt injection") né di #g("jailbreak", "jailbreak").],
        [Se la richiesta supera il controllo, il sistema la inoltra al modello (UC2, passo 1).],
        [Altrimenti il sistema registra nei log il controllo non superato e rifiuta la richiesta (UC2, scenario 1a).],
      ),
      diagramma: diagramma("attivita-controllo-input"),
    ),
    attivita(
      "controllo-salvataggio",
      "Controllo e salvataggio della coppia",
      caso: "inoltro",
      passi-caso: "il passo 4",
      descrizione: [Comincia dopo che il Client conversazionale ha ricevuto la risposta, quindi non la ritarda. Non comincia se il modello non ha dato una risposta valida (UC2, scenario 2b). Della domanda il sistema controlla il testo che verrebbe salvato, cioè quello preparato per la ricerca in cache, già anonimizzato se l'anonimizzazione è attiva.],
      passi: (
        [Il sistema verifica che il testo della domanda preparato per la ricerca e il suo embedding siano disponibili. Non lo sono, per esempio, se l'anonimizzazione è fallita (UC6, scenario 1b) o se il Servizio di embedding non ha risposto (UC1, scenario 2a).],
        [Il sistema verifica che la risposta non usi connettori o servizi esterni con autenticazione. Una ricerca web senza autenticazione non esclude la coppia.],
        [Il sistema verifica che né la domanda né la risposta contengano informazioni riservate o sensibili.],
        [Il sistema verifica che la risposta sia utile, cioè che risponda davvero alla domanda: per esempio, «Non posso aiutarti» non è una risposta utile.],
        [Se una verifica non è superata, o non si può svolgere perché il classificatore non è disponibile o restituisce un errore, il sistema non salva la coppia.],
        [Altrimenti il sistema salva nella cache una nuova voce. Se il salvataggio fallisce, il sistema non lo ripete.],
        [Il sistema segnala a «Registrazione dei dati di una richiesta» che il controllo e il salvataggio sono conclusi, con i loro esiti.],
      ),
      diagramma: diagramma("attivita-controllo-salvataggio"),
    ),
    attivita(
      "scadenza-voci",
      "Scadenza delle voci",
      descrizione: [Comincia per ogni voce al suo salvataggio e attende 7 giorni. Un hit non rinnova la scadenza; la sostituzione della risposta con una rigenerata (RF86, opzionale) sì, perché il contenuto è nuovo.],
      passi: (
        [Il sistema attende che siano passati 7 giorni dal salvataggio della voce o dall'ultima sostituzione della sua risposta con una rigenerata.],
        [Il sistema esclude la voce dalla ricerca, che da quel momento non la restituisce più.],
        [Il sistema elimina la voce dalla cache.],
      ),
      diagramma: diagramma("attivita-scadenza-voci"),
    ),
    attivita(
      "registrazione-dati",
      "Registrazione dei dati di una richiesta",
      descrizione: [Riguarda ogni richiesta ricevuta con la cache semantica abilitata (UC1), anche quando la coppia non viene salvata, e non ritarda la risposta al Client conversazionale. Il sistema registra i dati grezzi, la dashboard FinOps ne ricava costi e risparmi. I token e il costo delle richieste inoltrate al modello sono già nei log di LiteLLM e non si registrano una seconda volta. La latenza risparmiata si ricava confrontando il tempo di risposta di un hit con quello delle richieste inoltrate al modello.],
      passi: (
        [Il sistema raccoglie i dati comuni a tutte le richieste: data e ora, utente, team, modello richiesto, esito, tempo di risposta ed extra-latenza.],
        [Se la ricerca ha calcolato un punteggio, il sistema aggiunge il punteggio più alto e la soglia di similarità in vigore.],
        [Se la risposta è stata presa dalla cache, il sistema aggiunge la voce restituita e i token risparmiati, cioè quelli della richiesta e della risposta salvata. Per un hit semantico aggiunge anche il testo della richiesta preparato per la ricerca, che serve a contare gli hit errati.],
        [Altrimenti il sistema aggiunge il motivo per cui la cache non ha dato la risposta. Se il controllo della coppia è stato avviato, attende il segnale che il controllo e il salvataggio sono conclusi e ne aggiunge gli esiti.],
        [Il sistema aggiunge il modello e i token delle operazioni della cache che ne hanno usato uno, come l'embedding, e scrive i dati nei log.],
      ),
      diagramma: diagramma("attivita-registrazione-dati"),
    ),
    attivita(
      "rigenerazione",
      "Rigenerazione delle risposte frequenti",
      descrizione: [Si avvia periodicamente e si svolge in background, indipendentemente dalle richieste in corso. Il suo costo conta tra le operazioni della cache (RF56).],
      passi: (
        [Il sistema individua le voci richieste molto frequentemente, senza segnalazioni che contengono una versione corretta (UC3.1) e non modificate dall'Amministratore (UC28).],
        [Per ogni voce, il sistema invia il testo della domanda al modello più potente tra quelli configurati, ne riceve la risposta e registra i token usati.],
        [Il sistema svolge sulla nuova risposta le stesse verifiche di «Controllo e salvataggio della coppia».],
        [Se la nuova risposta le supera, il sistema la sostituisce a quella salvata e ne registra la data, da cui ripartono i 7 giorni della scadenza.],
        [Se non le supera, o se il modello non dà una risposta valida, il sistema lascia invariate la voce e la sua scadenza.],
      ),
      diagramma: diagramma("attivita-rigenerazione"),
      da-confermare: [Ogni quanto il sistema cerca le voci da rigenerare. Il gruppo propone anche di non attribuire a un team il costo della rigenerazione, perché non nasce da una richiesta: compare solo nei totali.],
    ),
  ),

  requisiti: (
    // Controllo dell'input (guardrail)
    requisito("controllo-input", "RF", n: 23,
      [Il sistema deve rifiutare, quando i guardrail sono abilitati, una richiesta in cui rileva un tentativo di prompt injection o di jailbreak prima di inoltrarla al modello.],
      priorita: "Opzionale",
      fonti: (fonte-verbale(ve1118, sezione-opzionali),), casi: ("inoltro",), attivita: "controllo-input",
      da-confermare: [Quali controlli svolgere: il verbale parla solo in generale di guardrail di sicurezza, mentre prompt injection e jailbreak sono una proposta del gruppo. Va confermato anche come verificare che il controllo funzioni: il gruppo propone di provarlo su un insieme di richieste etichettate, con tentativi noti di prompt injection e jailbreak e richieste legittime, contando sia i tentativi non rilevati sia le richieste legittime rifiutate.]),
    requisito("registra-rifiuto", "RF", n: 26,
      [Il sistema deve registrare nei log, per ogni richiesta rifiutata dai guardrail, il controllo non superato.],
      priorita: "Opzionale",
      fonti: (fonte-verbale(ve1118, sezione-opzionali),), casi: ("inoltro",), attivita: "controllo-input",
      da-confermare: [Se registrare i rifiuti: è una proposta del gruppo, il verbale non ne parla.]),
    requisito("comunica-rifiuto", "RF", n: 27,
      [Il sistema deve restituire al Client conversazionale, quando una richiesta è rifiutata dai guardrail, un messaggio di rifiuto che non indica il controllo non superato.],
      priorita: "Opzionale",
      fonti: (fonte-verbale(ve1118, sezione-opzionali),), casi: ("inoltro",), attivita: "controllo-input",
      da-confermare: [Il contenuto del messaggio: il gruppo propone un testo generico, perché indicare il controllo non superato aiuterebbe ad aggirarlo.]),

    // Che cosa non entra in cache
    requisito("esclusione-sensibili", "RF", n: 25,
      [Il sistema deve escludere dal salvataggio in cache una coppia domanda-risposta in cui rileva informazioni riservate o sensibili nella domanda o nella risposta.],
      priorita: "Obbligatorio",
      fonti: (fonte-decisione("DE6", ve1118), fonte-verbale(ve1118, sezione-sicurezza), fonte-decisione("DE20", ve1211)), casi: ("inoltro",), attivita: "controllo-salvataggio",
      da-confermare: [La definizione di informazioni riservate o sensibili data nella @termini, proposta dal gruppo a partire dagli esempi del verbale (ambiti HR e documenti riservati).]),
    requisito("esclusione-connettori", "RF", n: 78,
      [Il sistema deve escludere dal salvataggio in cache una coppia domanda-risposta la cui risposta usa connettori o servizi esterni con autenticazione.],
      priorita: "Obbligatorio",
      fonti: (fonte-verbale(ve1118, sezione-sicurezza), fonte-decisione("DE27", ve1218)), casi: ("inoltro",), attivita: "controllo-salvataggio"),
    requisito("esclusione-errore-tecnico", "RF", n: 79,
      [Il sistema deve escludere dal salvataggio in cache una coppia domanda-risposta per cui il modello ha restituito una risposta di errore o non ha risposto entro il suo timeout.],
      priorita: "Obbligatorio",
      fonti: (fonte-decisione("D28", vi1124),), casi: ("inoltro",),
      da-confermare: [La definizione di risposta di errore, cioè una risposta con un codice di stato HTTP di errore, è una proposta del gruppo.]),
    requisito("esclusione-non-utili", "RF", n: 38,
      [Il sistema deve escludere dal salvataggio in cache una coppia domanda-risposta la cui risposta non risponde davvero alla domanda, anche se priva di errore tecnico.],
      priorita: "Obbligatorio",
      fonti: (fonte-decisione("DE17", ve1211), fonte-decisione("D53", vi1209)), casi: ("inoltro",), attivita: "controllo-salvataggio"),
    requisito("esclusione-non-controllata", "RF", n: 83,
      [Il sistema deve escludere dal salvataggio in cache una coppia domanda-risposta quando il classificatore non è disponibile o restituisce un errore.],
      priorita: "Obbligatorio",
      fonti: (fonte-dominio("una coppia non controllata potrebbe contenere informazioni riservate o sensibili"),), casi: ("inoltro",), attivita: "controllo-salvataggio"),
    requisito("accuratezza-classificatore", "RNF", n: 3,
      [Il sistema deve classificare correttamente la presenza di informazioni riservate o sensibili in almeno l'80% dei casi, su un insieme di coppie domanda-risposta etichettate, descritto nel Piano di Qualifica.],
      priorita: "Desiderabile",
      fonti: (fonte-decisione("D52", vi1209),), casi: ("inoltro",)),
    requisito("accuratezza-non-utili", "RNF", n: 7,
      [Il sistema deve riconoscere correttamente le risposte che non rispondono davvero alla domanda (RF38) in almeno l'80% dei casi, su un insieme di coppie domanda-risposta etichettate.],
      priorita: "Desiderabile",
      fonti: (fonte-decisione("DE17", ve1211), fonte-decisione("D53", vi1209)), casi: ("inoltro",),
      da-confermare: [La soglia dell'80% è una proposta del gruppo, la stessa di RNF3.]),

    // Salvataggio e validità delle voci
    requisito("salvataggio-asincrono", "RF", n: 28,
      [Il sistema deve salvare nella cache la coppia domanda-risposta in modo asincrono, dopo aver restituito la risposta al Client conversazionale.],
      priorita: "Obbligatorio",
      fonti: (fonte-decisione("DE5", ve1118), fonte-verbale(ve1118, sezione-cache)), casi: ("inoltro",), attivita: "controllo-salvataggio",
      da-confermare: [Se il salvataggio deve essere asincrono: il verbale lo indica come scelta da valutare. Il gruppo lo propone perché salvare la coppia dopo aver restituito la risposta non aumenta la latenza della risposta.]),
    requisito("contenuto-salvato", "RF", n: 29,
      [Il sistema deve salvare in ogni voce della cache il testo della domanda preparato per la ricerca, il suo embedding, la risposta del modello e la data di inserimento.],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(14), fonte-decisione("DE4", ve1118), fonte-decisione("DE21", ve1211)), casi: ("inoltro",), attivita: "controllo-salvataggio"),
    requisito("risposta-in-chiaro", "RV", n: 3,
      [Il sistema deve salvare nella cache la risposta del modello in chiaro, non sotto forma di vettore.],
      priorita: "Obbligatorio",
      fonti: (fonte-riunione("2026-11-18"),), casi: ("inoltro",)),
    requisito("salvataggio-non-ripetuto", "RF", n: 30,
      [Il sistema deve rinunciare a salvare una coppia domanda-risposta, senza un nuovo tentativo, quando il suo salvataggio nella cache fallisce.],
      priorita: "Obbligatorio",
      fonti: (fonte-decisione("DE18", ve1211),), casi: ("inoltro",), attivita: "controllo-salvataggio"),
    requisito("scadenza-voci", "RF", n: 31,
      [Il sistema deve far scadere una voce della cache, cioè non restituirla più ed eliminarla, quando sono passati 7 giorni dal suo salvataggio o dall'ultima sostituzione della sua risposta con una rigenerata (RF86), qualunque sia il numero di hit ottenuti.],
      priorita: "Obbligatorio",
      fonti: (fonte-decisione("DE4", ve1118),), attivita: "scadenza-voci"),
    requisito("versioning-embedding", "RF", n: 80,
      [Il sistema deve escludere dalla ricerca in cache le voci il cui embedding è stato calcolato con un modello di embedding diverso da quello in uso.],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(14), fonte-dominio("vettori calcolati da modelli di embedding diversi non sono confrontabili")), casi: ("risposta",)),
    requisito("rigenerazione-frequenti", "RF", n: 39,
      [Il sistema deve rigenerare in background, con il modello più potente tra quelli configurati, la risposta di una voce richiesta molto frequentemente, se nessuna segnalazione ne contiene una versione corretta e se l'Amministratore non l'ha modificata.],
      priorita: "Opzionale",
      fonti: (fonte-decisione("DE25", ve1211),), attivita: "rigenerazione",
      da-confermare: [Il numero di richieste oltre il quale una voce si considera richiesta molto frequentemente e come si stabilisce il modello più potente. L'esclusione delle voci con una versione corretta o modificate dall'Amministratore è una proposta del gruppo.]),
    requisito("rigenerazione-sostituzione", "RF", n: 86,
      [Il sistema deve sostituire la risposta salvata con quella rigenerata (RF39) solo se la risposta rigenerata supera gli stessi controlli di una coppia da salvare.],
      priorita: "Opzionale",
      fonti: (fonte-decisione("DE25", ve1211),), attivita: "rigenerazione",
      da-confermare: [I controlli sulla risposta rigenerata e la nuova scadenza della voce (RF31) sono proposte del gruppo.]),

    // Dati registrati, letti dalla dashboard FinOps
    requisito("metriche-comuni", "RF", n: 32,
      [Il sistema deve registrare, per ogni richiesta ricevuta con la cache semantica abilitata:
        - data e ora, utente, team e modello richiesto;
        - esito: hit esatto, hit semantico, miss, rinuncia alla cache oppure richiesta rifiutata, per il budget esaurito o dai guardrail;
        - tempo di risposta ed extra-latenza;
        - punteggio più alto e soglia di similarità, se la ricerca li ha usati;
        - modello e token delle operazioni della cache che ne usano uno, come l'embedding.
      ],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(14),), casi: ("risposta", "inoltro"), attivita: "registrazione-dati"),
    requisito("metriche-hit", "RF", n: 33,
      [Il sistema deve registrare, per ogni risposta presa dalla cache, la voce restituita e i token risparmiati, distinti tra quelli della richiesta e quelli della risposta salvata.],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(14),), casi: ("risposta",), attivita: "registrazione-dati"),
    requisito("metriche-miss", "RF", n: 34,
      [Il sistema deve registrare, per ogni richiesta a cui la cache non ha dato una risposta, il motivo, l'esito dei controlli sulla coppia domanda-risposta e l'esito del salvataggio, con il motivo se la coppia non è stata salvata.],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(14), fonte-dominio("senza il motivo non si distinguono i miss dai guasti")), casi: ("inoltro",), attivita: "registrazione-dati"),
  ),

  eliminati: (
    eliminato("UC", 8, [«Comunicare un controllo non superato» non è l'obiettivo di un attore ma un esito negativo di UC2, descritto dallo scenario 1a.]),
    eliminato("RF", 24, [Il controllo delle allucinazioni nella risposta del modello non ha una fonte: il verbale esterno del 2026-11-18 parla solo di guardrail di sicurezza.]),
    eliminato("RF", 35, [La registrazione dei dati anche quando la coppia contiene informazioni riservate o sensibili è già compresa in RF32, che vale per ogni richiesta.]),
    eliminato("RF", 40, [I nuovi tentativi verso il Servizio di embedding e la cache sono stati tolti: al primo errore la richiesta passa al modello (RF8; DE28 del verbale esterno del 2026-12-18).]),
  ),

  // Punti del capitolato di questa parte
  copertura: (
    punto-capitolato(14, [Le voci della cache si invalidano per #g("ttl", "TTL"), cioè dopo una durata massima.], requisiti: ("scadenza-voci",)),
    punto-capitolato(14, [Le voci della cache si invalidano per versioning.], requisiti: ("versioning-embedding",)),
    punto-capitolato(14, [Il sistema registra i token e la latenza risparmiati.], requisiti: ("metriche-comuni", "metriche-hit")),
  ),
)
