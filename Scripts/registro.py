#!/usr/bin/env python3
"""Registro delle modifiche automatico dei documenti (da RTB/ in poi).

Due comandi:
  controlla  controllo obbligatorio sulle pull request verso main
             (workflow registro-pr.yml): label minor/patch, sezione
             «Registro delle modifiche» compilata, file dei dati non toccati,
             approvazione del Verificatore dello sprint. Un <nome>.yml nuovo è
             la copia del modello, oppure, se il sorgente era già su main
             (migrazione), riporta i dati che il sorgente aveva: se ne
             controlla la forma e il Verificatore ne controlla i valori.
             Con la label correzione-registro la PR corregge solo file dei
             dati già esistenti (per esempio una riga sbagliata del registro),
             senza cambiare stato e firma: non serve la label minor o patch;
  aggiorna   dopo il merge (workflow registro-modifiche.yml): per ogni
             documento modificato aggiorna versione, stato e verificatore e
             aggiunge la riga in cima al registro, nel file <nome>.yml.
             Una correzione del registro non crea una versione nuova.
  rilascia   rilascio avviato a mano dal Responsabile (workflow rilascio.yml):
             i documenti indicati, tutti «Verificato», passano da X.Y.Z a
             (X+1).0.0 con stato «Approvato», la firma del Responsabile e la
             riga «Approvazione per il rilascio» in cima al registro.
             Se un controllo fallisce non si modifica nessun documento.

Per controlla e aggiorna, i dati della pull request li scarica il workflow
dall'API di GitHub:
  --pr       la pull request              (GET /repos/{repo}/pulls/{n})
  --review   le review, una JSON per riga (GET /repos/{repo}/pulls/{n}/reviews)
  --file     i file, uno JSON per riga    (GET /repos/{repo}/pulls/{n}/files)
  --ruoli    .github/ruoli.yml, nella versione su main

Usa solo la libreria standard di Python. I file YAML li legge Typst
(typst eval), cioè lo stesso parser con cui li leggono i documenti.
"""

import argparse
import copy
import functools
import json
import os
import re
import subprocess
import sys
from datetime import datetime
from pathlib import Path, PurePosixPath
from zoneinfo import ZoneInfo

# Cartelle di primo livello i cui file non sono documenti gestiti dal registro.
# Candidatura/ è consegnata e resta com'è; le cartelle nascoste (.github) sono escluse
ESCLUSE = {"Templates", "Candidatura", "Scripts"}
MODELLO = "Templates/DatiDocumento.yml"
LABEL = ("minor", "patch")
# Correzione dei file dei dati (errore nel registro): niente versione nuova
LABEL_CORREZIONE = "correzione-registro"
# Campi che una correzione non può cambiare: li scrivono l'automazione e il rilascio
CAMPI_FISSI = ("stato", "firma-responsabile")
SEZIONE = "Registro delle modifiche"
RUOLO_VERIFICATORE = "Verificatore"
RUOLO_RESPONSABILE = "Responsabile"
STATO_VERIFICATO = "Verificato"
STATO_APPROVATO = "Approvato"
DESCRIZIONE_RILASCIO = "Approvazione per il rilascio"
FUSO = ZoneInfo("Europe/Rome")
# Stati di review che cambiano l'approvazione (un semplice commento non la cambia)
STATI_REVIEW = {"APPROVED", "CHANGES_REQUESTED", "DISMISSED"}

INTESTAZIONE = """\
# Dati del documento gestiti dall'automazione del registro delle modifiche
# (Scripts/registro.py): dopo ogni merge aggiorna versione, stato,
# verificatore e registro. Non modificare questo file a mano.
"""


class Errore(Exception):
    """Problema che impedisce di proseguire."""


# ---------------------------------------------------------------------------
# Messaggi: annotazioni di GitHub Actions, testo semplice in locale

IN_ACTIONS = os.environ.get("GITHUB_ACTIONS") == "true"


def segnala(livello, messaggio):
    if IN_ACTIONS:
        testo = messaggio.replace("%", "%25").replace("\r", "%0D").replace("\n", "%0A")
        print(f"::{livello} title=Registro delle modifiche::{testo}")
    else:
        print(f"{livello}: {messaggio}", file=sys.stderr)


def riepilogo(righe):
    """Scrive il riepilogo nella pagina del workflow (o sullo standard output)."""
    testo = "\n".join(righe) + "\n"
    percorso = os.environ.get("GITHUB_STEP_SUMMARY")
    if percorso:
        with open(percorso, "a", encoding="utf-8") as f:
            f.write(testo)
    print(testo)


# ---------------------------------------------------------------------------
# File YAML e JSON

@functools.cache
def _leggi_yaml(percorso):
    p = Path(percorso)
    comando = ["typst", "eval", "--root", str(p.parent), f"yaml({json.dumps(p.name, ensure_ascii=False)})"]
    r = subprocess.run(comando, capture_output=True, text=True)
    if r.returncode != 0:
        raise Errore(f"{percorso}: file YAML non leggibile\n{r.stderr.strip()}")
    return json.loads(r.stdout)


def leggi_yaml(percorso):
    """Dati del file YAML. Ogni file si legge una volta sola (ogni lettura avvia
    typst); si restituisce una copia, così chi la modifica non tocca la cache."""
    return copy.deepcopy(_leggi_yaml(str(Path(percorso).resolve())))


def metadati_documento(radice, typ):
    """Dati con cui il documento compilato si presenta (<documento> dei template)."""
    comando = ["typst", "eval", "--root", str(radice)]
    if (radice / "Templates/Fonts").is_dir():
        comando += ["--font-path", str(radice / "Templates/Fonts")]
    comando += ["--in", str(typ), "query(<documento>).map(m => m.value)"]
    r = subprocess.run(comando, capture_output=True, text=True)
    if r.returncode != 0:
        raise Errore(f"`{typ.relative_to(radice)}` non compila:\n{r.stderr.strip()}")
    valori = json.loads(r.stdout)
    return valori[0] if valori else {}


CHIAVE_SEMPLICE = re.compile(r"^[A-Za-z_][A-Za-z0-9_-]*$")


def _chiave(k):
    return k if CHIAVE_SEMPLICE.match(k) else json.dumps(k, ensure_ascii=False)


def _scalare(v):
    # Una stringa JSON è anche una stringa YAML tra virgolette doppie
    return json.dumps(v, ensure_ascii=False)


def _righe_yaml(valore, rientro):
    spazi = " " * rientro
    righe = []
    if isinstance(valore, dict):
        for k, v in valore.items():
            if isinstance(v, (dict, list)) and v:
                righe.append(f"{spazi}{_chiave(k)}:")
                righe += _righe_yaml(v, rientro + 2)
            else:
                righe.append(f"{spazi}{_chiave(k)}: {_scalare(v)}")
    else:
        for v in valore:
            if isinstance(v, (dict, list)) and v:
                interne = _righe_yaml(v, rientro + 2)
                interne[0] = f"{spazi}- {interne[0].lstrip()}"
                righe += interne
            else:
                righe.append(f"{spazi}- {_scalare(v)}")
    return righe


def scrivi_yaml(percorso, dati):
    """Scrive i dati in forma canonica: il file lo gestisce solo l'automazione."""
    Path(percorso).write_text(INTESTAZIONE + "\n".join(_righe_yaml(dati, 0)) + "\n", encoding="utf-8")


def leggi_json(percorso):
    with open(percorso, encoding="utf-8") as f:
        return json.load(f)


def leggi_jsonl(percorso):
    with open(percorso, encoding="utf-8") as f:
        return [json.loads(riga) for riga in f if riga.strip()]


# ---------------------------------------------------------------------------
# Regole

def leggi_ruoli(percorso):
    """Restituisce i dati dello sprint e i membri indicizzati per login (minuscolo)."""
    dati = leggi_yaml(percorso)
    membri = {m["login"].lower(): m for m in dati.get("membri") or []}
    return dati.get("sprint") or {}, membri


def nome(membri, login):
    membro = membri.get(login.lower())
    if membro:
        return membro["nome"]
    segnala("warning", f"@{login} non è in .github/ruoli.yml: nel registro compare il suo login")
    return login


def documento(percorso, radice=Path(".")):
    """Radice (percorso senza estensione) del documento a cui appartiene il file,
    se è il sorgente .typ o i dati .yml di un documento gestito dal registro,
    oppure un file di una sua parte (vedi parte_di)."""
    p = PurePosixPath(percorso)
    if len(p.parts) < 2 or p.parts[0] in ESCLUSE or p.parts[0].startswith("."):
        return None
    if d := parte_di(p, radice):
        return d
    if p.suffix not in (".typ", ".yml"):
        return None
    return str(p.with_suffix(""))


def parte_di(p, radice):
    """Documento di cui il file è una parte: un file nella cartella <nome>/ accanto a
    <nome>.typ (per esempio RTB/Generali/analisi-dei-requisiti/caching-restituzione.typ
    o un suo diagramma) appartiene al documento <nome> e non è un documento a sé."""
    for cartella in p.parents:
        if len(cartella.parts) < 2:
            return None
        if (radice / f"{cartella}.typ").exists():
            return str(cartella)
    return None


def documenti_toccati(file_pr, radice=Path(".")):
    """Documenti toccati dalla PR, ognuno con le voci dei suoi file.
    Un file rinominato conta anche come eliminato dal percorso precedente.
    Un file di una parte conta come modifica del documento a cui appartiene."""
    documenti = {}
    for f in file_pr:
        d = documento(f["filename"], radice)
        if d:
            documenti.setdefault(d, []).append(f)
        precedente = f.get("previous_filename")
        if precedente and (dp := documento(precedente, radice)):
            documenti.setdefault(dp, []).append({"filename": precedente, "status": "removed"})
    return dict(sorted(documenti.items()))


def label_versione(pr):
    return sorted({l["name"] for l in pr.get("labels") or []} & set(LABEL))


def correzione_registro(pr):
    return any(l["name"] == LABEL_CORREZIONE for l in pr.get("labels") or [])


def yaml_su_base(radice, base, percorso):
    """Dati del file YAML nella versione di base (main), o None se lì non c'è."""
    r = subprocess.run(["git", "-C", str(radice), "show", f"{base}:{percorso}"], capture_output=True)
    if r.returncode != 0:
        return None
    copia = Path(os.environ.get("RUNNER_TEMP") or os.environ.get("TMPDIR") or "/tmp") / "registro-base" / percorso
    copia.parent.mkdir(parents=True, exist_ok=True)
    copia.write_bytes(r.stdout)
    _leggi_yaml.cache_clear()  # stesso percorso per basi diverse
    return leggi_yaml(copia)


def descrizione_registro(corpo):
    """Testo della sezione «Registro delle modifiche» della descrizione della PR,
    su una riga. I commenti HTML si ignorano; la sezione finisce al primo titolo
    dello stesso livello o superiore (un sottotitolo non la chiude). Le voci di un
    elenco e i paragrafi si separano con «;», le righe a capo di una stessa frase
    si uniscono con uno spazio."""
    testo = re.sub(r"<!--.*?-->", "", (corpo or "").replace("\r\n", "\n"), flags=re.S)
    livello, voci, nuova = None, [], True
    for riga in testo.split("\n"):
        titolo = re.match(r"^ {0,3}(#{1,6})\s+(.*?)[\s#]*$", riga)
        if titolo:
            n = len(titolo.group(1))
            if livello is None:
                if titolo.group(2).strip().lower() == SEZIONE.lower():
                    livello = n
            elif n <= livello:
                break
            nuova = True
            continue
        if livello is None:
            continue
        if not riga.strip():
            nuova = True
            continue
        elenco = re.match(r"^\s*(?:[-*+]|\d+[.)])\s+(.*)$", riga)
        parte = (elenco.group(1) if elenco else riga).strip()
        if elenco or nuova:
            voci.append(parte)
        else:
            voci[-1] += " " + parte
        nuova = False
    voci = [v.strip().rstrip(";").strip() for v in voci]
    voci = [v for v in voci if v]
    # Il punto finale resta solo all'ultima voce: «Primo; Secondo.», non «Primo.; Secondo.»
    return "; ".join([v.rstrip(".") for v in voci[:-1]] + voci[-1:])


def prossima_versione(dati, label):
    """Documento nuovo (registro vuoto): 0.1.0. Altrimenti minor: X.(Y+1).0, patch: X.Y.(Z+1)."""
    if not dati.get("registro"):
        return "0.1.0"
    m = re.fullmatch(r"(\d+)\.(\d+)\.(\d+)", str(dati.get("versione", "")))
    if not m:
        raise Errore(f"versione «{dati.get('versione')}» non nel formato X.Y.Z")
    x, y, z = map(int, m.groups())
    return f"{x}.{y + 1}.0" if label == "minor" else f"{x}.{y}.{z + 1}"


def sorgente_nuovo(d, voci):
    """Il sorgente del documento è creato da questa PR (non era su main)."""
    return any(v["filename"] == f"{d}.typ" and v["status"] in ("added", "copied") for v in voci)


CAMPI_DATI = ("versione", "stato", "verificatore", "firma-responsabile", "registro")
CAMPI_RIGA = ("versione", "data", "descrizione", "autore", "verificatore")
STATI = ("Bozza", "Verificato", "Approvato")


def problemi_dati(dati):
    """Problemi di forma del file dei dati di un documento migrato: i valori li
    controlla il Verificatore, la forma si controlla qui."""
    if not isinstance(dati, dict):
        return ["non è un elenco di campi"]
    mancanti = [c for c in CAMPI_DATI if c not in dati]
    if mancanti:
        return [f"mancano i campi {', '.join(mancanti)}"]
    problemi = []
    if not re.fullmatch(r"\d+\.\d+\.\d+", str(dati["versione"])):
        problemi.append(f"versione «{dati['versione']}» non nel formato X.Y.Z")
    if dati["stato"] not in STATI:
        problemi.append(f"stato «{dati['stato']}» non tra {', '.join(STATI)}")
    registro = dati["registro"]
    if not isinstance(registro, list) or not registro:
        return problemi + ["il registro è vuoto, ma un documento già su main ha almeno una riga"]
    for i, riga in enumerate(registro, 1):
        mancanti = [c for c in CAMPI_RIGA if not isinstance(riga, dict) or c not in riga]
        if mancanti:
            problemi.append(f"alla riga {i} del registro mancano {', '.join(mancanti)}")
        elif not re.fullmatch(r"\d{4}-\d{2}-\d{2}", str(riga["data"])):
            problemi.append(f"la data «{riga['data']}» della riga {i} del registro non è nel formato AAAA-MM-GG")
    if isinstance(registro[0], dict) and registro[0].get("versione") != dati["versione"]:
        problemi.append("la prima riga del registro (la più recente) non ha la versione del documento")
    return problemi


def ultime_review(review):
    """Ultima review che conta per ogni login (minuscolo), in ordine cronologico."""
    ultime = {}
    for r in sorted(review, key=lambda r: (r.get("submitted_at") or "", r.get("id", 0))):
        if r.get("state") in STATI_REVIEW and r.get("user"):
            login = r["user"]["login"].lower()
            ultime.pop(login, None)  # così l'ordine del dizionario resta cronologico
            ultime[login] = r
    return ultime


def verificatori(membri):
    return [l for l, m in membri.items() if m.get("ruolo") == RUOLO_VERIFICATORE]


# ---------------------------------------------------------------------------
# controlla

def controlla(a):
    pr = leggi_json(a.pr)
    review = leggi_jsonl(a.review)
    file_pr = leggi_jsonl(a.file)
    sprint, membri = leggi_ruoli(a.ruoli)
    radice = Path(a.radice)

    autore = pr["user"]["login"]
    label = label_versione(pr)
    descrizione = descrizione_registro(pr.get("body"))
    correzione = correzione_registro(pr)
    errori = []
    toccati = documenti_toccati(file_pr, radice)

    # Correzione del registro: solo file dei dati già su main, modificati nella forma
    # giusta e senza cambiare stato e firma. Il Verificatore ne controlla i valori
    corretti = []
    if correzione:
        if label:
            errori.append(f"La label `{LABEL_CORREZIONE}` non va insieme a `minor` o `patch`: una correzione del registro non crea una versione nuova.")
        for d, voci in toccati.items():
            altri = [v["filename"] for v in voci if v["filename"] != f"{d}.yml" or v["status"] != "modified"]
            if altri:
                errori.append(
                    f"Con la label `{LABEL_CORREZIONE}` la PR modifica solo file dei dati già esistenti, "
                    f"ma tocca anche {', '.join(f'`{f}`' for f in altri)}: le altre modifiche vanno in una PR a parte."
                )
                continue
            corretti.append(d)
            try:
                dati, prima = leggi_yaml(radice / f"{d}.yml"), yaml_su_base(radice, a.base, f"{d}.yml")
            except Errore as e:
                errori.append(str(e))
                continue
            errori += [f"`{d}.yml`: {p}." for p in problemi_dati(dati)]
            if prima is None:
                errori.append(f"`{d}.yml` non è su `{a.base}`: si può correggere solo un file dei dati già esistente.")
                continue
            cambiati = [c for c in CAMPI_FISSI if dati.get(c) != prima.get(c)]
            if cambiati:
                errori.append(
                    f"`{d}.yml`: una correzione non cambia {', '.join(f'`{c}`' for c in cambiati)}, "
                    "che scrivono l'automazione dopo il merge e il Responsabile al rilascio."
                )
            try:
                meta = metadati_documento(radice, radice / f"{d}.typ")
                if (meta.get("versione"), meta.get("stato")) != (dati.get("versione"), dati.get("stato")):
                    errori.append(f"`{d}.typ` non mostra i dati di `{d}.yml` (versione e stato).")
            except Errore as e:
                errori.append(str(e))
        toccati = {}

    # Documenti toccati: dati presenti, letti dal sorgente e non modificati a mano
    modificati, migrati = [], []
    for d, voci in toccati.items():
        typ, yml = radice / f"{d}.typ", radice / f"{d}.yml"
        nome_yml = f"{PurePosixPath(d).name}.yml"
        if not typ.exists():
            if yml.exists():
                errori.append(f"`{d}.yml` resta senza il sorgente `{d}.typ`: elimina anche il file dei dati, oppure ripristina il sorgente.")
            continue
        modificati.append(d)
        if not yml.exists():
            errori.append(f"`{d}.typ` non ha il file dei dati `{d}.yml`: copialo da `{MODELLO}` senza modificarlo.")
            continue
        # Il documento compilato deve mostrare i dati del suo .yml, comunque li legga
        try:
            dati, meta = leggi_yaml(yml), metadati_documento(radice, typ)
            if (meta.get("versione"), meta.get("stato")) != (dati.get("versione"), dati.get("stato")):
                errori.append(
                    f"`{d}.typ` non mostra i dati di `{d}.yml` (versione e stato): "
                    f'passa al template `dati: yaml("{nome_yml}")` e non scrivere versione, stato e registro nel sorgente.'
                )
        except Errore as e:
            errori.append(str(e))
        for v in voci:
            if v["filename"] != f"{d}.yml":
                continue
            if v["status"] in ("added", "copied") and not sorgente_nuovo(d, voci):
                # Migrazione: il sorgente era già su main con i dati scritti dentro e ora
                # li legge da <nome>.yml, che li riporta così com'erano (non dal modello)
                migrati.append(d)
                errori += [f"`{d}.yml` (migrazione): {p}." for p in problemi_dati(leggi_yaml(yml))]
            elif v["status"] in ("added", "copied"):
                if leggi_yaml(yml) != leggi_yaml(radice / MODELLO):
                    errori.append(f"`{d}.yml` è nuovo ma è diverso da `{MODELLO}`: copialo senza modificarlo, i dati li scrive l'automazione dopo il merge.")
            elif v["status"] == "renamed" and v.get("changes", 0) == 0:
                pass  # spostato insieme al documento, senza modifiche
            else:
                errori.append(
                    f"La PR modifica o elimina `{d}.yml`: versione, stato, verificatore, firma e registro "
                    f"li aggiorna l'automazione dopo il merge. Annulla la modifica con "
                    f"`git checkout origin/main -- \"{d}.yml\"`. Per correggere un errore nel registro "
                    f"serve una PR a parte con la label `{LABEL_CORREZIONE}`, che modifica solo i file dei dati."
                )

    # Label e descrizione della riga del registro
    if modificati:
        if len(label) != 1:
            trovate = f" (ora: {', '.join(label)})" if label else ""
            errori.append(
                "La PR modifica dei documenti ma non ha esattamente una label tra "
                f"`minor` (modifica sostanziale) e `patch` (correzione minore){trovate}."
            )
        if not descrizione:
            errori.append(
                f"La sezione «{SEZIONE}» della descrizione della PR è vuota: "
                "scrivi cosa cambia, diventerà la descrizione della riga del registro."
            )

    # Approvazione del Verificatore dello sprint, diverso dall'autore
    tutti = verificatori(membri)
    validi = [v for v in tutti if v != autore.lower()]
    ultime = ultime_review(review)
    approvato_da = None
    if not tutti:
        errori.append(f"In `.github/ruoli.yml` su main nessuno ha il ruolo «{RUOLO_VERIFICATORE}».")
    elif not validi:
        errori.append(
            f"L'autore della PR (@{autore}) è il Verificatore dello sprint: "
            "la PR deve approvarla un Verificatore diverso dall'autore."
        )
    else:
        chi = ", ".join(f"@{membri[v]['login']}" for v in validi)
        approvazioni = [v for v in validi if ultime.get(v, {}).get("state") == "APPROVED"]
        attuali = [v for v in approvazioni if ultime[v].get("commit_id") == pr["head"]["sha"]]
        if attuali:
            approvato_da = membri[attuali[-1]]["nome"]
        elif approvazioni:
            errori.append(f"L'approvazione del Verificatore dello sprint ({chi}) è su un commit precedente: serve una nuova approvazione dell'ultimo commit.")
        else:
            errori.append(f"Manca l'approvazione del Verificatore dello sprint ({chi}).")

    fine = sprint.get("fine")
    if fine and fine < datetime.now(FUSO).date().isoformat():
        segnala("warning", f"Lo sprint di .github/ruoli.yml è finito il {fine}: l'Amministratore deve aggiornare i ruoli.")

    # Riepilogo, con l'anteprima delle versioni dopo il merge
    righe = ["### Registro delle modifiche", ""]
    if modificati:
        righe.append(f"- Label: {', '.join(f'`{l}`' for l in label) or 'nessuna'}")
        righe.append(f"- Descrizione: {descrizione or '_vuota_'}")
        righe.append(f"- Autore: {nome(membri, autore)}")
        righe.append(f"- Verificatore: {approvato_da or '_manca l’approvazione_'}")
        righe += ["", "| Documento | Versione su main | Dopo il merge |", "|---|---|---|"]
        for d in modificati:
            yml = radice / f"{d}.yml"
            prima, dopo = "—", "—"
            if yml.exists():
                try:
                    dati = leggi_yaml(yml)
                    prima = "nuovo" if not dati.get("registro") else dati.get("versione", "—")
                    if d in migrati:
                        prima = f"{prima} (migrazione)"
                    if len(label) == 1:
                        dopo = prossima_versione(dati, label[0])
                except Errore as e:
                    errori.append(str(e))
            righe.append(f"| `{d}` | {prima} | {dopo} |")
        if migrati:
            avviso = (
                "Migrazione: il file dei dati di un documento già su main non viene dal modello. "
                "Il Verificatore controlla che versione, stato, verificatore, firma e registro "
                "coincidano con quelli che il sorgente aveva su main."
            )
            segnala("warning", f"{avviso} Documenti: {', '.join(migrati)}")
            righe += ["", f"⚠️ {avviso}", ""] + [f"- `{d}.yml`" for d in migrati]
    elif corretti:
        righe.append(f"Correzione del registro (label `{LABEL_CORREZIONE}`): nessuna versione nuova.")
        righe.append(f"- Autore: {nome(membri, autore)}")
        righe.append(f"- Verificatore: {approvato_da or '_manca l’approvazione_'}")
        righe += ["", "Il Verificatore controlla nel diff che i valori corretti siano giusti:", ""]
        righe += [f"- `{d}.yml`" for d in corretti]
    else:
        righe.append("La PR non modifica documenti gestiti dal registro.")
        righe.append(f"Verificatore: {approvato_da or '_manca l’approvazione_'}")

    if errori:
        righe += ["", "#### Da correggere", ""] + [f"- {e}" for e in errori]
        for e in errori:
            segnala("error", e)
    else:
        righe += ["", "✅ Controllo superato."]
    riepilogo(righe)
    return 1 if errori else 0


# ---------------------------------------------------------------------------
# aggiorna

def scegli_verificatore(review, membri, autore):
    """Il Verificatore dello sprint che ha approvato; se nel frattempo i ruoli sono
    cambiati, l'ultima persona che ha approvato."""
    approvazioni = [
        r for l, r in ultime_review(review).items()
        if r["state"] == "APPROVED" and l != autore.lower()
    ]
    if not approvazioni:
        raise Errore("La PR è stata integrata senza approvazioni: aggiorna a mano il file dei dati e il registro.")
    dello_sprint = [r for r in approvazioni if membri.get(r["user"]["login"].lower(), {}).get("ruolo") == RUOLO_VERIFICATORE]
    if dello_sprint:
        return nome(membri, dello_sprint[-1]["user"]["login"])
    login = approvazioni[-1]["user"]["login"]
    segnala("warning", f"Nessuna approvazione del Verificatore dello sprint attuale: nel registro va chi ha approvato per ultimo (@{login}).")
    return nome(membri, login)


def aggiorna(a):
    pr = leggi_json(a.pr)
    review = leggi_jsonl(a.review)
    file_pr = leggi_jsonl(a.file)
    _, membri = leggi_ruoli(a.ruoli)
    radice = Path(a.radice)
    numero = pr["number"]

    documenti = [d for d in documenti_toccati(file_pr, radice) if (radice / f"{d}.typ").exists()]
    if correzione_registro(pr):
        riepilogo(["### Registro delle modifiche", "",
                   f"La PR #{numero} è una correzione del registro (label `{LABEL_CORREZIONE}`): nessuna versione nuova."])
        return 0
    if not documenti:
        riepilogo(["### Registro delle modifiche", "", f"La PR #{numero} non modifica documenti gestiti dal registro."])
        return 0

    label = label_versione(pr)
    if len(label) != 1:
        raise Errore(f"La PR #{numero} modifica dei documenti ma non ha esattamente una label tra minor e patch.")
    descrizione = descrizione_registro(pr.get("body"))
    if not descrizione:
        raise Errore(f"La sezione «{SEZIONE}» della PR #{numero} è vuota.")
    autore = nome(membri, pr["user"]["login"])
    verificatore = scegli_verificatore(review, membri, pr["user"]["login"])
    data = datetime.fromisoformat(pr["merged_at"].replace("Z", "+00:00")).astimezone(FUSO).date().isoformat()

    # Prima si calcola tutto, poi si scrive: o si aggiornano tutti i documenti o nessuno
    aggiornati = []
    for d in documenti:
        yml = radice / f"{d}.yml"
        if not yml.exists():
            raise Errore(f"`{d}.typ` non ha il file dei dati `{d}.yml`.")
        dati = leggi_yaml(yml)
        prima = "nuovo" if not dati.get("registro") else dati.get("versione")
        try:
            dati["versione"] = prossima_versione(dati, label[0])
        except Errore as e:
            raise Errore(f"{d}.yml: {e}") from None
        dati["stato"] = STATO_VERIFICATO
        dati["verificatore"] = verificatore
        # Il contenuto è cambiato dopo l'ultimo rilascio: la firma la rimette il
        # Responsabile al prossimo rilascio (comando rilascia)
        dati["firma-responsabile"] = ""
        riga = {
            "versione": dati["versione"],
            "data": data,
            "descrizione": descrizione,
            "autore": autore,
            "verificatore": verificatore,
        }
        dati["registro"] = [riga] + list(dati.get("registro") or [])
        aggiornati.append((d, yml, dati, prima))

    for _, yml, dati, _ in aggiornati:
        scrivi_yaml(yml, dati)

    elenco = [f"- {d}: {prima} -> {dati['versione']}" for d, _, dati, prima in aggiornati]
    if a.messaggio:
        Path(a.messaggio).write_text(
            f"docs(changelog): record changes merged in #{numero}\n\n"
            + "\n".join(elenco)
            + f"\n\nRefs: #{numero}\n",
            encoding="utf-8",
        )
    riepilogo(
        ["### Registro delle modifiche", "", f"PR #{numero}, {label[0]}: «{descrizione}»",
         f"Autore: {autore}; verificatore: {verificatore}; data: {data}", ""] + elenco
    )
    return 0


# ---------------------------------------------------------------------------
# rilascia

def documenti_indicati(testo):
    """Documenti indicati dal Responsabile: percorsi separati da spazi, virgole o
    a capo, con o senza estensione (.typ o .yml). Restituisce le radici senza
    duplicati, nell'ordine indicato, e i percorsi che non sono documenti gestiti."""
    radici, non_gestiti = [], []
    for voce in re.split(r"[\s,]+", testo or ""):
        voce = voce.strip().strip("'\"")
        if voce.startswith("./"):
            voce = voce[2:]
        if not voce:
            continue
        p = PurePosixPath(voce)
        d = documento(str(p if p.suffix in (".typ", ".yml") else p.with_name(p.name + ".typ")))
        if d is None:
            non_gestiti.append(voce)
        elif d not in radici:
            radici.append(d)
    return radici, non_gestiti


def prossimo_rilascio(versione):
    """X.Y.Z -> (X+1).0.0: la prima cifra conta i rilasci approvati."""
    m = re.fullmatch(r"(\d+)\.(\d+)\.(\d+)", str(versione))
    if not m:
        raise Errore(f"versione «{versione}» non nel formato X.Y.Z")
    return f"{int(m.group(1)) + 1}.0.0"


def modifiche_dal_rilascio(registro):
    """Righe del registro dopo l'ultimo rilascio (la più recente per prima)."""
    righe = []
    for riga in registro:
        if riga.get("descrizione") == DESCRIZIONE_RILASCIO and not riga.get("verificatore"):
            break
        righe.append(riga)
    return righe


def rilascia(a):
    _, membri = leggi_ruoli(a.ruoli)
    radice = Path(a.radice)
    errori, avvisi = [], []

    responsabile = membri.get(a.attore.lower())
    if not responsabile or responsabile.get("ruolo") != RUOLO_RESPONSABILE:
        ruolo = f"ha il ruolo «{responsabile.get('ruolo')}»" if responsabile else "non è in `.github/ruoli.yml`"
        errori.append(f"Il rilascio lo avvia solo il Responsabile dello sprint: @{a.attore} {ruolo}.")

    documenti, non_gestiti = documenti_indicati(a.documenti)
    for voce in non_gestiti:
        errori.append(f"`{voce}` non è un documento gestito dal registro: si rilasciano solo i documenti da `RTB/` in poi.")
    if not documenti and not non_gestiti:
        errori.append("Non è indicato nessun documento da rilasciare.")

    data = a.data or datetime.now(FUSO).date().isoformat()
    firma = responsabile["nome"] if responsabile else a.attore

    # Prima si controlla e si calcola tutto, poi si scrive: o si rilasciano tutti i documenti o nessuno
    rilasciati = []
    for d in documenti:
        typ, yml = radice / f"{d}.typ", radice / f"{d}.yml"
        if not typ.exists():
            errori.append(f"`{d}.typ` non esiste.")
            continue
        if not yml.exists():
            errori.append(f"`{d}.typ` non ha il file dei dati `{d}.yml`.")
            continue
        dati = leggi_yaml(yml)
        problemi = problemi_dati(dati)
        if problemi:
            errori.append(f"`{d}.yml` non è nella forma giusta: {'; '.join(problemi)}.")
            continue
        if dati["stato"] != STATO_VERIFICATO:
            errori.append(f"`{d}` è nello stato «{dati['stato']}»: si rilascia solo un documento «{STATO_VERIFICATO}».")
            continue
        meta = metadati_documento(radice, typ)
        if (meta.get("versione"), meta.get("stato")) != (dati["versione"], dati["stato"]):
            errori.append(f"`{d}.typ` non mostra i dati di `{d}.yml` (versione e stato): manca `dati: yaml(\"{yml.name}\")` nel template.")
            continue
        if responsabile:
            proprie = [r["versione"] for r in modifiche_dal_rilascio(dati["registro"]) if r.get("autore") == responsabile["nome"]]
            if proprie:
                avvisi.append(f"`{d}`: il Responsabile è autore di modifiche incluse nel rilascio (versioni {', '.join(proprie)}).")
        prima = dati["versione"]
        dati["versione"] = prossimo_rilascio(prima)
        dati["stato"] = STATO_APPROVATO
        dati["firma-responsabile"] = firma
        riga = {
            "versione": dati["versione"],
            "data": data,
            "descrizione": DESCRIZIONE_RILASCIO,
            "autore": firma,
            "verificatore": "",
        }
        dati["registro"] = [riga] + list(dati["registro"])
        rilasciati.append((d, yml, dati, prima))

    righe = ["### Rilascio", "", f"Avviato da: @{a.attore}; data: {data}", ""]
    if errori:
        righe += ["❌ Rilascio non eseguito: nessun documento è stato modificato.", ""] + [f"- {e}" for e in errori]
        for e in errori:
            segnala("error", e)
        riepilogo(righe)
        return 1

    for _, yml, dati, _ in rilasciati:
        scrivi_yaml(yml, dati)

    elenco = [f"- {d}: {prima} -> {dati['versione']}" for d, _, dati, prima in rilasciati]
    if a.messaggio:
        n = len(rilasciati)
        Path(a.messaggio).write_text(
            f"docs(release): approve {n} document{'s' if n > 1 else ''} for release\n\n"
            + "\n".join(elenco)
            + (f"\n\nRilascio: {a.esecuzione}\n" if a.esecuzione else "\n"),
            encoding="utf-8",
        )
    righe += ["| Documento | Prima | Dopo il rilascio |", "|---|---|---|"]
    righe += [f"| `{d}` | {prima} | {dati['versione']} «{STATO_APPROVATO}» |" for d, _, dati, prima in rilasciati]
    if avvisi:
        for v in avvisi:
            segnala("warning", v)
        righe += ["", "⚠️ L'autore di un documento non ne approva il rilascio (Norme di Progetto, «Verifica»):"]
        righe += [f"- {v}" for v in avvisi]
    riepilogo(righe)
    return 0


# ---------------------------------------------------------------------------

def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    comandi = parser.add_subparsers(dest="comando", required=True)
    for nome_comando, funzione in (("controlla", controlla), ("aggiorna", aggiorna)):
        p = comandi.add_parser(nome_comando)
        p.set_defaults(funzione=funzione)
        p.add_argument("--pr", required=True, help="JSON della pull request")
        p.add_argument("--review", required=True, help="review della PR, una JSON per riga")
        p.add_argument("--file", required=True, help="file della PR, uno JSON per riga")
        p.add_argument("--ruoli", required=True, help=".github/ruoli.yml nella versione su main")
        p.add_argument("--radice", default=".", help="cartella del repository (predefinita: .)")
        if nome_comando == "controlla":
            p.add_argument("--base", default="origin/main", help="ref con i file dei dati prima della PR (predefinito: origin/main)")
        if nome_comando == "aggiorna":
            p.add_argument("--messaggio", help="file in cui scrivere il messaggio del commit")
    p = comandi.add_parser("rilascia")
    p.set_defaults(funzione=rilascia)
    p.add_argument("--documenti", required=True, help="percorsi dei documenti, separati da spazi, virgole o a capo")
    p.add_argument("--attore", required=True, help="login di chi ha avviato il rilascio")
    p.add_argument("--ruoli", required=True, help=".github/ruoli.yml nella versione su main")
    p.add_argument("--radice", default=".", help="cartella del repository (predefinita: .)")
    p.add_argument("--data", help="data del rilascio, AAAA-MM-GG (predefinita: oggi, ora italiana)")
    p.add_argument("--esecuzione", help="identificativo dell'esecuzione del workflow, scritto nel messaggio del commit")
    p.add_argument("--messaggio", help="file in cui scrivere il messaggio del commit")
    a = parser.parse_args()
    try:
        return a.funzione(a)
    except Errore as e:
        segnala("error", str(e))
        return 1


if __name__ == "__main__":
    sys.exit(main())
