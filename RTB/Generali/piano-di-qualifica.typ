#import "../../Templates/DocumentiGenerici.typ": *

// BOZZA (issue #133). Prima bozza del Piano di Qualifica: contiene le parti già definibili.
// Le parti ancora da definire sono segnate «bozza»; le soglie delle metriche sono proposte
// da confermare in riunione interna.
// Le misure degli sprint si calcolano a mano (vedi «Cruscotto di valutazione»).

#show: documento.with(
  titolo: "Piano di Qualifica",
  tipo-documento: "Documento Esterno",
  file-nome: "piano-di-qualifica.pdf",
  // Versione, stato, verificatore, firma e registro: li scrive l'automazione dopo il merge
  dati: yaml("piano-di-qualifica.yml"),
)

#set heading(numbering: "1.1.1")

// Collegamento a una voce del glossario sul sito
#let g(id, termine) = gloss(url: "https://memoryleakersteam.github.io/glossario#" + id)[#termine]

// Collegamento a una issue del repository Documenti: issue(133) -> "#133"
#let issue(n) = link("https://github.com/MemoryLeakersTeam/Documenti/issues/" + str(n), "#" + str(n))

// Parte ancora da definire
#let bozza = text(fill: rgb("#8a3b12"))[_(bozza)_]

// Scelta proposta da chi redige il documento, da confermare con il gruppo
#let proposta = text(fill: rgb("#8a3b12"))[_(proposta)_]

// Giudizio di una misura: il testo dice sempre il livello, il colore lo rinforza
#let giudizio(livello) = {
  let colore = (
    "Ottimo": rgb("#2e7d5b"),
    "Accettabile": rgb("#8a6a12"),
    "Critico": rgb("#a23b2a"),
  ).at(livello, default: luma(90))
  text(fill: colore, weight: "bold")[#livello]
}

// Tabella delle metriche: codice, nome, formula, valore accettabile e valore ottimo
#let metriche(..righe) = tabella(
  (auto, 1.2fr, 2.4fr, 1fr, 1fr),
  ("Codice", "Metrica", "Formula", "Accettabile", "Ottimo"),
  ..righe.pos().flatten(),
)

= Introduzione

== Scopo del documento

Il Piano di Qualifica descrive come il gruppo _Memory Leakers_ assicura e controlla la qualità del prodotto del #g("capitolato", "capitolato") C6 «SCSDF» e dei processi con cui lo realizza. Segue le tre parti di un sistema qualità (slide T07):
- il *piano della qualità* fissa gli obiettivi quantitativi di processo (@processo) e di prodotto (@prodotto);
- il *controllo di qualità* stabilisce come si verificano e si validano documenti e prodotto (@verifica) e riporta le misure #g("sprint", "sprint") per sprint nel #g("cruscotto-di-valutazione", "cruscotto di valutazione") (@cruscotto);
- il *miglioramento continuo* raccoglie le #g("sprint-retrospective", "retrospettive") e le iniziative per migliorare il modo di lavorare (@miglioramento).

== Stato del documento

Il documento è una prima bozza: contiene le parti già definibili. Le parti che dipendono da scelte ancora aperte sono segnate #bozza. Riguardano la qualità dei risultati probabilistici (accuratezza del #g("classificatore", "classificatore"), precisione dei #g("cache-hit", "cache hit"), previsione di spesa), gli strumenti e il perimetro delle misure sul codice e sui test, che si precisano dopo la scelta delle tecnologie e dell'architettura.

Le soglie delle #g("metrica", "metriche") sono proposte: il gruppo non le ha ancora confermate, le valuta su Telegram e riporta l'esito a verbale (D107, verbale interno del 2026-12-23). Fino alla conferma servono come riferimento per le misure degli sprint. Il documento lo redigono i #g("verificatore", "verificatori") in carica (D74, verbale interno del 2026-12-15). Le misure degli sprint 1 e 2 sono provvisorie: sono calcolate a posteriori, perché le regole su scadenze e ore sono arrivate durante gli sprint (@cruscotto).

== Come leggere le metriche

Ogni metrica ha un codice: `MPR-n` per le metriche di processo, `MPD-n` per quelle di prodotto. Per ogni metrica il documento riporta nome, formula, valore *accettabile* e valore *ottimo*. Una misura ha un giudizio:
- *Ottimo*: rispetta la soglia migliore;
- *Accettabile*: rispetta la soglia minima, ma non quella migliore;
- *Critico*: non rispetta la soglia minima. Ogni misura critica porta a una iniziativa di miglioramento (@miglioramento).

Le metriche di prodotto si basano sulle caratteristiche di qualità del software definite dal modello ISO/IEC 25010 (adeguatezza funzionale, efficienza prestazionale, affidabilità, sicurezza, manutenibilità). Quelle di processo seguono la divisione per processi delle #g("norme-di-progetto", "Norme di Progetto").

Le metriche sono definite in questo documento, che viene aggiornato ogni volta che esse subiscono modifiche. Le Norme di Progetto descrivono le procedure con cui il gruppo le rispetta. Dove formalizzare le metriche (solo qui o anche nelle Norme) è ancora da confermare in riunione interna.

== Glossario

I termini con pedice #sub[G] rimandano alla voce corrispondente del #g("glossario", "glossario") sul sito del gruppo. Il pedice è indicato alla prima occorrenza del termine nel documento.

== Riferimenti

=== Riferimenti normativi
// TODO: sostituire i link ai .typ con i link ai .pdf pubblicati sul sito
- Regolamento del progetto didattico (PD1), Ingegneria del Software, A.A. 2026/2027: #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/PD1.pdf") (consultato il 2026-12-07);
- Capitolato C6 «SCSDF», Var Group S.p.A.: #link("https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C6-SCSDF.pdf") (consultato il 2026-12-07);
- Norme di Progetto, Memory Leakers: #link("https://github.com/MemoryLeakersTeam/Documenti/blob/main/RTB/Generali/norme-di-progetto.typ");
- #g("piano-di-progetto", "Piano di Progetto"), Memory Leakers: #link("https://github.com/MemoryLeakersTeam/Documenti/blob/main/RTB/Generali/piano-di-progetto.typ").

=== Riferimenti informativi
// TODO: sostituire il link al .typ dell'Analisi dei Requisiti con il link al .pdf pubblicato sul sito
- Slide del corso, Ingegneria del Software, A.A. 2026/2027 (consultate il 2026-12-07):
  - T07, Qualità del software: #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T07.pdf")\;
  - T08, Qualità di processo: #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T08.pdf")\;
  - T09, Verifica e validazione: #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T09.pdf")\;
  - T10, Verifica e validazione: analisi statica: #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T10.pdf")\;
  - T11, Verifica e validazione: analisi dinamica: #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T11.pdf").
- ISO/IEC 25010:2011, _Systems and software Quality Requirements and Evaluation (SQuaRE): System and software quality models_: #link("https://iso25000.com/index.php/en/iso-25000-standards/iso-25010") (consultato il 2026-12-07);
- Presentazione del capitolato C6 «SCSDF», Var Group S.p.A.: #link("https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C6p.pdf") (consultata il 2026-12-07);
- #g("analisi-dei-requisiti", "Analisi dei Requisiti"), Memory Leakers: #link("https://github.com/MemoryLeakersTeam/Documenti/blob/main/RTB/Generali/analisi-dei-requisiti.typ").

= Qualità di processo <processo>

Le metriche di processo misurano come il gruppo lavora: rispetto di scadenze e costi, registrazione delle ore, qualità dei documenti e della verifica. Non misurano il prodotto. Sono divise per processo, come nelle Norme di Progetto.

== Fornitura

Il regolamento del progetto didattico chiede di controllare l'avanzamento con il #g("earned-value", "valore guadagnato") (PD1, p. 12). Le grandezze di base sono ricavate dal Piano di Progetto e non hanno soglie di valutazione; queste ultime si applicano agli indici derivati.

#tabella(
  (auto, 1.3fr, 3fr),
  ("Grandezza", "Nome", "Definizione"),
  [PV], [Planned Value (risultati attesi)], [#g("preventivo", "Preventivo") dello sprint nel Piano di Progetto: ore preventivate di ogni ruolo per la sua tariffa oraria. Il valore cumulato somma gli sprint fino a quello considerato.],
  [AC], [Actual Cost (#g("consuntivo", "consuntivo") di periodo)], [#g("ore-produttive", "Ore produttive") registrate nello sprint per la tariffa oraria del ruolo svolto. Il valore cumulato somma gli sprint fino a quello considerato.],
  [EV], [Earned Value (risultati conseguiti)], [Per ogni sprint fino a quello considerato: il PV dello sprint per il rapporto tra le ore stimate delle sue #g("issues", "issue") produttive chiuse entro la fine dello sprint considerato e le ore stimate di tutte le sue issue produttive. Poi si sommano gli sprint.],
  [BAC], [Budget at Completion (preventivo iniziale)], [12.865 €, costo preventivato nella Dichiarazione degli impegni. È il limite che il costo finale non può superare.],
  [ETC], [Estimate to Complete (preventivo a finire)], [Costo delle ore che restano da svolgere, come nel preventivo a finire del Piano di Progetto.],
  [EAC], [Estimate at Completion (consuntivo finale)], [AC cumulato più ETC.],
)

#metriche(
  ([MPR-01], [Cost Performance Index (CPI)], [EV ÷ AC, valori cumulati], [≥ 0,9], [≥ 1,0]),
  ([MPR-02], [Schedule Performance Index (SPI)], [EV ÷ PV, valori cumulati], [≥ 0,9], [≥ 1,0]),
  ([MPR-03], [Costo finale previsto], [EAC rispetto a BAC], [EAC ≤ BAC], [0,95 · BAC ≤ EAC ≤ BAC]),
)

Il giudizio di MPR-01 si legge sempre insieme a MPR-05. Un CPI sopra 1 non è di per sé un buon risultato: può segnalare che le ore registrate sono molte meno di quelle preventivate. Se MPR-05 è sotto la soglia accettabile, il CPI segnala una sottospesa e non un'efficienza. Il limite inferiore di MPR-03 segnala che il gruppo sta spendendo molto meno del preventivo: le ore dei componenti rischiano di restare sotto il minimo di 80 ore produttive a testa (PD1).

== Gestione dei processi

Queste metriche misurano la pianificazione delle attività (issue) e la rendicontazione delle ore produttive, come descritte nelle Norme di Progetto.

#metriche(
  ([MPR-04], [Puntualità delle issue], [issue dello sprint chiuse entro la scadenza ÷ issue dello sprint con scadenza × 100], [≥ 80%], [≥ 95%]),
  ([MPR-05], [Rapporto tra le ore], [ore registrate nello sprint ÷ ore preventivate nello sprint × 100], [da 70% a 110%], [da 90% a 105%]),
  ([MPR-06], [Tempestività delle ore], [ore registrate sul sito prima della retrospettiva dello sprint ÷ ore svolte nello sprint × 100], [≥ 80%], [100%]),
  ([MPR-07], [Tracciabilità delle ore], [ore registrate con issue o nota ÷ ore registrate × 100], [≥ 95%], [100%]),
  ([MPR-08], [Distribuzione delle ore], [coefficiente di variazione delle ore registrate nello sprint dai sette componenti: scarto quadratico medio ÷ media × 100], [≤ 40%], [≤ 20%]),
)

Come si misurano:
- *MPR-04.* Si contano le issue del repository `Documenti` indicate nella voce dello sprint del Piano di Progetto. La scadenza è quella scritta nell'issue; la data di chiusura comprende il tempo della #g("verifica", "verifica"). Le issue senza scadenza non si contano. Il repository del sito non è ancora incluso.
- *MPR-05.* Il preventivo dello sprint è quello del Piano di Progetto (somma delle stime delle issue, più le ore di gestione e di verifica); le ore registrate sono quelle del file `dati/ore/ore-Sn.csv`.
- *MPR-06.* La data e l'ora di registrazione sono quelle del commit su `data/ore.json` del sito. Dallo sprint 4 contano le ore registrate prima dell'inizio della retrospettiva (D77, verbale interno del 2026-12-15; D110, verbale interno del 2026-12-23). Negli sprint 1, 2 e 3 contavano quelle registrate entro la fine dello sprint. I valori di questi tre sprint (0%, 16% e 0%) non cambiano, perché nessuno ha registrato ore tra la fine dello sprint e l'inizio della retrospettiva.
- *MPR-07.* Contano le ore con il campo issue o con il campo nota compilato.
- *MPR-08.* Si usano le ore registrate da ogni componente nello sprint, anche se è zero.

== Documentazione

#metriche(
  ([MPR-09], [#g("indice-di-gulpease", "Indice di Gulpease")], [89 + (300 × F − 10 × L) ÷ P, con F numero di frasi, L di lettere e P di parole del testo], [≥ 40], [≥ 60]),
  ([MPR-10], [Correttezza ortografica], [errori ortografici nel documento, dopo il controllo con il dizionario italiano e la lista dei termini tecnici], [0], [0]),
)

Come si misurano:
- *MPR-09.* Si misura sul testo del documento compilato, esclusi copertina, registro delle modifiche e indice. Una frase finisce con un punto, un punto esclamativo o un punto interrogativo. Le tabelle sono comprese. L'indice di Gulpease è tarato sull'italiano: sotto 40 il testo è difficile anche per chi ha un diploma di scuola superiore.
- *MPR-10.* La lista dei termini tecnici (nomi di strumenti, sigle e parole inglesi del dominio) è condivisa e si aggiorna con le Norme di Progetto. Prima di averla il controllo dà molti falsi positivi, quindi la misura è #bozza.

== Analisi dei requisiti

#metriche(
  ([MPR-11], [Requisiti tracciati], [requisiti con codice e fonte ÷ requisiti × 100], [100%], [100%]),
  ([MPR-12], [Stabilità dei requisiti #bozza], [requisiti validati con Var Group e non modificati né rimossi dopo la validazione ÷ requisiti validati × 100], [≥ 80%], [≥ 95%]),
)

MPR-11 si misura sull'Analisi dei Requisiti a ogni verifica. MPR-12 si misura dalla prima #g("validazione", "validazione") con Var Group, che avviene in modo asincrono dopo l'invio del documento (DE36, verbale esterno del 2026-12-18).

== Verifica e gestione della configurazione

#metriche(
  ([MPR-13], [Pull Request Cycle Time], [media, in ore, del tempo tra l'apertura e il merge delle #g("pull-request", "pull request") fuse nello sprint], [≤ 72 h], [≤ 48 h]),
)

Il tempo comprende l'attesa della verifica, le correzioni e i giorni non lavorativi. Le soglie tengono conto del fine settimana: una pull request aperta il venerdì e fusa il lunedì dura circa 72 ore. Le modifiche apportate al branch `main` da automazioni non vengono conteggiate, poiché non richiedono pull request.

= Qualità di prodotto <prodotto>

Le metriche di prodotto misurano il prodotto software secondo le caratteristiche della qualità del modello ISO/IEC 25010. Si misurano sul prodotto a partire dal #g("poc", "PoC") e a ogni revisione. Le fonti dei valori sono il capitolato, l'Analisi dei Requisiti, i verbali e le risposte di Var Group del 2026-11-30.

== Adeguatezza funzionale

#metriche(
  ([MPD-01], [Copertura dei requisiti obbligatori], [requisiti obbligatori soddisfatti ÷ requisiti obbligatori × 100], [100%], [100%]),
  ([MPD-02], [Copertura dei requisiti desiderabili], [requisiti desiderabili soddisfatti ÷ requisiti desiderabili × 100], [≥ 50%], [≥ 80%]),
  ([MPD-03], [Copertura dei requisiti opzionali], [requisiti opzionali soddisfatti ÷ requisiti opzionali × 100], [≥ 0%], [≥ 30%]),
  ([MPD-04], [Precisione dei cache hit #bozza], [cache hit semantici con risposta adeguata alla domanda ÷ cache hit semantici valutati su un insieme etichettato × 100], [≥ 80%], [da definire dopo le prove]),
  ([MPD-05], [Errore della previsione di spesa #bozza], [errore percentuale medio tra la spesa prevista a metà mese e la spesa reale a fine mese, su dati storici o simulati], [non superiore a quello della proiezione lineare di #g("litellm", "LiteLLM")], [valore $X$ da fissare con le prove]),
  ([MPD-06], [Scostamento dal budget #bozza], [spesa di un utente oltre il suo budget totale], [≤ 5 € (ai soli fini di test)], [0 €]),
)

Un requisito è soddisfatto se ha almeno un test di sistema (`TS`) e tutti quelli che lo verificano sono superati (@test). Il criterio di verifica di ogni requisito si scrive insieme ai test di sistema.

MPD-04, MPD-05 e MPD-06 misurano funzioni il cui risultato dipende dai dati:
- *MPD-04.* Var Group chiede almeno l'80% di hit semantici corretti sul totale degli hit semantici (D94, verbale interno del 2026-12-15). La soglia è indicativa, come ha risposto Var Group (verbale interno del 2026-12-23). L'insieme etichettato ha tra 100 e 200 unità, generate o prese da dataset online. Le chat hanno lunghezze diverse, fino a 5 domande (DE30, verbale esterno del 2026-12-18).
- *MPD-05.* Var Group non ha ancora indicato il valore di $X$, che il gruppo propone sulla base delle prove.
- *MPD-06.* Il budget è unico per ogni utente ed è la somma di quelli assegnati dai suoi team. La tolleranza di 5 € vale ai soli fini di test (DE32, verbale esterno del 2026-12-18): in produzione sono ammesse tolleranze maggiori. Una risposta già in corso si completa anche se il budget raggiunge il limite (DE33).

== Efficienza prestazionale

#metriche(
  ([MPD-07], [Extra-latenza della #g("cache-semantica", "cache semantica")], [tempo di risposta con la cache semantica meno tempo di risposta senza, sullo stesso insieme di richieste; si prende il 90° percentile], [≤ 0,5 s], [≤ 0,3 s]),
  ([MPD-08], [Ritardo di aggiornamento della dashboard], [tempo tra l'invio di una richiesta e la sua comparsa nella #g("dashboard", "dashboard"), caso peggiore su almeno 100 richieste], [≤ 15 minuti], [≤ 5 minuti]),
)

Il limite di 0,5 s (preparazione, calcolo dell'embedding e ricerca in cache) è un requisito concordato con Var Group nella sessione di design thinking del 2026-11-18. È vincolante, come ha confermato Var Group (verbale interno del 2026-12-23). Si misura al 90° percentile sul proxy, escludendo il tempo dei #g("guardrail", "guardrail") (DE29, verbale esterno del 2026-12-18). Il limite di 15 minuti viene dal capitolato («near real-time», p. 14) e dal verbale esterno del 2026-10-26.

== Affidabilità

#metriche(
  ([MPD-09], [Test superati], [test superati ÷ test eseguiti × 100], [≥ 95%], [100%]),
  ([MPD-10], [Copertura dei comandi], [istruzioni eseguite dai test ÷ istruzioni del codice prodotto × 100], [≥ 70%], [≥ 85%]),
  ([MPD-11], [Copertura dei rami #bozza], [rami eseguiti dai test ÷ rami del codice prodotto × 100], [≥ 60%], [≥ 75%]),
)

Il capitolato chiede una #g("copertura-del-codice", "copertura del codice") prodotto di almeno il 70% (pp. 15, 17 e 18), con un report di copertura. Il gruppo la misura come copertura dei comandi (_statement coverage_). Quale codice sia «prodotto» (escluse librerie e configurazione, e la parte che viene da LiteLLM) e lo strumento di misura si decidono con la scelta delle tecnologie e con Var Group #bozza. Il valore di MPD-09 è 100% a ogni revisione.

== Sicurezza

#metriche(
  ([MPD-12], [Accuratezza del classificatore #bozza], [coppie domanda-risposta classificate correttamente come condivisibili o riservate ÷ coppie di un insieme etichettato × 100], [≥ 80%], [da definire con la curva precision-recall]),
)

Var Group ha indicato l'80% come valore indicativo e preferisce la curva precision-recall al singolo valore (risposta del 2026-11-30). Perciò il valore ottimo si fissa dopo le prove sul classificatore, scegliendo il punto della curva che lascia passare meno dati riservati.

== Manutenibilità

#metriche(
  ([MPD-13], [#g("complessita-ciclomatica", "Complessità ciclomatica") massima #bozza], [numero massimo di cammini indipendenti in una singola funzione], [≤ 15], [≤ 10]),
  ([MPD-14], [Scelte architetturali con #g("adr", "ADR")], [scelte di architettura con una decisione documentata (ADR) ÷ scelte di architettura × 100], [100%], [100%]),
)

Il capitolato chiede di documentare le scelte di architettura con ADR (pp. 15 e 18). La complessità ciclomatica si misura sul codice, quindi dopo la scelta del linguaggio e degli strumenti di analisi.

== Caratteristiche senza metriche

Usabilità, compatibilità e portabilità non hanno ancora metriche: il capitolato e l'Analisi dei Requisiti non pongono vincoli misurabili su queste caratteristiche. Il gruppo le definisce se un requisito validato lo richiede.

= Verifica e validazione <verifica>

La validazione controlla che il prodotto soddisfi le attese del #g("proponente", "proponente"). La verifica controlla che il risultato di ogni attività non abbia introdotto errori e prepara la validazione (slide T09, ISO/IEC 12207). La procedura di verifica è nelle Norme di Progetto: questa sezione ne dà la strategia.

== Principi

- *Indipendenza.* Chi verifica non è l'autore dell'attività. Il verificatore dello sprint verifica, e nessuno verifica il proprio lavoro.
- *Sola lettura.* Il verificatore segnala i problemi; a correggerli è l'autore.
- *Checklist scritte prima.* Le voci della verifica sono nel modulo dell'issue prima che l'attività cominci.
- *Prevenzione.* Si verifica a ogni attività, non solo alla fine: una correzione costa meno quando il difetto è recente (slide T10).
- *Automazione.* Dove possibile, il controllo è automatico e non invasivo: i processi si valutano in modo riproducibile (slide T08).

== Verifica dei documenti

La verifica dei documenti è un'#g("analisi-statica", "analisi statica"): non richiede di eseguire nulla.

- *Controlli automatici.* A ogni pull request le automazioni compilano il documento, controllano il titolo secondo i Conventional Commits e il registro delle modifiche. MPR-09 e MPR-10 si misurano a parte sul documento compilato, per ora fuori dalle automazioni.
- *#g("inspection", "Inspection").* Il verificatore legge il documento per cercare difetti precisi, con le voci della checklist del modulo dell'issue (contenuto, forma, date AAAA-MM-GG, termini del glossario, compilazione, registro delle modifiche). È il metodo di ogni verifica.
- *#g("walkthrough", "Walkthrough") #bozza.* Per un documento nuovo o riscritto in modo sostanziale (per esempio l'Analisi dei Requisiti) il verificatore, con l'autore, aggiunge una lettura critica dell'intero testo, senza presupposti su dove stiano i difetti.
- *#g("tracciamento", "Tracciamento").* Nell'Analisi dei Requisiti ogni requisito ha codice e fonte (MPR-11). I controlli del template dell'Analisi dei Requisiti (#issue(144)) segnalano a ogni compilazione i collegamenti mancanti.

== Verifica del codice

La verifica del codice comincia con il PoC. Il gruppo prevede di sviluppare il prodotto in Python (il capitolato consiglia Python 3.10+), estendendo le funzionalità di LiteLLM. Gli strumenti si scelgono con le tecnologie.

- *Analisi statica.* Un controllo di stile e di tipi eseguito a ogni pull request. Strumenti proposti: ruff per lo stile e basedpyright per i tipi, già configurato in LiteLLM #proposta.
- *Revisione.* Ogni modifica passa da una pull request verificata da un verificatore diverso dall'autore, come per i documenti.
- *Pipeline.* Le #g("github-actions", "GitHub Actions") eseguono i test e misurano la copertura (MPD-10 e MPD-11) a ogni pull request. Una pull request con test non superati non si fonde.
- *Separazione dei test.* I test deterministici sono separati dalle valutazioni probabilistiche, in cartelle e job diversi (capitolato, p. 17). Le valutazioni probabilistiche sono quelle su dataset etichettati: precisione dei cache hit, accuratezza del classificatore, errore della previsione di spesa (MPD-04, MPD-05, MPD-12).

== Test <test>

Il gruppo adotta tecniche di #g("analisi-dinamica", "analisi dinamica") mediante test di verifica (slide T09 e T11). Ogni test ha un codice con il suo prefisso e un numero, una descrizione, il requisito che verifica e uno stato: non implementato, implementato, superato o non superato.

#tabella(
  (auto, 1fr, 1.6fr, 1.6fr),
  ("Prefisso", "Test", "Cosa verifica", "Quando"),
  [`TU`], [Test di unità], [Il comportamento di una singola unità, isolata dalle altre con stub e driver], [A ogni modifica del codice; le metriche sono MPD-09, MPD-10 e MPD-11],
  [`TI`], [#g("test-di-integrazione", "Test di integrazione")], [L'interazione tra le unità e con i servizi esterni (LiteLLM, vector store, base dati)], [Quando due componenti sono integrati],
  [`TS`], [#g("test-di-sistema", "Test di sistema")], [I requisiti dell'Analisi dei Requisiti, sul sistema completo, senza conoscere la logica interna], [Prima di ogni revisione di avanzamento],
  [`TR`], [#g("test-di-regressione", "Test di regressione")], [Che una modifica non rompa il comportamento già verificato: si rieseguono i test esistenti], [A ogni pull request],
  [`TA`], [#g("test-di-accettazione", "Test di accettazione")], [Che il prodotto soddisfi le attese di Var Group], [Alla presentazione dell'#g("mvp", "MVP") al proponente],
)

I criteri di verifica dei requisiti stanno solo in questo documento e si scrivono insieme ai test di sistema (D105, verbale interno del 2026-12-23). Il tracciamento tra requisiti e test (da ogni test al requisito che verifica e da ogni requisito ai suoi test) si scrive dopo la validazione dell'Analisi dei Requisiti con Var Group. Strumenti proposti: pytest per i test e pytest-cov per la copertura #proposta. L'ambiente di prova (per esempio Docker compose con Redis e un vector store) dipende dall'architettura e si definisce con il PoC #bozza.

== Validazione

La validazione ha quattro passi:
- *Analisi dei Requisiti.* Il gruppo concorda i requisiti con Var Group. La validazione (#g("milestone", "milestone") «Validazione Analisi dei Requisiti») era prevista il 2026-12-18 ed è diventata asincrona: il gruppo ha inviato il documento il 2026-12-22 (DE36, verbale esterno del 2026-12-18).
- *PoC.* Il PoC dimostra la fattibilità delle tecnologie scelte. Il gruppo fissa i criteri di fattibilità prima di scriverlo #bozza.
- *#g("rtb", "RTB").* Il Prof. Riccardo Cardin valuta Analisi dei Requisiti e PoC «a semaforo»; con il semaforo verde il gruppo presenta il lavoro al Prof. Tullio Vardanega. Il gruppo prevede di presentare la propria candidatura all'RTB entro il 2027-01-18.
- *#g("pb", "PB").* Var Group valuta il prodotto come MVP, con i test di accettazione. Poi il Prof. Cardin valuta la Specifica Tecnica e il gruppo presenta il lavoro al Prof. Vardanega.

= Cruscotto di valutazione <cruscotto>

Il cruscotto di valutazione riporta, sprint per sprint, le misure delle metriche, il loro giudizio e le misure correttive. Serve a ragionare sull'andamento rispetto alle attese (slide T08).

== Struttura e aggiornamento

Il cruscotto ha una sezione per ogni sprint concluso, con:
+ le grandezze del valore guadagnato (@fornitura-misure);
+ le misure di processo con il loro giudizio (@processo-misure);
+ le misure sui documenti (@documenti-misure);
+ le misure di prodotto, dal PoC in poi #bozza;
+ un commento sull'andamento, con le iniziative di miglioramento che ne derivano (@miglioramento).

#tabella(
  (1.4fr, 2fr),
  ("Misure", "Fonte"),
  [Valore guadagnato e ore (MPR-01, MPR-02, MPR-03, MPR-05, MPR-08)], [Piano di Progetto e file `dati/ore/ore-Sn.csv`, scaricato dalla pagina `/ore` del sito],
  [Tempestività delle ore (MPR-06)], [Cronologia dei commit di `data/ore.json` nel repository del sito],
  [Issue e pull request (MPR-04, MPR-07, MPR-13)], [GitHub: scadenza e data di chiusura delle issue; date di apertura e di merge delle pull request],
  [Documenti (MPR-09, MPR-10, MPR-11, MPR-12)], [PDF compilati dei documenti di `main` e Analisi dei Requisiti],
  [Prodotto (MPD-01 … MPD-14)], [Pipeline del prodotto, report dei test e delle valutazioni #bozza],
)

Un verificatore in carica prepara le misure dopo la fine dello sprint, a partire dai dati del Piano di Progetto (D74, verbale interno del 2026-12-15). Un altro verificatore le controlla. Oggi nessuna misura è prodotta dalle automazioni. L'automazione è tra le iniziative di miglioramento (@miglioramento).

== Valore guadagnato <fornitura-misure>

Valori cumulati alla fine dello sprint. Il preventivo dello sprint 1 è stato ricostruito a sprint concluso (Piano di Progetto), quindi il suo PV non è una previsione fatta all'inizio.

#tabella(
  (auto, 1.2fr, 1.2fr, 1fr, 0.7fr, 0.7fr, 1.2fr, 1.2fr),
  ("sprint", "PV", "EV", "AC", "CPI", "SPI", "ETC", "EAC"),
  [S1 (2026-11-16)], [587,50 €], [335,70 €], [240 €], [1,40], [0,57], [12.625 €], [12.865 €],
  [S2 (2026-11-30)], [1.392,50 €], [756 €], [665 €], [1,14], [0,54], [12.200 €], [12.865 €],
  [S3 (2026-12-14)], [2.610 €], [1.806,25 €], [1.700 €], [1,06], [0,69], [11.165 €], [12.865 €],
)

#tabella(
  (auto, 1.4fr, 1fr, 1fr, 1fr),
  ("Codice", "Metrica", "sprint 1", "sprint 2", "sprint 3"),
  [MPR-01], [Cost Performance Index (da leggere con MPR-05)], [1,40 #giudizio("Ottimo")], [1,14 #giudizio("Ottimo")], [1,06 #giudizio("Ottimo")],
  [MPR-02], [Schedule Performance Index], [0,57 #giudizio("Critico")], [0,54 #giudizio("Critico")], [0,69 #giudizio("Critico")],
  [MPR-03], [Costo finale previsto], [12.865 € #giudizio("Ottimo")], [12.865 € #giudizio("Ottimo")], [12.865 € #giudizio("Ottimo")],
)

Come si leggono:
- l'EV conta le ore stimate delle sole issue produttive del Piano di Progetto (esclusi verbali e diari di bordo) e solo quelle chiuse, cioè verificate, entro la fine dello sprint. Le issue chiuse dopo entrano nell'EV dello sprint in cui si chiudono: l'EV di S2 comprende 6 delle 14 ore stimate di S1, chiuse tra il 2026-11-17 e il 2026-11-23. Alla fine di S2 sono chiuse 3,6 delle 17,2 ore stimate di S2: 12,6 ore si sono chiuse il 2026-12-01 e 1 ora (#issue(113)) il 2026-12-09;
- alla fine di S3 sono chiuse tutte le ore stimate di S1 e S2 e 10,45 delle 30,75 ore stimate di S3. Le altre 20,3 ore si sono chiuse nello sprint 4, tra il 2026-12-15 e il 2026-12-21: sono tre dei quattro blocchi dell'Analisi dei Requisiti (#issue(141), #issue(142) e #issue(143)), la prima bozza di questo documento (#issue(133)) e la #issue(139)\;
- l'SPI è sotto la soglia in tutti e tre gli sprint perché molte issue si sono chiuse, con la verifica, dopo la fine dello sprint. Nello sprint 3 sale da 0,54 a 0,69 perché si sono chiuse le attività rimaste dello sprint 2;
- negli sprint 1 e 2 il CPI sopra 1 non indica efficienza: le ore registrate sono al massimo la metà di quelle preventivate (MPR-05, critico). Il Piano di Progetto ne riporta le cause, tra cui i parametri fissi del preventivo dell'#g("amministratore", "amministratore") e del verificatore. Nello sprint 3 MPR-05 è accettabile e il CPI scende a 1,06, un valore più vicino al costo reale del lavoro;
- l'EAC resta 12.865 € perché il gruppo non ha ancora ristimato le ore dei ruoli (Piano di Progetto, preventivo a finire).

== Misure di processo <processo-misure>

#tabella(
  (auto, 1.3fr, 1fr, 1fr, 1fr),
  ("Codice", "Metrica", "sprint 1", "sprint 2", "sprint 3"),
  [MPR-04], [Puntualità delle issue], [63% (5 su 8) #giudizio("Critico")], [32% (8 su 25) #giudizio("Critico")], [25% (4 su 16) #giudizio("Critico")],
  [MPR-05], [Rapporto tra le ore], [40% (11,5 su 29) #giudizio("Critico")], [49% (18,5 su 38) #giudizio("Critico")], [83% (47 su 56,5) #giudizio("Accettabile")],
  [MPR-06], [Tempestività delle ore], [0% (0 su 11,5) #giudizio("Critico")], [16% (3 su 18,5) #giudizio("Critico")], [0% (0 su 47) #giudizio("Critico")],
  [MPR-07], [Tracciabilità delle ore], [26% (3 su 11,5) #giudizio("Critico")], [84% (15,5 su 18,5) #giudizio("Critico")], [100% (47 su 47) #giudizio("Ottimo")],
  [MPR-08], [Distribuzione delle ore], [106% #giudizio("Critico")], [37% #giudizio("Accettabile")], [34% #giudizio("Accettabile")],
  [MPR-13], [Pull Request Cycle Time], [42,9 h (8 pull request) #giudizio("Ottimo")], [29,1 h (18 pull request) #giudizio("Ottimo")], [52,8 h (23 pull request) #giudizio("Accettabile")],
)

Note sulle misure:
- *MPR-04.* Nello sprint 1 tre issue (#issue(53), #issue(54) e #issue(55)) sono state aperte prima dei moduli e non hanno la scadenza: non si contano. Nello sprint 2 tutte le 25 issue hanno la scadenza e 17 si sono chiuse con un ritardo da 1 a 11 giorni. Nello sprint 3 tutte le 16 issue del repository `Documenti` hanno la scadenza e 12 si sono chiuse con un ritardo da 1 a 4 giorni: le scadenze non comprendevano il tempo di verifica.
- *MPR-06.* Nello sprint 1 la prima registrazione è del 2026-11-17; nello sprint 2 le ore registrate entro il 2026-11-30 sono 3. Nello sprint 3 nessuna delle 47 ore è stata registrata entro il 2026-12-14.
- *MPR-07.* Nello sprint 1 8,5 ore su 11,5 non indicano né issue né nota; nello sprint 2 sono 3 su 18,5. Nello sprint 3 tutte le ore hanno una issue o una nota.
- *MPR-08.* Nello sprint 1 tre componenti non hanno ore registrate. Nello sprint 2 tutti e sette ne hanno, da 1,5 a 4,5; nello sprint 3 da 3 a 11. Alla fine dello sprint 3 le ore dall'inizio del progetto sono 77 su 651 e vanno da 8,5 a 16 per componente: il coefficiente di variazione cumulato scende da 57% a 22%.
- *MPR-13.* Sono le pull request fuse tra il 2026-11-03 e il 2026-11-16 (sprint 1), tra il 2026-11-17 e il 2026-11-30 (sprint 2) e tra il 2026-12-01 e il 2026-12-14 (sprint 3). Nello sprint 3 otto pull request su 23 hanno superato le 72 ore. Le mediane dei tre sprint sono 34,7 h, 16,5 h e 42,4 h, più basse delle medie: a far salire la media sono le pull request rimaste aperte più a lungo, fino a circa 145 ore nello sprint 3.

== Misure sui documenti <documenti-misure>

Misure del 2026-12-22 sulle versioni dei documenti presenti su `main`, confrontate con quelle del 2026-12-07. MPR-09 e MPR-10 non si misurano per sprint ma a ogni nuova versione.

#tabella(
  (1.4fr, 1fr, 1fr, 1fr),
  ("Documento", "MPR-09: Indice di Gulpease, 2026-12-07", "MPR-09: Indice di Gulpease, 2026-12-22", "MPR-10: errori ortografici"),
  [Norme di Progetto], [54,0 #giudizio("Accettabile") (0.2.1)], [55,3 #giudizio("Accettabile") (0.6.0)], [da misurare #bozza],
  [Piano di Progetto], [51,5 #giudizio("Accettabile") (0.2.0)], [52,8 #giudizio("Accettabile") (0.4.2)], [da misurare #bozza],
  [Analisi dei Requisiti], [57,5 #giudizio("Accettabile") (0.1.0)], [51,1 #giudizio("Accettabile") (0.7.0)], [da misurare #bozza],
  [Piano di Qualifica], [non ancora su `main`], [55,3 #giudizio("Accettabile") (0.1.3)], [da misurare #bozza],
)

Tra parentesi c'è la versione misurata. Nessun documento raggiunge il valore ottimo di 60. L'Analisi dei Requisiti scende di circa 6 punti perché ora contiene i casi d'uso e le tabelle dei requisiti. I documenti sono tecnici e pieni di sigle e di nomi di strumenti: il gruppo non pone un obiettivo più alto per ora, ma tiene d'occhio l'andamento. MPR-11 vale 100%: tutti i 105 requisiti dell'Analisi dei Requisiti 0.7.0 hanno codice e fonte.

== Indicatori dei rischi

Quasi ogni rischio del Piano di Progetto ha un indicatore: una metrica che ne segnala l'avverarsi. RT2 e RO6 per ora non ne hanno. Quando un indicatore diventa critico, il #g("responsabile", "responsabile") riesamina il rischio e le sue contromisure.

#tabella(
  (auto, 1.4fr, 2fr),
  ("Rischio", "Nome", "Indicatore"),
  [RT1], [Tecnologie nuove per il gruppo], [MPR-04 (ritardi sulle attività di studio e di PoC), MPR-05],
  [RT2], [Dipendenza da servizi esterni], [Nessuna metrica per ora: si definisce con il PoC #bozza],
  [RO1], [Stima errata delle risorse], [MPR-01, MPR-03, MPR-05],
  [RO2], [Incomprensione dei requisiti], [MPR-11, MPD-01],
  [RO3], [Requisiti che cambiano], [MPR-12],
  [RO4], [Coordinamento insufficiente nel lavoro in parallelo], [MPR-04, MPR-13],
  [RO5], [Rotazione dei ruoli e verifica indipendente], [MPR-13, MPR-08],
  [RO6], [Difficoltà di comunicazione con il proponente], [Nessuna metrica per ora: si osservano i tempi di risposta nei verbali esterni],
  [RP1], [Esami e sessione], [MPR-05, MPR-06, MPR-08],
  [RP2], [Impegni personali e lavorativi], [MPR-05, MPR-06, MPR-08],
  [RP3], [Periodo natalizio], [MPR-05, MPR-06, MPR-08],
  [RP4], [Rapporti tra i componenti], [MPR-08, MPR-13],
)

= Retrospettive e iniziative di automiglioramento <miglioramento>

Le retrospettive di sprint sono nel Piano di Progetto, nella voce di ogni sprint. Qui si riportano per ogni sprint le misure che ne escono e cosa ne è seguito, e si raccolgono le iniziative per migliorare come lista di cose da fare, con scadenza e obiettivo (PD1).

== Sprint 1 (2026-11-03 → 2026-11-16)

Nel primo sprint il gruppo ha definito e automatizzato il proprio modo di lavorare: moduli delle issue con checklist di verifica, versionamento e rilascio automatici dei documenti, prima stesura delle Norme di Progetto. La rendicontazione delle ore è attiva dal primo sprint, quindi le misure sono possibili.

Le misure dello sprint 1 sono critiche su sei metriche su nove (@fornitura-misure e @processo-misure). Le cause emerse nella retrospettiva:
- le issue aperte prima dei moduli non hanno stima né scadenza, e le ore di verifica e di gestione non erano stimate: il preventivo dello sprint è stato ricostruito a sprint concluso (MPR-05);
- 8,5 delle 11,5 ore registrate non indicano l'issue (MPR-07);
- tre componenti non hanno ore produttive e le ore sono concentrate su pochi ruoli (MPR-08);
- le registrazioni sono arrivate a sprint concluso (MPR-06).

== Sprint 2 (2026-11-17 → 2026-11-30)

Nel secondo sprint il gruppo ha svolto la sessione di design thinking con Var Group e ha scritto la prima stesura dell'Analisi dei Requisiti, consegnata il 2026-12-01 (un giorno dopo la milestone del 2026-11-30). Le azioni dello sprint 1 sono state in parte realizzate: ogni issue produttiva ha la sua stima, i template hanno il formato AAAA-MM-GG e la tabella «Controllo documentale» ridotta (#issue(79), #issue(81) e #issue(93)) e tutti e sette i componenti hanno ore registrate (MPR-08 passa da 106% a 37%). La tracciabilità delle ore migliora (da 26% a 84%) ma resta sotto soglia.

Le misure dello sprint 2 sono critiche su cinque metriche su nove. Le cause emerse nella retrospettiva:
- 17 issue su 25 si sono chiuse dopo la scadenza; le sei issue sui requisiti si sono chiuse il 2026-12-01 con la verifica (MPR-04);
- solo 3 delle 18,5 ore dello sprint sono state registrate entro la fine dello sprint (MPR-06);
- le ore svolte sono il 49% di quelle preventivate (MPR-05);
- i requisiti sono stati scritti prima che le Norme sull'Analisi dei Requisiti fossero pronte (RO4).

== Sprint 3 (2026-12-01 → 2026-12-14)

Nel terzo sprint il gruppo ha diviso l'Analisi dei Requisiti in quattro parti e ha completato la stesura di due. Ha scritto la prima bozza di questo documento, ha aggiornato le Norme di Progetto e ha seguito due incontri di formazione con Var Group. Migliorano il rapporto tra le ore (MPR-05, da 49% a 83%) e la tracciabilità (MPR-07, da 84% a 100%).

Le misure critiche scendono da sei nello sprint 1 e cinque nello sprint 2 a tre su nove. Il gruppo ha chiuso prima le issue in ritardo (al massimo 4 giorni dopo la scadenza, contro gli 11 dello sprint 2) e l'SPI sale da 0,54 a 0,69. Le cause delle tre misure ancora critiche emergono dalla retrospettiva (verbale interno del 2026-12-15) e dai dati:
- le scadenze delle issue consideravano la stesura ma non il tempo per la verifica e le correzioni. La chiusura di un'issue comprende la verifica, quindi 12 issue su 16 risultano chiuse dopo la scadenza (MPR-04). AM-9 interviene su questa causa;
- integrazioni e verifiche si sono concentrate alla fine dello sprint, con un carico alto sul verificatore: 11 ore, il valore più alto tra i componenti. Cinque issue, per 20,3 ore stimate su 30,75, si sono chiuse nello sprint 4 (MPR-02): #issue(133), #issue(139), #issue(141), #issue(142) e #issue(143). AM-5 resta quindi in corso, e AM-10 serve a distribuire il lavoro lungo lo sprint;
- le ore sono state registrate dopo la fine dello sprint (MPR-06). La regola di AM-7 è stata decisa il 2026-12-15 e si valuta dallo sprint 4.

== Iniziative di miglioramento

#[
#set text(size: 9pt)
#tabella(
  (auto, 1.7fr, 1.25fr, 1.1fr, 0.9fr, 1.1fr, 1.1fr),
  ("ID", "Iniziativa", "Chi", "Origine", "Scadenza", "Obiettivo", "Stato"),
  [AM-1], [Stimare le ore di ogni issue produttiva all'inizio dello sprint], [Amministratore], [Retrospettiva sprint 1], [sprint 2], [Preventivo di sprint calcolabile da subito (MPR-05)], [Fatta],
  [AM-2], [Aggiornare template e verbali: formato AAAA-MM-GG e tabella «Controllo documentale» ridotta], [Amministratore], [Retrospettiva sprint 1], [sprint 2], [Documenti conformi alle Norme], [Fatta (#issue(79), #issue(81), #issue(93))],
  [AM-3], [Assegnare le attività in modo più equilibrato tra i componenti], [Responsabile], [Retrospettiva sprint 1], [Ogni sprint], [MPR-08 ≤ 40%], [Decisa, in corso],
  [AM-4], [Il responsabile segue la bacheca e sollecita gli assegnatari delle issue vicine alla scadenza non ancora prese in carico (D39, verbale interno del 2026-12-01)], [Responsabile], [Misura MPR-04 dello sprint 2], [Dallo sprint 3], [MPR-04 ≥ 80%], [Decisa, in corso],
  [AM-5], [Chiudere le issue dello sprint in corso prima della rotazione dei ruoli (D38, verbale interno del 2026-12-01)], [Assegnatari e verificatore], [Misura MPR-04 dello sprint 2], [Dallo sprint 3], [Nessuna issue di uno sprint chiusa nello sprint dopo], [Decisa, in corso],
  [AM-6], [Scrivere nelle Norme che ogni ora ha l'issue o una nota, e fare in modo che il modulo delle ore del sito rifiuti le righe senza né l'una né l'altra (#issue(139) e issue 13 del repository del sito)], [Amministratore], [Proposta di Matteo Arcandi, dalle misure MPR-07], [2026-12-14], [MPR-07 ≥ 95%], [Fatta (D61, verbale interno del 2026-12-09)],
  [AM-7], [Registrare le ore alla fine di ogni issue e comunque prima della retrospettiva], [Ogni componente], [Misura MPR-06 degli sprint 1 e 2], [Dallo sprint 4], [MPR-06 ≥ 80%], [Decisa, in corso (D77, verbale interno del 2026-12-15)],
  [AM-8], [Aggiungere a `Scripts/` uno script che calcola dall'API di GitHub, a ogni sprint, MPR-04 e MPR-13 e produce le tabelle del cruscotto. Le misure sui documenti (MPR-09 e MPR-10) si automatizzano in seguito, con la lista dei termini tecnici], [Amministratore], [Slide T08: valutazione automatica; misure oggi calcolate a mano], [sprint 5], [MPR-04 e MPR-13 prodotte senza calcolo a mano], [Decisa (D108, verbale interno del 2026-12-23)],
  [AM-9], [Prevedere in ogni issue il tempo per la verifica, le correzioni e la nuova verifica], [Amministratore e responsabile], [Retrospettiva sprint 3], [Dallo sprint 4], [MPR-04 ≥ 80%], [Decisa, in corso (D79, verbale interno del 2026-12-15)],
  [AM-10], [Dare a ogni issue una data di inizio e distribuire le scadenze lungo lo sprint (#issue(158))], [Amministratore e responsabile], [Retrospettiva sprint 3], [Dallo sprint 4], [MPR-02 ≥ 0,9], [Decisa, in corso (D97, verbale interno del 2026-12-15)],
)
]

Le iniziative decise sono quelle già approvate dal gruppo in una riunione o nella retrospettiva di uno sprint. Le proposte diventano iniziative decise quando il gruppo le conferma a verbale, e si segue la loro realizzazione con le misure del cruscotto.
