// Analisi dei Requisiti, parte dell'Analista 3: Salvataggio in cache, classificatore e log (issue #142).
// Contiene solo dati, scritti con le funzioni di Templates/AdR.typ: il documento
// analisi-dei-requisiti.typ la stampa e la controlla. Si modifica solo questo file.
// I numeri degli identificativi (n) sono quelli prenotati nel documento Google condiviso;
// un identificativo non ancora prenotato si lascia senza n e mostra la sua chiave.

#import "../../../Templates/AdR.typ": *

#let parte-salvataggio-classificatore-log = parte(
  "Salvataggio in cache, classificatore e log",
  analista: 3,
  introduzione: none,
  casi: (
    caso-d-uso(
      "rifiuto",
      "Registrare e comunicare un controllo non superato",
      sistema: "A",
      origine: (3,),   // DA VERIFICARE: BR dei guardrails
      primario: "Client conversazionale",
      pre: ([Un controllo dei guardrails su input o output della richiesta non è stato superato.],),
      post: (
        [Le informazioni utili sul controllo non superato sono registrate.],
        [Il Client conversazionale ha ricevuto la comunicazione dell'errore.],
      ),
      trigger: [Un controllo dei guardrails su input o output della richiesta non è stato superato.],
      scenario: (
        [Il sistema determina quale controllo non è stato superato e il motivo.],
        [Il sistema registra le informazioni utili sul controllo non superato.],
        [Il sistema comunica al Client conversazionale l'errore.],
      ),
      da-confermare: [quali informazioni registrare (tipo di controllo, fase di input o output, motivo, testo della richiesta, istante) e come comunicare l'errore all'utente, tenendo conto della privacy.],
    ),
  ),
  requisiti: (
    requisito("controllo-input", "RF",
      [Il sistema deve rifiutare una richiesta in cui rileva un tentativo di prompt injection, un tentativo di jailbreak o una domanda non pertinente al dominio aziendale.],
      priorita: "Obbligatorio",
      fonti: (fonte-da-completare("da indicare"),), casi: ("inoltro",), attivita: "guardrails-input"),
    requisito("controllo-output", "RF",
      [Il sistema deve impedire il salvataggio e la restituzione di una risposta del modello in cui rileva allucinazioni.],
      priorita: "Obbligatorio",
      fonti: (fonte-da-completare("da indicare"),), casi: ("inoltro",), attivita: "guardrails-output"),
    requisito("controllo-classificatore", "RF",
      [Il sistema deve escludere dal salvataggio in cache una risposta del modello in cui rileva informazioni sensibili.],
      priorita: "Obbligatorio",
      fonti: (fonte-da-completare("da indicare"),), casi: ("inoltro",), attivita: "classificatore"),
    requisito("registra-rifiuto", "RF",
      [Il sistema deve registrare le informazioni utili su ogni controllo dei guardrails non superato.],
      priorita: "Desiderabile",
      fonti: (fonte-da-completare("da indicare"),), casi: ("rifiuto",)),
    requisito("comunica-rifiuto", "RF",
      [Il sistema deve comunicare al Client conversazionale l'errore quando un controllo dei guardrails non è superato.],
      priorita: "Obbligatorio",
      fonti: (fonte-da-completare("da indicare"),), casi: ("rifiuto",)),
  ),
  attivita: (
    attivita(
      "guardrails-input",
      "Controllo guardrails input",
      caso: "inoltro",
      passi-caso: "il passo 1",
      passi: (
        [Il sistema verifica che la richiesta non contenga tentativi di prompt injection.],
        [Il sistema verifica che la richiesta non contenga tentativi di jailbreak.],
        [Il sistema verifica che la richiesta sia pertinente al dominio aziendale.],
        [Il sistema considera il controllo superato se tutte le verifiche sono positive, altrimenti non superato (scenario 1a).],
      ),
    ),
    attivita(
      "guardrails-output",
      "Controllo guardrails output",
      caso: "inoltro",
      passi-caso: "il passo 4",
      passi: (
        [Il sistema verifica che la risposta del modello non contenga allucinazioni.],
        [Il sistema considera il controllo superato se la verifica è positiva, altrimenti non superato (scenario 4a).],
      ),
    ),
    attivita(
      "classificatore",
      "Controllo classificatore",
      caso: "inoltro",
      passi-caso: "il passo 6",
      passi: (
        [Il sistema verifica se la risposta del modello contiene informazioni sensibili.],
        [Il sistema considera la risposta salvabile in cache se non ne contiene, altrimenti non salvabile (scenario 6a).],
      ),
    ),
  ),
  eliminati: (),
  copertura: (),
)
