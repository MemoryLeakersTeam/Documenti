// Analisi dei Requisiti, parte dell'Analista 2: caching semantico e restituzione della risposta.
// Contiene solo dati: il documento analisi-dei-requisiti.typ la stampa e la controlla.
// I numeri degli identificativi (n) sono quelli prenotati nel documento Google condiviso
// (2026-12-07, rinumerati il 2026-12-08); un identificativo nuovo resta senza n, e quindi mostra la chiave, finché non si prenota.

#import "../../../Templates/AdR.typ": *

#let ve1026 = "verbale esterno del 2026-10-26"
#let ve1118 = "verbale esterno del 2026-11-18"
#let ve1127 = "verbale esterno del 2026-11-27"
#let vi1215 = "verbale interno del 2026-12-15"
#let ve1211 = "verbale esterno del 2026-12-11"
// Risposte dello stand-up del 2026-12-18, non ancora a verbale.
// TODO(verbale #180): sostituire su1218 con fonte-decisione("DEn", "verbale esterno del 2026-12-18")
#let su1218 = fonte-riunione("2026-12-18")

// Diagrammi esportati da draw.io (sorgenti .drawio nella stessa cartella)
#let diagramma(nome) = "/RTB/Generali/analisi-dei-requisiti/diagrammi/" + nome + ".svg"

// Terza forma di esito delle Norme (proposta accettata da Jacopo Franco il 2026-12-08)
#let esito-modello = [il caso d'uso termina con successo senza i passi successivi, perché l'obiettivo è raggiunto e valgono le postcondizioni: il Client conversazionale ha ricevuto la risposta del modello da UC2. Se UC2 fallisce, fallisce anche questo caso d'uso.]

#let parte-caching-restituzione = parte(
  "Caching semantico e restituzione della risposta",
  analista: 2,
  introduzione: [
    Questa sezione descrive come il sistema cerca una risposta già data a una domanda ritenuta semanticamente equivalente e come la restituisce. Se non la trova, oppure se la cache o il Servizio di embedding non sono disponibili, la richiesta passa al modello. Descrive anche come l'Amministratore regola la ricerca. La segnalazione di una risposta errata (UC3) è disponibile per i client che la inviano: il client usato oggi dalla proponente, Claude Desktop, non può farlo, quindi l'utente avvisa l'Amministratore, che elimina la voce dalla dashboard (UC18 «Eliminare una voce dalla cache»). La preparazione del testo da cercare, il salvataggio delle risposte e la consultazione delle metriche sono descritti nelle altre sezioni di questo capitolo.

    Il criterio di privilegiare il risparmio economico rispetto alla latenza (DE5 del verbale esterno del 2026-11-18) non è un requisito, perché non si può verificare sul prodotto: guida le scelte di progettazione ed è espresso in BR.1.
  ],

  casi: (
    caso-d-uso(
      "risposta",
      "Ottenere la risposta a una richiesta",
      n: 1,
      sistema: "A",
      origine: (1, 2, 4, 8),
      primario: "Client conversazionale",
      secondari: ("Servizio di embedding",),
      pre: ([La cache semantica è abilitata e ha una soglia di similarità, impostata dall'Amministratore o predefinita.],),
      post: (
        [Il Client conversazionale ha ricevuto una risposta alla richiesta.],
        [Se la risposta è stata presa dalla cache, il Modello LLM non è stato invocato per questa richiesta.],
      ),
      trigger: [Il Client conversazionale invia una richiesta al proxy.],
      scenario: (
        [Il sistema esegue «Preparare il testo della richiesta per la ricerca in cache» (UC6).],
        [Il sistema chiede al Servizio di embedding il vettore del testo preparato.],
        [Il sistema cerca nella cache condivisa le voci più simili al testo.],
        [Il sistema verifica che la voce con il punteggio più alto raggiunga la soglia di similarità.],
        [Il sistema restituisce al Client conversazionale la risposta corrispondente a quella voce.],
      ),
      alternativi: (
        // Diventa uno scenario di errore con la #184, con la stessa lettera
        alternativo("1a", [La spesa dell'utente richiedente ha raggiunto il suo budget.],
          passi: (
            [Il sistema rifiuta la richiesta senza cercare la risposta in cache e senza inoltrarla al modello (comportamento interno «Verifica del budget di una richiesta»).],
            [Il sistema comunica al Client conversazionale che il budget è esaurito.],
          ),
          esito: [il caso d'uso fallisce.]),
        alternativo("1b", [L'anonimizzazione della richiesta non riesce (UC6, scenario 1b).],
          estende: "inoltro", esito: esito-modello),
        alternativo("2a", [Il Servizio di embedding restituisce un errore oppure non risponde entro il tempo massimo della ricerca.],
          estende: "inoltro", esito: esito-modello),
        alternativo("3a", [La cache non è disponibile oppure non risponde entro il tempo massimo della ricerca.],
          estende: "inoltro", esito: esito-modello),
        alternativo("3b", [L'Amministratore ha diviso la cache in sotto-cache (UC5).],
          passi: ([Il sistema cerca le voci più simili al testo solo nella sotto-cache del settore o team del richiedente.],),
          esito: [si rientra al passo 4.]),
        alternativo("4a", [Nessuna voce raggiunge la soglia (miss).],
          estende: "inoltro", esito: esito-modello),
        // TODO: gli scenari 5a e 5b e il comportamento interno «Adattamento della risposta salvata» si
        // rivedono con un'issue a parte (review della #160). Da chiarire: la condizione di 5a non dice che
        // il richiedente è un altro utente (RF10) e nessun passo cerca i riferimenti personali prima di 5a
        alternativo("5a", [La risposta salvata contiene riferimenti personali all'utente che l'ha originata.],
          passi: ([Il sistema adatta la risposta salvata (comportamento interno «Adattamento della risposta salvata»).],),
          esito: [si rientra al passo 5 con la risposta adattata.]),
        alternativo("5b", [Durante 5a1, l'adattamento della risposta non si completa entro il tempo massimo della ricerca.],
          estende: "inoltro", esito: esito-modello),
      ),
      inclusioni: ("preparazione-richiesta",),
      diagramma: diagramma("UC1"),
      da-confermare: [Il tempo massimo della ricerca, oltre il quale il sistema rinuncia alla cache e inoltra la richiesta al modello, è una proposta del gruppo: deve essere inferiore al limite di 0,5 s di RNF1, perché anche una richiesta che rinuncia alla cache resti entro quel limite. Il gruppo propone anche di inoltrare la richiesta al modello quando l'adattamento non si completa in tempo, invece di restituire la risposta non adattata.],
    ),

    caso-d-uso(
      "inoltro",
      "Ottenere la risposta dal modello",
      n: 2,
      sistema: "A",
      origine: (2, 3),
      primario: "Client conversazionale",
      secondari: ("Modello LLM",),
      pre: ([Il proxy ha ricevuto una richiesta del Client conversazionale.],),
      post: (
        [Il Client conversazionale ha ricevuto la risposta generata dal modello.],
        [La coppia domanda-risposta è passata al controllo e al salvataggio #g("asincrona", "asincrono").],
      ),
      trigger: [UC1 non può dare la risposta dalla cache, in una delle condizioni elencate in «Estende».],
      scenario: (
        [Il sistema inoltra la richiesta originale al Modello LLM configurato.],
        [Il Modello LLM genera la risposta.],
        [Il sistema restituisce la risposta al Client conversazionale.],
        [Il sistema avvia il controllo e il salvataggio asincrono della coppia domanda-risposta (comportamento interno «Controllo e salvataggio della coppia»).],
      ),
      alternativi: (
        alternativo("1a", [I #g("guardrail", "guardrail") sono abilitati e la richiesta non supera il controllo dell'input (comportamento interno «Controllo dell'input»).],
          passi: (
            [Il sistema non inoltra la richiesta al Modello LLM.],
            [Il sistema restituisce al Client conversazionale un messaggio di rifiuto.],
          ),
          esito: [il caso d'uso fallisce.]),
        alternativo("2a", [Il Modello LLM restituisce una risposta di errore, o non risponde entro il suo timeout, e il numero massimo di tentativi non è ancora raggiunto.],
          passi: ([Il sistema inoltra di nuovo la richiesta al Modello LLM.],),
          esito: [si rientra al passo 2.]),
        alternativo("2b", [Il Modello LLM restituisce una risposta di errore, o non risponde entro il suo timeout, all'ultimo tentativo.],
          passi: (
            [Il sistema restituisce al Client conversazionale la risposta di errore, o un errore di timeout se il modello non ha risposto, come farebbe LiteLLM senza la cache.],
            [Il sistema non avvia il controllo e il salvataggio della coppia.],
          ),
          esito: [il caso d'uso fallisce.]),
      ),
      diagramma: diagramma("UC2"),
    ),

    caso-d-uso(
      "segnalazione",
      "Segnalare una risposta errata",
      n: 3,
      sistema: "A",
      origine: (5,),
      primario: "Client conversazionale",
      pre: ([UC1 si è concluso con una risposta presa dalla cache.],),
      post: ([La segnalazione è registrata, collegata alla voce in cache che ha prodotto la risposta se la voce esiste ancora, ed è visibile all'Amministratore.],),
      trigger: [Il Client conversazionale invia la segnalazione di una risposta servita dalla cache, errata o non pertinente.],
      scenario: (
        [Il sistema individua la risposta segnalata dal Client conversazionale e la voce in cache che l'ha prodotta.],
        [Il sistema collega la segnalazione alla voce.],
        [Il sistema registra la segnalazione.],
        [Il sistema conferma la registrazione al Client conversazionale.],
      ),
      alternativi: (
        alternativo("1a", [Il riferimento non corrisponde a nessuna risposta presa dalla cache.],
          passi: ([Il sistema comunica al Client conversazionale che la risposta non si può segnalare.],),
          esito: [il caso d'uso fallisce.]),
        alternativo("2a", [La voce non esiste più, perché è scaduta o è stata eliminata.],
          passi: ([Il sistema lascia la segnalazione senza voce collegata.],),
          esito: [si rientra al passo 3.]),
        alternativo("3a", [La segnalazione contiene una versione corretta della risposta.], estende: "versione-corretta",
          esito: [si rientra al passo 3. Se UC3.1 fallisce, si rientra comunque al passo 3 e la segnalazione è registrata senza versione corretta.]),
      ),
      diagramma: diagramma("UC3"),
    ),

    caso-d-uso(
      "versione-corretta",
      "Allegare una versione corretta",
      n: 1,
      padre: "segnalazione",
      sistema: "A",
      origine: (5,),
      primario: "Client conversazionale",
      pre: ([Il sistema ha individuato la risposta segnalata (UC3, passo 1).],),
      post: ([La segnalazione contiene la versione corretta scritta dall'utente.],),
      trigger: [Il Client conversazionale allega alla segnalazione una versione corretta della risposta.],
      scenario: (
        [Il sistema verifica che la versione corretta non sia vuota.],
        [Il sistema verifica che la versione corretta sia diversa dalla risposta segnalata.],
        [Il sistema conserva la versione corretta insieme alla segnalazione.],
      ),
      alternativi: (
        alternativo("1a", [La versione corretta è vuota.],
          passi: ([Il sistema scarta la versione corretta.],),
          esito: [il caso d'uso fallisce, e la segnalazione prosegue senza versione corretta.]),
        alternativo("2a", [La versione corretta coincide con la risposta segnalata.],
          passi: ([Il sistema scarta la versione corretta.],),
          esito: [il caso d'uso fallisce, e la segnalazione prosegue senza versione corretta.]),
      ),
      diagramma: diagramma("UC3.1"),
    ),

    caso-d-uso(
      "soglia",
      "Impostare la soglia di similarità",
      n: 4,
      sistema: "B",
      origine: (1, 5),
      primario: "Amministratore",
      pre: ([L'Amministratore ha concluso UC9 «Accedere alla dashboard FinOps».],),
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
    ),

    caso-d-uso(
      "partizione",
      "Dividere la cache in sotto-cache",
      n: 5,
      sistema: "B",
      origine: (2,),
      primario: "Amministratore",
      pre: ([L'Amministratore ha concluso UC9 «Accedere alla dashboard FinOps».], [La cache è unica e condivisa.]),
      post: ([Ogni settore o team indicato che ha utenti ha una sua sotto-cache, e le ricerche successive avvengono solo nella sotto-cache del richiedente.],),
      trigger: [L'Amministratore chiede di dividere la cache in sotto-cache.],
      scenario: (
        [L'Amministratore indica i settori o i team per cui creare una sotto-cache.],
        [Il sistema crea una sotto-cache per ogni settore o team indicato.],
        [Il sistema mostra le sotto-cache create.],
      ),
      alternativi: (
        alternativo("1a", [Alcuni dei settori o team indicati non hanno utenti.],
          passi: ([Il sistema segnala i settori o team vuoti e non crea le loro sotto-cache.],),
          esito: [si rientra al passo 2 con gli altri settori o team.]),
        alternativo("1b", [Nessuno dei settori o team indicati ha utenti.],
          passi: ([Il sistema segnala che non c'è nessuna sotto-cache da creare.],),
          esito: [il caso d'uso fallisce e la cache resta unica.]),
      ),
      da-confermare: [Il verbale prevede di valutare in futuro la separazione per settori o team quando le prestazioni della cache unica peggiorano: vanno confermati il criterio di divisione (settori, team di LiteLLM o gruppi con gli stessi permessi), quando attivarla, che cosa succede alle voci già salvate (copiate in ogni sotto-cache, assegnate in base a chi le ha originate o eliminate) e in quale sotto-cache cerca un utente che appartiene a più team.],
    ),
  ),

  attivita: (
    attivita(
      "punteggio",
      "Calcolo del punteggio e decisione hit o miss",
      caso: "risposta",
      passi-caso: "i passi 3 e 4",
      passi: (
        [Il sistema prende dalla cache le voci più simili al vettore del testo. Se non ne trova nessuna, la ricerca dà un miss.],
        [Il sistema calcola il punteggio di ogni voce trovata.],
        [Il sistema sceglie la voce con il punteggio più alto.],
        [Il sistema decide un hit se il punteggio raggiunge la soglia, altrimenti un miss.],
      ),
      diagramma: diagramma("attivita-punteggio"),
    ),
    // TODO: si rivede insieme agli scenari 5a e 5b di UC1, con la stessa issue
    attivita(
      "adattamento",
      "Adattamento della risposta salvata",
      caso: "risposta",
      passi-caso: "il passo 5a1",
      passi: (
        [Il sistema avvia insieme l'adattamento e l'attesa del tempo massimo della ricerca, che si conta dalla ricezione della richiesta.],
        [Il sistema individua nella risposta salvata i riferimenti personali all'utente che l'ha originata.],
        [Il sistema rimuove quei riferimenti e consegna la risposta adattata (UC1, passo 5).],
        [Se il tempo massimo scade prima, il sistema interrompe l'adattamento e passa la richiesta al modello (UC1, scenario 5b).],
      ),
      diagramma: diagramma("attivita-adattamento"),
    ),
  ),

  requisiti: (
    requisito("embedding", "RV", n: 1,
      [Il sistema deve riconoscere le domande equivalenti confrontando i loro embedding con una ricerca per similarità vettoriale.],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(13), fonte-capitolato(14))),
    requisito("embedding-bedrock", "RV", n: 4,
      [Il sistema deve calcolare gli embedding con un modello ospitabile su AWS Bedrock in una #g("region", "region") europea.],
      priorita: "Obbligatorio",
      fonti: (fonte-decisione("DE23", ve1211),)),
    requisito("ricerca-prima", "RF", n: 1,
      [Il sistema deve cercare nella cache una voce equivalente prima di inoltrare al modello ogni richiesta del Client conversazionale, quando la cache semantica è abilitata e disponibile e il testo della richiesta è stato preparato (UC6).],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(14),), casi: ("risposta",)),
    requisito("hit", "RF", n: 2,
      [Il sistema deve restituire la risposta salvata, senza invocare il modello, quando la ricerca produce un hit esatto o un hit semantico, qualunque sia il modello che l'ha generata.],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(3), fonte-capitolato(14), fonte-decisione("DE16", ve1211)), casi: ("risposta",)),
    requisito("cache-condivisa", "RF", n: 3,
      [Il sistema deve restituire a un utente anche le risposte salvate dalle richieste di altri utenti dell'organizzazione, quando la cache non è divisa in sotto-cache.],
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
      da-confermare: [Che cosa si intende per confidenza della ricerca, da combinare con la similarità.]),
    requisito("miss", "RF", n: 7,
      [Il sistema deve inoltrare la richiesta al modello configurato e restituire la risposta generata quando la ricerca produce un miss.],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(3), fonte-capitolato(14)), casi: ("inoltro",)),
    requisito("guasto", "RF", n: 8,
      [Il sistema deve inoltrare la richiesta al modello, senza restituire errori dovuti alla cache, quando la cache o il Servizio di embedding non sono disponibili, restituiscono un errore o non rispondono entro il tempo massimo della ricerca, oppure quando l'adattamento della risposta salvata non si completa entro quel tempo.],
      priorita: "Obbligatorio",
      fonti: (
        fonte-dominio("la cache è un'aggiunta al proxy e non deve renderlo meno disponibile"),
        fonte-decisione("DE5", ve1118),
      ),
      casi: ("risposta", "inoltro"),
      da-confermare: [Il tempo massimo della ricerca (proposta del gruppo: un valore inferiore al limite di 0,5 s di DE5, perché anche una richiesta che rinuncia alla cache resti entro RNF1).]),
    requisito("errore-modello", "RF", n: 9,
      [Il sistema deve restituire al Client conversazionale la risposta di errore del modello così come la riceve, o un errore di timeout se il modello non ha risposto, quando non riesce nemmeno l'ultimo tentativo.],
      priorita: "Obbligatorio",
      fonti: (fonte-dominio("è il comportamento di LiteLLM senza la cache, che il fork mantiene"),), casi: ("inoltro",)),
    requisito("nuovo-tentativo", "RF", n: 36,
      [Il sistema deve inoltrare di nuovo la richiesta al modello quando riceve una risposta di errore o il modello non risponde entro il suo timeout, fino al numero massimo di tentativi configurato.],
      priorita: "Obbligatorio",
      fonti: (fonte-decisione("DE18", ve1211),), casi: ("inoltro",),
      da-confermare: [Il numero massimo di tentativi predefinito, scelto dal gruppo. Anche il nuovo tentativo dopo un timeout è una proposta del gruppo: DE18 parla solo di errori.]),
    requisito("adattamento", "RF", n: 10,
      [Il sistema deve rimuovere dalla risposta salvata i riferimenti personali all'utente che l'ha originata, come nomi, dati di contatto o rimandi a sue richieste precedenti, prima di restituirla a un altro utente.],
      priorita: "Opzionale",
      fonti: (fonte-riunione("2026-11-18"), fonte-decisione("DE20", ve1211)), casi: ("risposta",), attivita: "adattamento"),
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
      fonti: (fonte-verbale(ve1026, "Perimetro della cache"),), casi: ("risposta", "partizione")),
    requisito("tracciamento-hit", "RF", n: 15,
      [Il sistema deve registrare, per ogni hit semantico, il testo della richiesta preparato per la ricerca, già anonimizzato se l'anonimizzazione è attiva.],
      priorita: "Desiderabile",
      fonti: (fonte-decisione("DE21", ve1211),), casi: ("risposta",), attivita: "registrazione-dati"),
    requisito("provenienza", "RF", n: 37,
      [Il sistema deve indicare al Client conversazionale se la risposta proviene dalla cache o dal modello.],
      priorita: "Opzionale",
      fonti: (fonte-decisione("DE25", ve1211),), casi: ("risposta", "inoltro")),
    requisito("extra-latenza", "RNF", n: 1,
      [Il sistema deve aggiungere meno di 0,5 s al tempo di risposta, al 90° percentile, rispetto al flusso con la sola cache già presente in LiteLLM, per preparazione del testo, embedding e ricerca in cache. Il tempo si misura sul proxy, dalla ricezione della richiesta all'inoltro al modello o alla restituzione della risposta salvata, escluso il tempo del controllo dell'input dei guardrail (RF23).],
      priorita: "Obbligatorio",
      fonti: (fonte-decisione("DE5", ve1118), fonte-decisione("DE11", ve1127), fonte-decisione("DE22", ve1211), su1218), casi: ("risposta",),
      da-confermare: [La proponente ha confermato che si misura il tempo aggiunto dal nostro lavoro, assumendo che l'infrastruttura di LiteLLM regga il carico; il punto di misura è proposto dal gruppo.]),
    requisito("accuratezza", "RNF", n: 2,
      [Il sistema deve dare hit semantici corretti, cioè con una voce la cui domanda è equivalente a quella della richiesta, in almeno l'80% degli hit semantici ottenuti su un insieme di coppie di domande etichettate come equivalenti o non equivalenti, concordato con la proponente e descritto nel #g("piano-di-qualifica", "Piano di Qualifica").],
      priorita: "Desiderabile",
      fonti: (fonte-decisione("D94", vi1215),), casi: ("risposta",),
      da-confermare: [La dimensione dell'insieme di coppie (100-200 elementi, secondo la riunione del 2026-12-18) e chi lo prepara: D94 fissa la soglia dell'80%, ma non dice come si costruisce l'insieme.]),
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
    punto-capitolato(14, [La cache è persistita su #g("redis", "Redis") o su un #g("vector-store", "database vettoriale").],
      esclusione: [È una tecnologia consigliata, non imposta: la scelta spetta alla progettazione e si documenta in una ADR.]),
  ),
)
