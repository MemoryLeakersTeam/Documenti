// Funzioni comuni dell'Analisi dei Requisiti.
// Seguono la sezione «Analisi dei requisiti» delle Norme di Progetto: Business Requirements,
// casi d'uso e requisiti RF, RNF e RV, con fonti e tracciamento.
//
// Ogni Analista scrive la sua parte come dati, con le funzioni di questo file, in un file di
// RTB/Generali/analisi-dei-requisiti/. Il documento raccoglie le parti, le stampa e le controlla
// con `controlla`: un errore di forma (identificativo doppio, requisito senza fonte...)
// blocca la compilazione e quindi la CI.

#import "DocumentiGenerici.typ": gloss
#import "Stile.typ": (
  codice, etichetta, fascia, figura, grigio, linee, mono, mono-grassetto, mono-medio, righe-intere, riquadro,
  sans-grassetto, stile-tabella, verde, verde-testo, voci,
)

// Collegamento a una voce del glossario sul sito (pedice G alla prima occorrenza nel documento)
#let g(id, termine) = gloss(url: "https://memoryleakersteam.github.io/glossario#" + id)[#termine]

// ---------------------------------------------------------------------------
// Regole delle Norme, in un solo punto
// ---------------------------------------------------------------------------

#let priorita-ammesse = ("Obbligatorio", "Desiderabile", "Opzionale")
#let tipi-requisito = ("RF", "RNF", "RV")
#let tipi-fonte = ("capitolato", "decisione", "verbale", "riunione", "dominio", "da-completare")
// Numero di slide (pagine) del PDF del capitolato C6-SCSDF.pdf
#let slide-max = 23
// Verbi vaghi vietati nella descrizione di un requisito (Norme, «Regole di scrittura dei requisiti»)
#let verbi-vaghi = ("supportare", "supporta", "gestire", "gestisce")

// ---------------------------------------------------------------------------
// Fonti, nelle forme della sezione «Fonti» delle Norme
// ---------------------------------------------------------------------------

// Il numero di slide è la posizione della slide nel PDF del capitolato (C6-SCSDF.pdf)
#let fonte-capitolato(slide) = (tipo: "capitolato", testo: "Capitolato C6, slide " + str(slide))
// Per esempio fonte-decisione("DE5", "verbale esterno del 2026-11-18")
#let fonte-decisione(codice, verbale) = (tipo: "decisione", testo: codice + " del " + verbale)
// Verbale senza codici delle decisioni
#let fonte-verbale(verbale, sezione) = (tipo: "verbale", testo: verbale + ", sezione «" + sezione + "»")
// Riunione con la proponente non riportata nel verbale
#let fonte-riunione(data) = (tipo: "riunione", testo: "Riunione con la proponente del " + data)
#let fonte-dominio(nota) = (tipo: "dominio", testo: "Dominio: " + nota)
// Fonte non ancora nella forma delle Norme, per esempio una risposta su Teams non ancora riportata
// a verbale. È ammessa solo in bozza: compare nell'elenco «Da completare».
#let fonte-da-completare(testo) = (tipo: "da-completare", testo: testo)
// Risposta della proponente su Microsoft Teams: le Norme chiedono di citarla con la decisione del
// verbale interno che la riporta. Finché non c'è, resta da completare.
#let fonte-teams(data, risposta) = fonte-da-completare(
  "risposta " + str(risposta) + " di Var Group su Teams del " + data,
)

// ---------------------------------------------------------------------------
// Testo semplice di un contenuto, per i controlli di forma
// ---------------------------------------------------------------------------

#let testo(c) = {
  if c == none { "" }
  else if type(c) == str { c }
  else if type(c) == content {
    if c.has("text") { if type(c.text) == str { c.text } else { testo(c.text) } }
    else if c.has("children") { c.children.map(testo).fold("", (a, b) => a + b) }
    else if c.has("body") { testo(c.body) }
    else if c.func() == [ ].func() { " " }
    else if c.func() == smartquote { if c.double { "\"" } else { "'" } }
    else { "" }
  } else { str(c) }
}

#let vuoto(c) = testo(c).trim() == ""

// ---------------------------------------------------------------------------
// Dati
// ---------------------------------------------------------------------------

// Business Requirement
#let business-requirement(n, titolo, testo, fonti: ()) = (n: n, titolo: titolo, testo: testo, fonti: fonti)

// Scenario alternativo agganciato a un passo dello scenario principale. Arriva sempre alle
// postcondizioni dello scenario principale: se l'obiettivo non si raggiunge, è un `errore`.
// - id: numero del passo e lettera, per esempio "4a"
// - passi: passi di gestione, numerati in stampa come 4a1, 4a2...
// - esito: dove si rientra nello scenario principale, oppure che il caso d'uso termina con successo
// - estende: chiave del caso d'uso che estende questo punto («extend»); la condizione e il passo
//   di aggancio sono quelli di questo scenario alternativo, così testo e diagramma coincidono
#let alternativo(id, condizione, passi: (), esito: none, estende: none) = (
  id: id, condizione: condizione, passi: passi, esito: esito, estende: estende,
)

// Scenario di errore: l'obiettivo dell'attore non si raggiunge e il caso d'uso fallisce.
// - id: numero del passo e lettera, come per gli scenari alternativi e con lettere diverse dai loro
//   (per esempio "4b"); "*a" per un errore possibile in qualunque passo
// - passi: passi di gestione, cioè che cosa fa il sistema (per esempio restituisce un errore)
// - caso: chiave del caso d'uso che rappresenta l'errore; in stampa diventa un passo «Il sistema
//   esegue UCn». Non è un «extend» e non compare nel diagramma
// - esito: che cosa resta vero dopo il fallimento, se serve; in stampa segue «il caso d'uso fallisce:»,
//   quindi comincia in minuscolo e finisce con il punto (per esempio «nessun ordine è registrato.»)
#let errore(id, condizione, passi: (), caso: none, esito: none) = (
  id: id, condizione: condizione, passi: passi, caso: caso, esito: esito,
)

// Caso d'uso.
// - chiave: nome interno univoco, usato per i collegamenti (non compare nel documento)
// - n: numero prenotato nel documento Google; none finché non è prenotato
// - padre: chiave del caso padre, per un sotto-caso UCn.m (n è allora m)
// - origine: numeri dei BR da cui nasce il caso d'uso
// - pre-casi: chiavi dei casi d'uso il cui risultato è una precondizione (Norme: si cita l'identificativo)
// - alternativi, errori: scenari alternativi (`alternativo`) e scenari di errore (`errore`)
// - inclusioni: chiavi dei casi d'uso inclusi («include»)
// - inclusioni-esterne: casi d'uso inclusi che un altro Analista deve ancora scrivere
// - diagramma: percorso dalla radice del repository del diagramma esportato da draw.io
// - da-confermare: ciò che è una proposta del gruppo e va confermato con la proponente (si stampa)
// - da-completare: lavoro che manca, per esempio un collegamento a un caso d'uso di un'altra parte
#let caso-d-uso(
  chiave,
  nome,
  n: none,
  padre: none,
  sistema: none,
  origine: (),
  primario: none,
  secondari: (),
  pre: (),
  pre-casi: (),
  post: (),
  trigger: none,
  scenario: (),
  alternativi: (),
  errori: (),
  inclusioni: (),
  inclusioni-esterne: (),
  diagramma: none,
  da-confermare: none,
  da-completare: (),
) = (
  chiave: chiave, nome: nome, n: n, padre: padre, sistema: sistema, origine: origine,
  primario: primario, secondari: secondari, pre: pre, pre-casi: pre-casi, post: post, trigger: trigger,
  scenario: scenario, alternativi: alternativi, errori: errori, inclusioni: inclusioni,
  inclusioni-esterne: inclusioni-esterne, diagramma: diagramma, da-confermare: da-confermare,
  da-completare: da-completare,
)

// Requisito.
// - casi: chiavi dei casi d'uso da cui deriva
// - attivita: chiave del diagramma di attività, per un RF che descrive un comportamento interno
// - da-confermare: come per i casi d'uso
#let requisito(
  chiave,
  tipo,
  descrizione,
  n: none,
  priorita: none,
  fonti: (),
  casi: (),
  attivita: none,
  da-confermare: none,
) = (
  chiave: chiave, tipo: tipo, descrizione: descrizione, n: n, priorita: priorita, fonti: fonti,
  casi: casi, attivita: attivita, da-confermare: da-confermare,
)

// Comportamento interno del sistema, che nessun attore avvia né vede, descritto con un diagramma
// di attività (Norme, «Diagrammi UML»).
// - caso, passi-caso: il caso d'uso e i passi che questo comportamento svolge, per esempio "3 e 4"
#let attivita(chiave, nome, caso: none, passi-caso: none, descrizione: none, passi: (), diagramma: none, da-confermare: none) = (
  chiave: chiave, nome: nome, caso: caso, passi-caso: passi-caso, descrizione: descrizione, passi: passi,
  diagramma: diagramma, da-confermare: da-confermare,
)

// Identificativo eliminato: il numero non si riusa. tipo è "BR", "UC", "RF", "RNF" o "RV"
#let eliminato(tipo, n, motivo) = (tipo: tipo, n: n, motivo: motivo)

// Punto del capitolato: coperto da requisiti (chiavi) oppure escluso con una motivazione.
// Un punto che spetta a un'altra parte si scrive in quella parte, non qui.
#let punto-capitolato(slide, testo, requisiti: (), esclusione: none) = (
  slide: slide, testo: testo, requisiti: requisiti, esclusione: esclusione,
)

// Parte di un Analista
#let parte(
  titolo,
  analista: none,
  introduzione: none,
  casi: (),
  requisiti: (),
  attivita: (),
  eliminati: (),
  copertura: (),
) = (
  titolo: titolo, analista: analista, introduzione: introduzione, casi: casi, requisiti: requisiti,
  attivita: attivita, eliminati: eliminati, copertura: copertura,
)

// ---------------------------------------------------------------------------
// Identificativi
// ---------------------------------------------------------------------------

#let trova(lista, chiave) = lista.find(x => x.chiave == chiave)

// Numero non ancora prenotato: si mostra la chiave tra parentesi angolari
#let numero(x) = if x.n == none { "‹" + x.chiave + "›" } else { str(x.n) }

#let id-uc(casi, u) = if u.padre == none {
  "UC" + numero(u)
} else {
  "UC" + numero(trova(casi, u.padre)) + "." + numero(u)
}

#let id-req(r) = r.tipo + numero(r)

#let rif-uc(casi, chiave) = {
  let u = trova(casi, chiave)
  link(label("uc-" + chiave), underline(offset: 2pt, codice(id-uc(casi, u))))
}

#let rif-req(requisiti, chiave) = id-req(trova(requisiti, chiave))

#let br-str(numeri) = numeri.map(n => "BR." + str(n)).join(", ")

// Numero del passo di uno scenario (alternativo o di errore): "4a" → 4
#let passo-di(id) = {
  let m = id.match(regex("^(\d+)([a-z])$"))
  if m == none { none } else { int(m.captures.at(0)) }
}

// Uno scenario di errore può valere in qualunque passo: "*a"
#let qualunque-passo(id) = id.match(regex("^\*[a-z]$")) != none

// Un esito che dice che il caso d'uso fallisce (Norme: uno scenario alternativo non fallisce mai)
#let esito-fallisce(esito) = testo(esito).match(regex("(?i)(il caso d.uso fallisce|fallisce anche questo caso d.uso)")) != none

// ---------------------------------------------------------------------------
// Controlli (Norme, «Analisi dei requisiti»)
// Gli errori bloccano la compilazione; ciò che è ammesso solo in bozza torna nell'elenco
// «da completare», che il documento stampa finché non è vuoto.
// ---------------------------------------------------------------------------

#let controlla(brs, parti, attori, completo: false) = {
  let casi = parti.map(p => p.casi).flatten()
  let reqs = parti.map(p => p.requisiti).flatten()
  let atts = parti.map(p => p.attivita).flatten()
  let elim = parti.map(p => p.eliminati).flatten()
  let numeri-br = brs.map(b => b.n)
  let da-completare = ()

  // Chiavi univoche
  for lista in (casi, reqs, atts) {
    let chiavi = lista.map(x => x.chiave)
    assert.eq(chiavi.len(), chiavi.dedup().len(), message: "Chiave doppia: " + repr(chiavi))
  }

  // Numeri univoci per tipo, compresi gli eliminati
  let usati(tipo, assegnati) = {
    let tutti = assegnati + elim.filter(e => e.tipo == tipo).map(e => e.n)
    assert.eq(tutti.len(), tutti.dedup().len(), message: "Numero " + tipo + " usato due volte: " + repr(tutti))
  }
  usati("BR", numeri-br)
  usati("UC", casi.filter(u => u.padre == none and u.n != none).map(u => u.n))
  for t in tipi-requisito {
    usati(t, reqs.filter(r => r.tipo == t and r.n != none).map(r => r.n))
  }
  for u in casi.filter(u => u.padre == none) {
    let figli = casi.filter(v => v.padre == u.chiave and v.n != none).map(v => v.n)
    assert.eq(figli.len(), figli.dedup().len(), message: "Sotto-casi doppi di " + u.chiave)
  }

  // Casi d'uso
  for u in casi {
    let dove = "caso d'uso «" + u.chiave + "»: "
    // Il padre si controlla per primo: senza padre l'identificativo non si può calcolare
    if u.padre != none {
      let p = trova(casi, u.padre)
      assert(p != none, message: dove + "il padre non esiste")
      assert(p.padre == none, message: dove + "un sotto-caso non può avere a sua volta un padre")
      // Norme: un caso d'uso incluso, esteso o che rappresenta gli errori di più casi ha un suo UCn
      for v in casi.filter(v => v.chiave != u.padre) {
        assert(
          not v.alternativi.any(a => a.estende == u.chiave) and not v.errori.any(e => e.caso == u.chiave)
            and not u.chiave in v.inclusioni,
          message: dove + "è un sotto-caso ma lo estende, lo include o lo esegue in uno scenario di errore anche «" + v.chiave + "»: deve avere un suo UCn",
        )
      }
    }
    if u.n == none { da-completare.push([#id-uc(casi, u): numero da prenotare]) }
    assert(not vuoto(u.nome), message: dove + "manca il nome")
    assert(u.origine.len() > 0, message: dove + "manca l'Origine (Norme: un caso d'uso senza BR è un errore)")
    for b in u.origine { assert(b in numeri-br, message: dove + "BR." + str(b) + " non esiste") }
    assert(u.primario != none and u.primario in attori, message: dove + "attore primario mancante o non presente tra gli attori")
    for a in u.secondari { assert(a in attori, message: dove + "attore secondario «" + a + "» non presente tra gli attori") }
    assert(not vuoto(u.trigger), message: dove + "manca il trigger")
    assert(u.post.len() > 0 and u.post.all(x => not vuoto(x)), message: dove + "mancano le postcondizioni o una è vuota")
    assert(u.pre.all(x => not vuoto(x)), message: dove + "una precondizione è vuota")
    assert(u.scenario.all(x => not vuoto(x)), message: dove + "un passo dello scenario principale è vuoto")
    let ids = u.alternativi.map(a => a.id) + u.errori.map(e => e.id)
    assert.eq(ids.len(), ids.dedup().len(), message: dove + "due scenari (alternativi o di errore) con lo stesso identificativo")
    assert(u.scenario.len() > 0, message: dove + "manca lo scenario principale")
    for a in u.alternativi {
      let p = passo-di(a.id)
      assert(p != none, message: dove + "scenario alternativo «" + a.id + "»: si scrive passo e lettera, per esempio 4a")
      assert(p >= 1 and p <= u.scenario.len(), message: dove + "lo scenario alternativo «" + a.id + "» si aggancia a un passo che non esiste")
      assert(not vuoto(a.condizione), message: dove + "lo scenario alternativo «" + a.id + "» non ha la condizione")
      assert(not vuoto(a.esito), message: dove + "lo scenario alternativo «" + a.id + "» non ha l'esito")
      assert(not esito-fallisce(a.esito), message: dove + "lo scenario alternativo «" + a.id + "» fallisce: uno scenario alternativo arriva sempre alle postcondizioni, quindi va tra gli scenari di errore (`errori`)")
      assert(a.passi.all(x => not vuoto(x)), message: dove + "lo scenario alternativo «" + a.id + "» ha un passo vuoto")
      assert(a.passi.len() > 0 or a.estende != none, message: dove + "lo scenario alternativo «" + a.id + "» non ha passi di gestione")
      if a.estende != none {
        assert(trova(casi, a.estende) != none, message: dove + "«" + a.id + "» estende un caso d'uso che non esiste")
        assert(a.estende != u.chiave, message: dove + "«" + a.id + "» estende il caso d'uso stesso")
      }
    }
    for e in u.errori {
      let qui = dove + "scenario di errore «" + e.id + "»"
      let p = passo-di(e.id)
      assert(p != none or qualunque-passo(e.id), message: qui + ": si scrive passo e lettera (4b), oppure *a per qualunque passo")
      if p != none { assert(p >= 1 and p <= u.scenario.len(), message: qui + " si aggancia a un passo che non esiste") }
      assert(not vuoto(e.condizione), message: qui + " non ha la condizione")
      assert(e.passi.all(x => not vuoto(x)), message: qui + " ha un passo vuoto")
      assert(e.passi.len() > 0 or e.caso != none, message: qui + " non ha passi di gestione né il caso d'uso che lo rappresenta")
      if e.caso != none {
        assert(trova(casi, e.caso) != none, message: qui + " cita un caso d'uso che non esiste")
        assert(e.caso != u.chiave, message: qui + " cita il caso d'uso stesso")
      }
    }
    for k in u.inclusioni { assert(trova(casi, k) != none, message: dove + "include un caso d'uso che non esiste") }
    for k in u.pre-casi { assert(trova(casi, k) != none, message: dove + "la precondizione cita un caso d'uso che non esiste") }
    for e in u.inclusioni-esterne { da-completare.push([#id-uc(casi, u): collegare il caso d'uso incluso #e]) }
    for x in u.da-completare { da-completare.push([#id-uc(casi, u): #x]) }
    // Ogni caso d'uso dà origine ad almeno un requisito
    assert(reqs.any(r => u.chiave in r.casi), message: dove + "nessun requisito deriva da questo caso d'uso")
    // Diagramma per i casi d'uso con relazioni
    let ha-relazioni = (
      u.inclusioni.len() > 0 or u.inclusioni-esterne.len() > 0 or u.alternativi.any(a => a.estende != none)
        or casi.any(v => v.alternativi.any(a => a.estende == u.chiave) or u.chiave in v.inclusioni)
    )
    if ha-relazioni and u.diagramma == none { da-completare.push([#id-uc(casi, u): diagramma da esportare da draw.io]) }
  }

  // Requisiti
  for r in reqs {
    let dove = "requisito «" + r.chiave + "»: "
    if r.n == none { da-completare.push([#id-req(r): numero da prenotare]) }
    assert(r.tipo in tipi-requisito, message: dove + "tipo non ammesso")
    assert(r.priorita in priorita-ammesse, message: dove + "priorità non ammessa")
    assert(r.fonti.len() > 0, message: dove + "manca la fonte")
    assert(r.n == none or (type(r.n) == int and r.n > 0), message: dove + "il numero deve essere un intero positivo")
    for f in r.fonti {
      assert(f.tipo in tipi-fonte, message: dove + "fonte in una forma non ammessa")
      if f.tipo == "da-completare" { da-completare.push([#id-req(r): #f.testo, da citare con la decisione del verbale interno che la riporta]) }
    }
    for k in r.casi { assert(trova(casi, k) != none, message: dove + "caso d'uso «" + k + "» inesistente") }
    if r.attivita != none { assert(trova(atts, r.attivita) != none, message: dove + "diagramma di attività inesistente") }
    // Norme: un RNF o un RV può non derivare da un caso d'uso; un RF senza caso d'uso
    // deve avere un diagramma di attività (comportamento interno).
    if r.tipo == "RF" {
      assert(r.casi.len() > 0 or r.attivita != none, message: dove + "un RF senza caso d'uso deve avere un diagramma di attività")
    }
    // Regole di scrittura: «Il sistema deve…» oppure l'attore, per esempio «L'Amministratore deve poter…»
    let t = testo(r.descrizione).trim()
    let inizi = ("Il sistema deve ",) + attori.map(a => (a + " deve ", "Il " + a + " deve ", "La " + a + " deve ", "L'" + a + " deve ", "L’" + a + " deve ")).flatten()
    assert(inizi.any(i => t.starts-with(i)), message: dove + "la descrizione comincia con «Il sistema deve…» oppure con l'attore")
    for v in verbi-vaghi {
      assert(t.match(regex("\\b" + v + "\\b")) == none, message: dove + "verbo vago «" + v + "»: dire che cosa il sistema fa")
    }
  }

  // Diagrammi di attività
  for a in atts {
    if a.caso != none { assert(trova(casi, a.caso) != none, message: "comportamento interno «" + a.chiave + "»: il caso d'uso non esiste") }
    assert(reqs.any(r => r.attivita == a.chiave), message: "comportamento interno «" + a.chiave + "»: nessun requisito ne deriva")
    if a.diagramma == none { da-completare.push([Comportamento interno «#a.nome»: diagramma di attività da esportare da draw.io]) }
  }

  // Copertura del capitolato
  for p in parti {
    for c in p.copertura {
      let dove = "punto del capitolato alla slide " + str(c.slide) + ": "
      assert(c.slide >= 1 and c.slide <= slide-max, message: dove + "il capitolato ha " + str(slide-max) + " slide")
      assert(c.requisiti.len() > 0 or c.esclusione != none, message: dove + "né requisiti né motivazione dell'esclusione")
      for k in c.requisiti { assert(trova(reqs, k) != none, message: dove + "requisito «" + k + "» inesistente") }
    }
  }

  // Fonti dei BR (Norme: «Ogni BR indica la sua fonte»)
  for b in brs {
    assert(b.fonti.len() > 0, message: "BR." + str(b.n) + ": manca la fonte")
    assert(not vuoto(b.testo), message: "BR." + str(b.n) + ": manca il testo")
    for f in b.fonti {
      assert(f.tipo in tipi-fonte, message: "BR." + str(b.n) + ": fonte in una forma non ammessa")
      if f.tipo == "da-completare" { da-completare.push([BR.#b.n: #f.testo, da citare con la decisione del verbale interno che la riporta]) }
    }
  }

  // Ogni BR è richiamato da almeno un caso d'uso: si controlla solo a documento completo
  for b in brs {
    if not casi.any(u => b.n in u.origine) {
      if completo { assert(false, message: "BR." + str(b.n) + " non è richiamato da nessun caso d'uso") }
      else { da-completare.push([BR.#b.n: nessun caso d'uso lo richiama ancora]) }
    }
  }

  da-completare
}

// ---------------------------------------------------------------------------
// Stampa
// ---------------------------------------------------------------------------

#let elenco(parti) = if parti.len() == 0 { [nessuna] } else if parti.len() == 1 { parti.first() } else { list(..parti) }

#let fonti-str(fonti) = fonti.map(f => f.testo).join("; ")

// Larghezza di una colonna di identificativi: più ampia se nella lista c'è un numero da prenotare,
// perché al suo posto si stampa la chiave
#let colonna-id(lista, larghezza) = if lista.all(x => x.n != none) { larghezza } else { 110pt }

// Riga in piccolo sotto un testo, per esempio le fonti
#let in-piccolo(contenuto) = block(above: 8pt, below: 0pt, {
  set par(leading: 0.75em)
  text(size: 8.6pt, fill: grigio, contenuto)
})

// Identificativi separati da virgole
#let codici(ids) = codice(ids.join(", "))

// Identificativo nella prima colonna di una tabella
#let codice-riga(id) = codice(id, carattere: mono-grassetto)

// Righe di un campo: l'etichetta e il contenuto. Un contenuto in più parti (passi, scenari) ha una
// riga per parte, perché una riga non si divide tra due pagine (e quindi non può essere più alta di
// una pagina); `distanza` è lo spazio tra le parti
#let campo(nome, distanza: 1.1em, ..parti) = parti.pos().enumerate().map(((i, parte)) => (
  etichetta: if i == 0 { nome }, valore: parte, distanza: if i == 0 { 1.35em } else { distanza },
))

// Stampa i campi. Le prime `unite` righe restano insieme, così sotto una fascia c'è sempre qualcosa
#let mostra-campi(unite: 1, campi) = {
  set text(size: 9.75pt)
  set par(leading: 0.8em)
  set grid.cell(breakable: false)
  let righe = campi.flatten()
  let stampa(righe, dopo: 0pt) = voci(
    96pt,
    dopo: dopo,
    distanza: righe.slice(1).map(r => r.distanza),
    ..righe.map(r => (r.etichetta, r.valore)),
  )
  let continua = righe.len() > unite
  // I due blocchi si toccano, così la linea continua dall'uno all'altro
  block(breakable: false, sticky: continua, below: if continua { 0pt } else { auto }, stampa(
    righe.slice(0, unite),
    dopo: if continua { righe.at(unite).distanza } else { 0pt },
  ))
  if continua { block(above: 0pt, stampa(righe.slice(unite))) }
}

// Passo numerato, di uno scenario o di un comportamento interno
#let passo(id, contenuto, carattere: mono) = grid(
  columns: (25.5pt, 1fr),
  column-gutter: 7.5pt,
  text(fill: verde-testo, codice(id, carattere: carattere)), contenuto,
)

#let passi-numerati(passi) = passi.enumerate(start: 1).map(((i, p)) => passo(str(i), p))

// Scenario agganciato a un passo: condizione, passi di gestione (4a1, 4a2...) ed esito
#let mostra-scenario(id, condizione, passi, esito) = grid(
  row-gutter: 1.05em,
  passo(id, strong(condizione), carattere: mono-grassetto),
  ..passi.enumerate(start: 1).map(((i, p)) => passo(id + str(i), p)),
  passo("", [#text(fill: grigio)[Esito:] #esito]),
)

#let mostra-caso(u, casi, reqs) = {
  {
    show heading: fascia(if u.padre == none { "piena" } else { "chiara" }, u.nome, codice: id-uc(casi, u))
    [#heading(level: 3, id-uc(casi, u) + " — " + u.nome) #label("uc-" + u.chiave)]
  }

  let campi = (campo("Origine", codice(br-str(u.origine))), campo("Attore primario", u.primario))
  if u.secondari.len() > 0 { campi.push(campo("Attori secondari", u.secondari.join(", "))) }
  let pre = u.pre-casi.map(k => [Si è concluso con successo #rif-uc(casi, k) («#trova(casi, k).nome»).]) + u.pre
  campi.push(campo("Precondizioni", elenco(pre)))
  campi.push(campo("Postcondizioni", elenco(u.post)))
  campi.push(campo("Trigger", u.trigger))
  campi.push(campo("Scenario principale", ..passi-numerati(u.scenario)))

  if u.alternativi.len() > 0 {
    campo("Scenari alternativi", [])
    for a in u.alternativi {
      block(above: 0.5em)[*#a.id.* #a.condizione]
      pad(left: 1.2em)[
        #for (i, p) in a.passi.enumerate() [*#a.id#(i + 1).* #p \ ]
        #if a.estende != none [*#(a.id + str(a.passi.len() + 1)).* Il sistema esegue #rif-uc(casi, a.estende) («extend»). \ ]
        _Esito:_ #a.esito
      ]
    }
  }

  // Punti di estensione: dove altri casi d'uso estendono questo («extend»)
  let estensioni = u.alternativi.filter(a => a.estende != none)
  if estensioni.len() > 0 {
    campo("Punti di estensione", list(..estensioni.map(a => [passo #passo-di(a.id) («#a.id»), condizione: #a.condizione, da #rif-uc(casi, a.estende)])))
  }

  if u.errori.len() > 0 {
    campo("Scenari di errore", [])
    for e in u.errori {
      block(above: 0.5em)[*#e.id.* #if qualunque-passo(e.id) [_(in qualunque passo)_ ]#e.condizione]
      pad(left: 1.2em)[
        #for (i, p) in e.passi.enumerate() [*#e.id#(i + 1).* #p \ ]
        #if e.caso != none [*#(e.id + str(e.passi.len() + 1)).* Il sistema esegue #rif-uc(casi, e.caso). \ ]
        _Esito:_ il caso d'uso fallisce#if e.esito != none [: #e.esito] else [.]
      ]
    }
  }

  // Punti in cui questo caso d'uso estende altri casi
  let punti = ()
  for v in casi {
    for a in v.alternativi.filter(a => a.estende == u.chiave) { punti.push([#rif-uc(casi, v.chiave), punto di estensione al passo #passo-di(a.id) («#a.id»), condizione: #a.condizione]) }
  }
  if punti.len() > 0 { campo("Estende", list(..punti)) }
  // Scenari di errore di altri casi d'uso che questo caso rappresenta
  let rappresenta = ()
  for v in casi {
    for e in v.errori.filter(e => e.caso == u.chiave) {
      let dove = if qualunque-passo(e.id) [in qualunque passo] else [al passo #passo-di(e.id)]
      rappresenta.push([#rif-uc(casi, v.chiave), scenario di errore «#e.id» #dove, condizione: #e.condizione])
    }
  }
  if rappresenta.len() > 0 { campo("Rappresenta gli scenari di errore", list(..rappresenta)) }
  let incl = u.inclusioni.map(k => rif-uc(casi, k)) + u.inclusioni-esterne
  if incl.len() > 0 { campi.push(campo("Inclusioni", elenco(incl))) }

  campi.push(campo("Requisiti", codici(reqs.filter(r => u.chiave in r.casi).map(id-req))))
  if u.da-confermare != none { campi.push(campo("Da confermare con la proponente", u.da-confermare)) }
  mostra-campi(campi, unite: 3)

  // Un diagramma condiviso da più casi d'uso (per esempio UC20 e UC20.1) si mostra una volta sola, nel caso d'uso
  // che dà il nome al file; gli altri rimandano alla figura. Se nessun caso d'uso dà il nome al file, si mostra in ognuno
  if u.diagramma != none {
    let nome = u.diagramma.split("/").last().trim(".svg", at: end)
    let proprietario = casi.find(c => c.diagramma == u.diagramma and id-uc(casi, c) == nome)
    if proprietario == none {
      figura(u.diagramma, [Diagramma dei casi d'uso di #id-uc(casi, u)])
    } else if proprietario.chiave == u.chiave {
      figura(u.diagramma, [Diagramma dei casi d'uso di #nome], etichetta: "diagramma-" + nome)
    } else {
      par(text(fill: grigio)[Il diagramma dei casi d'uso di #id-uc(casi, u) è la #ref(label("diagramma-" + nome)), con #rif-uc(casi, proprietario.chiave).])
    }
  }
}

#let mostra-attivita(a, casi, reqs) = {
  {
    show heading: fascia("bordo", a.nome, sopra: "Comportamento interno")
    [#heading(level: 3, "Comportamento interno — " + a.nome) #label("att-" + a.chiave)]
  }
  block(sticky: true, below: 18.5pt)[
    #set text(size: 10.1pt)
    Nessun attore avvia né vede questo comportamento, che quindi non è un caso d'uso ma si descrive con un diagramma di attività.
    #if a.caso != none [È il modo in cui il sistema svolge #if a.passi-caso != none [#a.passi-caso di ] else [una parte di ]#rif-uc(casi, a.caso).]
    #a.descrizione
  ]
  let campi = ()
  if a.passi.len() > 0 { campi.push(campo("Passi", ..passi-numerati(a.passi))) }
  campi.push(campo("Requisiti", codici(reqs.filter(r => r.attivita == a.chiave).map(id-req))))
  if a.da-confermare != none { campi.push(campo("Da confermare con la proponente", a.da-confermare)) }
  mostra-campi(campi)
  if a.diagramma != none { figura(a.diagramma, [Diagramma di attività: #a.nome]) }
}

#let mostra-parte(p, tutti-casi, tutti-reqs) = {
  heading(level: 2, p.titolo)
  if p.introduzione != none { p.introduzione }
  for u in p.casi { mostra-caso(u, tutti-casi, tutti-reqs) }
  for a in p.attivita { mostra-attivita(a, tutti-casi, tutti-reqs) }
}

// Business Requirements: codice a sinistra; titolo, testo e fonti a destra
#let mostra-br(brs) = {
  righe-intere(stile-tabella(
    (51pt, 1fr),
    y => (top: if y == 0 { 1.5pt + verde }, bottom: 0.75pt + linee),
    ..brs.map(b => (
      pad(y: 4pt, text(size: 10.5pt, fill: verde-testo, codice("BR." + str(b.n), carattere: mono-medio))),
      pad(y: 4pt, {
        block(below: 9.5pt, text(font: sans-grassetto, size: 10.9pt, fill: verde, b.titolo))
        block(below: 9.5pt, text(size: 10.1pt, b.testo))
        in-piccolo[Fonti: #fonti-str(b.fonti)]
      }),
    )).flatten(),
  ))
}

// Priorità: tre quadratini, pieni secondo l'importanza, e la parola, che non si toglie mai
#let mostra-priorita(p) = {
  let pieni = priorita-ammesse.len() - priorita-ammesse.position(x => x == p)
  box(inset: (x: 0.56pt), stack(
    dir: ltr, spacing: 1.9pt,
    ..range(priorita-ammesse.len()).map(i => square(
      size: 5.6pt, stroke: 1.12pt + verde, fill: if i < pieni { verde },
    )),
  ))
  h(5.2pt)
  p
}

// Tabella dei requisiti di un tipo, ordinati per numero (quelli da prenotare in fondo)
#let tabella-requisiti(tabella, tipo, reqs, casi, atts) = {
  let righe = reqs.filter(r => r.tipo == tipo).sorted(key: r => if r.n == none { 100000 } else { r.n })
  righe-intere(tabella(
    (colonna-id(reqs, 48pt), 1fr, auto, colonna-id(casi, 63pt)),
    ("Codice", "Descrizione e fonti", "Priorità", "Casi d'uso"),
    ..righe.map(r => (
      codice-riga(id-req(r)),
      {
        block(below: 8pt)[#r.descrizione #if r.da-confermare != none { etichetta[da confermare] }]
        in-piccolo[Fonti: #fonti-str(r.fonti)]
        if r.attivita != none { in-piccolo[Comportamento interno: #trova(atts, r.attivita).nome] }
      },
      mostra-priorita(r.priorita),
      if r.casi.len() == 0 { "—" } else { r.casi.map(k => rif-uc(casi, k)).join(", ") },
    )).flatten(),
  ))
}

// ---------------------------------------------------------------------------
// Tracciamento (Norme, «Requisiti»)
// ---------------------------------------------------------------------------

#let ordina-req(reqs) = reqs.sorted(key: r => (tipi-requisito.position(t => t == r.tipo), if r.n == none { 100000 } else { r.n }, r.chiave))

// Requisito → fonti
#let tabella-req-fonti(tabella, reqs) = righe-intere(tabella(
  (colonna-id(reqs, 68pt), 1fr),
  ("Requisito", "Fonti"),
  ..ordina-req(reqs).map(r => (codice-riga(id-req(r)), fonti-str(r.fonti))).flatten(),
))

// BR → casi d'uso e fonti
#let tabella-br(tabella, brs, casi) = righe-intere(tabella(
  (12fr, 54fr, 34fr),
  ("BR", "Fonti", "Casi d'uso"),
  ..brs.map(b => (
    codice-riga("BR." + str(b.n)),
    fonti-str(b.fonti),
    {
      let c = casi.filter(u => b.n in u.origine).map(u => id-uc(casi, u))
      if c.len() == 0 { "—" } else { codici(c) }
    },
  )).flatten(),
))

// Caso d'uso → requisiti
#let tabella-uc-req(tabella, casi, reqs) = righe-intere(tabella(
  (colonna-id(casi, 86pt), 1fr),
  ("Caso d'uso", "Requisiti"),
  ..casi.map(u => (
    codice-riga(id-uc(casi, u)),
    codici(ordina-req(reqs.filter(r => u.chiave in r.casi)).map(id-req)),
  )).flatten(),
))

// Conteggio dei requisiti per tipo e priorità: poche righe, che restano nella stessa pagina
#let tabella-conteggi(tabella, reqs) = {
  let conta(reqs) = (..priorita-ammesse.map(p => reqs.filter(r => r.priorita == p).len()), reqs.len()).map(str)
  block(breakable: false, tabella(
    (32fr, ..(17fr,) * (priorita-ammesse.len() + 1)),
    ("Tipo", ..priorita-ammesse, "Totale"),
    allineamento: (left, ..(right,) * (priorita-ammesse.len() + 1)),
    totale: ("Totale", ..conta(reqs).map(codice-riga)),
    ..tipi-requisito.map(t => (codice-riga(t), ..conta(reqs.filter(r => r.tipo == t)).map(codice))).flatten(),
  ))
}

// Copertura del capitolato
#let tabella-copertura(tabella, parti, reqs) = righe-intere(tabella(
  (9fr, 52fr, 39fr),
  ("Slide", "Punto del capitolato", "Copertura"),
  ..parti.map(p => p.copertura).flatten().sorted(key: c => c.slide).map(c => (
    codice-riga(str(c.slide)),
    c.testo,
    if c.requisiti.len() > 0 { codici(c.requisiti.map(k => id-req(trova(reqs, k)))) } else [
      *Escluso* \ #text(fill: grigio, c.esclusione)
    ],
  )).flatten(),
))

// Identificativi eliminati
#let tabella-eliminati(tabella, parti) = {
  let elim = parti.map(p => p.eliminati).flatten()
  if elim.len() == 0 [Nessun identificativo è stato eliminato.] else {
    righe-intere(tabella(
      (20fr, 80fr),
      ("Identificativo", "Motivo"),
      ..elim.map(e => (
        strike(codice-riga((if e.tipo == "BR" { "BR." } else { e.tipo }) + str(e.n))), e.motivo,
      )).flatten(),
    ))
  }
}

// Punti da confermare con la proponente: i «da-confermare» di casi d'uso, comportamenti interni e
// requisiti, da portare ai prossimi incontri
#let tabella-da-confermare(tabella, parti) = {
  let casi = parti.map(p => p.casi).flatten()
  let segnati(lista) = lista.filter(x => x.da-confermare != none)
  let righe = ()
  for p in parti {
    for u in segnati(p.casi) { righe.push((codice-riga(id-uc(casi, u)), u.da-confermare)) }
    for a in segnati(p.attivita) { righe.push((strong(a.nome), a.da-confermare)) }
    for r in segnati(p.requisiti) { righe.push((codice-riga(id-req(r)), r.da-confermare)) }
  }
  if righe.len() == 0 [Nessuno.] else {
    // Un comportamento interno non ha un codice ma un nome, che chiede più spazio
    let nomi = parti.any(p => segnati(p.attivita).len() > 0)
    let segnati-con-id = parti.map(p => segnati(p.casi) + segnati(p.requisiti)).flatten()
    righe-intere(tabella(
      (if nomi { 110pt } else { colonna-id(segnati-con-id, 58pt) }, 1fr),
      ("Codice", "Da confermare"),
      ..righe.flatten(),
    ))
  }
}

// Divide una voce di `controlla` («RF1: testo») in codice e testo, senza toccare il formato del testo.
// Il nome di un comportamento interno può contenere i due punti: lì contano quelli dopo le virgolette
#let dividi-voce(voce) = {
  let figli = if voce.has("children") { voce.children } else { (voce,) }
  let inizio = if testo(voce).starts-with("Comportamento interno «") {
    figli.position(f => f.has("text") and f.text.starts-with("»"))
  } else { 0 }
  let i = range(inizio, figli.len()).find(i => figli.at(i).has("text") and figli.at(i).text.contains(":"))
  if i == none { return ("", voce) }
  let (prima, ..dopo) = figli.at(i).text.split(":")
  (
    figli.slice(0, i).map(testo).join("", default: "") + prima,
    [#dopo.join(":").trim(at: start)#figli.slice(i + 1).join()],
  )
}

// Riquadro con ciò che manca, dall'elenco di `controlla`: i codici con lo stesso testo stanno in una riga
#let riquadro-da-completare(da-completare, corpo) = riquadro({
  let gruppi = (:)
  for voce in da-completare {
    let (id, contenuto) = dividi-voce(voce)
    let chiave = testo(contenuto).trim()
    let gruppo = gruppi.at(chiave, default: (ids: (), contenuto: contenuto))
    if id not in gruppo.ids { gruppo.ids.push(id) }
    gruppi.insert(chiave, gruppo)
  }
  set text(size: 9.75pt)
  corpo
  set par(leading: 0.8em)
  set grid.cell(breakable: false)
  voci(115.5pt, ..gruppi.values().map(g => (
    // Solo gli identificativi hanno la larghezza fissa, non «Comportamento interno «...»»
    if g.ids.all(id => not id.contains(" ")) { codici(g.ids) } else { g.ids.join(", ") },
    g.contenuto,
  )))
})
