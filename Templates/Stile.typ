// Stile comune dei documenti: colori, caratteri, tabelle, pagine e firma.
// Verbali.typ e DocumentiGenerici.typ lo usano con `impianto`; i documenti ne usano `tabella`
// e `scheda`. Colori e caratteri si cambiano solo qui.
// Le misure vengono dalle tavole approvate (issue #199), in px: 1 px = 0,75 pt.

// ---------------------------------------------------------------------------
// Colori e caratteri
// ---------------------------------------------------------------------------

#let verde = rgb("#305b57") // titoli, intestazioni delle tabelle, copertina
#let verde-testo = rgb("#2d6962") // testo piccolo e link
#let inchiostro = rgb("#26393a") // testo
#let grigio = rgb("#4a6063") // etichette, intestazione e piè di pagina
#let menta = rgb("#eaf7f2") // fondo dei riquadri
#let linee = rgb("#d3e0dc") // linee sottili
#let salvia = rgb("#a9c8c1") // linea tra etichette e valori
// Verde medio #41837b è solo nei due SVG (logo e motivo della copertina)

// Typst vede i pesi di IBM Plex come famiglie separate e con `weight` non li trova:
// `impianto` le imposta per *testo*, titoli e `weight: "bold"`
#let sans = "IBM Plex Sans"
#let sans-medio = "IBM Plex Sans Medm"
#let sans-grassetto = "IBM Plex Sans SmBld"
#let mono = "IBM Plex Mono"
#let mono-medio = "IBM Plex Mono Medm"
#let mono-grassetto = "IBM Plex Mono SmBld"

// Date, versioni e identificativi messi dal template
#let codice(contenuto, carattere: mono) = text(font: carattere, size: 0.95em, contenuto)

// Termine del glossario, con il pedice G
#let gloss(term, url: none) = {
  let t = [#term#sub[G]]
  if url == none or url == "" { t } else { link(url)[#t] }
}

// ---------------------------------------------------------------------------
// Tabelle
// ---------------------------------------------------------------------------

// Aspetto comune di `tabella` e `scheda`: testo più piccolo e solo linee orizzontali.
// `bordo` dà le linee di una cella a partire dalla riga
#let stile-tabella(colonne, bordo, ..celle) = {
  set text(size: 0.92em)
  set par(leading: 0.75em, spacing: 0.9em, linebreaks: "simple")
  // Solo le parole lunghe vanno a capo con il trattino: in una colonna stretta uscirebbero dalla cella
  show regex("\\p{L}{12,}"): set text(hyphenate: true)
  show table: set block(below: 18pt)
  table(
    columns: colonne,
    inset: (left: 0pt, right: 9pt, y: 9.4pt),
    align: left + top,
    stroke: (_, y) => bordo(y),
    ..celle,
  )
}

// Tabella con intestazione, ripetuta su ogni pagina:
// #tabella((auto, 1fr), ("Codice", "Descrizione"), [R1], [Primo], [R2], [Secondo])
#let tabella(colonne, intestazione, ..celle) = stile-tabella(
  colonne,
  y => (bottom: if y == 0 { 1.5pt + verde } else { 0.75pt + linee }),
  table.header(..intestazione.map(t => table.cell(
    align: bottom,
    inset: (top: 2pt),
    text(font: sans-grassetto, size: 0.94em, fill: verde, t),
  ))),
  ..celle,
)

// Tabella senza intestazione, con un'etichetta e il suo contenuto su ogni riga:
// #scheda((auto, 1fr), [*Chi*], [Responsabile], [*Input*], [Ordine del giorno])
#let scheda(colonne, ..celle) = stile-tabella(
  colonne,
  y => (top: if y == 0 { 0.75pt + linee }, bottom: 0.75pt + linee),
  ..celle,
)

// Per le tabelle dei template, che hanno righe brevi: una riga non si divide tra due pagine.
// `tabella` da sola la divide, perché una riga più alta della pagina verrebbe tagliata
#let righe-intere(contenuto) = {
  set table.cell(breakable: false)
  contenuto
}

// Coppie etichetta e valore, divise da una linea verticale. Lo spazio tra le righe è dentro le
// celle, perché la linea non si interrompa
#let voci(larghezza, ..coppie) = grid(
  columns: (larghezza, 1fr),
  inset: (x, y) => (
    left: if x == 0 { 0pt } else { 12pt },
    right: 0pt,
    top: if y == 0 { 0pt } else { 0.675em },
    bottom: if y == coppie.pos().len() - 1 { 0pt } else { 0.675em },
  ),
  stroke: (x, _) => if x == 1 { (left: 0.75pt + salvia) },
  ..coppie.pos().map(((etichetta, valore)) => (text(fill: grigio, etichetta), valore)).flatten(),
)

// ---------------------------------------------------------------------------
// Firma
// ---------------------------------------------------------------------------

// Spazio occupato dalla firma in fondo alla pagina, compreso il distacco dal testo
#let spazio-firma = 96pt

// Una firma per ogni coppia (nome, ruolo); il nome è vuoto finché il documento non è firmato
#let firme(..coppie) = {
  let una((nome, ruolo)) = {
    block(height: 33pt, width: 100%, below: 8pt, stroke: (bottom: 0.75pt + inchiostro), inset: (bottom: 5pt))[
      #set align(bottom)
      #text(font: "Dancing Script", size: 17pt, nome)
    ]
    text(size: 9pt, fill: grigio, ruolo)
  }
  let colonne = coppie.pos().map(una)
  // Una firma sola sta a destra
  if colonne.len() == 1 { colonne.insert(0, []) }
  grid(columns: (1fr,) * colonne.len(), column-gutter: 36pt, inset: (bottom: 9pt), ..colonne)
}

// Lascia dopo `corpo` lo spazio della firma, unito alla fine dell'ultimo elemento: se non
// c'è posto passa alla pagina nuova solo quella parte (le ultime due righe di un testo, l'ultima
// voce di un elenco, l'ultima riga di una tabella), così la firma non resta mai da sola.
// Un elemento di altro tipo (figura, blocco...) non si può dividere e passa intero
#let con-spazio-firma(corpo) = {
  let riserva = block(height: spazio-firma)
  let sequenza = [a *b*].func()
  let in-riga = (
    text, strong, emph, link, ref, sub, super, raw, smartquote, footnote, underline, highlight, box, h, [#sym.arrow].func(),
  )
  let vuoto(c) = c.func() in ([ ].func(), parbreak, linebreak) or c == [] or (
    c.has("child") and vuoto(c.child)
  )

  // Ultima riga della tabella e spazio restano uniti con una colonna in più, larga zero,
  // la cui ultima cella occupa entrambe le righe e non si può dividere
  let con-tabella(c) = {
    let campi = c.fields()
    let figli = campi.remove("children")
    let colonne = campi.remove("columns")
    let (testa, celle) = (figli.filter(f => f.func() == table.header), figli.filter(f => f.func() != table.header))
    table(
      columns: (..colonne, 0pt),
      ..campi,
      ..testa.map(t => table.header(..t.children, [])),
      ..celle.chunks(colonne.len()).map(riga => (..riga, [])).flatten().slice(0, -1),
      table.cell(rowspan: 2, breakable: false, stroke: none)[],
      table.cell(colspan: colonne.len(), stroke: none, inset: 0pt, riserva),
    )
  }
  let semplice(c) = {
    let figli = c.children.filter(f => f.func() != table.header)
    let n = if type(c.columns) == array { c.columns.len() } else { 0 }
    n > 0 and calc.rem(figli.len(), n) == 0 and figli.all(f => (
      f.func() == table.cell and not ("x", "y", "colspan", "rowspan").any(k => f.has(k))
    ))
  }

  let scendi(c) = {
    let tipo = c.func()
    if vuoto(c) {
      c + riserva
    } else if c.has("child") and c.has("styles") {
      tipo(scendi(c.child), c.styles)
    } else if tipo == sequenza {
      let figli = c.children
      while figli.len() > 1 and vuoto(figli.last()) { _ = figli.pop() }
      figli.slice(0, -1).join() + scendi(figli.last())
    } else if tipo in (list, enum) {
      let campi = c.fields()
      let figli = campi.remove("children")
      tipo(..campi, ..figli.slice(0, -1), scendi(figli.last()))
    } else if tipo == list.item {
      list.item(scendi(c.body))
    } else if tipo == enum.item {
      enum.item(c.at("number", default: auto), scendi(c.body))
    } else if tipo == table and semplice(c) {
      con-tabella(c)
    } else if tipo in in-riga and not c.at("block", default: false) {
      // Lo spazio pende dall'ultima riga, che Typst non separa mai dalla penultima
      c + box(width: 0pt, height: spazio-firma, baseline: 100%)
    } else {
      block(sticky: true, c) + riserva
    }
  }
  scendi([#corpo])
}

// ---------------------------------------------------------------------------
// Pagine
// ---------------------------------------------------------------------------

// "Verbale Esterno" -> "Verbale esterno", come nelle tavole
#let tipo-in-chiaro(tipo) = tipo.replace("Esterno", "esterno").replace("Interno", "interno")

// Chip e nome del gruppo in un solo disegno: il carattere della scritta non serve per compilare
#let logo(gruppo, altezza) = image("Immagini/Logo_gruppo.svg", height: altezza, alt: gruppo)

#let copertina(titolo, sottotitolo, gruppo, tipo-documento, dettagli) = page(
  margin: 0pt, header: none, footer: none,
)[
  #place(top, dy: 48pt, pad(x: 57pt, grid(
    columns: (1fr, auto), align: horizon,
    logo(gruppo, 34.5pt),
    image("Immagini/Logo_unipd.jpeg", width: 57pt),
  )))

  #place(top, dy: 230pt, pad(x: 57pt)[
    // Il titolo è intero, così com'è nel documento: quelli lunghi hanno un corpo minore
    #block(below: 0pt, {
      set par(leading: 0.42em)
      text(
        font: sans-grassetto, size: if titolo.len() > 32 { 33pt } else { 45pt }, tracking: -0.03em, fill: verde, titolo,
      )
    })
    // Sotto il titolo: il tipo, se non è già il titolo come nei verbali, e il sottotitolo
    #let tipo = tipo-in-chiaro(tipo-documento)
    #for riga in (if tipo != titolo { tipo }, sottotitolo) {
      if riga not in (none, "") { block(above: 20pt, below: 0pt, text(size: 15pt, riga)) }
    }
    #block(above: 36pt, grid(
      columns: dettagli.len(), column-gutter: 42pt, row-gutter: 8pt,
      ..dettagli.map(((nome, _)) => text(size: 9.75pt, fill: grigio, nome)),
      ..dettagli.map(((_, valore)) => text(size: 12pt, valore)),
    ))
  ])

  // Il motivo si sovrappone di poco alla fascia, così non resta una fessura
  #place(bottom, dy: -112pt, image("Immagini/Blocchi_copertina.svg", width: 100%))
  #place(bottom, block(width: 100%, height: 112.5pt, fill: verde, inset: (x: 57pt, top: 28pt), {
    set align(top)
    set text(size: 11.25pt, fill: white)
    grid(
      columns: (1fr, auto), align: (left, right),
      [Corso di Ingegneria del Software \ Università degli Studi di Padova],
      [Anno accademico \ 2026/2027],
    )
  }))
]

// Titolo messo dal template prima del testo: senza numero e fuori dall'indice
#let titolo-iniziale(livello, testo) = heading(level: livello, numbering: none, outlined: false, testo)

// Ogni livello rientra rispetto a quello sopra; i puntini portano al numero di pagina
#let indice() = {
  titolo-iniziale(1)[Indice]
  v(8pt)
  context {
    let titoli = query(heading.where(outlined: true))
    let larghezza(contenuto) = measure(codice(contenuto)).width
    // Il numero più lungo di ogni livello: così i titoli dello stesso livello sono allineati
    let larghezza-numero(livello) = calc.max(..titoli.filter(t => t.level == livello and t.numbering != none).map(t => {
      larghezza(numbering(t.numbering, ..counter(heading).at(t.location())))
    }))
    let larghezza-pagina = calc.max(0pt, ..titoli.map(t => larghezza(str(counter(page).at(t.location()).first()))))
    let puntini = box(width: 1fr, align(right, text(
      font: sans, fill: grigio, repeat(justify: false, gap: 2.5pt)[.],
    )))

    show outline.entry: it => {
      let primo = it.level == 1
      let numerato = it.element.numbering != none
      let riga = grid(
        columns: (..if numerato { (larghezza-numero(it.level),) }, 1fr, larghezza-pagina),
        column-gutter: (..if numerato { (9pt,) }, 5pt),
        ..if numerato { (text(fill: verde-testo, codice(it.prefix())),) },
        it.body() + h(5pt, weak: true) + puntini,
        // In basso: se il titolo va a capo, il numero di pagina sta in fondo ai puntini
        align(right + bottom, codice(it.page())),
      )
      let aspetto = if primo { (font: sans-grassetto, size: 11.25pt) } else { (size: 10.5pt) }
      block(
        above: if primo { 16pt } else { 9.5pt },
        below: 0pt,
        sticky: primo,
        inset: (left: 16pt * (it.level - 1)),
        link(it.element.location(), text(fill: inchiostro, ..aspetto, riga)),
      )
    }
    outline(title: none, indent: 0pt)
  }
}

// Tutto ciò che i due template hanno in comune: stile del testo, copertina, intestazione e piè di
// pagina, indice, controllo documentale e registro. Il testo comincia in una pagina nuova, tranne
// quando il registro continua su una seconda pagina: in quel caso prosegue sotto il registro.
// `destra` è la scritta a destra nell'intestazione, `data` compare in copertina se c'è,
// `titolo-copertina` sostituisce il titolo solo in copertina
#let impianto(
  titolo: "",
  titolo-copertina: auto,
  sottotitolo: "",
  gruppo: "",
  tipo-documento: "",
  versione: "",
  stato: "",
  data: none,
  destra: "",
  file-nome: "",
  registro-modifiche: (),
  mostra-controllo-documentale: true,
  mostra-registro-modifiche: true,
  corpo,
) = {
  set page(
    paper: "a4",
    margin: (x: 57pt, top: 83pt, bottom: 62pt),
    header-ascent: 24pt,
    header: block(width: 100%, stroke: (bottom: 0.75pt + linee), inset: (bottom: 9pt), grid(
      columns: (auto, 1fr), column-gutter: 18pt, align: (left + horizon, right + horizon),
      logo(gruppo, 16.5pt),
      text(size: 9pt, fill: grigio, destra),
    )),
    footer-descent: 22pt,
    footer: context text(font: mono, size: 9pt, fill: grigio)[
      v#versione #h(1fr) #counter(page).display("1 / 1", both: true)
    ],
  )

  set text(font: sans, size: 10.5pt, fill: inchiostro, lang: "it")
  set par(leading: 0.85em, spacing: 1.28em, linebreaks: "optimized")
  set list(indent: 4pt, body-indent: 7pt, spacing: 1.14em)
  set enum(indent: 4pt, body-indent: 7pt, spacing: 1.14em)
  set strong(delta: 0)
  show strong: set text(font: sans-grassetto)
  show selector.or(strong, heading): it => {
    show raw: set text(font: mono-grassetto)
    it
  }
  show text.where(weight: "bold"): set text(font: sans-grassetto)
  // Alcuni verbali scrivono in nero i termini del glossario: qui prendono il colore del testo
  show text.where(fill: black): set text(fill: inchiostro)
  show raw: set text(font: mono, size: 1.15em)
  // Pedice G del glossario
  set sub(typographic: false, size: 0.68em)
  show sub: set text(fill: verde-testo)

  show heading: set text(font: sans-grassetto, weight: "regular", fill: verde)
  show heading: set par(leading: 0.5em)
  // Più spazio tra numero e titolo; i titoli su più righe restano allineati dopo il numero
  show heading: it => if it.numbering == none { it } else {
    block(context {
      let numero = counter(heading).display(it.numbering) + h(0.5em)
      par(hanging-indent: measure(numero).width, numero + it.body)
    })
  }
  show heading: set block(above: 18pt, below: 12pt)
  show heading.where(level: 1): set text(size: 18.75pt, tracking: -0.015em)
  show heading.where(level: 1): set block(above: 28pt, below: 16pt)
  show heading.where(level: 2): set text(size: 12.75pt)
  show heading.where(level: 2): set block(above: 23pt, below: 13pt)
  show heading.where(level: 3): set text(size: 11.25pt)

  // I link si vedono, sottolineati se portano fuori dal documento. Quelli al glossario hanno già il pedice G
  show link: it => {
    if type(it.dest) != str { text(fill: verde-testo, it) }
    else if it.dest.starts-with("https://memoryleakersteam.github.io/glossario") { it }
    else { underline(text(fill: verde-testo, it)) }
  }

  copertina(if titolo-copertina == auto { titolo } else { titolo-copertina }, sottotitolo, gruppo, tipo-documento, (
    ..if data != none { (("Data", text(font: mono-medio, data)),) },
    ("Versione", text(font: mono-medio, versione)),
    ("Stato", text(font: sans-medio, stato)),
  ))

  indice()

  if mostra-controllo-documentale {
    v(26pt)
    block(breakable: false, above: 23pt, titolo-iniziale(2)[Controllo documentale] + voci(
      97.5pt,
      ("Documento", titolo),
      ("Tipo", tipo-in-chiaro(tipo-documento)),
      ("Stato", stato),
      ("Versione", codice(versione)),
      ("File", codice(file-nome)),
    ))
  }

  if mostra-registro-modifiche and registro-modifiche.len() > 0 {
    v(26pt)
    titolo-iniziale(2)[Registro delle modifiche]
    show: righe-intere
    tabella(
      (12fr, 16fr, 32fr, 22fr, 18fr),
      ("Versione", "Data", "Modifica", "Autore", "Verificatore"),
      // Il segno <riga-registro> serve sotto, per sapere in che pagina è ogni riga
      ..registro-modifiche.flatten().chunks(5).map(((versione, data, ..altro)) => (
        [#codice(carattere: mono-medio, versione)#metadata(none)<riga-registro>], codice(data), ..altro,
      )).flatten(),
    )
  }

  context {
    let pagine = query(<riga-registro>).map(r => r.location().page())
    if pagine.len() == 0 or pagine.first() == pagine.last() { pagebreak(weak: true) }
  }
  corpo
}
