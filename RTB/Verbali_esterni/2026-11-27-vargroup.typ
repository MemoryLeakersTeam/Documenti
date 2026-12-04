#import "../../Templates/Verbali.typ": verbale

#let g(id, termine) = {
  show underline: it => it.body
  link("https://memoryleakersteam.github.io/glossario#" + id)[
    #set text(fill: black)
    #termine#sub[G]
  ]
}

#show: verbale.with(
  dati: yaml("2026-11-27-vargroup.yml"),
  titolo: "Verbale riunione esterna con Var Group del 2026-11-27",
  tipo-documento: "Verbale Esterno",
  azienda: "Var Group",
  data: datetime(year: 2026, month: 11, day: 27),
  ora: "16:30 - 17:00",
  luogo: "Microsoft Teams",
  file-nome: "2026-11-27-vargroup.pdf",
  gruppo: "Memory Leakers",
  ordine-del-giorno: (
    [Calendario formazione],
    [Validazione architettura e diagramma di flusso],
    [Costi, modelli e dati per le previsioni],
  ),
  partecipanti: (
    "Alessio Borgheresi (Var Group)",
    "Michele Massaro (Var Group)",
    "Jacopo De Donà",
    "Jacopo Franco",
    "Matteo Marcon",
    "Riccardo Peresson",
    "Paolo Prevedello Ramirez",
    "Chiara Protopapa",
  ),
  distribuzione: (
    "Memory Leakers",
    "Var Group",
    "Prof. Riccardo Cardin",
    "Prof. Tullio Vardanega"
  ),
  ora-fine-riunione: "17:00",
  data-prossima-riunione: "2026-12-04",
  mostra-conclusioni-automatiche: true,
  firma-esterna: "",

  decisioni: (
    (
      [DE10],
      [Adottare un approccio incrementale, partendo da una soluzione semplice e aumentandone la complessità in modo graduale]
    ),
    (
      [DE11],
      [Gestire in modo asincrono il calcolo dell'embedding per associare il contesto, così da non impattare sul vincolo di latenza di 0.5 s]
    ),
    (
      [DE12],
      [Testare sia l'uso di un LLM sia un approccio misto per l'elaborazione del contesto, confrontandoli con benchmark qualitativi]
    ),
    (
      [DE13],
      [Introdurre un classificatore che verifichi se la domanda contiene già un contesto autosufficiente o richiede il recupero dallo storico]
    ),
    (
      [DE14],
      [Fissare il calendario della formazione: Embedding (2026-12-10), LiteLLM (2026-12-02), Dashboard React (da confermare)]
    ),
    (
      [DE15],
      [Utilizzare la chat di Teams per porre domande utili alla stesura dell'analisi dei requisiti qualora le riunioni si dilunghino]
    )
  ),
  attivita-todo: (
    (
      [AE8],
      [Invio delle domande su teams],
      [Inviare a Var Group le richieste di chiarimento emerse durante l'attività di analisi dei requisiti.],
      [Matteo Marcon],
      [2026-11-30],
      [DE15],
      [#link("https://github.com/MemoryLeakersTeam/Documenti/issues/129")[\#129]],  
    ),
  ),
)

= Introduzione
Il presente documento riporta quanto abbiamo discusso durante la riunione con la #g("proponente")[proponente] *Var Group S.p.A.*, tenutasi in data *2026-11-27*.
L'incontro ha avuto l'obiettivo di validare le proposte architetturali e il diagramma di flusso elaborati dopo la sessione del 2026-11-18, definire la gestione del contesto nelle #g("conversazioni-multi-turno")[conversazioni multi-turno], chiarire i listini dei costi e concordare il calendario della formazione.

= Resoconto

== Calendario della formazione
Abbiamo concordato con la proponente le date degli incontri formativi:
- *#g("modelli-di-embedding")[Embedding]*: giovedì *2026-12-10*, dalle ore *14:00* alle ore *16:00*;
- *#g("litellm")[LiteLLM]*: mercoledì *2026-12-02*, dalle ore *15:00* alle ore *18:00*;
- *#g("dashboard")[Dashboard] React*: Var Group deve ancora confermare le tempistiche.

== Architettura, diagramma di flusso e gestione multi-turno
Var Group ha validato tutte le proposte architetturali presentate. Il consiglio è di *partire da una soluzione semplice*, per evitare complessità premature, aumentando poi la complessità in modo graduale.

Per la gestione del contesto nelle conversazioni multi-turno e il rispetto del vincolo di latenza di *0.5 s* abbiamo osservato che:
- se il calcolo dell'embedding della domanda, usato per associare il contesto, è gestito in modo *#g("asincrona")[asincrono]*, non impatta sul vincolo di latenza;
- l'uso di un *#g("llm")[LLM]* per l'elaborazione del contesto garantisce risultati qualitativamente migliori, ma rischia di superare la soglia dei 0.5 s; occorre comunque ottimizzare i tempi per restare sotto tale limite;
- è consigliato testare anche un *approccio misto* e confrontare le due modalità tramite *benchmark qualitativi*, tenendo presente che mantenere lo stato facilita gli *hit* nella *#g("cache-semantica")[cache semantica]*.

Var Group ha inoltre apprezzato l'idea di introdurre un #g("classificatore")[classificatore] dedicato a verificare preventivamente se la singola domanda contiene già un contesto autosufficiente o se necessita di recupero dallo storico.

== Costi, modelli e dati per le previsioni
Abbiamo chiarito i listini di riferimento per le stime dei costi:
- *Layer 1 (Anthropic)*: listino Claude Enterprise, con fatturazione a consumo di token per singolo modello;
- *Layer 2 (#g("aws-bedrock")[AWS Bedrock])*: listino pubblico con costo a token sulla region *EU (Francoforte)*. I costi variano anche in base alla region selezionata.

Per le previsioni di consumo (FinOps), Var Group fornirà dataset storici suddivisi per team con granularità mensile. I dati non saranno particolarmente estesi; seguiranno aggiornamenti su modalità e tempistiche di consegna.

== Comunicazione
È stato approvato l'invio di domande direttamente nella chat di #g("microsoft-teams")[Microsoft Teams] per la stesura dell'*#g("analisi-dei-requisiti")[analisi dei requisiti]*, qualora le riunioni dovessero dilungarsi oltre il previsto.

= Decisioni e attività
Di seguito riportiamo le decisioni prese durante l'incontro e le relative attività individuate per darne seguito.