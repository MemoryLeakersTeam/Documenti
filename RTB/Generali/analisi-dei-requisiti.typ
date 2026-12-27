#import "../../Templates/DocumentiGenerici.typ": *
#import "../../Templates/AdR.typ": *

// Analisi dei Requisiti secondo le Norme di Progetto (sezione «Analisi dei requisiti», PR #137):
// Business Requirements → casi d'uso con diagrammi → requisiti RF, RNF e RV.
// Questo file contiene le parti comuni (introduzione, attori, BR, Termini, tracciamento).
// Ogni Analista scrive la sua parte come dati in analisi-dei-requisiti/, con le funzioni di
// Templates/AdR.typ; `controlla` blocca la compilazione se una regola delle Norme non è rispettata.
// Le User Story della prima stesura (PR #123) sono state convertite in casi d'uso e requisiti.
// Questo file si modifica solo per le parti comuni: ogni Analista scrive soltanto il file della sua area.

#import "analisi-dei-requisiti/flusso-richiesta.typ": parte-flusso-richiesta
#import "analisi-dei-requisiti/caching-restituzione.typ": parte-caching-restituzione
#import "analisi-dei-requisiti/salvataggio-classificatore-log.typ": parte-salvataggio-classificatore-log
#import "analisi-dei-requisiti/dashboard-finops.typ": parte-dashboard-finops
#import "analisi-dei-requisiti/requisiti-comuni.typ": parte-requisiti-comuni

#show: documento.with(
  titolo: "Analisi dei Requisiti",
  tipo-documento: "Documento Esterno",
  autore: "Gruppo Memory Leakers",
  file-nome: "analisi-dei-requisiti.pdf",
  // Versione, stato, verificatore, firma e registro: li scrive l'automazione dopo il merge
  dati: yaml("analisi-dei-requisiti.yml"),
)

#set heading(numbering: "1.1.1")

// ---------------------------------------------------------------------------
// Dati comuni
// ---------------------------------------------------------------------------

#let ve1026 = "verbale esterno del 2026-10-26"
#let ve1118 = "verbale esterno del 2026-11-18"
#let ve1127 = "verbale esterno del 2026-11-27"
#let ve1209 = "verbale interno del 2026-12-09"
#let ve1218 = "verbale esterno del 2026-12-18"

// I BR dicono quale valore deve dare il prodotto alla proponente, non come si comporta il sistema
// (Norme, «Business Requirements»): i comportamenti sono nei casi d'uso e nei requisiti.
#let brs = (
  business-requirement(1, "Riduzione dei costi di inferenza",
    [Ridurre la spesa per i modelli linguistici, evitando di pagare più volte domande equivalenti già poste da altri utenti. Quando si deve scegliere tra risparmio e tempi di risposta prevale il risparmio, entro il limite di BR.2.],
    fonti: (fonte-capitolato(13), fonte-capitolato(14), fonte-decisione("DE5", ve1118))),
  business-requirement(2, "Mantenimento dei tempi di risposta",
    [Gli utenti non devono percepire un peggioramento dei tempi di risposta, né perdere il servizio a causa della cache: il ritardo aggiunto resta sotto 0,5 s.],
    fonti: (
      fonte-decisione("DE5", ve1118), fonte-decisione("DE11", ve1127),
      fonte-verbale(ve1118, "Funzionamento della cache semantica e similarità"),
      fonte-dominio("la cache è un'aggiunta al proxy e non deve renderlo meno disponibile"),
    )),
  business-requirement(3, "Estensione nativa di LiteLLM",
    [Riusare l'infrastruttura già in produzione, LiteLLM 1.91.2, invece di sostituirla, così che le nuove funzioni non cambino il modo in cui i client raggiungono i modelli.],
    fonti: (
      fonte-capitolato(14), fonte-capitolato(17),
      fonte-verbale(ve1026, "Modalità di integrazione con LiteLLM"), fonte-verbale(ve1026, "Versione di LiteLLM in produzione"),
    )),
  business-requirement(4, "Protezione dei dati e controllo degli accessi",
    [Condividere le risposte tra gli utenti senza esporre dati personali, informazioni riservate o contenuti a cui un utente non ha accesso.],
    fonti: (fonte-capitolato(4), fonte-capitolato(10), fonte-decisione("DE6", ve1118))),
  business-requirement(5, "Risposte corrette e aggiornate",
    [Potersi fidare delle risposte riutilizzate, che non devono essere errate né superate, e poter intervenire su quelle sbagliate.],
    fonti: (fonte-capitolato(14), fonte-verbale(ve1026, "Modello di scoring e qualità"), fonte-decisione("DE4", ve1118))),
  business-requirement(6, "Visibilità dettagliata di consumi e costi",
    [Sapere chi consuma cosa: token e costi attribuiti a team e utente, che restano corretti nel tempo anche quando le persone cambiano team o i prezzi cambiano.],
    fonti: (
      fonte-capitolato(13), fonte-capitolato(14), fonte-capitolato(17),
      fonte-verbale(ve1026, "Profilazione multi-tenant e mobilità del personale"),
      fonte-decisione("D51", ve1209), fonte-decisione("D54", ve1209),
    )),
  business-requirement(7, "Misurazione del risparmio netto",
    [Sapere quanto si risparmia davvero con la cache semantica, al netto dei suoi costi e degli eventuali costi fissi, sui listini dei modelli del Layer 1 e del Layer 2.],
    fonti: (
      fonte-capitolato(13), fonte-capitolato(14),
      fonte-verbale(ve1026, "Calcolo dei costi complessivi e pricing"),
      fonte-verbale(ve1127, "Costi, modelli e dati per le previsioni"),
      fonte-decisione("D48", ve1209),
    )),
  business-requirement(8, "Governo di budget, avvisi e previsione di spesa",
    [Tenere la spesa di ogni utente entro il budget che gli è stato assegnato e la spesa di ogni team sotto controllo, sapendo in anticipo quando un team si avvicina al suo budget e quanto spenderà a fine mese, senza aspettare la fattura.],
    fonti: (fonte-capitolato(13), fonte-capitolato(14), fonte-decisione("D49", ve1209), fonte-decisione("D56", ve1209), fonte-decisione("DE31", ve1218))),
)

// Nomi degli attori: i casi d'uso li citano così, e `controlla` verifica che esistano
#let attori = ("Client conversazionale", "Utente della dashboard", "Amministratore", "Responsabile di team", "Modello LLM", "Servizio di embedding", "Servizio di notifica")

// Parti degli Analisti, nell'ordine del percorso di una richiesta (issue #140-#143)
#let parti = (
  parte-flusso-richiesta,
  parte-caching-restituzione,
  parte-salvataggio-classificatore-log,
  parte-dashboard-finops,
  parte-requisiti-comuni,
)

#let casi = parti.map(p => p.casi).flatten()
#let reqs = parti.map(p => p.requisiti).flatten()
#let atts = parti.map(p => p.attivita).flatten()

// Controllo delle regole delle Norme: con `completo: true` anche ogni BR deve essere richiamato
#let da-completare = controlla(brs, parti, attori, completo: false)

// ---------------------------------------------------------------------------
// Documento
// ---------------------------------------------------------------------------

= Introduzione

== Scopo del documento

Il presente documento raccoglie i requisiti di un sistema di #g("cache-semantica", "caching semantico") e di una #g("dashboard-finops", "dashboard FinOps"), concepiti come estensioni del #g("proxy", "proxy") #g("open-source", "open source") #g("litellm", "LiteLLM"), secondo quanto richiesto da Var Group S.p.A. nel #g("capitolato", "capitolato") C6.

È rivolto a:
- la #g("proponente", "proponente") Var Group, che verifica che i requisiti siano stati rilevati in modo corretto e completo e ne dà la #g("validazione", "validazione")\;
- i #g("progettista", "progettisti") e i #g("programmatore", "programmatori") del gruppo, che lo usano come riferimento per l'architettura, per le #g("adr", "ADR") (_Architecture Decision Record_, brevi documenti che registrano una scelta di architettura e i suoi motivi) e per lo sviluppo del #g("poc", "PoC") e dell'#g("mvp", "MVP")\;
- i #g("verificatore", "verificatori"), che ne ricavano i #g("test-di-sistema", "test di sistema") e i #g("test-di-accettazione", "test di accettazione").

Il documento segue la #g("procedura", "procedura") di analisi delle #g("norme-di-progetto", "Norme di Progetto"). Contiene, in quest'ordine, i #g("business-requirements", "Business Requirements") (BR), che dicono perché il prodotto esiste; i casi d'uso (#g("use-case", "Use Case")), che descrivono come gli #g("attore", "attori") raggiungono i loro obiettivi con il sistema, con i diagrammi #g("uml", "UML") dove servono; i #g("requisiti-funzionali", "requisiti funzionali") (RF), i #g("requisiti-non-funzionali", "requisiti non funzionali") (RNF) e i #g("requisiti-di-vincolo", "requisiti di vincolo") (RV), ricavati dai casi d'uso e dalle fonti. In fondo, le tabelle di #g("tracciamento", "tracciamento") collegano fonti, BR, casi d'uso e requisiti, e la tabella di copertura mostra come è trattato ogni punto del capitolato.

== Panoramica del prodotto

Nelle aziende l'uso dei modelli linguistici (#g("llm", "LLM")) si paga a #g("token", "token"), e una parte rilevante delle domande è semanticamente ridondante: «Qual è il meteo a Milano?» e «Che tempo fa a Milano oggi?» chiedono la stessa cosa, ma una cache classica, basata sul testo esatto, le tratta come due richieste diverse e le fa pagare entrambe. Inoltre i costi diventano visibili solo con la fattura, senza un'attribuzione ai team e agli utenti.

Il prodotto affronta i due problemi con due componenti originali, costruite sopra LiteLLM, il proxy che la proponente usa già per instradare le richieste verso i modelli:
- una cache semantica, che riconosce le domande equivalenti a quelle già servite e ne restituisce la risposta senza interrogare il modello;
- una dashboard FinOps, che mostra consumi, costi e risparmi per team e utente, confronta la spesa con i #g("budget", "budget"), invia gli avvisi e fa la #g("previsione-di-spesa", "previsione di spesa") di fine mese.

Gli obiettivi principali sono:
- ridurre il costo delle richieste ai modelli senza peggiorare in modo percepibile i tempi di risposta;
- non esporre, attraverso una cache condivisa, dati riservati o informazioni a cui un utente non ha accesso;
- rendere misurabile il risparmio netto e governabile la spesa.


A supporto dell'analisi dei consumi reali e della validazione delle stime di spesa di fine mese e delle soglie di budget, la proponente ha inoltre fornito un dataset relativo ai consumi di 10 team nei mesi 2026-10 e 2026-11.
Il #g("modelli-di-embedding", "modello di embedding") della cache semantica sarà ospitato su #g("aws-bedrock", "AWS Bedrock") in Europa.

== Architettura di riferimento

La proponente organizza l'accesso ai modelli su due livelli, collegati da un orchestratore:
- il *Layer 1* comprende i modelli pubblici, in particolare quelli di Anthropic;
- il *Layer 2* è privato, su AWS Bedrock in Europa, con modelli, agenti e connettori verso i sistemi aziendali;
- l'*orchestratore* è LiteLLM, versione 1.91.2: espone un'#g("api", "API") unica verso i client e instrada ogni richiesta al modello adatto.

La cache semantica si inserisce nell'orchestratore, con un #g("fork", "fork") di LiteLLM. La dashboard FinOps riusa, dove possibile, la dashboard già presente in LiteLLM, estesa con le #g("metrica", "metriche") della cache semantica e con le funzioni che oggi mancano.
// Fonte: risposta di Var Group su Teams del 2026-12-04 (#138), da citare con la decisione del verbale interno appena 153 mergiata

== Analisi dell'utenza

Gli utilizzatori del prodotto sono di tre tipi:
- i dipendenti dell'organizzazione, che pongono domande ai modelli attraverso un client conversazionale collegato a LiteLLM. Il capitolato cita come esempi #g("microsoft-teams", "Microsoft Teams"), #g("whatsapp", "WhatsApp") o un client sviluppato dall'azienda (slide 4); alla riunione del 2026-12-02 la proponente ha mostrato di usare oggi #g("claude-desktop", "Claude Desktop"). Non vedono la cache: per loro conta che la risposta sia corretta e arrivi in tempi paragonabili a quelli attuali;
- l'Amministratore del servizio, che segue costi, risparmi e consumi, consulta budget e avvisi, gestisce i prezzi e mantiene pulita la cache;
- i responsabili dei team, che assegnano i budget ai componenti fuori dal sistema e nella dashboard controllano quanto ne è stato consumato, solo per il proprio team.

I dati trattati comprendono domande e risposte che possono contenere informazioni aziendali riservate o dati personali. Per questo il salvataggio in una cache condivisa è sottoposto a controlli.

== Riferimenti

// TODO: sostituire i link ai .typ delle Norme di Progetto con il link al .pdf pubblicato sul sito
=== Riferimenti normativi
- Capitolato C6 «SCSDF», _Sviluppare un Sistema IA di Caching Semantico e Dashboard FinOps_, Var Group S.p.A.: #link("https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C6-SCSDF.pdf") (consultato il 2026-12-21). Il numero di slide citato nelle fonti è la posizione della slide nel file PDF;
- Norme di Progetto, Memory Leakers: #link("https://github.com/MemoryLeakersTeam/Documenti/blob/main/RTB/Generali/norme-di-progetto.typ")\;
- Regolamento del progetto didattico (PD1), Ingegneria del Software, A.A. 2026/2027: #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/PD1.pdf") (consultato il 2026-12-21).

=== Riferimenti informativi
// Il link al glossario si stila a mano: la regola di Stile.typ lascia senza stile i link al glossario, che hanno il pedice G
- Glossario, Memory Leakers: #underline(text(fill: verde-testo, link("https://memoryleakersteam.github.io/glossario")))\;
- verbali esterni con Var Group (il #g("verbale", "verbale") del 2026-11-13 ha fissato modalità e calendario degli incontri e non contiene requisiti):
  - 2026-10-26: #link("https://memoryleakersteam.github.io/pdf/candidatura/verbali_esterni/2026-10-26-vargroup-signed.pdf")\;
  - 2026-11-13: #link("https://memoryleakersteam.github.io/pdf/rtb/verbali_esterni/2026-11-13-vargroup-signed.pdf")\;
  - 2026-11-18, sessione di #g("design-thinking", "design thinking"): #link("https://memoryleakersteam.github.io/pdf/rtb/verbali_esterni/2026-11-18-vargroup-signed.pdf")\;
  - 2026-11-27: #link("https://memoryleakersteam.github.io/pdf/rtb/verbali_esterni/2026-11-27-vargroup-signed.pdf")\;
  - 2026-12-11: #link("https://memoryleakersteam.github.io/pdf/rtb/verbali_esterni/2026-12-11-vargroup-signed.pdf")\;
  // TODO: aggiungere il link al .pdf firmato quando è sul sito
  - 2026-12-18, in attesa della firma della proponente.
- verbale interno del 2026-11-24, che contiene la decisione D28 sul mancato salvataggio in cache quando il modello dà un errore o non risponde: #link("https://memoryleakersteam.github.io/pdf/rtb/verbali_interni/2026-11-24.pdf")\;
- verbale interno del 2026-12-09, che riporta le risposte della proponente alle domande fatte tramite chat su Microsoft Teams: #link("https://memoryleakersteam.github.io/pdf/rtb/verbali_interni/2026-12-09.pdf")\;
- verbale interno del 2026-12-15, che contiene la decisione D94 sull'accuratezza degli hit semantici: #link("https://memoryleakersteam.github.io/pdf/rtb/verbali_interni/2026-12-15.pdf")\;
// TODO: aggiungere il link al .pdf quando è sul sito
- verbale interno del 2026-12-23, che contiene la decisione D118 sulle risposte della proponente all'Analisi dei Requisiti, in attesa di approvazione;
- lezione T05 «Analisi dei requisiti», prof. Tullio Vardanega, Ingegneria del Software, A.A. 2026/2027: #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T05.pdf") (consultata il 2026-12-21);
- documentazione di LiteLLM, versione 1.91.2: #link("https://docs.litellm.ai/") (consultata il 2026-12-21);
- dataset dei consumi di 10 team nei mesi 2026-10 e 2026-11, inviato dalla proponente per email (D46 del verbale interno del 2026-12-09).

== Termini usati nel documento <termini>

I termini seguenti hanno un significato preciso in questo documento. Le voci del glossario sono indicate con il pedice G.

#tabella(
  (auto, 1fr),
  ("Termine", "Significato"),
  prima-in-grassetto: true,
  [Richiesta sottoposta alla cache], [Richiesta per la quale il sistema cerca una risposta in cache. Non lo è, per esempio, una richiesta ricevuta mentre la cache non è disponibile.],
  [Voce in cache], [Una domanda salvata con la sua risposta. È _valida_ finché non scade, non viene invalidata e non viene eliminata.],
  [Hit esatto], [Il testo usato per la ricerca coincide con quello di una voce valida in cache.],
  [Hit semantico], [Il testo non coincide, ma il punteggio di una voce valida raggiunge la soglia di similarità.],
  [Miss], [Nessuna voce valida raggiunge la soglia: la richiesta va al modello. Nelle metriche conta come miss anche la rinuncia alla cache.],
  [Rinuncia alla cache], [Il sistema non può rispondere dalla cache per un errore, perché il tempo massimo della ricerca è scaduto o perché l'anonimizzazione della richiesta non è riuscita: la richiesta va al modello.],
  [Punteggio], [Valore che il sistema assegna a una voce trovata dalla ricerca: misura la similarità tra la voce e la richiesta. Un secondo controllo, sulla confidenza della ricerca, si aggiunge solo se i test mostrano troppi hit semantici errati.],
  [Soglia di similarità], [Punteggio minimo che una voce valida deve raggiungere perché la ricerca dia un hit semantico. La imposta l'Amministratore.],
  [Tempo massimo della ricerca], [Tempo oltre il quale il sistema rinuncia alla cache e inoltra la richiesta al modello. Lo sceglie il gruppo, sotto il limite di 0,5 s di RNF1.],
  [Timeout del modello], [Tempo entro il quale il modello deve rispondere, configurato nel proxy. È diverso dal tempo massimo della ricerca.],
  [Risposta di errore], [Risposta del modello con un codice di stato HTTP di errore. Le risposte non valide ma senza guasto tecnico, che D53 del verbale interno del 2026-12-09 chiama anch'esse «risposte di errore», sono trattate a parte (RF38).],
  [Informazioni riservate o sensibili], [Dati personali, informazioni sulle risorse umane, contenuto di documenti riservati e segreti aziendali. La definizione parte dagli esempi del verbale esterno del 2026-11-18; la proponente l'ha accettata come punto di partenza, da estendere se i test mostrano altri casi.],
  [Extra-#g("latenza", "latenza")], [Differenza tra il tempo di risposta con la cache semantica e quello del flusso senza la cache semantica.],
  [Costo evitato], [Costo che una richiesta servita dalla cache avrebbe avuto se fosse stata servita dal modello, calcolato sui token della richiesta e della risposta salvata e sul listino vigente alla data dell'hit (RF57).],
  [Risparmio netto], [Costo evitato meno il costo delle operazioni della cache e gli eventuali costi fissi.],
  [Budget di un utente], [Spesa mensile massima di un utente: la somma dei budget che i responsabili dei suoi team gli assegnano in ciascun team (verbale esterno del 2026-12-18). I budget si assegnano fuori dal sistema. Il costo di una richiesta, invece, non si divide tra più team: va al team associato alla chiave API personale (RV5).],
  [Budget del team], [Somma degli importi che i responsabili di un team assegnano ai suoi componenti. Definizione proposta dal gruppo.],
  [Layer 1, Layer 2], [I due livelli di modelli della proponente, descritti nell'architettura di riferimento.],
)

= Attori e sistemi <attori>

#tabella(
  (auto, auto, 1fr),
  ("Attore", "Tipo", "Descrizione"),
  prima-in-grassetto: true,
  [Client conversazionale], [primario], [Applicazione con cui i dipendenti pongono domande ai modelli (Capitolato C6, slide 4); la proponente oggi usa Claude Desktop collegato a LiteLLM (Riunione con la proponente del 2026-12-02). Invia al proxy le richieste e, se previsto, le segnalazioni delle risposte errate.],
  [Utente della dashboard], [primario], [Persona che accede alla dashboard FinOps. È un attore generale: Amministratore e Responsabile di team ne sono le specializzazioni.],
  [Amministratore], [primario], [Utente della dashboard che la gestisce: consulta metriche e costi, gestisce le voci in cache, le segnalazioni, i prezzi, la soglia di similarità e le soglie di avviso; consulta budget, consumi e avvisi. Non assegna i budget: li assegnano, fuori dal sistema, i responsabili dei team della proponente. Non va confuso con il ruolo di progetto omonimo del glossario.],
  [Responsabile di team], [primario], [Utente della dashboard che, presso la proponente, assegna fuori dal sistema i budget ai componenti di un team. Nella dashboard controlla il budget e la spesa dei team di cui è responsabile; non consulta le metriche della cache semantica.],
  [Modello LLM], [secondario], [Modello del Layer 1 o del Layer 2 che genera la risposta quando la cache non ne contiene una adatta.],
  [Servizio di embedding], [secondario], [Trasforma un testo in un vettore. Deve essere un modello ospitabile su AWS Bedrock in Europa (D48 del verbale interno del 2026-12-09; vincolo RV4).],
  [Servizio di notifica], [secondario], [Servizio o client attraverso cui il sistema invia all'Amministratore, per email o su Microsoft Teams, gli avvisi sulla spesa dei team.],
)


Non sono attori:
- il dipendente che pone la domanda: il sistema non lo vede direttamente, ma solo attraverso il Client conversazionale;
- il #g("classificatore", "classificatore") che decide se una coppia domanda-risposta si può condividere: è un comportamento interno del sistema, perché affidarlo a un servizio esterno o a un modello del gruppo è una scelta di progettazione;
- LiteLLM: il prodotto è un suo fork, quindi si trova dentro il sistema;
- il #g("database", "database") della cache e quello delle metriche: le tecnologie con cui realizzarli sono scelte di progettazione.

#block(sticky: true)[L'analisi distingue due sistemi.]

#riquadri(
  ("Sistema A", "Proxy con cache semantica", [Il fork di LiteLLM, che riceve le richieste dai Client conversazionali, verifica il budget dell'utente, risolve il contesto conversazionale (turno singolo o #g("conversazioni-multi-turno", "multiturno") con #g("finestra-contesto-conversazionale", "finestra") di $N$ turni), chiama il Servizio di embedding, interroga la cache, inoltra al modello, salva le risposte e registra esiti, token, tempi e costi.]),
  ("Sistema B", "Dashboard FinOps", [La dashboard dell'Amministratore e dei Responsabili di team, che legge le metriche registrate dal Sistema A, invia avvisi tramite il Servizio di notifica e ne modifica la configurazione (soglia di similarità, soglie di avviso, voci in cache).]),
)

= Business Requirements

I Business Requirements (`BR.n`) descrivono perché il prodotto esiste e quale valore deve dare alla proponente, senza dire come si comporta il sistema: i comportamenti sono descritti dai casi d'uso e dai requisiti. Ogni BR è richiamato da almeno un caso d'uso, nel campo Origine.

#mostra-br(brs)

= Casi d'uso <casi-d-uso>

Ogni caso d'uso ha un codice `UCn`, dove _n_ è un numero progressivo che non si riusa, nemmeno se il caso d'uso viene eliminato (@eliminati). Un sotto-caso, che appartiene a un solo caso padre, ha il codice del padre seguito da un punto e da un suo numero, per esempio `UC17.1`; un caso d'uso incluso o esteso da più casi d'uso ha invece un suo codice `UCn`. I casi d'uso sono raggruppati in quattro parti, nell'ordine del percorso di una richiesta.

Ogni caso d'uso ha questi campi:
- *Origine*: i BR da cui nasce il caso d'uso;
- *Attore primario* e, se ci sono, *Attori secondari*: chi avvia il caso d'uso e chi vi partecipa (@attori)\;
- *Precondizioni* e *Postcondizioni*: ciò che è vero prima che il caso d'uso cominci e dopo che si è concluso con successo;
- *Trigger*: l'evento che avvia il caso d'uso;
- *Scenario principale*: i passi del percorso in cui tutto va bene, numerati;
- *Scenari alternativi*: percorsi diversi con cui l'attore raggiunge comunque l'obiettivo, quindi alla fine valgono sempre le postcondizioni. Ognuno si aggancia a un passo dello scenario principale (per esempio `4a` al passo 4) e indica la condizione, i passi di gestione (`4a1`, `4a2`…) e l'esito, cioè se si rientra nello scenario principale o se il caso d'uso termina con successo;
- *Punti di estensione*: i passi a cui si agganciano altri casi d'uso con una relazione «extend», con la condizione;
- *Scenari di errore*: situazioni in cui l'obiettivo non si raggiunge e il caso d'uso fallisce, quindi le postcondizioni non valgono. Hanno la stessa forma degli scenari alternativi, con lettere diverse dalle loro; l'asterisco (`*a`) indica un errore possibile in qualunque passo. L'esito dice, se serve, che cosa resta vero;
- *Estende* e *Inclusioni*: le relazioni «extend» e «include» con altri casi d'uso. Quando uno scenario alternativo è un caso d'uso a sé, il passo di gestione lo richiama con una relazione «extend», e la condizione è la stessa del diagramma;
- *Requisiti*: i requisiti che derivano dal caso d'uso;
- *Da confermare con la proponente*, solo se serve: il punto ancora aperto, raccolto anche nel @da-confermare.

I casi d'uso che hanno relazioni con altri casi d'uso sono rappresentati anche con un diagramma UML. Le parti del sistema che nessun attore avvia né vede non sono casi d'uso: sono descritte come comportamenti interni, con un diagramma di attività, in fondo alla parte a cui appartengono.

// Una parte con soli requisiti (i requisiti comuni) non ha casi d'uso: compare solo nel capitolo dei requisiti
#for p in parti {
  if p.casi.len() > 0 or p.attivita.len() > 0 {
    mostra-parte(p, casi, reqs)
  } else if p.requisiti.len() == 0 {
    heading(level: 2, p.titolo)
    [_Parte in stesura._]
  }
}

= Requisiti <requisiti>

I requisiti sono di tre tipi: funzionali (`RF`), che dicono cosa il sistema fa; non funzionali (`RNF`), che fissano un valore misurabile di prestazione o di qualità; di vincolo (`RV`), che riportano i limiti imposti dal capitolato, dal dominio o dalle tecnologie da usare. Il codice è la sigla del tipo seguita da un numero progressivo per tipo, che non si riusa nemmeno se il requisito viene eliminato (@eliminati).

Ogni requisito esprime una sola capacità e ha questi campi:
- *Descrizione e fonti*: una frase verificabile e, sotto, le fonti da cui il requisito è stato ricavato (capitolato, verbali, decisioni, dominio);
- *Priorità*: una sola, tra le tre seguenti;
- *Casi d'uso*: i casi d'uso da cui il requisito deriva. Un requisito funzionale che non deriva da un caso d'uso descrive un comportamento interno del sistema, con il suo diagramma di attività; un requisito non funzionale o di vincolo può non derivare da nessun caso d'uso. È il caso, per esempio, dei requisiti comuni a tutto il prodotto (da RV9 a RV13 e RNF6): i vincoli di architettura, qualità e licenza posti dal capitolato, che si tracciano alle loro fonti e alla tabella di copertura.

#tabella(
  (auto, 1fr),
  ("Priorità", "Significato"),
  prima-in-grassetto: true,
  [#mostra-priorita("Obbligatorio")], [Indispensabile al funzionamento del prodotto, secondo quanto concordato con la proponente.],
  [#mostra-priorita("Desiderabile")], [Aggiunge valore significativo, ma la sua assenza non compromette il funzionamento. Si realizza dopo gli obbligatori, se le risorse lo consentono.],
  [#mostra-priorita("Opzionale")], [Miglioramento di valore minore. Si realizza solo dopo i requisiti con priorità più alta, se restano risorse.],
)

== Requisiti funzionali
#tabella-requisiti(tabella, "RF", reqs, casi, atts)

== Requisiti non funzionali
#tabella-requisiti(tabella, "RNF", reqs, casi, atts)

== Requisiti di vincolo
#tabella-requisiti(tabella, "RV", reqs, casi, atts)

= Tracciamento

Le tabelle seguenti sono calcolate dai dati del documento.

== Requisiti e fonti
#tabella-req-fonti(tabella, reqs)

== Casi d'uso e requisiti
#tabella-uc-req(tabella, casi, reqs)

== Business Requirements, fonti e casi d'uso
#tabella-br(tabella, brs, casi)

== Requisiti per tipo e priorità
#tabella-conteggi(tabella, reqs)

= Copertura del capitolato

Ogni punto del capitolato è coperto da almeno un requisito, oppure è escluso con una motivazione.

#tabella-copertura(tabella, parti, reqs)

= Identificativi eliminati <eliminati>

Un identificativo eliminato non si riusa.

#tabella-eliminati(tabella, parti)

= Punti da confermare con la proponente <da-confermare>

I punti seguenti sono interpretazioni o proposte del gruppo, segnate nel documento come _da confermare_. Si portano ai prossimi incontri con la proponente; dopo la risposta, la fonte del requisito diventa la decisione del verbale.

#tabella-da-confermare(tabella, parti)

#if da-completare.len() > 0 {
  riquadro-da-completare(da-completare)[
    = Punti da completare

    Sezione di lavoro: elenca ciò che manca perché il documento sia completo, ed è vuota nella versione da validare.
  ]
}
