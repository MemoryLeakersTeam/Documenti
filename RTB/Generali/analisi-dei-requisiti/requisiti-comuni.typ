// Analisi dei Requisiti, requisiti comuni a tutto il prodotto (issue #185).
// Contiene solo dati, scritti con le funzioni di Templates/AdR.typ: il documento
// analisi-dei-requisiti.typ la stampa e la controlla. Si modifica solo questo file.
// Non ha casi d'uso né BR: i suoi requisiti sono vincoli e qualità che valgono per tutto il prodotto.
// I numeri degli identificativi (n) sono quelli prenotati nel documento Google condiviso.

#import "../../../Templates/AdR.typ": *

#let ve1026 = "verbale esterno del 2026-10-26"

#let parte-requisiti-comuni = parte(
  "Requisiti comuni",
  introduzione: [
    Questa parte raccoglie i requisiti che non nascono da un caso d'uso ma valgono per tutto il prodotto: i vincoli di architettura, di qualità e di licenza posti dal capitolato e dalla proponente. Non derivano da un Business Requirement, perché non dicono perché il prodotto esiste: si tracciano alle loro fonti e alla tabella di copertura.
  ],

  requisiti: (
    requisito("logica-originale", "RV", n: 9,
      [Il sistema deve contenere una logica originale sostanziale per la cache semantica e per la dashboard FinOps, sviluppata dal gruppo e non ripresa da prodotti esistenti.],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(17),)),
    requisito("librerie-open-source", "RV", n: 10,
      [Il sistema deve usare, per la #g("ricerca-vettoriale", "ricerca vettoriale") e il calcolo della similarità, solo librerie open source consolidate, il cui funzionamento è documentato e verificabile.],
      priorita: "Obbligatorio",
      fonti: (fonte-verbale(ve1026, "Riuso di librerie vettoriali"),)),
    requisito("licenza-open-source", "RV", n: 11,
      [Il sistema deve essere rilasciato con una licenza open source.],
      priorita: "Obbligatorio",
      fonti: (fonte-verbale(ve1026, "Licenza di rilascio"),)),
    requisito("git-adr", "RV", n: 12,
      [Il sistema deve essere sviluppato in un #g("repository", "repository") Git, con le scelte di architettura documentate in Architecture Decision Records (ADR).],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(15),)),
    requisito("test-separati", "RV", n: 13,
      [Il sistema deve avere i test deterministici separati dalla valutazione probabilistica della cache semantica, come stabilisce il Piano di Qualifica nella sezione «Verifica del codice».],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(17),)),
    requisito("copertura-test", "RNF", n: 6,
      [Il sistema deve avere test automatici che coprono almeno il 70% delle istruzioni del codice prodotto, misurate con la metrica MPD-10 del Piano di Qualifica.],
      priorita: "Obbligatorio",
      fonti: (fonte-capitolato(15), fonte-capitolato(17))),
  ),

  eliminati: (
    eliminato("BR", 9, "I vincoli di architettura, qualità e licenza non dicono perché il prodotto esiste, come vuole un BR: sono i requisiti comuni RV9-RV13 e RNF6."),
  ),

  copertura: (
    punto-capitolato(10, [I dati personali e i segreti aziendali vanno protetti.], requisiti: ("esclusione-sensibili", "anonimizzazione")),
    punto-capitolato(15, [Si consegna un MVP funzionante, con proxy, cache semantica e dashboard FinOps integrati.],
      esclusione: [È il prodotto nel suo insieme: lo realizzano tutti i requisiti obbligatori, non uno in particolare.]),
    punto-capitolato(15, [Si consegnano il documento dei requisiti, i diagrammi UML (casi d'uso, sequenza, componenti) e lo schema dei dati (anche slide 18).],
      esclusione: [Sono documenti del progetto, non caratteristiche del sistema.]),
    punto-capitolato(15, [Le scelte di architettura sono documentate con diagrammi e Architecture Decision Records (ADR).], requisiti: ("git-adr",)),
    punto-capitolato(15, [Il codice è coperto da test automatici di unità e di integrazione, con almeno il 70% di copertura e il report di copertura.], requisiti: ("copertura-test",)),
    punto-capitolato(15, [Il #g("codice-sorgente", "codice sorgente") è versionato in un repository Git.], requisiti: ("git-adr",)),
    punto-capitolato(15, [Dopo il collaudo si consegnano i bug report.],
      esclusione: [È un prodotto del #g("processo", "processo") di collaudo, non una caratteristica del sistema: lo regolano le Norme di Progetto e il Piano di Qualifica.]),
    punto-capitolato(17, [La logica su cache semantica e FinOps deve essere originale in modo sostanziale.], requisiti: ("logica-originale",)),
    punto-capitolato(17, [Il design è modulare ed estendibile per funzioni future.],
      esclusione: [È una qualità della progettazione, non un comportamento osservabile del sistema: si verifica nella Specifica Tecnica, sulle scelte di architettura e sulle ADR (RV12).]),
    punto-capitolato(17, [I test coprono almeno il 70% del codice prodotto.], requisiti: ("copertura-test",)),
    punto-capitolato(17, [I test deterministici sono separati dalla valutazione probabilistica.], requisiti: ("test-separati",)),
    punto-capitolato(17, [Il processo prevede il design thinking, un PoC di fattibilità e stand-up periodici con la proponente (anche slide 18).],
      esclusione: [Sono attività del progetto, non caratteristiche del sistema: sono pianificate nel Piano di Progetto.]),
    punto-capitolato(17, [I requisiti si sviluppano con lo #g("user-story-mapping", "User Story Mapping") (anche slide 15).],
      esclusione: [Dopo il confronto con la proponente, il gruppo ha deciso che bastano i casi d'uso e i requisiti (D59 del verbale interno del 2026-12-09).]),
    punto-capitolato(18, [Prima dell'implementazione si condivide il piano dei test di unità.],
      esclusione: [È un documento del progetto: i test sono nel Piano di Qualifica, la copertura richiesta è in RNF6.]),
  ),
)
