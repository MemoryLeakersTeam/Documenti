#import "Dati.typ": campi-dati
#import "Stile.typ": *

#let verbale(
  titolo: "VERBALE DI RIUNIONE N. 01",
  gruppo: "Memory Leakers",
  tipo-documento: "Verbale Interno",
  versione: "1.0.0",
  autore: "",
  verificatore: "",
  stato: "",// Bozza -> Verificato -> Approvato (viene caricato sul sito)
  data: "",
  ora: "",
  luogo: "Google Meet",
  file-nome: "",
  registro-modifiche: (),
  ordine-del-giorno: (),
  partecipanti: (),
  distribuzione: (
    "Membri del gruppo",
    "Committente / Docente"
  ),
  decisioni: (),
  attivita-todo: (),
  mostra-conclusioni-automatiche: true,
  ora-fine-riunione: "11:30",
  ruoli-prossima-settimana: (),
  data-prossima-riunione: none, // accetta sia stringa (deprecato) che datetime; di quest'ultimo la formattazione AAAA-MM-GG è automatica
  firma-responsabile: "",
  firma-esterna: "",
  azienda: "",
  // Dati gestiti dall'automazione del registro, letti dal file accanto al sorgente:
  // dati: yaml("<nome>.yml"). Se ci sono, sostituiscono versione, stato,
  // verificatore, firma-responsabile e registro-modifiche
  dati: none,
  body
) = {
  if dati != none {
    (versione, stato, verificatore, firma-responsabile, registro-modifiche) = campi-dati(dati)
  }

  let data-str = data.display("[year]-[month]-[day]")
  let tipo = tipo-in-chiaro(tipo-documento)

  // Dati letti da Scripts/compila.sh per pubblicare il documento sul sito
  [#metadata((
    titolo: titolo,
    data: data-str,
    stato: stato,
    versione: versione,
    tipo-documento: tipo-documento,
    azienda: azienda,
  )) <documento>]

  show: impianto.with(
    titolo: titolo,
    // Il titolo ripete tipo, azienda e data: in copertina compaiono una volta sola
    titolo-copertina: tipo,
    sottotitolo: azienda,
    gruppo: gruppo,
    tipo-documento: tipo-documento,
    versione: versione,
    stato: stato,
    data: data-str,
    destra: [#tipo, #data-str],
    file-nome: file-nome,
    registro-modifiche: registro-modifiche,
  )

  set heading(numbering: "1.1")

  // Il verbale del 2026-12-01, già approvato, cerca la tabella dei ruoli con il vecchio titolo e lo
  // usa nel link. Il vecchio titolo resta solo per quella ricerca: nel PDF compare sempre il nuovo
  let vecchio-titolo-ruoli = [Tabella Ruoli per la Prossima Settimana]
  let titolo-ruoli = "Tabella ruoli della prossima settimana"
  show heading.where(body: vecchio-titolo-ruoli): heading(level: 2, titolo-ruoli)
  show "Tabella Ruoli per la Prossima Settimana": titolo-ruoli

  // Dettagli della riunione e ordine del giorno
  block(width: 100%, fill: menta, inset: (x: 15pt, y: 17pt), {
    set text(size: 9.75pt)
    set par(leading: 0.8em)
    let dettagli = voci(
      66pt,
      ("Data e ora", [#data-str#if ora != "" [, #ora]]),
      ("Luogo", luogo),
      ("Partecipanti", partecipanti.join(", ")),
      ("Distribuzione", distribuzione.join(", ")),
    )
    if ordine-del-giorno.len() == 0 { dettagli } else {
      grid(
        columns: (1.15fr, 1fr), column-gutter: 24pt,
        dettagli,
        {
          text(font: sans-grassetto, fill: verde)[Ordine del giorno]
          enum(indent: 0pt, ..ordine-del-giorno)
        },
      )
    }
  })

  // Tabelle delle decisioni e delle attività, dopo il testo del verbale
  let testo = {
    body
    show: righe-intere

    if decisioni.len() > 0 [
      == Decisioni prese
      #tabella(
        (11fr, 89fr),
        ("ID", "Decisione"),
        ..decisioni.flatten().chunks(2).map(((id, decisione)) => (codice(carattere: mono-medio, id), decisione)).flatten(),
      )
    ]

    if attivita-todo.len() > 0 [
      == Attività da svolgere
      #tabella(
        (8fr, 39fr, 17fr, 14fr, 12fr, 10fr),
        ("ID", "Attività", "Responsabile", "Scadenza", "Decisione", "Issue"),
        // Le righe da 5 elementi non hanno decisione e issue
        ..attivita-todo.map(((id, nome, descrizione, responsabile, scadenza, ..altro)) => (
          codice(carattere: mono-medio, id),
          [*#nome* \ #descrizione],
          responsabile,
          ..(scadenza, ..if altro.len() == 0 { ([N/D], [N/D]) } else { altro }).map(codice),
        )).flatten(),
      )
    ]
  }

  // Conclusioni, prossima riunione e ruoli
  let chiusura = {
    if mostra-conclusioni-automatiche [
      = Conclusioni
      La riunione si è conclusa alle ore #ora-fine-riunione con la validazione delle attività assegnate.
    ]

    if data-prossima-riunione not in (none, "") {
      let quando = if type(data-prossima-riunione) == datetime {
        data-prossima-riunione.display("[year]-[month]-[day]")
      } else { data-prossima-riunione }
      // Può anche essere un testo, per esempio «da definire»
      if quando.starts-with(regex("\d")) [ La prossima riunione è fissata per il *#quando*.]
      else [ Prossima riunione: *#quando*.]
    }

    if ruoli-prossima-settimana.len() > 0 [
      #heading(level: 2, numbering: none, outlined: false, bookmarked: false, vecchio-titolo-ruoli)
      #tabella((1fr, 2fr), ("Ruolo", "Membro assegnato"), ..ruoli-prossima-settimana.flatten())
    ]
  }

  // La firma resta unita alla chiusura, che ha già 18 pt di distacco sotto la tabella dei ruoli.
  // Se il verbale non ha la chiusura, resta unita alla fine del testo
  if chiusura == none { con-spazio-firma(testo) } else {
    testo
    block(breakable: false, width: 100%, above: 32pt, chiusura + block(height: spazio-firma - 18pt))
  }
  place(bottom, firme(
    (firma-responsabile, "Firma del responsabile di progetto"),
    ..if tipo-documento == "Verbale Esterno" { ((firma-esterna, "Firma del revisore esterno"),) },
  ))
}
