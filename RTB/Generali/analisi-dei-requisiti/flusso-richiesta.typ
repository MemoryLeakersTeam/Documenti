// Analisi dei Requisiti, parte dell'Analista 1: Flusso della richiesta (issue #140).
// Contiene solo dati, scritti con le funzioni di Templates/AdR.typ: il documento
// analisi-dei-requisiti.typ la stampa e la controlla. Si modifica solo questo file.
// I numeri degli identificativi (n) sono quelli prenotati nel documento Google condiviso;
// un identificativo non ancora prenotato si lascia senza n e mostra la sua chiave.


#import "../../../Templates/AdR.typ": *
#let diagramma(nome) = "/RTB/Generali/analisi-dei-requisiti/diagrammi/" + nome + ".svg"

#let parte-flusso-richiesta = parte(
  "Flusso di richiesta",
  analista: "Analista Flusso Richiesta",
  introduzione: [
    Questa sezione descrive come il sistema prepara una richiesta prima della ricerca in cache: esclude il #g("system-prompt", "system prompt") e considera fino a $N$ messaggi precedenti della conversazione, dando priorità all'ultima domanda dell'utente. Il turno singolo è un caso del multiturno, con storico vuoto. Descrive inoltre la classificazione dell'autonomia della domanda rispetto al contesto (desiderabile) e l'#g("anonimizzazione", "anonimizzazione") della richiesta (opzionale).
  ],

  casi: (
    caso-d-uso(
      "intercettare-richiesta",
      "Preparare il testo della richiesta per la ricerca in cache",
      n: 6,
      sistema: "A",
      origine: (1, 2, 3),
      primario: "Client conversazionale",
      pre: (
        [Il proxy è attivo e raggiungibile.],
        [La finestra massima di contesto N è configurata nel sistema.],
      ),
      post: (
        [Il sistema ha estratto i soli messaggi dell'utente, senza il system prompt.],
        [Il sistema dispone della rappresentazione autonoma della domanda per la ricerca in cache.],
      ),
      trigger: [Il Client conversazionale invia una richiesta al proxy.],
      scenario: (
        [Il sistema estrae i messaggi dell'utente ed esclude il system prompt.],
        [Il sistema recupera fino a N messaggi precedenti della conversazione.],
        [Il sistema costruisce la rappresentazione autonoma della domanda dando priorità all'ultima domanda dell'utente.],
      ),
      alternativi: (
        alternativo("1a", [La richiesta contiene dati personali o sensibili e il modulo opzionale di anonimizzazione è attivo.],
          estende: "anonimizzare-richiesta",
          esito: [si rientra al passo 2, anche se l'anonimizzazione fallisce.]),
        alternativo("2a", [La conversazione non ha messaggi precedenti (turno singolo).],
          passi: (
            [Il sistema tratta la finestra dei messaggi precedenti come vuota.],
            [Il sistema usa il testo della domanda come rappresentazione autonoma.],
          ),
          esito: [il caso d'uso termina con successo.]),
        alternativo("2b", [La conversazione ha più di N messaggi precedenti.],
          passi: ([Il sistema seleziona soltanto gli N messaggi più recenti.],),
          esito: [si rientra al passo 3.]),
        alternativo("3a", [L'ultima domanda è già autonoma rispetto alla finestra di contesto.],
          passi: ([Il sistema mantiene l'ultima domanda senza aggiungere il contesto dei turni precedenti.],),
          esito: [il caso d'uso termina con successo.]),
      ),
      diagramma: none,
      da-confermare: none,
      da-completare: (
        [UC1 deve includere questo caso d'uso],
      ),
    ),

    caso-d-uso(
      "anonimizzare-richiesta",
      "Anonimizzare i dati sensibili della richiesta",
      n: 7,
      sistema: "A",
      origine: (4,),
      primario: "Client conversazionale",
      pre: ([Il modulo opzionale di anonimizzazione è attivo],),
      post: (
        [I dati personali o sensibili rilevati sono mascherati o rimossi dal testo usato per la cache.],
        [La domanda anonimizzata può essere conservata, mentre i contenuti con vincoli di privacy non vengono salvati in cache.],
      ),
      trigger:[Il Client conversazionale invia una richiesta contenente dati sensibili al proxy],
      scenario: (
        [Il sistema individua i dati personali o sensibili nel testo della richiesta.],
        [Il sistema maschera o rimuove i dati individuati.],
        [Il sistema passa il testo anonimizzato alle fasi successive di preparazione.],
      ),
      alternativi: (
        alternativo("2a", [L'anonimizzazione fallisce.],
          passi: ([Il sistema esclude la richiesta dal salvataggio in cache.],),
          esito: [il caso d'uso fallisce.]),
      ),
      diagramma: diagramma("UC7"),
    ),
  ),

  attivita: (
    attivita(
      "costruzione-rappresentazione",
      "Costruzione della rappresentazione autonoma della domanda",
      caso: "intercettare-richiesta",
      passi-caso: "i passi 2 e 3",
      passi: (
        [Il sistema seleziona al più N messaggi precedenti della conversazione, i più recenti.],
        [Il sistema combina il contesto rilevante individuato con l'ultima domanda, dando a quest'ultima maggiore rilevanza.],
        [Il sistema rende disponibile la rappresentazione autonoma per la ricerca e il salvataggio in cache.],
      ),
      diagramma: diagramma("attività-costruzione-rappresentazione"),
    ),
    attivita(
      "classificazione-indipendenza",
      "Classificazione dell'indipendenza della domanda rispetto al contesto",
      caso: "intercettare-richiesta",
      passi-caso: "il passo 3 e lo scenario 3a",
      passi: (
        [Il sistema analizza l'ultima domanda rispetto ai messaggi della finestra di contesto.],
        [Se la finestra è vuota, il sistema classifica la domanda come autonoma.],
        [Altrimenti il sistema verifica se la domanda è comprensibile senza i messaggi precedenti.],
        [Se la domanda è autonoma, il sistema ne mantiene il testo originale (UC6, scenario 3a).],
        [Se la domanda dipende dal contesto, il sistema costruisce la rappresentazione autonoma (UC6, passo 3).],
      ),
      diagramma: diagramma("attività-classificazione-indipendenza"),
    ),
    //Da valutare se questa o UC7. Nel caso si scelga questa vari cambiamenti in UC6, eliminati e altro
    attivita(
      "anonimizzazione-richiesta",
      "Anonimizzazione della richiesta",
      caso: "intercettare-richiesta",
      passi-caso: "il passo 1 (scenario 1a)",
      passi: (
        [Il sistema individua i dati personali o sensibili nel testo della richiesta.],
        [Il sistema maschera o rimuove i dati individuati.],
        [Se l'anonimizzazione riesce, il sistema passa il testo anonimizzato alle fasi successive di preparazione.],
        [Se l'anonimizzazione fallisce, il sistema esclude la richiesta dal salvataggio in cache.],
      ),
    diagramma: diagramma("attività-anonimizzazione-richiesta"),
    ),
  ),

  requisiti: (
    requisito("fork-litellm", "RV", n: 2,
      [Il sistema deve estendere LiteLLM tramite fork dalla versione 1.91.2 senza reimplementare il proxy né introdurre middleware esterni non necessari.],
      priorita: "Obbligatorio",
      fonti: (
        fonte-capitolato(14), fonte-capitolato(17),
        fonte-verbale("verbale esterno del 2026-10-26", "Versione di LiteLLM in produzione"),
        fonte-riunione("2026-11-18"),
      ),
      casi: ("intercettare-richiesta",)),
    requisito("esclusione-system-prompt", "RF", n: 16,
      [Il sistema deve escludere il system prompt dal testo usato per la ricerca semantica e per il salvataggio in cache.],
      priorita: "Obbligatorio",
      fonti: (fonte-riunione("2026-11-18"),),
      casi: ("intercettare-richiesta",)),
    requisito("turno-singolo", "RF", n: 17,
      [Il sistema deve trattare una richiesta a turno singolo come caso del multiturno con finestra vuota, usando il testo della domanda senza riformularlo.],
      priorita: "Obbligatorio",
      fonti: (fonte-riunione("2026-11-18"),),
      casi: ("intercettare-richiesta",)),
    requisito("contesto-multiturno", "RF", n: 18,
      [Il sistema deve costruire una rappresentazione autonoma dell'ultima domanda con il contesto necessario ricavato dai turni precedenti.],
      priorita: "Obbligatorio",
      fonti: (fonte-riunione("2026-11-18"),),
      casi: ("intercettare-richiesta",),
      attivita: "costruzione-rappresentazione"),
    requisito("finestra-contesto", "RF", n: 19,
      [Il sistema deve considerare al più N messaggi precedenti di una conversazione, con N configurabile e valore iniziale 10.],
      priorita: "Obbligatorio",
      fonti: (fonte-riunione("2026-11-18"),),
      casi: ("intercettare-richiesta",),
      attivita: "costruzione-rappresentazione"),
    requisito("priorita-ultima-domanda", "RF", n: 20,
      [Il sistema deve dare all'ultima domanda dell'utente più rilevanza che ai messaggi precedenti nella rappresentazione autonoma.],
      priorita: "Obbligatorio",
      fonti: (fonte-riunione("2026-11-18"),),
      casi: ("intercettare-richiesta",),
      attivita: "costruzione-rappresentazione"),
    requisito("classificazione-indipendenza", "RF", n: 21,
      [Il sistema deve classificare l'ultima domanda come autonoma oppure dipendente dal contesto sulla base della finestra di contesto.],
      priorita: "Desiderabile",
      fonti: (fonte-riunione("2026-11-18"),),
      casi: ("intercettare-richiesta",),
      attivita: "classificazione-indipendenza"),
    requisito("anonimizzazione", "RF", n: 22,
      [Il sistema deve poter mascherare o rimuovere i dati personali o sensibili della richiesta prima della ricerca e del salvataggio nella cache semantica, conservando la domanda ed evitando il salvataggio in cache dei contenuti con vincoli di privacy.],
      priorita: "Opzionale",
      fonti: (fonte-capitolato(5), fonte-riunione("2026-11-18")),
      casi: ("anonimizzare-richiesta",),
      attivita: "anonimizzazione-richiesta"),
  ),



  eliminati: (),

  copertura: (
    punto-capitolato(17, [Vincolo di architettura: LiteLLM come proxy base, da non reinventare.],
      requisiti: ("fork-litellm",)),
    punto-capitolato(5, [L'orchestratore (LiteLLM Gateway) comprende un Anonymizer.],
      requisiti: ("anonimizzazione",)),
  ),
)