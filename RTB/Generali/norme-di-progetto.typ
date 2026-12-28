#import "../../Templates/DocumentiGenerici.typ": *

#show: documento.with(
  titolo: "Norme di Progetto",
  sottotitolo: "",
  tipo-documento: "Documento Interno",
  autore: "Jacopo De Donà",
  data: datetime(year: 2026, month: 11, day: 11),
  file-nome: "norme-di-progetto.pdf",
  // Versione, stato, verificatore, firma e registro: li scrive l'automazione dopo il merge
  dati: yaml("norme-di-progetto.yml"),
)

#set heading(numbering: "1.1.1")

// Collegamento a una voce del glossario sul sito
#let g(id, termine) = gloss(url: "https://memoryleakersteam.github.io/glossario#" + id)[#termine]

// Scheda di una procedura: chi la esegue, cosa serve, cosa produce, con quali strumenti
#let procedura(chi: [], input: [], output: [], strumenti: [], passi) = {
  scheda(
    (auto, 1fr),
    [*Chi*], chi,
    [*Input*], input,
    [*Output*], output,
    [*Strumenti*], strumenti,
  )
  passi
}

= Introduzione

== Scopo del documento

Le Norme di Progetto stabiliscono come lavora il gruppo _Memory Leakers_ nel #g("progetto", "progetto") didattico: quali #g("processo", "processi") sono attivi, con quali #g("procedura", "procedure") si svolgono e con quali strumenti. Una volta approvate, valgono dalla fase di #g("rtb", "RTB") e sostituiscono il #g("way-of-working", "Way of Working") 1.0.0 della candidatura, che resta invariato come documento consegnato.

Ogni membro del gruppo applica queste norme. Chi trova una regola poco chiara, superata o mancante chiede all'#g("amministratore", "amministratore") di aprire un'#g("issues", "issue") del modulo *Documento* sulle Norme di Progetto, con origine «Proposta di \@nome» (@apertura).

== Organizzazione del documento

Il documento segue la classificazione dei processi dello standard #g("iso-iec-12207", "ISO/IEC 12207"):
- *processi primari* (@primari): le attività verso il #g("proponente", "proponente") e la realizzazione del prodotto;
- *processi di supporto* (@supporto): documentazione, gestione della configurazione e verifica;
- *processi organizzativi* (@organizzativi): gestione del gruppo e degli strumenti di lavoro.

Ogni procedura indica chi la esegue, cosa serve per cominciare (input), cosa produce (output), gli strumenti e i passi da seguire.

Il documento è incrementale: contiene solo i processi già attivi. Un processo nuovo, per esempio la progettazione, si aggiunge con una sua issue *prima* che il gruppo cominci a svolgerlo.

== Glossario

I termini con pedice #sub[G] rimandano alla voce corrispondente del #g("glossario", "glossario") sul sito del gruppo. Il pedice è indicato alla prima occorrenza del termine nel documento.

== Riferimenti

=== Riferimenti normativi
- Regolamento del progetto didattico (PD1), Ingegneria del Software, A.A. 2026/2027;
- Capitolato C6 «SCSDF», Var Group S.p.A.

=== Riferimenti informativi
- _Way of Working_ v1.0.0, Memory Leakers, autore Riccardo Peresson, 2026-10-29: `Candidatura/Generali/WoW.typ` nel #g("repository", "repository") `Documenti`;
- ISO/IEC 12207:1995, _Information technology — Software life cycle processes_. La divisione in processi primari, di supporto e organizzativi è di questa edizione;
  // TODO(dato): link allo standard e data di consultazione
- Object Management Group, _OMG Unified Modeling Language (OMG UML)_, versione 2.5.1, documento formal/2017-12-05, dicembre 2017;
  // TODO(dato): link alla specifica e data di consultazione
- A. Cockburn, _Writing Effective Use Cases_, Addison-Wesley, 2001. La numerazione degli scenari (numero del passo e lettera, asterisco per una situazione possibile in qualunque passo) segue questo testo;
- Prof. R. Cardin, annuncio «Rappresentazione Use-Cases» nel forum del corso di Ingegneria del Software, 2026-12-12: le estensioni riportano alle postcondizioni dello scenario principale, gli errori stanno negli scenari di errore. #link("https://stem.elearning.unipd.it/mod/forum/discuss.php?d=77693")[stem.elearning.unipd.it/mod/forum/discuss.php?d=77693], consultato il 2026-12-13;
- _Conventional Commits_ 1.0.0: #link("https://www.conventionalcommits.org/it/v1.0.0/")[conventionalcommits.org/it/v1.0.0], consultato il 2026-11-11.

= Processi primari <primari>

== Fornitura

La fornitura comprende i rapporti con il proponente, Var Group S.p.A., e con le altre aziende incontrate dal gruppo.

=== Comunicazione con il proponente <comunicazione-proponente>

#procedura(
  chi: [#g("responsabile", "responsabile")],
  input: [Una richiesta o un'informazione da comunicare al proponente],
  output: [Email inviata dall'indirizzo del gruppo],
  strumenti: [Gmail, indirizzo #link("mailto:memoryleakersteam@gmail.com")[memoryleakersteam\@gmail.com]],
)[
  + Il responsabile scrive l'email dall'indirizzo del gruppo.
  + Per Var Group, l'oggetto ha la forma `SWE 2026 | <oggetto>` e tutti i referenti del capitolato sono in copia.
  + Il responsabile riporta la risposta al gruppo nel canale #g("telegram", "Telegram") «Riunioni esterne», entro il giorno lavorativo successivo.
]

=== Riunione esterna

#procedura(
  chi: [responsabile; amministratore; redattore del verbale],
  input: [Data della riunione concordata con l'azienda],
  output: [Verbale esterno firmato dall'azienda],
  strumenti: [#g("github", "GitHub") (issue), Gmail],
)[
  + L'amministratore apre un'issue del modulo *Analisi* (@issue) per preparare le domande, assegnata a una persona. Le domande sono pronte entro il giorno lavorativo precedente la riunione.
  + Prima dell'inizio della riunione, il responsabile sceglie il redattore del verbale tra le persone che vi parteciperanno.
  + L'amministratore apre l'issue del verbale con il modulo *Verbale esterno*, assegnata al redattore, e le issue delle attività decise durante la riunione, lo stesso giorno in cui si è tenuta (@redazione-verbale).
  + Il redattore scrive il verbale seguendo la procedura dei verbali (@verbali), con le stesse regole e gli stessi tempi di un verbale interno.
]

Il verbale non attende le registrazioni caricate dalla proponente: serve a tracciare le decisioni e a creare le issue, e la registrazione è solo un supporto per i dubbi.

== Sviluppo

=== Analisi dei requisiti <analisi>

L'analisi dei requisiti trasforma le informazioni raccolte dalle varie fonti (@fonti) in requisiti verificabili. Si chiude con un'unica #g("validazione", "validazione") della proponente sul documento completo.

Il documento di Analisi dei Requisiti contiene, in quest'ordine, i business requirements (@br), i casi d'uso con i loro diagrammi (@uc) e i requisiti (@requisiti). Non contiene user story: i casi d'uso descrivono già le interazioni con il sistema.

==== Procedura

Prima di cominciare, l'amministratore apre un'issue del modulo *Documento* per l'analisi dei requisiti (@apertura).

#procedura(
  chi: [Analista; responsabile, per l'invio alla proponente e la raccolta della validazione; verificatore],
  input: [Capitolato C6; verbali esterni; esiti delle sessioni di #g("design-thinking", "design thinking")\; #g("stand-up", "stand-up") con la proponente],
  output: [Documento di Analisi dei Requisiti con business requirements, casi d'uso, diagrammi e requisiti, validato dalla proponente],
  strumenti: [Typst, GitHub, Gmail, draw.io, Documenti Google],
)[
  La prima stesura si può preparare nel documento Google condiviso del gruppo; il documento che si verifica e si valida è quello in Typst.
  + *Analisi delle fonti.* L'analista studia il capitolato, i verbali esterni, gli esiti del design thinking e i chiarimenti degli stand-up con la proponente, e per ogni informazione utile ne annota la fonte (@fonti).
  + *Business requirements.* L'analista scrive i BR (@br).
  + *Casi d'uso e diagrammi.* L'analista scrive i casi d'uso (@uc) e aggiunge un diagramma #g("uml", "UML") dove serve (@uml).
  + *Requisiti.* L'analista ricava i requisiti dai casi d'uso e dalle fonti (@requisiti).
  + *Verifica.* Il verificatore verifica il documento con la procedura di verifica (@verifica).
  + *Validazione.* Il responsabile invia il documento alla proponente (@comunicazione-proponente) e ne chiede la validazione. Se la proponente chiede modifiche, l'analista le applica, il verificatore effettua una nuova verifica e il responsabile invia nuovamente il documento alla proponente. Eventualmente, il ciclo si ripete fino alla validazione del documento completo. Dopo la validazione, il documento si rilascia con la procedura di rilascio (@rilascio).
]

==== Business requirements <br>

I #g("business-requirements", "business requirements") descrivono perché il prodotto esiste e quale valore deve dare alla proponente. Non dicono come si comporta il sistema.

- Si identificano come `BR.n`, con `n` intero che aumenta progressivamente. Un numero non si riusa, nemmeno se il BR viene eliminato. Si prenota prima di usarlo (@id).
- Ogni BR indica la sua fonte (@fonti).
- Ogni `BR.n` è richiamato da almeno un caso d'uso, nel campo *Origine* (@uc).

==== Casi d'uso <uc>

Gli #g("use-case", "use case") descrivono come un #g("attore", "attore") raggiunge un obiettivo con il sistema. I campi sono quelli della specifica dei casi d'uso del corso, più il campo *Origine*. Per ogni campo si indica cosa deve contenere e una regola pratica per compilarlo.

*Identificativo e nome.*
- L'identificativo segue le regole degli identificativi (@uc-id): `UCn` oppure `UCn.m`.
- Il nome è una frase breve, con un verbo all'attivo, che esprime l'obiettivo dell'attore (per esempio «Registrare un ordine»).
- Il nome descrive cosa ottiene l'attore, non come lo ottiene: niente riferimenti all'interfaccia.

*Origine.*
- Indica il `BR.n` o i `BR.n` da cui nasce il caso d'uso.
- Un caso d'uso senza BR è un errore. Uno stesso BR può essere realizzato da più casi d'uso.

*Attore primario ed eventuali attori secondari.*
- L'attore primario è chi avvia il caso d'uso per raggiungere il proprio obiettivo. Ce n'è uno solo.
- Gli attori secondari sono le persone o i sistemi esterni che il sistema coinvolge per completare il lavoro. Anche un sistema esterno può essere un attore. Se non ce ne sono, il campo si omette.
- Gli attori si indicano con il nome del loro ruolo rispetto al sistema, non con il nome di una persona.

*Precondizioni.*
- Descrivono cosa deve essere vero prima che il caso d'uso cominci (per esempio «l'utente è autenticato»).
- Non vanno ripetute le condizioni già coperte dal trigger.
- Se la precondizione corrisponde al risultato di un altro caso d'uso, si cita l'identificativo di quel caso.

*Postcondizioni.*
- Descrivono cosa è vero alla fine, se l'obiettivo è stato raggiunto (per esempio «l'ordine è registrato e la conferma è inviata»).
- Descrivono lo stato del sistema, non i passi per arrivarci.
- Valgono alla fine dello scenario principale e di ogni scenario alternativo, mai alla fine di uno scenario di errore.

*Trigger.*
- È l'evento che avvia il caso d'uso: un'azione dell'attore primario o un evento esterno (per esempio «l'utente richiede l'esportazione dei dati»).
- Il primo passo dello scenario principale segue il trigger e non lo ripete.

*Scenario principale.*
- È la sequenza di passi con cui l'attore raggiunge l'obiettivo quando tutto va bene.
- Regole di scrittura:
  - passi numerati, uno per riga, di norma da 3 a 9;
  - ogni passo è una frase semplice in forma attiva, nella forma soggetto-verbo-complemento, che indica chi compie l'azione;
  - ogni passo descrive l'intenzione e fa avanzare verso l'obiettivo, senza dettagli di interfaccia;
  - niente condizioni o cicli nel flusso: le varianti si trovano negli scenari alternativi, gli errori negli scenari di errore;
  - un passo che richiama un altro caso d'uso ne riporta l'identificativo (per esempio «Il sistema esegue `UC2`»).

*Scenari alternativi.*
- Descrivono i percorsi diversi dallo scenario principale con cui l'attore raggiunge comunque l'obiettivo: alternative, casi rari e problemi che il sistema risolve senza rinunciare all'obiettivo. Alla fine valgono sempre le postcondizioni dello scenario principale.
- Ogni scenario alternativo si aggancia a un passo dello scenario principale, con il numero del passo e una lettera (`5a`, `5b`), e indica:
  - la *condizione* che si verifica (per esempio «5a. Il cliente sceglie il pagamento alla consegna»);
  - i *passi di gestione*, numerati (`5a1`, `5a2`);
  - l'*esito*: si rientra nello scenario principale a un passo indicato; oppure il caso d'uso termina con successo senza i passi successivi, perché l'obiettivo è raggiunto e valgono le postcondizioni.
- Uno scenario alternativo non fallisce mai: se l'obiettivo non si raggiunge, è uno scenario di errore.
- Per trovarli, a ogni passo ci si chiede: «cosa può andare storto o essere diverso qui?». Se l'obiettivo si raggiunge comunque, la risposta è uno scenario alternativo; altrimenti è uno scenario di errore.
- Uno scenario alternativo lungo o comune a più casi d'uso diventa un caso d'uso a sé, collegato con una relazione «extend» (@uml). Il testo resta la fonte: condizione e passo di aggancio devono coincidere con quelli del diagramma.
- Anche con «extend» il caso esteso arriva alle sue postcondizioni. Se il caso d'uso che estende può fallire, l'esito dice come il caso esteso le raggiunge comunque (per esempio «se `UC5` fallisce, l'ordine si registra senza buono sconto»). Se invece in quel caso l'obiettivo del caso esteso non si raggiunge, la situazione è uno scenario di errore del caso esteso.

*Scenari di errore.*
- Descrivono le situazioni in cui l'obiettivo dell'attore non si raggiunge: errori, guasti senza rimedio, dati che il sistema rifiuta e casi limite. Le postcondizioni dello scenario principale non valgono.
- Non si rappresentano con «extend»: un'estensione riporta sempre alle postcondizioni dello scenario principale, mentre un errore le cambia.
- Ogni scenario di errore si aggancia a un passo dello scenario principale come gli scenari alternativi (`5b`); la lettera è unica tra gli scenari alternativi e di errore dello stesso passo. Uno scenario di errore che può verificarsi in qualunque passo si indica con l'asterisco (`*a`).
- Ogni scenario di errore indica:
  - la *condizione* che si verifica (per esempio «5b. Il pagamento è rifiutato»);
  - i *passi di gestione*, numerati (`5b1`, `5b2`), cioè che cosa fa il sistema (per esempio «Il sistema comunica al cliente che il pagamento non è andato a buon fine»);
  - l'*esito*: il caso d'uso fallisce; se serve, si aggiunge che cosa resta vero (per esempio «nessun ordine è registrato»).
- Se un errore è rappresentato da un altro caso d'uso, per esempio perché è comune a più casi d'uso, lo scenario di errore ne riporta l'identificativo («Il sistema esegue `UC8`»). Il caso d'uso che lo rappresenta elenca gli scenari di errore da cui viene eseguito. Il collegamento sta nel testo: nel diagramma non si disegna una relazione «extend».

===== Identificativi <uc-id>

- Un caso d'uso si identifica come `UCn`, con `n` intero che aumenta progressivamente.
- `UCn.m` indica un sotto-caso che appartiene a un solo caso padre, `UCn`: per esempio `UC4.2` è il secondo sotto-caso di `UC4`.
- Un caso d'uso incluso o esteso da più casi d'uso, o che rappresenta gli scenari di errore di più casi d'uso, ha un suo identificativo `UCn`, perché non appartiene a un solo padre.
- L'identificativo si prenota prima di usarlo (@id) e non si riusa, nemmeno se il caso d'uso viene eliminato.

==== Requisiti <requisiti>

I requisiti dicono cosa il prodotto deve fare o rispettare. Si ricavano dai casi d'uso e dalle fonti.

#tabella(
  (auto, auto, 1fr),
  ("Tipo", "Sigla", "Significato"),
  [#g("requisiti-funzionali", "Funzionale")], [`RF`], [Cosa il sistema fa: servizi offerti e reazioni agli input],
  [#g("requisiti-non-funzionali", "Non funzionale")], [`RNF`], [Come il sistema lo fa: prestazioni misurabili (tempi, carico, risorse) e qualità (affidabilità, usabilità, manutenibilità)],
  [#g("requisiti-di-vincolo", "Vincolo")], [`RV`], [Limiti imposti dal capitolato, dal dominio o dalle tecnologie da usare],
)

Ogni requisito ha questi campi:
- *Codice*: la sigla del tipo seguita da un numero, per esempio `RF12` o `RNF3`. Il numero aumenta progressivamente per ogni tipo, si prenota prima di usarlo (@id) e non si riusa, nemmeno se il requisito viene eliminato. La priorità non entra nel codice: se cambia, il codice resta lo stesso;
- *Descrizione*: una frase che dice cosa deve essere vero, in modo verificabile. Per un requisito funzionale indica un comportamento osservabile; per un requisito non funzionale un valore misurabile (per esempio «copertura dei test almeno del 70%», come richiede il capitolato);
- *Priorità*: una sola, scelta tra quelle della tabella seguente;
- *Fonti*: almeno una (@fonti);
- *Casi d'uso*: gli identificativi dei casi d'uso da cui deriva il requisito. Un requisito non funzionale o di vincolo può non derivare da un caso d'uso. Un requisito funzionale può non derivare da un caso d'uso solo se è collegato a un diagramma di attività (@uml). In ogni caso ogni requisito ha almeno una fonte.

#tabella(
  (auto, 1fr),
  ("Priorità", "Significato"),
  [Obbligatorio], [Indispensabile al funzionamento del prodotto, secondo quanto concordato con la proponente],
  [Desiderabile], [Aggiunge valore significativo, ma la sua assenza non compromette il funzionamento. Si realizza dopo gli obbligatori, se le risorse lo consentono],
  [Opzionale], [Miglioramento aggiuntivo di valore minore. Si realizza solo dopo i requisiti con priorità più alta, se restano risorse],
)

Regole di scrittura dei requisiti:
- ogni requisito esprime una sola capacità;
- la descrizione comincia con «Il sistema deve…» oppure con l'attore, per esempio «L'amministratore deve poter…»;
- niente verbi vaghi come «supportare» o «gestire»: si dice che cosa il sistema fa;
- niente scelte tecniche (per esempio «salvare su Redis»), a meno che la proponente non le imponga: in quel caso il requisito è un vincolo.

In fondo al documento ci sono le tabelle di #g("tracciamento", "tracciamento"):
- requisito → fonti;
- requisito → casi d'uso;
- BR → casi d'uso;
- BR → fonti;
- requisiti raggruppati per tipo e per priorità.

Ogni caso d'uso dà origine ad almeno un requisito. Ogni punto del capitolato è coperto da almeno un requisito, oppure è escluso con una motivazione scritta nel documento.

Il tracciamento dei requisiti verso i test si aggiunge con il Piano di Qualifica.

==== Fonti <fonti>

Ogni BR e ogni requisito indica da dove è stato ricavato, in una di queste forme:

#tabella(
  (auto, 1fr),
  ("Fonte", "Come si scrive"),
  [Capitolato], [«Capitolato C6», con la slide se serve],
  [Decisione di un verbale], [Codice della decisione e verbale, per esempio «DE2 del verbale esterno del 2026-11-13» o «D3 del verbale interno del 2026-11-17»],
  [Verbale senza codici delle decisioni], [Verbale e sezione, per esempio «verbale esterno del 2026-10-26, sezione Cache semantica e privacy»],
  [Riunione con la proponente non riportata nel verbale], [«Riunione con la proponente del AAAA-MM-GG» (sondaggio del 2026-11-25)],
  [Dominio], [«Dominio», con una nota breve su cosa si intende],
)

Le risposte della proponente su Microsoft Teams non sono un verbale: si riportano come decisioni nel verbale interno successivo e si citano con il codice di quella decisione.

==== Elenco degli identificativi <id>

Gli identificativi dei BR, dei casi d'uso e dei requisiti si prenotano in una tabella del documento Google condiviso, con identificativo, nome e analista, prima di usarli:
- si prende il primo numero libero mai assegnato, senza saltarne;
- se due analisti prenotano lo stesso numero, vale la prima prenotazione e l'altro prende il numero successivo;
- un identificativo non si riusa, nemmeno se il BR, il caso d'uso o il requisito viene eliminato.

Il documento di Analisi dei Requisiti controlla durante la compilazione che gli identificativi siano unici: se due BR, due casi d'uso o due requisiti hanno lo stesso identificativo, la compilazione si ferma e la CI segnala l'errore. Un elemento eliminato resta nei dati del documento, segnato come eliminato e con la motivazione, così il controllo impedisce anche di riusarne l'identificativo. La tabella del documento condiviso serve a prenotare i numeri prima di usarli; il controllo impedisce che un doppione entri in `main`. Il verificatore controlla che il controllo sia presente.

==== Diagrammi UML <uml>

Un caso d'uso che ha relazioni con altri casi d'uso (inclusione, estensione o generalizzazione) si rappresenta anche con un diagramma, che mostra queste relazioni e gli attori coinvolti. Un caso d'uso senza relazioni con altri casi d'uso si descrive solo con il testo.
I diagrammi si disegnano attraverso il sito draw.io.

Un comportamento interno del sistema che nessun attore avvia né vede, e che quindi non è un caso d'uso, si può descrivere con un diagramma di attività, collegato ai requisiti che ne derivano.

Il diagramma dei casi d'uso segue queste regole:
- le estensioni si rappresentano con relazioni «extend», dirette dal caso d'uso che estende verso quello esteso;
- su ogni relazione «extend» si scrive la *condizione* in cui l'estensione avviene, nella stessa forma del campo Scenari alternativi (per esempio «se il cliente ha un buono sconto»);
- un errore non si rappresenta con «extend»: sta negli scenari di errore del caso d'uso (@uc);
- se l'estensione si aggancia a un passo preciso, si indica anche il punto di estensione (per esempio `passo 5`);
- una relazione «extend» senza condizione è un errore: il verificatore la segnala;
- un'inclusione obbligatoria si rappresenta con «include», senza condizione;
- la generalizzazione tra attori si usa quando un attore può fare tutto ciò che fa un altro, e altro ancora: la freccia, con il triangolo vuoto, va dall'attore figlio all'attore padre;
- la generalizzazione tra casi d'uso è più rara: il caso figlio aggiunge o modifica comportamenti del padre, e ciò che non ridefinisce resta come nel padre.

=== Codifica <codifica>
La codifica trasforma una specifica in codice verificato e integrato. La procedura è la stessa per chi scrive il codice da solo e per chi si fa aiutare da un agente; le regole sull'uso degli agenti sono in @ia.

La procedura vale per ogni modifica al comportamento del prodotto, nel #g("poc", "PoC") e poi nell'#g("mvp", "MVP"). Una modifica che non cambia il comportamento del prodotto, per esempio alla configurazione, alle automazioni o al `README.md`, segue le stesse regole per #g("branch", "branch"), #g("gate", "gate"), #g("pull-request", "pull request") e verifica, ma non richiede la specifica né un test nuovo.

Nel PoC si applica una versione alleggerita della procedura (D130, verbale interno del 2026-12-28). Il PoC è una demo usa e getta, serve a provare che le tecnologie funzionano, e le regole pensate per l'MVP costano più di quanto proteggono. Le differenze sono indicate come «Nel PoC» nelle sezioni seguenti. Per l'MVP si torna alla procedura completa: il PoC serve anche a capire quali regole servono davvero.

Restano uguali, nel PoC come nell'MVP, le regole che proteggono davvero e costano poco:
- il controllo delle chiavi e dei segreti, perché il repository è pubblico;
- un branch da `develop` per issue e una pull request approvata da un verificatore;
- la copertura del 70% sulle righe nuove, richiesta dal capitolato;
- nessun test esistente si indebolisce, si salta o si cancella per far passare il gate;
- le misure si ripetono con un comando e i dati grezzi si salvano.

==== Specifica <specifica>

L'issue è la specifica. Si apre nel repository `Documenti` con il modulo *PoC*, e i suoi campi contengono:

#tabella(
  (auto, 1fr),
  ("Campo del modulo", "Contenuto"),
  [Contesto e problema], [Il problema da risolvere],
  [Soluzione proposta], [Il comportamento atteso e i casi limite, cioè le situazioni insolite che il codice deve gestire],
  [#g("definition-of-done", "Definition of Done")], [I test da fare e gli altri criteri per considerare concluso il lavoro],
)

Nell'MVP, senza una specifica completa e controllata il lavoro non comincia:
+ L'amministratore apre l'issue con il problema e l'obiettivo (@apertura).
+ Il #g("progettista", "progettista") completa la specifica. Finché nello #g("sprint", "sprint") manca un progettista, la completa il #g("programmatore", "programmatore").
+ Un verificatore controlla che la specifica sia completa e non ambigua, e lo scrive in un commento dell'issue. Se manca qualcosa, la completa chi l'ha scritta.

Il verificatore che controlla la specifica può essere lo stesso che poi approva la pull request: la controlla, ma non la scrive.

*Nel PoC* (D130) il controllo prima di cominciare resta solo per i compiti che richiedono più di 4 ore, oppure quando ci sono dubbi sulla specifica. Negli altri casi:
+ L'amministratore apre l'issue con il problema e l'obiettivo (@apertura).
+ Il programmatore scrive la specifica nell'issue, con i campi della tabella precedente, e comincia.
+ Il verificatore controlla la specifica insieme alla pull request (@pr) e segnala i problemi con un commento: un errore nella specifica si trova nella stessa revisione del codice, invece che in due.

==== Procedura

#procedura(
  chi: [Programmatore],
  input: [Issue con la specifica (controllata prima di cominciare, o nel PoC solo nei casi di @specifica)],
  output: [Pull request integrata in `develop`],
  strumenti: [Git, GitHub, gate],
)[
  + Lavora a un compito piccolo per volta, su un branch creato da `develop` (@branch).
  + Scrive il test di un comportamento atteso e lo esegue: il test deve fallire. Nel PoC questo passo è consigliato, non obbligatorio (@test-codice).
  + Scrive il codice che fa passare il test.
  + Ripete i due passi precedenti per ogni comportamento e ogni caso limite della specifica.
  + Esegue il gate (@gate) e corregge il codice finché tutti i controlli passano.
  + Fa i #g("commit", "commit") (@commit) e apre la pull request verso `develop` (@pr).
  + Effettua il merge dopo l'approvazione di un verificatore (@pr).
]

==== Test <test-codice>

Ogni comportamento nuovo ha un test che prima fallisce e poi passa. L'autore lo dimostra nella sezione «Come è stato provato» della pull request, dove riporta i comandi eseguiti e i loro esiti, compreso quello del test che falliva. Non serve un commit separato.

*Nel PoC* (D130) il test scritto prima del codice è consigliato, non obbligatorio. Nella sezione «Come è stato provato» basta riportare i comandi lanciati e il loro esito.

Tre casi hanno una regola propria:
- *correzione di un bug*: il test nuovo riproduce il bug;
- *refactoring*: il comportamento non cambia, quindi bastano i test esistenti;
- *test esistente sbagliato, o non più valido perché la specifica è cambiata*: si può correggere. L'autore dichiara nella pull request quale test ha corretto e perché, e il verificatore lo controlla.

Nessun test esistente si indebolisce, si salta o si cancella per far passare il gate.

==== Gate <gate>

Il gate è l'insieme dei controlli automatici che una modifica al codice deve superare prima di essere integrata. Si esegue con un solo comando, dalla cartella principale del repository del codice: #box[`make gate`].

- L'autore lo esegue in locale prima di aprire la pull request e dopo ogni correzione.
- GitHub esegue gli stessi controlli da solo, a ogni pull request verso `develop` o `main` e a ogni nuovo commit. Il controllo si chiama `gate` ed è obbligatorio: finché non passa, la pull request non si integra.

#tabella(
  (auto, 1fr),
  ("Controllo", "Blocca la modifica se"),
  [Chiavi], [Le righe nuove sembrano contenere una chiave di accesso o un'altra credenziale],
  [Formato, stile e tipi], [Un file modificato ha più errori di prima. Gli errori già presenti in `develop` non bloccano],
  [Import], [Il codice ha import circolari, oppure non si può importare],
  [Test], [Fallisce un test della cache o un test dei file di test modificati. Nel PoC si aggiungono i test del nostro codice (`tests/memoryleakers/`), ma i test instabili noti non bloccano (@gate-poc)],
  [Copertura], [I test eseguono meno del 70% delle righe nuove (#g("copertura-del-codice", "copertura del codice"))],
  [Dashboard], [Solo se la modifica la riguarda: falliscono formato, stile, tipi, test collegati, copertura o compilazione],
)

Il `README.md` del repository del codice descrive gli strumenti e i casi particolari.

Il gate dice se le regole sono rispettate, non se il codice fa ciò che chiede la specifica: questo lo controlla il verificatore. Anche la qualità della cache, per esempio quante risposte restituite sono sbagliate, si misura fuori dal gate, perché è una valutazione probabilistica e non un test con un esito certo.

===== Gate nel PoC <gate-poc>

Nel PoC (D130) il gate cambia in tre punti:
- *Test*: il gate esegue i test del nostro codice (`tests/memoryleakers/`), i test della cache di LiteLLM e i file di test modificati. I test della cache di LiteLLM restano bloccanti, tranne quelli dell'elenco dei test instabili.
- *Test instabili*: i test instabili noti sono in un elenco, in un file che modifica solo l'amministratore, ciascuno con il motivo. Un test dell'elenco gira, ma non blocca: l'esito si legge nel log. All'inizio l'elenco contiene solo i due test di `test_s3_cache.py`, che controllano l'ordine di scritture fatte in parallelo, che non è garantito, e falliscono anche su `develop` senza modifiche. L'amministratore rivede l'elenco a ogni sprint.
- *Formato, stile e tipi*: la modalità strict (ruff e basedpyright, senza `Any`) vale per il codice che entra nel prodotto (`litellm/` e la cartella della nostra cache). Per gli script di misura e di supporto (`memoryleakers/`) bastano `ruff.toml` e i tipi in modalità standard.

Il codice di LiteLLM non è nostro: i suoi test instabili non dicono niente sulle nostre modifiche. Restano bloccati gli errori che contano: chiavi pubblicate, codice nostro senza test e test cancellati per far passare il gate.

==== Errori ripetuti <errori-ripetuti>

Quando lo stesso errore si presenta per la seconda volta, chi se ne accorge lo segnala all'amministratore, che apre una pull request dedicata:
- se un programma può rilevare l'errore, aggiunge un controllo al gate;
- altrimenti aggiunge una riga ad `AGENTS.md`, il file del repository del codice con le istruzioni di lavoro. Lo legge anche chi non usa agenti.

= Processi di supporto <supporto>

== Documentazione

=== Lingua e stile

- Tutti i prodotti del progetto sono in italiano, tranne i messaggi di commit, che sono in inglese.
- Le date sono nel formato `AAAA-MM-GG`, anche nei titoli e nei nomi dei file e dei branch. I documenti già consegnati non si correggono.
  // TODO: i template stampano alcune date nel formato GG/MM/AAAA; si correggono con un'issue a parte
- Le parole accentate si scrivono con l'accento, non con l'apostrofo: «libertà», non «liberta'».
- Come linea guida, non verificata con una checklist: le frasi sono brevi, con verbi in forma attiva e un solo argomento; gli elenchi sono liste puntate, non frasi lunghe.
- Gli stati dei documenti, le sezioni delle issue e i testi delle interfacce si riportano come sono scritti: «Verificato», «Definition of Done».

=== Uso delle maiuscole <maiuscole>

Oltre che a inizio frase e nei nomi propri, la lettera maiuscola iniziale si usa solo in due casi:
- *nomi dei documenti*: Norme di Progetto, Piano di Progetto e così via;
- *Attori dell'Analisi dei Requisiti*: si scrivono con la maiuscola in tutto il documento, compresi i diagrammi, i casi d'uso e i requisiti. Il nome di un Attore indica il suo ruolo rispetto al sistema (@uc).

Tutti gli altri termini si scrivono in minuscolo, anche quando indicano un ruolo del gruppo o un processo.

=== Strumenti e template

#tabella(
  (auto, 1fr),
  ("Prodotto", "Strumento"),
  [Documenti], [#g("typst", "Typst") con il template `Templates/DocumentiGenerici.typ`],
  [Verbali], [Typst con il template `Templates/Verbali.typ`],
  [#g("diario-di-bordo", "Diari di bordo")], [#g("google-presentazioni", "Google Presentazioni") con il template del gruppo; il PDF si carica nel repository],
)

Colori, caratteri e tabelle dei documenti stanno in `Templates/Stile.typ`: non si riscrivono nei singoli documenti. Le tabelle si fanno con la funzione `tabella`, come indicato nel `README.md` del repository.

=== Struttura del repository dei documenti

I documenti stanno in `<Tappa>/<Cartella>/`, per esempio `RTB/Verbali_interni/2026-11-10.typ`. Il sito riconosce queste cartelle:

#tabella(
  (auto, 1fr, 1fr),
  ("Cartella", "Contenuto", "Nome del file"),
  [`Generali`], [Documenti del gruppo], [Nome del documento, in minuscolo e con i trattini: `norme-di-progetto.typ`],
  [`Verbali_interni`], [Verbali delle riunioni del gruppo], [`AAAA-MM-GG.typ`],
  [`Verbali_esterni`], [Verbali delle riunioni con le aziende e loro versione firmata], [`AAAA-MM-GG-<azienda>.typ` \ `AAAA-MM-GG-<azienda>-signed.pdf`],
  [`Diario_di_bordo`], [PDF delle presentazioni], [`AAAA-MM-GG.pdf`],
)

Un documento lungo si può dividere in parti:
- le parti stanno nella cartella `<nome>/` accanto a `<nome>.typ`, che le importa;
- non hanno un `<nome>.yml` e non vengono compilate né pubblicate da sole;
- ogni file della cartella, diagrammi compresi, conta come modifica del documento: la pull request ha la label `minor` o `patch` e la sezione _Registro delle modifiche_ (@pr);
- nell'Analisi dei Requisiti ogni analista modifica il file della sua area; le parti comuni del file principale le modifica solo chi ha l'issue corrispondente.

Al passaggio a una nuova tappa (per esempio da `RTB/` a `PB/`), un documento si sposta con `git mv`, insieme al suo `<nome>.yml` e senza modificarlo: così versione e registro delle modifiche continuano. Lo spostamento conta come una modifica (@versionamento): serve la label, e dopo il merge il documento ha una nuova versione ed è «Verificato». Un documento copiato, invece, è un documento nuovo e riparte dalla versione 0.1.0.
// TODO: oggi il sito rimuove la voce della tappa precedente di un documento spostato; si corregge con l'issue #9 del sito

=== Glossario

- Il glossario sta sul sito del gruppo. Ogni voce ha un identificativo univoco, che permette il collegamento diretto (`glossario#<id>`).
- Il sito ricava l'identificativo dal nome della voce: lettere minuscole, senza accenti, con un trattino al posto di spazi e simboli. Per esempio, «Sprint Retrospective» diventa `sprint-retrospective`.
- Nei documenti, un termine del glossario si marca alla sua prima occorrenza nel documento con la funzione `gloss` del template, che aggiunge il pedice #sub[G] e il collegamento alla voce.
- La voce di un termine nuovo la aggiunge chi introduce il termine in un documento, nella stessa attività, prima di chiedere la verifica (decisione della riunione interna del 2026-11-17). La aggiunge dal pannello di amministrazione del sito (`/admin`), con un token personale di GitHub con permesso _Contents: Read and write_ sul solo repository del sito, come indicato nella pagina stessa.

=== Stesura di un documento

#procedura(
  chi: [Assegnatario dell'issue],
  input: [Issue aperta con il modulo *Documento*],
  output: [Pull request pronta per la verifica],
  strumenti: [Typst, Git, GitHub],
)[
  + Crea il branch da `main` seguendo la procedura dei branch (@branch).
  + Crea o modifica il file `.typ` con il template del suo tipo e compila i campi titolo e autore. Versione, stato, verificatore, firma e registro delle modifiche non si scrivono nel sorgente: stanno nel file dei dati `<nome>.yml`, accanto a `<nome>.typ`, e li aggiorna l'automazione dopo il merge (@versionamento). Per un documento nuovo:
    - copia `Templates/DatiDocumento.yml` accanto al sorgente come `<nome>.yml`, senza modificarlo;
    - passa i dati al template: `#show: documento.with(..., dati: yaml("<nome>.yml"))`; per un verbale, `verbale.with`.

    Un documento esistente ha già il suo `<nome>.yml`: l'autore non lo modifica.

    Un documento già in `main` che ha ancora questi dati scritti nel sorgente si *migra*: riceve il suo `<nome>.yml` con i dati così come sono, cioè versione, stato, verificatore, firma e registro, con le date in `AAAA-MM-GG` e la riga più recente in cima; il sorgente passa i dati al template e non li scrive più. La migrazione è una modifica come le altre: serve la label, e il verificatore controlla che i dati del `<nome>.yml` coincidano con quelli del sorgente in `main`.
  + Compila il documento in locale, dalla cartella principale del repository, per controllare che non ci siano errori: `typst compile --root . --font-path Templates/Fonts <file>.typ`. In alternativa, `Scripts/compila.sh` compila tutti i documenti in `pdf/`.
  + Fa i commit seguendo le regole dei commit (@commit).
  + Spunta le voci della Definition of Done man mano che le completa.
  + Apre la pull request seguendo la procedura delle pull request (@pr).
  + Effettua il merge della pull request in seguito all'approvazione del verificatore (@pr).
]

=== Verbali <verbali>

Ogni riunione ha un verbale, scritto da una sola persona, il redattore, con la sua issue (modulo *Verbale interno* o *Verbale esterno*). Per un verbale interno il redattore è nominato al primo punto della (@scaletta); per uno esterno lo sceglie il responsabile prima dell'inizio della riunione. Il redattore scrive il verbale entro il giorno successivo alla riunione (@redazione-verbale).

#procedura(
  chi: [Redattore del verbale],
  input: [Riunione svolta; issue del verbale],
  output: [Verbale verificato e integrato in `main`],
  strumenti: [Typst con `Templates/Verbali.typ`, GitHub],
)[
  + Scrive il verbale con il template dei verbali. Dopo l'indice e il registro delle modifiche, il template riporta in un riquadro data, ora, luogo, partecipanti, distribuzione e ordine del giorno: il redattore compila i campi corrispondenti.
  + Riporta ogni decisione nella tabella delle decisioni e ne spiega il motivo nel resoconto, non nel testo della decisione.
  + Riporta ogni attività decisa con:
    - una sola persona assegnata;
    - una scadenza in formato `AAAA-MM-GG`;
    - la decisione da cui nasce;
    - il numero della sua issue.
  + Non usa «Tutti», «da definire» o `N/D`: se un'attività non ha ancora un'issue, chiede all'amministratore di aprirla prima di chiedere la verifica.
  + Apre la pull request (@pr). La descrizione cita le issue delle attività con `Refs #n`, perché il merge non le chiuda. Per un verbale interno chiude anche l'issue del verbale (`Closes #n`); per un verbale esterno la cita solo con `Refs #n`, perché quell'issue si chiude con il PDF firmato.
  + Per un verbale esterno:
    - compila il campo `azienda`;
    - la pull request si integra in `main` con l'approvazione del verificatore, come ogni altra (@pr), senza attendere la firma. Il verbale entra in `main` con la versione 0.1.0 e lo stato «Verificato»;
    - il responsabile rilascia il verbale con la procedura di rilascio (@rilascio): il verbale passa alla versione 1.0.0, con lo stato «Approvato» e la sua firma;
    - il responsabile invia all'azienda, per la firma, il PDF della versione 1.0.0;
    - quando arriva il PDF firmato, il redattore lo carica accanto al sorgente come `*-signed.pdf` con una seconda pull request, che chiude l'issue del verbale (`Closes #n`). Il sito pubblica i verbali esterni solo quando c'è la versione firmata;
    - se l'azienda tarda a firmare, si attende la firma: l'issue del verbale resta aperta.
]

=== Pubblicazione sul sito

La pubblicazione è automatica: a ogni push su `main`, la #g("ci-cd", "CI") compila i documenti e li pubblica sul sito del gruppo (#g("github-pages", "GitHub Pages")).
- Sul sito vanno solo i documenti con stato «Approvato».
- Dei verbali esterni si pubblica solo la versione firmata (`*-signed.pdf`).
- Un PDF già pubblicato viene sostituito solo quando cambia la sua versione.

Dopo ogni merge su `main`, l'amministratore controlla che il workflow di pubblicazione termini senza errori. Se fallisce, apre un'issue del modulo *Strumento, CI o automazione*.

=== Versionamento e stati <versionamento>

Da `RTB/` in poi, versione, stato, #g("verificatore", "verificatore"), firma del responsabile e registro delle modifiche di un documento stanno nel file dei dati `<nome>.yml`, accanto a `<nome>.typ`. Li scrive solo l'automazione del repository (@automazioni): l'autore non li modifica e la verifica non modifica nulla. I documenti di `Candidatura/` restano come sono stati consegnati.

La versione di un documento ha la forma `X.Y.Z`. La prima cifra conta i rilasci approvati dal responsabile. La regola completa è questa (decisione D2 del verbale interno del 2026-11-03 per la versione di partenza):

#tabella(
  (1fr, 1fr, auto),
  ("Evento", "Chi lo avvia", "Versione"),
  [Documento nuovo integrato in `main`], [verificatore, approvando la pull request], [0.1.0],
  [Correzione minore integrata (label `patch`)], [verificatore, approvando la pull request], [X.Y.Z → X.Y.(Z+1)],
  [Modifica sostanziale integrata (label `minor`)], [verificatore, approvando la pull request], [X.Y.Z → X.(Y+1).0],
  [Rilascio (@rilascio)], [responsabile, avviando `rilascio.yml`], [X.Y.Z → (X+1).0.0],
)

La regola vale anche dopo il primo rilascio. Per esempio: 0.1.0 → 0.1.1 → 0.2.0 → 1.0.0 → 1.0.1 → 1.1.0 → 2.0.0.

Un documento passa per tre stati:
- *Bozza*: un documento nuovo, finché la sua prima pull request non è integrata. Il suo `<nome>.yml` è la copia di `Templates/DatiDocumento.yml`, con la versione 0.0.0;
- *Verificato*: dopo ogni merge che modifica il documento. L'automazione toglie anche la firma del responsabile, perché il contenuto non è più quello approvato;
- *Approvato*: dopo il rilascio del responsabile. Solo i documenti approvati vengono pubblicati sul sito.
// TODO: il template `DocumentiGenerici.typ` ha come stato predefinito «In Approvazione»; si corregge con un'issue a parte

Il registro delle modifiche elenca le versioni dalla più recente:
- ogni merge aggiunge una riga, con la data del merge, la descrizione presa dalla sezione _Registro delle modifiche_ della pull request (@pr), l'autore della pull request e il verificatore che l'ha approvata;
- ogni rilascio aggiunge la riga «Approvazione per il rilascio», con il responsabile come autore e senza verificatore;
- la verifica non aggiunge righe e non modifica né il documento né il suo `<nome>.yml`: il verificatore approva la pull request, e il suo nome entra nel registro con il merge.

=== Correzione dei dati di un documento <correzione>

Se dopo un merge l'automazione fallisce (per esempio per un push rifiutato), non serve una correzione: l'amministratore riesegue il job di `registro-modifiche.yml` dalla scheda _Actions_. Una pull request già registrata non viene registrata due volte.

Un errore nei dati di un documento, per esempio una descrizione o un nome sbagliati nel registro, si corregge con una pull request a parte.

#procedura(
  chi: [Assegnatario dell'issue],
  input: [Errore nel `<nome>.yml` di un documento in `main`; issue del modulo *Documento*],
  output: [Pull request integrata, senza una nuova versione del documento],
  strumenti: [Git, GitHub],
)[
  + Crea il branch e modifica solo i file `<nome>.yml` da correggere, senza toccare altri file.
  + Non cambia lo stato e la firma del responsabile: li scrivono l'automazione dopo il merge e il responsabile al rilascio (@rilascio).
  + Apre la pull request con la label `correzione-registro`, senza `minor` o `patch`. La sezione _Registro delle modifiche_ non serve: nella descrizione spiega l'errore e la correzione.
  + Chiede la review al verificatore dello sprint, che controlla nel diff che i valori corretti siano giusti.
]

Dopo il merge l'automazione non crea una versione nuova. Il PDF si ricompila, ma sul sito un PDF già pubblicato resta quello di prima, perché il sito lo sostituisce solo quando cambia la versione.

=== Rilascio di un documento <rilascio>

Il responsabile approva il rilascio di un documento senza ulteriore verifica. Il rilascio non ha una pull request: il documento è già verificato e non c'è nulla da modificare.

Il responsabile in carica approva anche il rilascio del #g("piano-di-progetto", "Piano di Progetto"), di cui è autore. È l'unica eccezione al principio di indipendenza (@verifica): è ammessa perché un verificatore ha già controllato ogni modifica prima del merge.

#procedura(
  chi: [responsabile],
  input: [Uno o più documenti in `main` con stato «Verificato»],
  output: [Documenti alla versione (X+1).0.0, con stato «Approvato» e la firma del responsabile, pubblicati sul sito],
  strumenti: [GitHub Actions (`rilascio.yml`)],
)[
  + Dalla scheda _Actions_ del repository sceglie *Rilascio* e poi _Run workflow_, lascia il ramo `main` e indica i percorsi dei documenti da rilasciare, separati da spazi o virgole, con o senza `.typ` (per esempio `RTB/Generali/norme-di-progetto`).
  + Il workflow controlla che chi lo avvia sia il responsabile secondo `.github/ruoli.yml` e che ogni documento indicato sia da `RTB/` in poi, esista, abbia il suo `<nome>.yml`, sia nello stato «Verificato» e ne mostri i dati. Se un controllo fallisce, non modifica nessun documento e scrive tutti i motivi nel riepilogo dell'esecuzione.
  + Per ogni documento, il workflow porta la versione a (X+1).0.0, aggiunge in cima al registro la riga «Approvazione per il rilascio» con la data del rilascio, il responsabile come autore e nessun verificatore, imposta lo stato «Approvato» e la firma del responsabile.
  + Il workflow fa un solo commit su `main` per tutti i documenti indicati. Il commit avvia la pubblicazione sul sito.
  + Il responsabile controlla nel riepilogo dell'esecuzione che il rilascio sia riuscito e che i documenti compaiano sul sito con la nuova versione. Il riepilogo segnala anche se il responsabile risulta autore di modifiche incluse nel rilascio, per esempio scritte in uno sprint precedente con un altro ruolo: il workflow non blocca il rilascio. Per il Piano di Progetto questo avviso è normale, perché lo redige il responsabile: non è un errore e non richiede correzioni.
]

Se il workflow fallisce dopo i controlli (per esempio per un push rifiutato), il responsabile lo riesegue dalla pagina dell'esecuzione: una riesecuzione di un rilascio già riuscito non rilascia di nuovo. In una riesecuzione il controllo del ruolo vale per chi la avvia.

== Gestione della configurazione

=== Repository e rami

- I documenti stanno nel repository `Documenti` dell'organizzazione _MemoryLeakersTeam_ su GitHub; il sito nel repository `MemoryLeakersTeam.github.io`;il codice del PoC nel repository `PoC`.
- Nel repository del sito le issue restano attive solo per non rompere i link dei verbali; le nuove issue si aprono in `Documenti` (@apertura).
- Le issue e la bacheca di GitHub Projects stanno nel repository `Documenti`, anche per il codice e per il sito (@apertura).
- Nel repository `PoC` le issue sono disattivate: il lavoro sul codice si traccia con le issue di `Documenti` (@apertura).
- Il gruppo applica il modello #g("git-flow", "Git Flow"):
  - `main` contiene la versione stabile;
  - `develop` è il ramo di integrazione del codice del prodotto.
- Per la documentazione non c'è un ramo `develop`: i branch partono da `main` e tornano in `main`.
- Nel repository del codice, in `main` si entra solo da `develop`, con una pull request approvata da un verificatore.
  // TODO: chi apre la pull request da `develop` a `main`, e quando, si decide con un'issue a parte prima della consegna del PoC (2027-01-12)

=== Branch <branch>

#procedura(
  chi: [Assegnatario dell'issue],
  input: [Issue aperta e assegnata],
  output: [Branch di lavoro],
  strumenti: [Git],
)[
  + Crea un branch per l'issue, da `main` per i documenti e da `develop` per il codice.
  + Lo chiama `<tipo>/<descrizione>`, con il tipo preso dalla tabella dei commit (@commit), in minuscolo e con i trattini come separatore. Per i documenti il numero dell'issue è facoltativo, per esempio `ci/51-metadati-elenco`; per il codice è obbligatorio, perché l'issue sta in un altro repository: per esempio `feat/195-cache-semantica`.
  + Un documento lungo si divide in più issue, ognuna con il suo branch.
]

Le issue del modulo *Analisi* non hanno un branch: si chiudono con un output collegato nell'issue.

=== Commit <commit>

I messaggi di commit seguono i #g("conventional-commits", "Conventional Commits"), in inglese: `<tipo>(<ambito>): <descrizione>`. In fondo al messaggio si cita l'issue di riferimento con la riga `Refs: #n`, nel formato dei _trailer_ di Git. Nella descrizione di una pull request, invece, le issue si citano come testo semplice: `Closes #n` oppure `Refs #n`. Nel repository del codice l'issue si cita con il nome completo, `MemoryLeakersTeam/Documenti#n`, sia nei commit sia nella descrizione.

#tabella(
  (auto, 1fr),
  ("Tipo", "Significato"),
  [`docs`], [Modifiche alla documentazione, non al codice],
  [`feat`], [Nuova funzionalità del prodotto],
  [`fix`], [Correzione di un errore],
  [`ci`], [Modifiche alla pipeline di CI/CD],
  [`build`], [Modifiche a ciò che serve per compilare o costruire il progetto],
  [`refactor`], [Ristrutturazione del codice senza cambiarne il comportamento esterno],
  [`test`], [Aggiunta o modifica di test],
  [`chore`], [Manutenzione che non rientra nelle altre categorie],
  [`style`], [Modifiche di formattazione che non cambiano il significato],
  [`perf`], [Miglioramento delle prestazioni],
  [`revert`], [Annullamento di un commit precedente],
)

=== Pull request <pr>

#procedura(
  chi: [Assegnatario dell'issue],
  input: [Branch con il lavoro completato e Definition of Done spuntata],
  output: [Pull request in attesa di verifica],
  strumenti: [GitHub],
)[
  + Apre la pull request verso `main`. Il titolo segue il formato dei Conventional Commits: la CI lo controlla.
  + Compila la descrizione con il template `.github/pull_request_template.md`:
    - chiude la sua issue con `Closes #n`; le altre issue si citano con `Refs #n` (nomi completi dei repository se non in Documenti);
    - se la pull request modifica un documento da `RTB/` in poi, scrive nella sezione _Registro delle modifiche_ cosa cambia, in una frase: diventa la descrizione della riga del registro. Più voci di un elenco diventano una riga sola, separate da «;». Se continua l'attività di un altro membro, scrive anche chi l'ha iniziata (@ruoli).
  + Se la pull request modifica un documento da `RTB/` in poi, mette esattamente una label: `minor` per una modifica sostanziale, `patch` per una correzione minore (@versionamento). Una pull request che corregge solo i dati di un documento ha invece la label `correzione-registro` (@correzione).
  + Non imposta la #g("milestone", "milestone") sulla pull request: la milestone sta solo sull'issue (@pianificazione), a cui la pull request è già collegata con `Closes #n` o `Refs #n`.
  + Assegna la pull request a sé e la inserisce nello sprint corrente della bacheca, come l'issue a cui è collegata.
  + Chiede la review al verificatore dello sprint, che riceve così la notifica.
  + Attende che la CI compili i documenti senza errori e che il controllo *Registro delle modifiche* passi.
  + Se il verificatore chiede modifiche, le applica con nuovi commit e chiede di nuovo la review.
  + All'approvazione del verificatore, effettua il merge su `main`, entro il giorno successivo all'approvazione e comunque prima della rotazione dei ruoli.
]

Il controllo *Registro delle modifiche* è obbligatorio nel ruleset di `main`: finché non passa, la pull request non si integra. Il motivo del blocco è nel riepilogo del controllo. Il controllo blocca la pull request se:
- modifica un documento da `RTB/` in poi e non ha esattamente una label tra `minor` e `patch`;
- modifica un documento da `RTB/` in poi e la sezione _Registro delle modifiche_ della descrizione è vuota;
- modifica un file dei dati `<nome>.yml` già esistente senza la label `correzione-registro`;
- aggiunge un `<nome>.yml` diverso da `Templates/DatiDocumento.yml`. Per una migrazione ne controlla solo la forma, e la segnala al verificatore;
- modifica un documento che non ha il suo `<nome>.yml` o non lo passa al template;
- ha la label `correzione-registro` e modifica altri file oltre ai `<nome>.yml` già esistenti, ne cambia lo stato o la firma, oppure ha anche la label `minor` o `patch`;
- non ha l'approvazione dell'ultimo commit da parte del verificatore dello sprint, che deve essere diverso dall'autore della pull request.

Dopo ogni review il controllo si riesegue da solo (`registro-review.yml`, @automazioni). Nel ruleset è obbligatorio solo il controllo *Registro delle modifiche*.

Nel repository del codice sono obbligatori due controlli: `gate` (@gate) e `approvazione`. Il secondo blocca la pull request se:
- non ha l'approvazione dell'ultimo commit da parte di un verificatore dello sprint diverso dall'autore, oppure un verificatore ha chiesto modifiche e non ha ancora inviato una nuova review;
- modifica i file del gate, l'elenco dei test instabili (@gate-poc) o le istruzioni per gli agenti, e il suo autore non è l'amministratore;
- è diretta a `main` e non parte da `develop`.

Il verificatore approva l'integrazione di una pull request in `main` o `develop`, dopo aver controllato che la Definition of Done sia soddisfatta (@verifica). Il responsabile approva il rilascio di un documento, senza ulteriore verifica (@rilascio).

== Verifica <verifica>

=== Principi

- *Indipendenza*: il verificatore indicato nell'issue è chi ha il ruolo di verificatore nello sprint in `.github/ruoli.yml` (@ruoli). I controlli *Registro delle modifiche*, per i documenti, e `approvazione`, per il codice, accettano solo la sua approvazione (@pr). L'autore di un'attività non ne è mai il verificatore, né il responsabile che ne approva il rilascio (decisione della riunione interna del 2026-11-17). Solo il responsabile in carica modifica il Piano di Progetto (D35, verbale interno del 2026-12-01): ne approva anche il rilascio, unica eccezione alla regola (@rilascio). Un verificatore redige il Piano di Qualifica (D74, verbale interno del 2026-12-15) e un altro verificatore dello sprint lo verifica: negli sprint in cui il Piano di Qualifica si modifica, i verificatori sono almeno due.
- *Sola lettura*: il verificatore non modifica il prodotto che verifica. Segnala i problemi con un commento e li corregge l'autore. L'unico documento che un verificatore redige è il Piano di Qualifica, e non verifica mai le modifiche che ha scritto.
- *Checklist scritte prima*: ogni classe di attività ha la sua checklist di verifica, scritta nel modulo dell'issue (`.github/ISSUE_TEMPLATE/`). L'amministratore abbozza la Definition of Done della singola issue quando la apre; l'assegnatario la completa prima di cominciare.

=== Chi spunta cosa

#tabella(
  (auto, auto, 1fr),
  ("Sezione dell'issue", "Chi la spunta", "Quando"),
  [Definition of Done], [Assegnatario], [Man mano che completa le voci; quando sono tutte spuntate avvisa il verificatore],
  [Verifica], [verificatore], [Dopo che l'assegnatario ha finito],
  [Esito], [verificatore], [Alla fine della verifica: «Accettato», «Da correggere» o «Rifiutato»],
)

=== Verifica di un'attività

#procedura(
  chi: [verificatore],
  input: [Issue con la Definition of Done spuntata; pull request, se l'attività ne prevede una],
  output: [Esito della verifica nell'issue; pull request approvata o con richiesta di modifiche],
  strumenti: [GitHub],
)[
  + Controlla ogni voce della sezione Verifica dell'issue e la spunta se è soddisfatta.
  + Se una voce della Definition of Done non è vera, non la toglie: lo scrive in un commento.
  + Segna l'esito nell'issue.
  + Se l'esito è «Accettato», approva la pull request; se è «Da correggere», chiede le modifiche nella review, con i dettagli nei commenti della pull request.
  + Se l'esito è «Rifiutato», chiude la pull request senza merge. L'issue resta aperta e si ridiscute nella riunione successiva.
  + Quando l'assegnatario chiede di nuovo la review, ripete la verifica sulle voci non ancora soddisfatte. I controlli *Registro delle modifiche* e `approvazione` considerano solo l'approvazione dell'ultimo commit: dopo un nuovo commit serve una nuova approvazione.
  + Non modifica il prodotto che verifica. Per un documento non modifica nemmeno il suo `<nome>.yml`: il nome del verificatore entra nel registro delle modifiche con il merge (@versionamento).
]

= Processi organizzativi <organizzativi>

== Gestione dei processi

=== Ruoli <ruoli>

Ogni membro del gruppo ricopre un ruolo alla volta. I ruoli ruotano a ogni sprint.
I membri del gruppo si organizzano da soli la rotazione e registrano sul sito le ore svolte in ogni ruolo (@ore), così da controllare che ognuno li ricopra tutti.

La rotazione tiene conto di due fattori:
- la *distribuzione del lavoro nel tempo*: i ruoli si assegnano in modo che, sprint dopo sprint, il carico di lavoro sia equo tra i membri e ognuno ricopra tutti i ruoli, come indicato dalle ore registrate (@ore);
- la *disponibilità di ogni membro per lo sprint a venire*: si considerano le ore che ognuno ha segnato sul calendario condiviso (@scaletta), perché chi ha meno disponibilità non riceva un ruolo che richiede più ore.

I ruoli si assegnano alla Sprint Retrospective, al punto «Assegnazione dei ruoli per lo sprint successivo» della scaletta (@scaletta).

Lo scambio di ruoli durante lo sprint è un'eccezione e avviene solo per necessità particolari, per esempio un'indisponibilità imprevista di un membro. Non si fa per preferenza personale o per comodità. Lo scambio segue queste regole:
- i membri coinvolti ne parlano tra loro e con il responsabile, e comunicano al gruppo, nel canale Telegram «Riunioni interne», chi scambia quale ruolo, il motivo e da quando (@comunicazione);
- lo scambio vale dal momento in cui l'amministratore aggiorna `.github/ruoli.yml` con una pull request (@ruoli), e fino ad allora i ruoli restano quelli precedenti;
- le issue già assegnate restano alla persona che le ha in carico: lo scambio non le riassegna;
- se lo scambio rende verificatore l'autore di una pull request ancora aperta, da quel momento l'autore non la modifica e non la verifica, perché non può verificare un proprio lavoro (@verifica). La pull request resta aperta a suo nome: la completa, sullo stesso branch, il membro che entra nel ruolo che l'autore lasciava, e la approva un altro verificatore dello sprint, come alla rotazione (@ruoli). Nella sezione _Registro delle modifiche_ si scrive chi ha iniziato l'attività e chi l'ha completata;
- lo scambio si riporta nel verbale della riunione successiva, e da quel momento le ore si registrano con il ruolo ricoperto (@ore).

I ruoli dello sprint in corso sono nel file `.github/ruoli.yml`: per ogni membro, il login GitHub, il nome e il ruolo. A ogni rotazione l'amministratore aggiorna il file con una pull request. Le automazioni leggono il file nella versione su `main`:
- il controllo delle pull request accetta solo l'approvazione del verificatore (@pr);
- il workflow di rilascio si avvia solo dal responsabile (@rilascio);
- nel registro delle modifiche, autore e verificatore compaiono con il nome corrispondente al login.

Se alla rotazione l'autore di una pull request ancora aperta diventa verificatore, da quel momento non la modifica e non la verifica. La pull request resta aperta a suo nome: la completa, sullo stesso branch, il membro che entra nel ruolo che l'autore lasciava, e la approva un altro verificatore dello sprint. Chi ha pull request che non si chiudono prima della rotazione non può essere l'unico verificatore.

Il Piano di Progetto e il Piano di Qualifica passano a chi entra in carica. Per il Piano di Qualifica il nuovo verificatore chiude la pull request e la riapre a suo nome dallo stesso branch, così la approva un altro verificatore.

Le issue Obiettivo (@obiettivi) sono assegnate al responsabile. Alla rotazione dei ruoli, quelle ancora aperte passano al nuovo responsabile: l'amministratore cambia l'assegnatario, nello stesso momento in cui aggiorna `.github/ruoli.yml`. Le sotto-issue non cambiano assegnatario: restano alla persona che le ha in carico, secondo le regole sulle pull request aperte alla rotazione.

Quando un membro continua la pull request di un altro, la sezione _Registro delle modifiche_ deve dire chi ha iniziato l'attività e chi l'ha completata, per esempio: «Aggiunti gli scenari di errore (attività iniziata da Nome Cognome, completata da Nome Cognome)». Così nel registro compaiono entrambi, anche se come autore risulta solo chi ha aperto la pull request.
// TODO: il passaggio delle pull request alla rotazione va confermato nella riunione interna del 2026-12-23; poi si cita il codice della decisione

#tabella(
  (auto, 1fr),
  ("Ruolo", "Responsabilità"),
  [responsabile], [Coordina il gruppo, pianifica le attività e le scadenze, segue la bacheca e sollecita gli assegnatari (@sprint), rappresenta il gruppo verso l'esterno, approva il rilascio dei prodotti (@rilascio), redige il Piano di Progetto ed è l'unico che lo modifica (@verifica); è l'assegnatario delle issue Obiettivo delle milestone (@obiettivi)],
  [amministratore], [Mantiene l'ambiente di lavoro: strumenti, procedure, automazioni e queste norme; apre le issue delle attività, ne compila inizio e scadenza e ne segna le dipendenze (@apertura); aggiorna `.github/ruoli.yml` a ogni rotazione],
  [#g("analista", "Analista")], [Analizza il problema e definisce i requisiti],
  [progettista], [Definisce l'architettura e le scelte realizzative del prodotto],
  [programmatore], [Scrive il codice del prodotto e i suoi test, può aprire issue bug],
  [verificatore], [Verifica i prodotti secondo le checklist di queste norme; un verificatore redige il Piano di Qualifica],
)

=== Sprint e riunioni <sprint>

- Il gruppo adotta una metodologia #g("agile", "agile") e lavora a sprint di due settimane: ogni sprint va da un martedì al lunedì di due settimane dopo (D64, verbale interno del 2026-12-09).
- La #g("sprint-retrospective", "Sprint Retrospective") si tiene il martedì dalle 14:00 alle 15:00, su #g("discord", "Discord"). All'inizio la cadenza è bisettimanale; diventerà settimanale da una data che il gruppo fisserà.
  Ogni riunione, compresa quella di metà sprint, si svolge secondo la scaletta della @scaletta.
- Entro il sabato precedente ogni membro segna sul calendario condiviso le ore in cui è disponibile nella settimana successiva.
- Durante lo sprint, chi incontra una difficoltà non prevista la riferisce al responsabile entro il giorno successivo, nel canale Telegram «Riunioni interne». Il responsabile comunica al gruppo le contromisure il prima possibile.
- Durante lo sprint il responsabile segue la bacheca di GitHub Projects (@issue) e sollecita gli assegnatari delle issue vicine alla scadenza che non hanno ancora preso in carico, nel canale Telegram «ToDo» (@comunicazione). Un'issue è vicina alla scadenza quando mancano meno di 3 giorni alla *Target date* (@pianificazione).

==== Scaletta della Sprint Retrospective <scaletta>

Ogni Sprint Retrospective segue quest'ordine. Dal punto 2 in poi, ciò che si decide si scrive nel documento Google condiviso, compilato durante la riunione (@redazione-verbale).
La scaletta si utilizza anche per le riunioni di metà sprint, omettendo i punti non necessari.
+ Nomina del redattore del verbale interno della riunione in corso.
+ Ogni membro elenca le issue che ha svolto, riassumendone i contenuti (@rendicontazione). Se c'è una criticità, la si annota nel documento condiviso senza discuterne in quel momento.
+ Elenco dei punti da smarcare nello sprint successivo.
+ Eventuali proposte non espresse prima; si scrivono nel documento solo se approvate.
+ Individuazione delle dipendenze tra le issue (@dipendenze) e della priorità di ciascuna (@priorita), parlando anche degli eventuali punti aperti precedenti.
+ Assegnazione dei ruoli per lo sprint successivo (@ruoli).
+ Assegnazione delle issue a ogni membro, in base a ruoli e disponibilità, garantendo nel tempo una distribuzione equa del lavoro.
+ Definizione della scadenza di svolgimento e della data di verifica di ogni issue, tenendo conto anche del tempo necessario alla verifica (@pianificazione).

==== Rendicontazione dello sprint <rendicontazione>

Ogni membro rendiconta ciò che ha svolto e le ore produttive che ha utilizzato nello sprint, riassumendone i contenuti. Lo scopo è allineare tutto il gruppo sull'avanzamento del progetto, indipendentemente dal ruolo.

==== Redazione del verbale <redazione-verbale>

Il redattore, nominato al primo punto della scaletta (@scaletta):
- prende appunti durante la riunione;
- compila il documento Google condiviso durante la riunione, in condivisione schermo con il resto del gruppo;
- scrive il verbale entro il giorno successivo alla riunione, il più in fretta possibile (@verbali). La registrazione audio della riunione serve solo a sciogliere dubbi in fase di stesura.

Per garantire questi tempi:
- il redattore e il verificatore assicurano la loro disponibilità il giorno successivo alla riunione;
- l'amministratore apre tutte le issue necessarie lo stesso giorno della riunione (@apertura), perché il redattore possa citarle nel verbale.

=== Comunicazione interna <comunicazione>

#tabella(
  (auto, 1fr),
  ("Canale", "Uso"),
  [Telegram], [Comunicazioni ufficiali del gruppo, divise nei canali Generale, ToDo, Sondaggi, Candidatura, Riunioni interne, Riunioni esterne, Link utili],
  [#g("whatsapp", "WhatsApp")], [Comunicazioni rapide e informali; non è il canale delle decisioni],
  [Discord], [Riunioni interne del gruppo],
)

Le decisioni valgono solo se sono scritte in un verbale. Un sondaggio su Telegram va confermato nella riunione successiva.

=== Issue e pianificazione delle attività <issue>

Le attività del gruppo si tracciano con le issue del repository e si pianificano sulla bacheca di #g("github-projects", "GitHub Projects"), divisa per sprint.

Si apre un'issue per ogni attività che:
- compare come azione in un verbale;
- richiede #g("ore-produttive", "ore produttive"), da rendicontare (@ore);
- modifica il contenuto di un repository.

Lo studio individuale su strumenti e metodi non ha un'issue (@non-produttive).

La gestione del responsabile non ha un'issue propria: le sue ore si registrano con una nota che descrive l'attività. La verifica che riguarda più issue si registra indicando tutte le issue (@ore).

#tabella(
  (auto, 1fr),
  ("Modulo", "Quando usarlo"),
  [Obiettivo], [Macro-attività di una milestone, che raggruppa le issue di lavoro come sotto-issue (@obiettivi)],
  [Documento], [Stesura o modifica di un documento],
  [Verbale interno], [Verbale di una riunione del gruppo],
  [Verbale esterno], [Verbale di una riunione con un'azienda],
  [Strumento, CI o automazione], [Workflow, script e altri strumenti dei repository],
  [Analisi (senza PR)], [Studio di un tema o preparazione di una riunione, che si chiude con un output collegato nell'issue],
  [PoC], [Codice del PoC: nuove funzionalità e bug (@specifica)],
)

==== Issue Obiettivo <obiettivi>

Un'issue *Obiettivo* è l'issue padre di una macro-attività della milestone. Di norma ci sono da una a tre issue Obiettivo per milestone.
- Il lavoro si fa nelle issue degli altri moduli, collegate all'Obiettivo come *sotto-issue* di GitHub. Ogni sotto-issue ha una persona, una scadenza e un verificatore propri.
- L'issue Obiettivo è assegnata al responsabile in carica. Alla rotazione dei ruoli passa al nuovo responsabile (@ruoli).
- Non ha stima delle ore, branch né pull request, e non ha scadenza intermedia.
- Si chiude quando sono chiuse tutte le sue sotto-issue. Prima di chiuderla, il responsabile spunta il controllo di chiusura del modulo.
- Non ha un verificatore: la verifica avviene sulle sotto-issue (@verifica).
- Sull'issue Obiettivo non si registrano ore produttive (@ore). Il coordinamento del responsabile si registra con una nota, come per ogni altra attività di gestione.

==== Date, dipendenze e milestone <pianificazione>

Ogni issue ha un inizio e due scadenze: *Start date*, *Completion date* e *Target date*. La vista *Roadmap* della bacheca usa lo Start date e la Target date e diventa un diagramma di Gantt.
- Lo *Start date* è il giorno in cui l'attività può cominciare. Se non si sa, è il giorno di inizio dello sprint.
- La *Completion date* è il giorno entro cui l'assegnatario finisce l'attività e chiede la verifica.
- La *Target date* è la data entro cui il verificatore deve aver concluso la verifica. Il tempo che separa le due scadenze è quello necessario alla verifica (@scaletta).
- Le scadenze si scrivono nell'issue in formato `AAAA-MM-GG`. Tutti i moduli le prevedono, tranne *Obiettivo* (@obiettivi).
- Il campo *Note e dipendenze* del modulo resta per spiegare il motivo di una dipendenza, non per elencarla.

===== Dipendenze <dipendenze>

Le dipendenze si assegnano con i campi *Relationships* dell'editor delle issue di GitHub. Si vedono nella Roadmap.
- *Blocked by* / *Blocking*: la dipendenza è bloccante, per esempio quando le issue generano conflitti, errori di compilazione e simili;
- *Parent*: il legame con l'issue Obiettivo (@obiettivi) e con le issue che nascono da una necessità di un'altra;
- *Relates to*: il collegamento non è bloccante.

===== Priorità <priorita>

Ogni issue ha una priorità, che si sceglie alla riunione (@scaletta). I tempi si misurano fino alla data di validazione del verificatore, cioè alla Target date:
#tabella(
  (auto, 1fr),
  ("Priorità", "Validazione entro"),
  [Urgent], [3-4 giorni dalla data della riunione],
  [High], [5-6 giorni dalla data della riunione],
  [Medium], [il giorno successivo alla riunione di metà sprint],
  [Low], [una scadenza qualsiasi, entro il giorno precedente la riunione dello sprint successivo],
)

La milestone si imposta solo sulle issue, non sulle pull request: la pull request è già collegata alla sua issue con `Closes #n` o `Refs #n` (@pr).

Nella bacheca c'è la vista *Pianificazione RTB*: mostra le issue aperte raggruppate per milestone, con le scadenze delle milestone come riferimento.

=== Apertura di un'issue <apertura>

I programmatori possono aprire direttamente le issue di bug con il modulo apposito. L'amministratore le completa.

#procedura(
  chi: [amministratore, entro il giorno della riunione in cui l'attività è decisa],
  input: [Attività decisa in riunione, oppure proposta da un membro del gruppo],
  output: [Issue assegnata e pianificata nello sprint, con inizio e scadenza],
  strumenti: [GitHub, GitHub Projects],
)[
  + Apre l'issue con il modulo della classe di attività: le issue senza modulo sono disattivate. Per una macro-attività della milestone usa il modulo *Obiettivo* (@obiettivi); per il lavoro che ne fa parte, il modulo della sua classe. Tutte le issue si aprono nel repository `Documenti`, anche quelle del PoC e del sito.
  + Nel campo *Origine* scrive la riunione in cui è stata decisa l'attività («Riunione interna del AAAA-MM-GG»), oppure «Proposta di \@nome». Gli identificativi delle decisioni e delle attività li assegna il verbale.
  + Compila ruolo, stima delle ore, verificatore e una prima versione della Definition of Done, che l'assegnatario completa prima di cominciare.
  + Assegna l'issue a una sola persona e imposta la milestone. L'issue Obiettivo si assegna al responsabile in carica.
  + Se l'issue fa parte di un Obiettivo, la collega come sotto-issue dell'issue Obiettivo.
  + Inserisce l'issue nello sprint corrente della bacheca e compila il campo *Start date*, la scadenza intermedia e la Target date (@pianificazione), insieme alla priorità (@priorita). Se non sa quando l'attività può cominciare, scrive il giorno di inizio dello sprint.
  + Segna le dipendenze dell'attività con i campi *Relationships* (@dipendenze).
  + Se l'issue nasce da una proposta, la porta alla riunione successiva perché il gruppo la confermi a verbale. Il lavoro può cominciare anche prima della conferma.
]

=== Consuntivo delle ore <ore>

Le ore produttive si consuntivano sul sito del gruppo, nella pagina `/ore` (decisione della riunione interna del 2026-11-17). La pagina mostra le ore svolte da ciascun membro, per ruolo e per sprint, contro il preventivo della Dichiarazione degli impegni, e permette di scaricare un CSV per sprint da usare nel Piano di Progetto. Il CSV è usato dal responsabile per il consuntivo dello sprint (@sprint).

#procedura(
  chi: [Ogni membro del gruppo, per le proprie ore],
  input: [Ore produttive svolte nello sprint],
  output: [Ore registrate in `data/ore.json` del repository del sito],
  strumenti: [Pannello di amministrazione del sito (`/admin`), scheda _Ore_],
)[
  + Registra solo le ore produttive svolte dal 2026-11-03, data dell'aggiudicazione. Non registra le attività non produttive (@non-produttive).
  + Registra le proprie ore quando finisce di lavorare su un'issue, e comunque prima della Sprint Retrospective (@sprint), a passi di 0,5 ore, con il ruolo ricoperto in quel momento e l'issue su cui ha lavorato (`#numero`). Se l'attività riguarda più issue, le indica tutte, separate da virgole, senza dividere le ore tra le issue. Se un'issue ha richiesto da sola una parte importante del tempo, conviene registrarla a parte, così se ne conoscono le ore. Se l'attività non ha un'issue, scrive una nota che la descrive.
  + Ogni registrazione o eliminazione è un commit sul repository del sito e si pubblica subito.
]

Il pannello non impedisce di registrare le ore di un altro membro: ognuno registra solo le proprie, e la cronologia dei commit mostra chi ha scritto cosa. Se il preventivo per persona e per ruolo cambia, si aggiorna `preventivo` in `data/ore.json`.

=== Attività non produttive <non-produttive>

Sono ore produttive tutte le ore di lavoro svolte per il progetto, tranne quelle delle attività seguenti, che non si registrano:
- le riunioni, comprese quelle con l'azienda (stand-up e incontri di formazione);
- la stesura dei verbali;
- lo studio individuale su strumenti e metodi.

=== Uso dell'intelligenza artificiale <ia>

Il gruppo usa strumenti di #g("intelligenza-artificiale", "intelligenza-artificiale") nel progetto, lo dichiara e ne regola l'uso in questa sezione (D75, verbale interno del 2026-12-15). Le regole valgono per i documenti e per il codice: viene dunque ammesso l'utilizzo degli _#g("agente", "agenti")_.

Nessuno strumento è imposto, e nessun passaggio obbligatorio di queste norme richiede un abbonamento.

==== Usi ammessi

#tabella(
  (1fr, 1fr),
  ("Si può chiedere all'intelligenza artificiale", "Resta alle persone"),
  [Scrivere codice del PoC e i suoi test], [Definire i requisiti],
  [Preparare la bozza di un verbale], [Stimare ore e costi],
  [Preparare la bozza di un documento], [Prendere le decisioni del gruppo],
  [Aiutare il verificatore a trovare problemi], [Approvare pull request e rilasci],
)

Non si delega un'attività che non si saprebbe svolgere o verificare da soli.

==== Responsabilità dell'autore

- L'autore risponde di ciò che consegna, anche quando lo ha scritto un agente.
- Prima di ogni commit legge tutte le modifiche, e le sa spiegare senza l'aiuto dell'agente. Se non le sa spiegare, il verificatore respinge la pull request.
- L'agente può fare commit e push solo sul branch di lavoro dell'autore, e solo dopo che l'autore ha letto le modifiche.
- L'agente non apre, non approva e non integra pull request: lo fanno le persone, con le procedure di @pr e @verifica.

==== Verifica con un agente

Il verificatore può farsi aiutare da un agente nello svolgimento della verifica, attraverso una sessione nuova che non contiene la conversazione dell'autore, per evitare assunzioni erronee e rendere la verifica il più indipendente possibile. Il verificatore legge comunque tutto il prodotto, e l'esito della verifica rimane una decisione umana.

==== Dati da non fornire

A uno strumento di intelligenza artificiale non si forniscono:
- chiavi di accesso, password e altre credenziali;
- dati personali;
- materiale non pubblico di Var Group;
- registrazioni e trascrizioni delle riunioni. Le trascrizioni sono ammesse solo per scrivere il verbale, e solo con il consenso di tutti i presenti.

==== Istruzioni e controlli per gli agenti

Nel repository del codice, il file `AGENTS.md` contiene le istruzioni per gli agenti. Questo file, i controlli del gate (@gate) e l'elenco dei test instabili (@gate-poc) li modifica solo l'amministratore, con una pull request dedicata. Chi vuole cambiarli lo chiede all'amministratore.

==== Dichiarazione dell'uso

L'uso dell'intelligenza artificiale è dichiarato solo in questa sezione: non si ripete nelle singole pull request. La prova del controllo svolto dalle persone sono le checklist «Definition of Done» e «Verifica» di ogni issue (@verifica).

== Gestione delle infrastrutture

L'amministratore mantiene gli strumenti del gruppo e le automazioni del repository, e ne aggiorna la descrizione in questo documento.

=== Strumenti

#tabella(
  (auto, 1fr),
  ("Strumento", "Uso"),
  [GitHub], [Repository dei documenti, del sito e del codice, issue, pull request, automazioni (#g("github-actions", "GitHub Actions"))],
  [GitHub Projects], [Bacheca #g("kanban", "Kanban") delle attività, divisa per sprint],
  [GitHub Pages], [Sito del gruppo, con documenti pubblicati, glossario e consuntivo delle ore (@ore)],
  [Typst], [Stesura dei documenti],
  [Google Presentazioni], [Presentazioni dei diari di bordo],
  [#g("google-calendar", "Google Calendar")], [Calendario condiviso delle disponibilità],
  [#g("google-drive", "Google Drive")], [Condivisione di file di lavoro],
  [Telegram, WhatsApp, Discord], [Comunicazione interna (@comunicazione)],
  [Gmail], [Comunicazione con le aziende],
)

=== Automazioni del repository <automazioni>

La tabella riguarda il repository `Documenti`. I controlli del repository del codice sono descritti in @gate e @pr.

#tabella(
  (auto, 1fr, 2fr),
  ("Workflow", "Quando parte", "Cosa fa"),
  [`compila-pr.yml`], [Pull request verso `main`], [Compila i documenti e segnala gli errori],
  [`titolo-pr.yml`], [Pull request verso `main`], [Controlla che il titolo segua i Conventional Commits],
  [`registro-pr.yml`], [Pull request verso `main`: apertura, modifica della descrizione, nuovi commit e label], [Controllo obbligatorio *Registro delle modifiche*: blocca il merge se mancano la label, la sezione _Registro delle modifiche_ o l'approvazione del verificatore dello sprint, oppure se la pull request modifica un `<nome>.yml` senza la label `correzione-registro` (@pr)],
  [`registro-review.yml`], [Review di una pull request verso `main`, inviata o annullata], [Riesegue il controllo *Registro delle modifiche* dell'ultimo commit, che così vede la review. Non aggiunge un secondo controllo con lo stesso nome: resterebbe quello rosso di prima dell'approvazione, e bloccherebbe il merge],
  [`registro-modifiche.yml`], [Merge di una pull request in `main`, solo se la variabile del repository `REGISTRO_ATTIVO` vale `true`], [Per ogni documento modificato aggiorna `<nome>.yml`: versione secondo la label, riga in cima al registro, verificatore, stato «Verificato» e firma tolta. Fa il commit direttamente su `main` con la GitHub App dell'organizzazione. Con la label `correzione-registro` non modifica nulla (@correzione)],
  [`rilascio.yml`], [Avvio a mano del responsabile, dalla scheda _Actions_ sul ramo `main`], [Controlla ruolo e documenti; porta i documenti indicati a (X+1).0.0, con stato «Approvato», la firma del responsabile e la riga «Approvazione per il rilascio» nel registro. Fa un solo commit su `main` con la GitHub App dell'organizzazione (@rilascio)],
  [`compila-pdf.yml`], [Push su `main`, anche dei commit di `registro-modifiche.yml` e `rilascio.yml`], [Compila i documenti e pubblica sul sito quelli approvati],
  [`compila-comune.yml`], [Da `compila-pr.yml` e `compila-pdf.yml`], [Contiene i passi comuni: installa Typst e i font, compila i documenti con `Scripts/compila.sh` e carica i PDF come artifact],
)

Le regole del registro e del controllo sono in `Scripts/registro.py`. Il controllo usa sempre la versione di `main` dello script e di `.github/ruoli.yml`: una pull request non può allentare il controllo che la blocca, né nominare il proprio verificatore.