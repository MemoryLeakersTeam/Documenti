// Analisi dei Requisiti, parte dell'Analista 1: Flusso della richiesta (issue #140).
// Contiene solo dati, scritti con le funzioni di Templates/AdR.typ: il documento
// analisi-dei-requisiti.typ la stampa e la controlla. Si modifica solo questo file.
// I numeri degli identificativi (n) sono quelli prenotati nel documento Google condiviso;
// un identificativo non ancora prenotato si lascia senza n e mostra la sua chiave.


#import "../../../Templates/AdR.typ": *
#let diagramma(nome) = "/RTB/Generali/analisi-dei-requisiti/diagrammi/" + nome + ".svg"
#let ve1026 = "verbale esterno del 2026-10-26"
#let ve1118 = "verbale esterno del 2026-11-18"
#let ve1127 = "verbale esterno del 2026-11-27"
#let ve1218 = "verbale esterno del 2026-12-18"

#let parte-flusso-richiesta = parte(
  "Flusso di richiesta",
  analista: "Analista Flusso Richiesta",
  introduzione: [
    Questa sezione descrive come il sistema prepara una richiesta prima della ricerca in cache: esclude il #g("system-prompt", "system prompt") e considera fino a $N$ turni precedenti della conversazione, dando priorità all'ultima domanda dell'utente. Il turno singolo è un caso del multiturno, con storico vuoto. Descrive inoltre la classificazione dell'autonomia della domanda rispetto al contesto (desiderabile) e l'#g("anonimizzazione", "anonimizzazione") della richiesta (opzionale).
  ],

  casi: (
    caso-d-uso(
      "preparazione-richiesta",
      "Preparare il testo della richiesta per la ricerca in cache",
      n: 6,
      sistema: "A",
      origine: (1, 2, 3, 4),
      primario: "Client conversazionale",
      pre: (
        [Il proxy è attivo e raggiungibile.],
        [La finestra massima di contesto conversazionale N è configurata nel sistema.],
      ),
      post: (
        [Il sistema ha estratto i soli messaggi dell'utente, senza il system prompt.],
        [Il sistema dispone della rappresentazione autonoma della domanda per la ricerca in cache.],
      ),
      trigger: [Il Client conversazionale invia una richiesta al proxy.],
      scenario: (
        [Il sistema estrae i messaggi dell'utente ed esclude il system prompt.],
        [Il sistema recupera fino a N turni precedenti della conversazione.],
        [Il sistema costruisce la rappresentazione autonoma della domanda dando priorità all'ultima domanda dell'utente.],
      ),
      alternativi: (
        alternativo("1a", [La richiesta contiene dati personali o sensibili e il modulo opzionale di anonimizzazione è attivo.],
          passi: ([Il sistema anonimizza la richiesta (comportamento interno «Anonimizzazione della richiesta»).],),
          esito: [si rientra al passo 2 con il testo anonimizzato.]),
        alternativo("2a", [La conversazione non ha turni precedenti (turno singolo).],
          passi: (
            [Il sistema tratta la finestra dei turni precedenti come vuota.],
            [Il sistema usa il testo della domanda come rappresentazione autonoma.],
          ),
          esito: [il caso d'uso termina con successo.]),
        alternativo("2b", [La conversazione ha più di N turni precedenti.],
          passi: ([Il sistema seleziona soltanto gli N turni più recenti.],),
          esito: [si rientra al passo 3.]),
        alternativo("3a", [L'ultima domanda è già autonoma rispetto alla finestra di contesto.],
          passi: ([Il sistema mantiene l'ultima domanda senza aggiungere il contesto dei turni precedenti.],),
          esito: [il caso d'uso termina con successo.]),
      ),
      errori: (
        errore("1b", [Durante 1a1, l'anonimizzazione della richiesta non riesce.],
          passi: ([Il sistema esclude la richiesta dalla ricerca e dal salvataggio in cache.],),
          esito: [la richiesta va al modello senza passare dalla cache (UC1, scenario 1b).]),
      ),
      // Diagramma condiviso con UC1, che lo include
      diagramma: diagramma("UC1"),
      da-confermare: none,
    ),
  ),

  attivita: (
    attivita(
      "costruzione-rappresentazione",
      "Costruzione della rappresentazione autonoma della domanda",
      caso: "preparazione-richiesta",
      passi-caso: "i passi 2 e 3",
      passi: (
        [Il sistema seleziona al più N turni precedenti della conversazione, i più recenti.],
        [Il sistema combina il contesto rilevante individuato con l'ultima domanda, dando a quest'ultima maggiore rilevanza.],
        [Il sistema rende disponibile la rappresentazione autonoma per la ricerca e il salvataggio in cache.],
      ),
      diagramma: diagramma("attivita-costruzione-rappresentazione"),
    ),
    attivita(
      "classificazione-indipendenza",
      "Classificazione dell'indipendenza della domanda rispetto al contesto",
      caso: "preparazione-richiesta",
      passi-caso: "il passo 3 e lo scenario 3a",
      passi: (
        [Il sistema analizza l'ultima domanda rispetto ai turni della finestra di contesto conversazionale.],
        [Se la finestra conversazionale è vuota, il sistema classifica la domanda come autonoma.],
        [Altrimenti il sistema verifica se la domanda è comprensibile senza i turni precedenti.],
        [Se la domanda è autonoma, il sistema ne mantiene il testo originale (UC6, scenario 3a).],
        [Se la domanda dipende dal contesto, il sistema costruisce la rappresentazione autonoma (UC6, passo 3).],
      ),
      diagramma: diagramma("attivita-classificazione-indipendenza"),
    ),
    attivita(
      "anonimizzazione-richiesta",
      "Anonimizzazione della richiesta",
      caso: "preparazione-richiesta",
      passi-caso: "il passo 1 (scenario alternativo 1a e scenario di errore 1b)",
      passi: (
        [Il sistema individua i dati personali o sensibili nel testo della richiesta.],
        [Il sistema maschera o rimuove i dati individuati.],
        [Se l'anonimizzazione riesce, il sistema passa il testo anonimizzato alle fasi successive di preparazione.],
        [Se l'anonimizzazione fallisce, il sistema esclude la richiesta dalla ricerca e dal salvataggio in cache (UC6, scenario di errore 1b) e la passa al modello (UC1, scenario 1b).],
      ),
    diagramma: diagramma("attivita-anonimizzazione-richiesta"),
    ),
  ),

  requisiti: (
    requisito("fork-litellm", "RV", n: 2,
      [Il sistema deve estendere LiteLLM tramite fork dalla versione 1.91.2 senza reimplementare il proxy né introdurre #g("middleware", "middleware") esterni.],
      priorita: "Obbligatorio",
      fonti: (
        fonte-capitolato(14), fonte-capitolato(17),
        fonte-verbale(ve1026, "Versione di LiteLLM in produzione"),
        fonte-verbale(ve1026, "Modalità di integrazione con LiteLLM"),
        fonte-riunione("2026-11-18"), fonte-decisione("DE26", ve1218),
      )),
    requisito("esclusione-system-prompt", "RF", n: 16,
      [Il sistema deve escludere il system prompt dal testo usato per la ricerca semantica e per il salvataggio in cache.],
      priorita: "Obbligatorio",
      fonti: (fonte-verbale(ve1118, "Conversazioni multi-turno e system prompt"),),
      casi: ("preparazione-richiesta",)),
    requisito("turno-singolo", "RF", n: 17,
      [Il sistema deve trattare una richiesta a turno singolo come caso del multiturno con finestra vuota, usando il testo della domanda senza riformularlo.],
      priorita: "Obbligatorio",
      fonti: (fonte-riunione("2026-11-18"),),
      casi: ("preparazione-richiesta",)),
    requisito("contesto-multiturno", "RF", n: 18,
      [Il sistema deve costruire una rappresentazione autonoma dell'ultima domanda con il contesto necessario ricavato dai turni precedenti.],
      priorita: "Obbligatorio",
      fonti: (fonte-decisione("DE7", ve1118),),
      casi: ("preparazione-richiesta",),
      attivita: "costruzione-rappresentazione"),
    requisito("finestra-contesto-conversazionale", "RF", n: 19,
      [Il sistema deve considerare al più N turni precedenti di una conversazione, con N configurabile e valore iniziale 10.],
      priorita: "Obbligatorio",
      fonti: (fonte-verbale(ve1118, "Conversazioni multi-turno e system prompt"),),
      casi: ("preparazione-richiesta",),
      attivita: "costruzione-rappresentazione"),
    requisito("priorita-ultima-domanda", "RF", n: 20,
      [Il sistema deve dare all'ultima domanda dell'utente più rilevanza che ai turni precedenti nella rappresentazione autonoma.],
      priorita: "Obbligatorio",
      fonti: (fonte-decisione("DE7", ve1118),),
      casi: ("preparazione-richiesta",),
      attivita: "costruzione-rappresentazione"),
    requisito("classificazione-indipendenza", "RF", n: 21,
      [Il sistema deve classificare l'ultima domanda come autonoma oppure dipendente dal contesto sulla base della finestra di contesto.],
      priorita: "Desiderabile",
      fonti: (fonte-riunione("2026-11-18"), fonte-decisione("DE13", ve1127)),
      casi: ("preparazione-richiesta",),
      attivita: "classificazione-indipendenza"),
    requisito("anonimizzazione", "RF", n: 22,
      [Il sistema deve mascherare o rimuovere i dati personali o sensibili dal testo della richiesta prima della ricerca e del salvataggio nella cache semantica.],
      priorita: "Opzionale",
      fonti: (fonte-capitolato(5), fonte-verbale(ve1026, "Layer di anonimizzazione"), fonte-riunione("2026-11-18")),
      casi: ("preparazione-richiesta",),
      attivita: "anonimizzazione-richiesta"),
    requisito("anonimizzazione-fallita", "RF", n: 85,
      [Il sistema deve inoltrare al modello, senza cercarla né salvarla in cache, una richiesta di cui non è riuscito ad anonimizzare il testo.],
      priorita: "Opzionale",
      fonti: (fonte-capitolato(5), fonte-verbale(ve1026, "Layer di anonimizzazione"), fonte-riunione("2026-11-18"), fonte-dominio("un testo che può contenere ancora dati personali non deve entrare in una cache condivisa")),
      casi: ("preparazione-richiesta", "risposta"),
      attivita: "anonimizzazione-richiesta"),
  ),



  eliminati: (
    eliminato("UC", 7, "Anonimizzazione ricondotta a comportamento interno, descritto con un diagramma di attività."),
  ),

  copertura: (
    punto-capitolato(17, [Vincolo di architettura: LiteLLM come proxy base, da non reinventare.],
      requisiti: ("fork-litellm",)),
    punto-capitolato(5, [L'orchestratore (LiteLLM Gateway) comprende un #g("anonymizer", "Anonymizer").],
      requisiti: ("anonimizzazione", "anonimizzazione-fallita")),
  ),
)