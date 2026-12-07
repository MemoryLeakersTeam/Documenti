// Funzioni comuni dell'Analisi dei Requisiti.
// Seguono la sezione «Analisi dei requisiti» delle Norme di Progetto: Business Requirements,
// casi d'uso e requisiti RF, RNF e RV, con fonti e tracciamento.
//
// Ogni Analista scrive la sua parte come dati, con le funzioni di questo file, in un file di
// RTB/Generali/analisi-dei-requisiti/. Il documento raccoglie le parti, le stampa e le controlla
// con `controlla`: un errore di forma (identificativo doppio, requisito
// senza fonte...) blocca la compilazione e quindi la CI.

#import "DocumentiGenerici.typ": gloss

// Collegamento a una voce del glossario sul sito (pedice G alla prima occorrenza nel documento)
#let g(id, termine) = gloss(url: "https://memoryleakersteam.github.io/glossario#" + id)[#termine]

// ---------------------------------------------------------------------------
// Regole delle Norme, in un solo punto
// ---------------------------------------------------------------------------

#let priorita-ammesse = ("Obbligatorio", "Desiderabile", "Opzionale")
#let tipi-requisito = ("RF", "RNF", "RV")
#let tipi-fonte = ("capitolato", "decisione", "verbale", "riunione", "dominio", "da-completare")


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
// Dati
// ---------------------------------------------------------------------------

// Business Requirement
#let business-requirement(n, titolo, testo, fonti: ()) = (n: n, titolo: titolo, testo: testo, fonti: fonti)

// Scenario alternativo agganciato a un passo dello scenario principale.
// - id: numero del passo e lettera, per esempio "4a"
// - passi: passi di gestione, numerati in stampa come 4a1, 4a2...
// - esito: dove si rientra nello scenario principale, oppure se il caso d'uso fallisce
// - estende: chiave del caso d'uso che estende questo punto («extend»); la condizione e il passo
//   di aggancio sono quelli di questo scenario alternativo, così testo e diagramma coincidono
#let alternativo(id, condizione, passi: (), esito: none, estende: none) = (
  id: id, condizione: condizione, passi: passi, esito: esito, estende: estende,
)

// Caso d'uso.
// - chiave: nome interno univoco, usato per i collegamenti (non compare nel documento)
// - n: numero prenotato nel documento Google; none finché non è prenotato
// - padre: chiave del caso padre, per un sotto-caso UCn.m (n è allora m)
// - origine: numeri dei BR da cui nasce il caso d'uso
// - pre-casi: chiavi dei casi d'uso il cui risultato è una precondizione (Norme: si cita l'identificativo)
// - inclusioni: chiavi dei casi d'uso inclusi («include»)
// - inclusioni-esterne: casi d'uso inclusi che un altro Analista deve ancora scrivere
// - diagramma: percorso dalla radice del repository del diagramma esportato da draw.io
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
  inclusioni: (),
  inclusioni-esterne: (),
  diagramma: none,
) = (
  chiave: chiave, nome: nome, n: n, padre: padre, sistema: sistema, origine: origine,
  primario: primario, secondari: secondari, pre: pre, pre-casi: pre-casi, post: post, trigger: trigger,
  scenario: scenario, alternativi: alternativi, inclusioni: inclusioni,
  inclusioni-esterne: inclusioni-esterne, diagramma: diagramma,
)

// Requisito.
// - casi: chiavi dei casi d'uso da cui deriva
// - attivita: chiave del diagramma di attività, per un RF che descrive un comportamento interno
#let requisito(chiave, tipo, descrizione, n: none, priorita: none, fonti: (), casi: (), attivita: none) = (
  chiave: chiave, tipo: tipo, descrizione: descrizione, n: n, priorita: priorita, fonti: fonti,
  casi: casi, attivita: attivita,
)

// Comportamento interno del sistema, descritto con un diagramma di attività
#let attivita(chiave, nome, descrizione, passi: (), diagramma: none) = (
  chiave: chiave, nome: nome, descrizione: descrizione, passi: passi, diagramma: diagramma,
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
  link(label("uc-" + chiave), id-uc(casi, u))
}

#let rif-req(requisiti, chiave) = id-req(trova(requisiti, chiave))

#let br-str(numeri) = numeri.map(n => "BR." + str(n)).join(", ")

// Numero del passo di uno scenario alternativo: "4a" → 4
#let passo-di(id) = {
  let m = id.match(regex("^(\d+)([a-z])$"))
  if m == none { none } else { int(m.captures.at(0)) }
}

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
    if u.n == none { da-completare.push([#id-uc(casi, u): numero da prenotare]) }
    if u.padre != none {
      let p = trova(casi, u.padre)
      assert(p != none, message: dove + "il padre non esiste")
      assert(p.padre == none, message: dove + "un sotto-caso non può avere a sua volta un padre")
    }
    assert(u.origine.len() > 0, message: dove + "manca l'Origine (Norme: un caso d'uso senza BR è un errore)")
    for b in u.origine { assert(b in numeri-br, message: dove + "BR." + str(b) + " non esiste") }
    assert(u.primario != none and u.primario in attori, message: dove + "attore primario mancante o non presente tra gli attori")
    for a in u.secondari { assert(a in attori, message: dove + "attore secondario «" + a + "» non presente tra gli attori") }
    assert(u.trigger != none, message: dove + "manca il trigger")
    assert(u.post.len() > 0, message: dove + "mancano le postcondizioni")
    assert(u.scenario.len() > 0, message: dove + "manca lo scenario principale")
    for a in u.alternativi {
      let p = passo-di(a.id)
      assert(p != none, message: dove + "scenario alternativo «" + a.id + "»: si scrive passo e lettera, per esempio 4a")
      assert(p >= 1 and p <= u.scenario.len(), message: dove + "lo scenario alternativo «" + a.id + "» si aggancia a un passo che non esiste")
      assert(a.condizione != none, message: dove + "lo scenario alternativo «" + a.id + "» non ha la condizione")
      assert(a.esito != none or a.estende != none, message: dove + "lo scenario alternativo «" + a.id + "» non ha l'esito")
      if a.estende != none { assert(trova(casi, a.estende) != none, message: dove + "«" + a.id + "» estende un caso d'uso che non esiste") }
    }
    for k in u.inclusioni { assert(trova(casi, k) != none, message: dove + "include un caso d'uso che non esiste") }
    for k in u.pre-casi { assert(trova(casi, k) != none, message: dove + "la precondizione cita un caso d'uso che non esiste") }
    for e in u.inclusioni-esterne { da-completare.push([#id-uc(casi, u): collegare il caso d'uso incluso #e]) }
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
    for f in r.fonti {
      assert(f.tipo in tipi-fonte, message: dove + "fonte in una forma non ammessa")
      if f.tipo == "da-completare" { da-completare.push([#id-req(r): #f.testo, da citare con la decisione del verbale interno che la riporta]) }
    }
    for k in r.casi { assert(trova(casi, k) != none, message: dove + "caso d'uso «" + k + "» inesistente") }
    if r.attivita != none { assert(trova(atts, r.attivita) != none, message: dove + "diagramma di attività inesistente") }
    // Un RNF o un RV può non derivare da un caso d'uso; un RF senza caso d'uso deve avere un diagramma di attività
    if r.tipo == "RF" {
      assert(r.casi.len() > 0 or r.attivita != none, message: dove + "un RF senza caso d'uso deve avere un diagramma di attività")
    }
    // Regole di scrittura: «Il sistema deve…» oppure l'attore, per esempio «L'Amministratore deve poter…»
    let testo = if type(r.descrizione) == str { r.descrizione } else { repr(r.descrizione) }
    assert(testo.contains(" deve "), message: dove + "la descrizione deve dire chi «deve» fare cosa")
  }

  // Diagrammi di attività
  for a in atts {
    assert(reqs.any(r => r.attivita == a.chiave), message: "comportamento interno «" + a.chiave + "»: nessun requisito ne deriva")
    if a.diagramma == none { da-completare.push([Comportamento interno «#a.nome»: diagramma di attività da esportare da draw.io]) }
  }

  // Copertura del capitolato
  for p in parti {
    for c in p.copertura {
      let dove = "punto del capitolato alla slide " + str(c.slide) + ": "
      assert(c.requisiti.len() > 0 or c.esclusione != none, message: dove + "né requisiti né motivazione dell'esclusione")
      for k in c.requisiti { assert(trova(reqs, k) != none, message: dove + "requisito «" + k + "» inesistente") }
    }
  }

  // Fonti dei BR
  for b in brs {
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

#let campo(nome, contenuto) = block(above: 0.8em, below: 0.4em)[*#nome:* #contenuto]

#let elenco(voci) = if voci.len() == 0 { [nessuna] } else { list(..voci) }

#let fonti-str(fonti) = fonti.map(f => f.testo).join("; ")

#let mostra-caso(u, casi, reqs) = {
  [#heading(level: 3, id-uc(casi, u) + " — " + u.nome) #label("uc-" + u.chiave)]

  campo("Origine", br-str(u.origine))
  campo("Attore primario", u.primario)
  if u.secondari.len() > 0 { campo("Attori secondari", u.secondari.join(", ")) }
  let pre = u.pre-casi.map(k => [Si è concluso con successo #rif-uc(casi, k) («#trova(casi, k).nome»).]) + u.pre
  campo("Precondizioni", elenco(pre))
  campo("Postcondizioni", elenco(u.post))
  campo("Trigger", u.trigger)

  campo("Scenario principale", [])
  enum(..u.scenario)

  if u.alternativi.len() > 0 {
    campo("Scenari alternativi", [])
    for a in u.alternativi {
      block(above: 0.5em)[*#a.id.* #a.condizione]
      pad(left: 1.2em)[
        #for (i, p) in a.passi.enumerate() [*#a.id#(i + 1).* #p \ ]
        #if a.estende != none [*#(a.id + str(a.passi.len() + 1)).* Il sistema esegue #rif-uc(casi, a.estende) («extend»). \ ]
        #if a.esito != none [_Esito:_ #a.esito] else [_Esito:_ il caso d'uso termina con l'esito di #rif-uc(casi, a.estende).]
      ]
    }
  }

  // Punti in cui questo caso d'uso estende altri casi
  let punti = ()
  for v in casi {
    for a in v.alternativi.filter(a => a.estende == u.chiave) { punti.push([#rif-uc(casi, v.chiave), punto di estensione al passo #passo-di(a.id) («#a.id»), condizione: #a.condizione]) }
  }
  if punti.len() > 0 { campo("Estende", list(..punti)) }
  let incl = u.inclusioni.map(k => rif-uc(casi, k)) + u.inclusioni-esterne
  if incl.len() > 0 { campo("Inclusioni", list(..incl)) }

  let derivati = reqs.filter(r => u.chiave in r.casi).map(id-req)
  campo("Requisiti", derivati.join(", "))

  if u.diagramma != none {
    figure(image(u.diagramma, width: 100%), caption: [Diagramma dei casi d'uso di #id-uc(casi, u)])
  }
}

#let mostra-attivita(a, reqs) = {
  [#heading(level: 3, "Comportamento interno — " + a.nome) #label("att-" + a.chiave)]
  a.descrizione
  if a.passi.len() > 0 { enum(..a.passi) }
  let derivati = reqs.filter(r => r.attivita == a.chiave).map(id-req)
  campo("Requisiti", derivati.join(", "))
  if a.diagramma != none { figure(image(a.diagramma, width: 100%), caption: [Diagramma di attività: #a.nome]) }
}

#let mostra-parte(p, tutti-casi, tutti-reqs) = {
  heading(level: 2, p.titolo)
  if p.introduzione != none { p.introduzione }
  for u in p.casi { mostra-caso(u, tutti-casi, tutti-reqs) }
  for a in p.attivita { mostra-attivita(a, tutti-reqs) }
}

// Tabella dei requisiti di un tipo, ordinati per numero (quelli da prenotare in fondo)
#let tabella-requisiti(tabella, tipo, reqs, casi, atts) = {
  let righe = reqs.filter(r => r.tipo == tipo).sorted(key: r => if r.n == none { 100000 } else { r.n })
  tabella(
    (auto, 3fr, auto, 2fr, 1.2fr),
    ("Codice", "Descrizione", "Priorità", "Fonti", "Casi d'uso"),
    ..righe.map(r => (
      id-req(r),
      r.descrizione,
      r.priorita,
      fonti-str(r.fonti),
      {
        let c = r.casi.map(k => id-uc(casi, trova(casi, k)))
        if r.attivita != none { c.push("comportamento interno: " + trova(atts, r.attivita).nome) }
        if c.len() == 0 { "—" } else { c.join(", ") }
      },
    )).flatten(),
  )
}

// ---------------------------------------------------------------------------
// Tracciamento (Norme, «Requisiti»)
// ---------------------------------------------------------------------------

#let ordina-req(reqs) = reqs.sorted(key: r => (tipi-requisito.position(t => t == r.tipo), if r.n == none { 100000 } else { r.n }, r.chiave))

// Requisito → fonti
#let tabella-req-fonti(tabella, reqs) = tabella(
  (auto, 1fr),
  ("Requisito", "Fonti"),
  ..ordina-req(reqs).map(r => (id-req(r), fonti-str(r.fonti))).flatten(),
)

// BR → casi d'uso e fonti
#let tabella-br(tabella, brs, casi) = tabella(
  (auto, 1fr, 1fr),
  ("BR", "Fonti", "Casi d'uso"),
  ..brs.map(b => (
    "BR." + str(b.n),
    fonti-str(b.fonti),
    {
      let c = casi.filter(u => b.n in u.origine).map(u => id-uc(casi, u))
      if c.len() == 0 { "—" } else { c.join(", ") }
    },
  )).flatten(),
)

// Caso d'uso → requisiti
#let tabella-uc-req(tabella, casi, reqs) = tabella(
  (auto, 1fr),
  ("Caso d'uso", "Requisiti"),
  ..casi.map(u => (id-uc(casi, u), ordina-req(reqs.filter(r => u.chiave in r.casi)).map(id-req).join(", "))).flatten(),
)

// Conteggio dei requisiti per tipo e priorità
#let tabella-conteggi(tabella, reqs) = tabella(
  (auto,) * (priorita-ammesse.len() + 2),
  ("Tipo", ..priorita-ammesse, "Totale"),
  ..tipi-requisito.map(t => {
    let dt = reqs.filter(r => r.tipo == t)
    (t, ..priorita-ammesse.map(p => str(dt.filter(r => r.priorita == p).len())), str(dt.len()))
  }).flatten(),
  "Totale", ..priorita-ammesse.map(p => str(reqs.filter(r => r.priorita == p).len())), str(reqs.len()),
)

// Copertura del capitolato
#let tabella-copertura(tabella, parti, reqs) = tabella(
  (auto, 1fr, 1fr),
  ("Slide", "Punto del capitolato", "Copertura"),
  ..parti.map(p => p.copertura).flatten().sorted(key: c => c.slide).map(c => (
    str(c.slide),
    c.testo,
    if c.requisiti.len() > 0 { c.requisiti.map(k => id-req(trova(reqs, k))).join(", ") } else [Escluso: #c.esclusione],
  )).flatten(),
)

// Identificativi eliminati
#let tabella-eliminati(tabella, parti) = {
  let elim = parti.map(p => p.eliminati).flatten()
  if elim.len() == 0 [Nessun identificativo è stato eliminato.] else {
    tabella(
      (auto, 1fr),
      ("Identificativo", "Motivo"),
      ..elim.map(e => ((if e.tipo == "BR" { "BR." } else { e.tipo }) + str(e.n), e.motivo)).flatten(),
    )
  }
}
