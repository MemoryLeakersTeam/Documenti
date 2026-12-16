#import "Dati.typ": campi-dati
#import "Stile.typ": *

#let documento(
  titolo: "TITOLO DEL DOCUMENTO",
  sottotitolo: "",
  gruppo: "Memory Leakers",
  tipo-documento: "Documento Interno",
  versione: "1.0.0",
  autore: "",
  verificatore: "",
  stato: "In Approvazione",
  data: datetime.today(),
  file-nome: "",
  registro-modifiche: (),
  mostra-controllo-documentale: true,
  mostra-registro-modifiche: true,
  firma-responsabile: "",
  // Dati gestiti dall'automazione del registro, letti dal file accanto al sorgente:
  // dati: yaml("<nome>.yml"). Se ci sono, sostituiscono versione, stato,
  // verificatore, firma-responsabile e registro-modifiche
  dati: none,
  body
) = {
  if dati != none {
    (versione, stato, verificatore, firma-responsabile, registro-modifiche) = campi-dati(dati)
  }

  // Dati letti da Scripts/compila.sh per pubblicare il documento sul sito
  [#metadata((
    titolo: titolo,
    data: data.display("[year]-[month]-[day]"),
    stato: stato,
    versione: versione,
    tipo-documento: tipo-documento,
  )) <documento>]

  show: impianto.with(
    titolo: titolo,
    sottotitolo: sottotitolo,
    gruppo: gruppo,
    tipo-documento: tipo-documento,
    versione: versione,
    stato: stato,
    destra: titolo,
    file-nome: file-nome,
    registro-modifiche: registro-modifiche,
    mostra-controllo-documentale: mostra-controllo-documentale,
    mostra-registro-modifiche: mostra-registro-modifiche,
  )

  con-spazio-firma(body)
  place(bottom, firme((firma-responsabile, "Firma del Responsabile di Progetto")))
}
