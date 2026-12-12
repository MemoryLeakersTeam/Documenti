// Analisi dei Requisiti, parte dell'Analista 2: caching semantico e restituzione della risposta.
// Contiene solo dati: il documento analisi-dei-requisiti.typ la stampa e la controlla.
// I numeri degli identificativi (n) sono quelli prenotati nel documento Google condiviso
// (2026-12-07, rinumerati il 2026-12-08); un identificativo nuovo resta senza n, e quindi mostra la chiave, finché non si prenota.

#import "../../../Templates/AdR.typ": *

#let ve1026 = "verbale esterno del 2026-10-26"
#let ve1118 = "verbale esterno del 2026-11-18"
#let ve1127 = "verbale esterno del 2026-11-27"
// Risposte di Var Group su Teams del 2026-11-30 (issue #129), da riportare nel verbale interno del 2026-12-09
#let teams1130(n) = fonte-teams("2026-11-30", n)

#let esito-modello = [il caso d'uso termina con successo senza i passi successivi: il Client conversazionale ha ricevuto la risposta del modello da UC2.]

#let parte-caching-restituzione = parte(
  "Caching semantico e restituzione della risposta",
  analista: 2,
  introduzione: [
    Questa sezione descrive come il sistema cerca una risposta già data a una domanda equivalente e come la restituisce. Se non la trova, oppure se la cache o il Servizio di embedding non sono disponibili, la richiesta passa al modello. Descrive anche come l'Amministratore regola la ricerca. La preparazione del testo da cercare, il salvataggio delle risposte e la consultazione delle metriche sono descritti nelle altre sezioni di questo capitolo.

    Il criterio di privilegiare il risparmio economico rispetto alla latenza (DE5 del verbale esterno del 2026-11-18) non è un requisito, perché non si può verificare sul prodotto: guida le scelte di progettazione ed è espresso in BR.1.
  ],

  casi: (
    caso-d-uso(
      "risposta",
      "Ottenere la risposta a una richiesta",
      n: 1,
      sistema: "A",
      origine: (1, 2, 7),
      primario: "Client conversazionale",
      secondari: ("Servizio di embedding",),
      pre: ([La cache semantica è abilitata e ha una soglia di similarità, impostata dall'Amministratore o predefinita.],),
      post: (
        [Il Client conversazionale ha ricevuto una risposta alla richiesta.],
        [Nello scenario principale la risposta viene dalla cache e il modello non è stato invocato.],
      ),
      trigger: [Il Client conversazionale invia una richiesta al proxy.],
      scenario: (
        [Il sistema esegue «Preparare il testo della richiesta».],
        [Il sistema chiede al Servizio di embedding il vettore del testo preparato.],
        [Il sistema cerca nella cache condivisa la voce valida più simile al testo.],
        [Il sistema verifica che il punteggio della voce raggiunga la soglia di similarità.],
        [Il sistema restituisce al Client conversazionale la risposta salvata nella voce e, in parallelo, esegue il comportamento interno «Scrittura delle metriche di un hit».],
      ),
      alternativi: (
        alternativo("1a", [Il testo preparato coincide con quello di una voce valida (hit esatto).],
          passi: ([Il sistema restituisce al Client conversazionale la risposta salvata nella voce e, in parallelo, esegue il comportamento interno «Scrittura delle metriche di un hit».],),
          esito: [il caso d'uso termina con successo senza i passi 2-5.]),
        alternativo("2a", [Il Servizio di embedding non risponde entro il tempo massimo della ricerca.],
          estende: "inoltro", esito: esito-modello),
        alternativo("3a", [La cache non è disponibile.],
          estende: "inoltro", esito: esito-modello),
        alternativo("4a", [Nessuna voce raggiunge la soglia (miss).],
          estende: "inoltro", esito: esito-modello),
        alternativo("5a", [La risposta salvata contiene riferimenti personali all'utente che l'ha originata.],
          passi: ([Il sistema adatta la risposta salvata (comportamento interno «Adattamento della risposta salvata»).],),
          esito: [si rientra al passo 5 con la risposta adattata.]),
        alternativo("5b", [L'adattamento della risposta non si completa entro il tempo massimo della ricerca.],
          estende: "inoltro", esito: esito-modello),
      ),
      // Caso d'uso della parte sulla preparazione della richiesta: si sostituisce con `inclusioni`
      // quando ha la sua chiave
      inclusioni-esterne: ([«Preparare il testo della richiesta», al passo 1],),
      da-confermare: [il tempo massimo della ricerca, oltre il quale il sistema rinuncia alla cache e inoltra la richiesta al modello, è una proposta del gruppo. Il gruppo propone anche di inoltrare la richiesta al modello quando l'adattamento non si completa in tempo, invece di restituire la risposta non adattata.],
    ),

    caso-d-uso(
      "inoltro",
      "Ottenere la risposta dal modello",
      n: 2,
      sistema: "A",
      origine: (2, 3, 4, 7,),
      primario: "Client conversazionale",
      secondari: ("Modello LLM",),
      pre: ([Il proxy ha ricevuto una richiesta del Client conversazionale.],),
      post: (
        [Il Client conversazionale ha ricevuto la risposta generata dal modello.],
        [Se la risposta non contiene informazioni sensibili, la coppia domanda-risposta è in attesa di essere salvata nella cache al termine della chat.],
      ),
      trigger: [Il sistema non può rispondere dalla cache: la ricerca termina con un miss, non si completa in tempo oppure la cache non è disponibile.],
      scenario: (
        // scenario: il passo 1 diventa
        [Il sistema avvia in parallelo il comportamento interno «Scrittura delle metriche di un miss», che prosegue fino alla scrittura dei dati, e poi esegue il comportamento interno «Controllo guardrails input» sulla richiesta del Client conversazionale.],
        [Il sistema inoltra la richiesta originale al Modello LLM configurato.],
        [Il Modello LLM genera la risposta.],
        [Il sistema esegue il comportamento interno «Controllo guardrails output» sulla risposta del modello.],
        [Il sistema restituisce la risposta al Client conversazionale.],
        [Il sistema esegue il comportamento interno «Controllo classificatore» sulla risposta del modello.],
        [Il sistema avvia il comportamento interno «Salvataggio asincrono» della coppia domanda-risposta, che si completa dopo la fine della chat.],
      ),
      alternativi: (
        alternativo("1a", [Il controllo sull'input non è superato: la richiesta contiene un tentativo di prompt injection o di jailbreak, oppure non è pertinente al dominio aziendale.],
          estende: "rifiuto",
          esito: [il caso d'uso fallisce: la richiesta non viene inoltrata al modello.]),
        alternativo("3a", [Il Modello LLM restituisce una risposta di errore.],
          passi: (
            [Il sistema restituisce la risposta di errore al Client conversazionale, come farebbe LiteLLM senza la cache.],
            [Il sistema non avvia i passi successivi.],
          ),
          esito: [il caso d'uso fallisce.]),
        alternativo("4a", [Il controllo sull'output non è superato: la risposta del modello contiene allucinazioni.],
          estende: "rifiuto",
          esito: [il caso d'uso fallisce: la risposta non viene restituita né salvata.]),
        alternativo("6a", [Il controllo del classificatore rileva informazioni sensibili nella risposta.],
          passi: ([Il sistema non esegue il salvataggio asincrono della coppia domanda-risposta.],),
          esito: [il caso d'uso termina con successo senza il passo 7: la risposta è già stata restituita al Client conversazionale.]),
        alternativo("7a", [La scrittura della coppia domanda-risposta nella cache non riesce.],
          passi: (
            [Il sistema scrive nei log il fallimento del salvataggio.],
            [Il sistema non ripete il salvataggio.],
          ),
          esito: [il salvataggio termina con il fallimento: la coppia non è in cache. Il caso d'uso era già terminato con successo.]),
        ),
    ),

    caso-d-uso(
      "segnalazione",
      "Segnalare una risposta errata",
      n: 3,
      sistema: "A",
      origine: (5,),
      primario: "Client conversazionale",
      pre-casi: ("risposta",),
      post: ([La segnalazione è registrata, collegata alla voce in cache che ha prodotto la risposta se la voce esiste ancora, ed è visibile all'Amministratore.],),
      trigger: [Il Client conversazionale invia la segnalazione di una risposta servita dalla cache, errata o non pertinente.],
      scenario: (
        [Il sistema riceve la segnalazione con il riferimento alla risposta.],
        [Il sistema collega la segnalazione alla voce in cache che ha prodotto la risposta.],
        [Il sistema registra la segnalazione.],
      ),
      alternativi: (
        alternativo("1a", [La segnalazione contiene una versione corretta della risposta.], estende: "versione-corretta",
          esito: [si rientra al passo 2.]),
        alternativo("2a", [La voce non esiste più, perché è scaduta o è stata eliminata.],
          passi: ([Il sistema lascia la segnalazione senza voce collegata.],),
          esito: [si rientra al passo 3.]),
      ),
      da-confermare: [la proponente usa oggi Claude Desktop come client: va chiarito da dove l'utente può segnalare una risposta, oppure se basta che l'Amministratore elimini le voci errate.],
    ),

    caso-d-uso(
      "versione-corretta",
      "Allegare una versione corretta",
      n: 1,
      padre: "segnalazione",
      sistema: "A",
      origine: (5,),
      primario: "Client conversazionale",
      pre: ([Il sistema ha ricevuto una segnalazione di una risposta servita dalla cache.],),
      post: ([La segnalazione contiene la versione corretta scritta dall'utente.],),
      trigger: [Il Client conversazionale allega alla segnalazione una versione corretta della risposta.],
      scenario: (
        [Il sistema riceve la versione corretta.],
        [Il sistema verifica che la versione corretta non sia vuota.],
        [Il sistema conserva la versione corretta insieme alla segnalazione.],
      ),
      alternativi: (
        alternativo("2a", [La versione corretta è vuota.],
          passi: ([Il sistema scarta la versione corretta.],),
          esito: [il caso d'uso fallisce, e la segnalazione prosegue senza versione corretta.]),
      ),
    ),

    caso-d-uso(
      "soglia",
      "Impostare la soglia di similarità",
      n: 4,
      sistema: "B",
      origine: (1, 5),
      primario: "Amministratore",
      pre: ([L'Amministratore è autenticato.],),
      post: ([La nuova soglia vale per tutte le ricerche successive.],),
      trigger: [L'Amministratore chiede di cambiare la soglia di similarità.],
      scenario: (
        [Il sistema mostra la soglia attuale e l'intervallo dei valori ammessi.],
        [L'Amministratore inserisce il nuovo valore.],
        [Il sistema verifica che il valore sia nell'intervallo ammesso.],
        [Il sistema salva il nuovo valore.],
      ),
      alternativi: (
        alternativo("3a", [Il valore è fuori dall'intervallo ammesso.],
          passi: ([Il sistema mostra un messaggio di errore con l'intervallo ammesso.],),
          esito: [si rientra al passo 2.]),
      ),
      da-completare: ([citare nella precondizione il caso d'uso di autenticazione dell'Amministratore],),
    ),

    caso-d-uso(
      "partizione",
      "Dividere la cache in sotto-cache",
      n: 5,
      sistema: "B",
      origine: (2,),
      primario: "Amministratore",
      pre: ([L'Amministratore è autenticato.], [La cache è unica e condivisa.]),
      post: ([Ogni settore o team indicato ha una sua sotto-cache, e le ricerche successive avvengono solo nella sotto-cache del richiedente.],),
      trigger: [L'Amministratore chiede di dividere la cache in sotto-cache.],
      scenario: (
        [L'Amministratore indica i settori o i team per cui creare una sotto-cache.],
        [Il sistema crea una sotto-cache per ogni settore o team indicato.],
        [Il sistema mostra le sotto-cache create.],
      ),
      alternativi: (
        alternativo("1a", [Un settore o team indicato non ha utenti.],
          passi: ([Il sistema segnala il settore o team vuoto e non crea la sua sotto-cache.],),
          esito: [si rientra al passo 2 con gli altri settori o team.]),
      ),
      da-completare: ([citare nella precondizione il caso d'uso di autenticazione dell'Amministratore],),
      da-confermare: [il verbale prevede di valutare in futuro la separazione per settori o team quando le prestazioni della cache unica peggiorano: vanno confermati il criterio di divisione (settori, team di LiteLLM o gruppi con gli stessi permessi) e quando attivarla.],
    ),
  ),

  attivita: (
    attivita(
      "punteggio",
      "Calcolo del punteggio e decisione hit o miss",
      caso: "risposta",
      passi-caso: "i passi 3 e 4",
      passi: (
        [Il sistema prende dalla cache le voci più simili al vettore del testo.],
        [Il sistema scarta le voci non valide, perché scadute o invalidate.],
        [Il sistema calcola il punteggio di ogni voce rimasta.],
        [Il sistema sceglie la voce con il punteggio più alto.],
        [Il sistema decide un hit se il punteggio raggiunge la soglia, altrimenti un miss.],
      ),
    ),
    attivita(
      "adattamento",
      "Adattamento della risposta salvata",
      caso: "risposta",
      passi-caso: "il passo 5a1",
      passi: (
        [Il sistema individua nella risposta salvata i riferimenti personali all'utente che l'ha originata.],
        [Il sistema rimuove quei riferimenti.],
        [Il sistema controlla il tempo trascorso dalla ricezione della richiesta.],
        [Se il tempo massimo della ricerca non è superato, il sistema consegna la risposta adattata; altrimenti la richiesta passa al modello (scenario 5b).],
      ),
    ),
  ),

  requisiti: (
    requisito("embedding", "RV", n: 1,
      [Il sistema deve riconoscere le domande equivalenti confrontando i loro embedding con una ricerca per similarità vettoriale.],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(13), fonte-capitolato(14))),
    requisito("ricerca-prima", "RF", n: 1,
      [Il sistema deve cercare nella cache una voce equivalente prima di inoltrare al modello ogni richiesta sottoposta alla cache.],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(14),), casi: ("risposta",)),
    requisito("hit", "RF", n: 2,
      [Il sistema deve restituire la risposta salvata, senza invocare il modello, quando la ricerca produce un hit esatto o un hit semantico.],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(3), fonte-capitolato(14)), casi: ("risposta",)),
    requisito("cache-condivisa", "RF", n: 3,
      [Il sistema deve usare una sola cache, condivisa da tutti gli utenti dell'organizzazione, salvo quando l'Amministratore la divide in sotto-cache.],
      priorita: "Obbligatorio",
      fonti: (fonte-verbale(ve1026, "Perimetro della cache"),), casi: ("risposta",)),
    requisito("soglia", "RF", n: 4,
      [L'Amministratore deve poter impostare la soglia di similarità, cioè il punteggio minimo che una voce deve raggiungere perché la ricerca dia un hit semantico.],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(14), fonte-verbale(ve1026, "Modello di scoring e qualità")), casi: ("soglia",)),
    requisito("soglia-intervallo", "RF", n: 5,
      [Il sistema deve rifiutare una soglia fuori dall'intervallo dei valori che il punteggio può assumere.],
      priorita: "Obbligatorio",
      fonti: (fonte-dominio("una soglia ha senso solo tra il punteggio minimo e quello massimo"),), casi: ("soglia",)),
    requisito("punteggio", "RF", n: 6,
      [Il sistema deve calcolare per ogni voce trovata un punteggio che combina la similarità con la confidenza della ricerca.],
      priorita: "Desiderabile",
      fonti: (fonte-verbale(ve1026, "Modello di scoring e qualità"),), casi: ("risposta",), attivita: "punteggio",
      da-confermare: [che cosa si intende per confidenza della ricerca, da combinare con la similarità.]),
    requisito("miss", "RF", n: 7,
      [Il sistema deve inoltrare la richiesta al modello configurato e restituire la risposta generata quando la ricerca produce un miss.],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(3), fonte-capitolato(14)), casi: ("inoltro",)),
    requisito("guasto", "RF", n: 8,
      [Il sistema deve inoltrare la richiesta al modello, senza restituire errori dovuti alla cache, quando la cache o il Servizio di embedding non sono disponibili o non rispondono entro il tempo massimo della ricerca.],
      priorita: "Obbligatorio",
      fonti: (
        fonte-dominio("la cache è un'aggiunta al proxy e non deve renderlo meno disponibile"),
        fonte-decisione("DE5", ve1118),
      ),
      casi: ("risposta", "inoltro"),
      da-confermare: [il tempo massimo della ricerca (proposta del gruppo: lo stesso limite di 0,5 s di DE5).]),
    requisito("errore-modello", "RF", n: 9,
      [Il sistema deve restituire al Client conversazionale la risposta di errore del modello così come la riceve.],
      priorita: "Obbligatorio",
      fonti: (fonte-dominio("è il comportamento di LiteLLM senza la cache, che il fork mantiene"),), casi: ("inoltro",)),
    requisito("adattamento", "RF", n: 10,
      [Il sistema deve rimuovere dalla risposta salvata i riferimenti personali all'utente che l'ha originata, come nomi, dati di contatto o rimandi a sue richieste precedenti, prima di restituirla a un altro utente.],
      priorita: "Desiderabile",
      fonti: (fonte-riunione("2026-11-18"),), casi: ("risposta",), attivita: "adattamento",
      da-confermare: [quali riferimenti contano come personali, e se oltre a rimuoverli vanno adattati alla nuova richiesta.]),
    requisito("segnalazione", "RF", n: 11,
      [Il Client conversazionale deve poter segnalare al sistema una risposta servita dalla cache come errata o non pertinente.],
      priorita: "Desiderabile",
      fonti: (fonte-riunione("2026-11-18"),), casi: ("segnalazione",)),
    requisito("versione-corretta", "RF", n: 12,
      [Il Client conversazionale deve poter allegare alla segnalazione una versione corretta della risposta.],
      priorita: "Opzionale",
      fonti: (fonte-riunione("2026-11-18"),), casi: ("versione-corretta",)),
    requisito("partizione", "RF", n: 13,
      [L'Amministratore deve poter dividere la cache in sotto-cache, una per ogni settore o team.],
      priorita: "Opzionale",
      fonti: (fonte-verbale(ve1026, "Perimetro della cache"),), casi: ("partizione",)),
    requisito("partizione-ricerca", "RF", n: 14,
      [Il sistema deve cercare solo nella sotto-cache del settore o team del richiedente, quando la cache è divisa.],
      priorita: "Opzionale",
      fonti: (fonte-verbale(ve1026, "Perimetro della cache"),), casi: ("partizione",)),
    requisito("tracciamento-hit", "RF",
      [Il sistema deve registrare, per ogni hit semantico, il testo della richiesta, la voce in cache restituita e il punteggio ottenuto.],
      priorita: "Desiderabile",
      fonti: (teams1130(9),), casi: ("risposta",),
      da-confermare: [la risposta chiede di tenere traccia di cosa funziona e cosa no; il gruppo propone questa registrazione per contare gli hit sbagliati. Va valutato se il testo delle richieste si può conservare, per la privacy.]),
    requisito("extra-latenza", "RNF", n: 1,
      [Il sistema deve aggiungere meno di 0,5 s al tempo di risposta, al 95° percentile, rispetto al flusso con la sola cache già presente in LiteLLM, per preparazione del testo, embedding e ricerca in cache. Il tempo si misura sul proxy, dalla ricezione della richiesta all'inoltro al modello o alla restituzione della risposta salvata.],
      priorita: "Obbligatorio",
      fonti: (fonte-decisione("DE5", ve1118), fonte-decisione("DE11", ve1127)), casi: ("risposta",),
      da-confermare: [DE5 fissa il limite di 500 ms ma non dice come si misura: il 95° percentile e il punto di misura sono proposti dal gruppo.]),
    requisito("accuratezza", "RNF", n: 2,
      [Il sistema deve dare l'esito hit o miss atteso in almeno l'80% dei casi, su un insieme di coppie di domande etichettate come equivalenti o non equivalenti. Il valore è indicativo.],
      priorita: "Desiderabile",
      fonti: (teams1130(9),), casi: ("risposta",),
      da-confermare: [la risposta fissa l'80% per il classificatore dei dati sensibili; il gruppo propone lo stesso valore per la correttezza degli hit semantici.]),
  ),

  // UC3 «Adattare la risposta salvata» (diventato comportamento interno) e RNF3 «Soglia scelta sulla
  // curva precision-recall» (non misurabile) sono stati tolti il 2026-12-08, prima che l'AdR entrasse
  // nel repository: i numeri sono stati riassegnati nel documento Google, quindi qui non ci sono eliminati.
  eliminati: (),

  // Punti del capitolato di questa parte. Log di token e latenza, TTL e versioning, originalità
  // della logica e separazione dei test sono nelle parti della dashboard, del salvataggio e comuni.
  copertura: (
    punto-capitolato(3, [La cache tradizionale risponde solo a richieste identiche: domande equivalenti scritte in modo diverso vanno al modello.], requisiti: ("hit", "miss")),
    punto-capitolato(13, [La similarità tra embedding indica che due domande hanno lo stesso significato.], requisiti: ("embedding",)),
    punto-capitolato(14, [Uno strato di cache basato su embedding e ricerca per similarità riconosce le richieste simili e ne restituisce la risposta.], requisiti: ("ricerca-prima", "hit")),
    punto-capitolato(14, [La soglia di similarità è configurabile.], requisiti: ("soglia", "soglia-intervallo")),
    punto-capitolato(14, [La cache è persistita su Redis o su un database vettoriale.],
      esclusione: [è una tecnologia consigliata, non imposta: la scelta spetta alla progettazione e si documenta in una ADR.]),
  ),
)