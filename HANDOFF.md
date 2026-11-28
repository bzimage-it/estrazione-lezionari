# Passaggio di consegne

Aggiornato: 20 settembre 2026.

## Richiesta e scelte concordate

Studiare `run.sh`, tutti gli `exec.sh` di `spec/` e gli esempi WhatsApp, quindi
implementare un generatore manuale per una o poche domeniche. I PDF dovrebbero
già esistere in `output/`; se mancano viene prodotta una bozza. `spec/` è intenzionalmente
incompleta. Nessun cron, invio WhatsApp o esecuzione automatica degli estrattori.

`bzimage.it/cei|vdg|lc/AAAA-MM-GG` è un servizio di redirect. Si analizza la pagina
finale della fonte e si mantengono nel messaggio i link uniformi degli esempi.
È stata scelta CEI: HTML server-side con data, titolo, colore e colletta, senza
necessità di JavaScript. Vangelodelgiorno/LaChiesa restano link per il lettore;
non sono implementati come fonti alternative automatiche.

La preghiera è la colletta, scegliendo la seconda quando disponibile. La pagina
CEI del Battesimo, 11/01/2026, ne contiene tre: è stata comunicata all'utente
l'applicazione della regola della seconda anche in quel caso. Footer invariabile:

```text
ℹ️Maggiori info:
https://www.bzimage.it/4W
```

Il titolo dopo `➕` è in grassetto WhatsApp (`*titolo*`) e la colletta dopo `🙏`
è in corsivo (`_colletta_`). Entrambi sono sempre resi su una sola riga.

L'utente ha chiesto esplicitamente di isolare il parser perché l'HTML può cambiare.

## Implementazione

- `genera_wa.py`: entrypoint.
- `wa_messages/models.py`: dati normalizzati ed errori applicativi.
- `wa_messages/fetch.py`: HTTP con timeout, redirect, controllo host finale CEI.
- `wa_messages/cei.py`: solo parsing HTML e verifica della data del corpo;
  niente rete, file PDF o template. Esclude rubriche e altre preghiere.
- `wa_messages/lectionary.py`: mapping titolo -> tempo/codice e ricerca in
  `output/DF/<ciclo>/<tempo>`. Supporta PREFIX, NOPREFIX e BOTH, preferisce
  PREFIX quando entrambe le copie dello stesso estratto esistono. Nessuna
  interpretazione o esecuzione di `spec/`.
- `wa_messages/message.py`: formato degli esempi, seconda colletta, sequenza
  per Pasqua/Pentecoste e footer fisso.
- `wa_messages/cli.py`: scelta delle date, isolamento degli errori per data,
  riepilogo finale e sostituzione atomica dei singoli file riusciti.
- `requirements.txt`: BeautifulSoup 4; Python >= 3.10.
- `tests/`: test offline con HTML sintetico modellato sulle pagine reali.

Uso:

```bash
python3 genera_wa.py --date 2026-05-17 2026-05-24 2026-05-31 2026-06-14
python3 genera_wa.py --next-sundays 3
python3 genera_wa.py --next-days 7
python3 genera_wa.py --next-sundays 3 --base-date 2026-09-20
python3 genera_wa.py --next-sundays 1 --base-date next-sunday
python3 genera_wa.py --next-sundays 10 --base-date 2026-06-14 --choose 2026-06-28=2
python3 genera_wa.py --next-sundays 1 --output messaggi/
python3 -m unittest discover -s tests -v
```

`--base-date` può essere una data ISO, `today` (default) o `next-sunday`.
Quest'ultimo valore è direttamente la prossima domenica; gli altri valori sono
esclusi dalle opzioni next. Default `wa-msg/` e `output/` sono ancorati al progetto;
percorsi espliciti relativi sono interpretati rispetto alla directory di lancio.
`--choose DATA=N` seleziona uno dei blocchi CEI completi in ordine da 1. Senza
scelta, una pagina multipla genera file `_1`, `_2`, ecc.; un vecchio file senza
suffisso viene conservato e segnalato. La selezione
non aggiunge mapping per vigilie, notte, aurora o altri formulari non supportati,
che diventano bozze da risolvere manualmente.
I file delle stesse date vengono sostituiti dopo la validazione del gruppo.

Il riferimento al lezionario usa sempre il codice del file: per esempio
`[DF,A,TO,11]`, non `IX` dell'esempio errato. Il titolo conserva il numero romano.
Quando CEI non riporta A/B/C, il ciclo viene calcolato con il passaggio all'Avvento.
Le precedenze delle celebrazioni vengono invece demandate alla pagina CEI.

## Verifiche effettuate

- 45 test offline superati: parser, una/due/tre collette, rubriche, HTML inatteso,
  data diversa, contenuto non pubblicato, errori HTTP, verifica web con HEAD e
  fallback GET, PDF mancanti/ambigui, PREFIX/NOPREFIX/BOTH, ciclo all'Avvento,
  `--base-date`, festività, CLI, formattazione WhatsApp e footer.
- Letti 15 HTML reali CEI: 13 celebrazioni normalizzate e associate ai PDF locali
  (04/01, 11/01, 29/03, 05/04, 12/04, 17/05, 24/05, 31/05, 07/06, 14/06,
  27/09, 01/11 del 2026 e 09/11 del 2025).
- La pagina del 29/11/2026 è leggibile ma richiede un PDF dell'anno B assente:
  errore previsto, senza ripiego su A o C.
- Il 25/12/2026 CEI risponde «Nessun Contenuto Trovato» al momento della verifica:
  errore previsto, distinto da un PDF mancante.
- Eseguito `--next-sundays 2` il 20/09/2026: creati i messaggi per 27/09 e
  04/10/2026. Verificati footer fisso e presenza del PDF per tutti e sei i
  messaggi generati; `git diff --check` senza errori.
- Verificato realmente con HTTP 200 e `Content-Type: application/pdf` l'URL
  pubblico del 27/09/2026 sotto `bzimage.it/lect/`.
- Provato realmente `--base-date 2026-06-14 --next-sundays 10`: l'errore CEI
  del 28/06 non ha interrotto il processo; generati 9 messaggi e riportato un
  errore nel riepilogo finale.
- Provato realmente `--date 2026-06-28 --choose 2026-06-28=2`: selezionata la
  XIII domenica, verificato il PDF pubblico e generato il messaggio corretto.
- Provato realmente `--date 2026-06-28` senza scelta: generati `_1` e `_2`;
  la vigilia è `BOZZA` con avviso inline, la XIII domenica è `OK` con PDF
  pubblico verificato. Il precedente file senza suffisso è stato conservato e
  segnalato nel riepilogo.
- Eseguita realmente la CLI online per le quattro date degli esempi; messaggi
  disponibili in `wa-msg/WA-2026-{05-17,05-24,05-31,06-14}.txt`.
  Confrontati con gli esempi: stessi link ai PDF e stesse collette, riferimenti
  corretti, conclusioni della preghiera come nella fonte invece dei puntini.

Gli HTML completi usati per l'esplorazione sono temporanei in `/tmp/cei.html` e
`/tmp/wa-cei-research/`: non farvi affidamento in sessioni future. La fixture
versionabile usa testi di prova, non una copia integrale delle pagine CEI.

## Limiti e lavori separati

- Supportate domeniche e feste riconosciute del lezionario DF. Feriali, vigilie
  e celebrazioni locali sconosciute producono bozze esplicite; le pagine con più
  celebrazioni generano un file numerato per ciascun blocco.
- Lo schema dei codici degli anni futuri deve seguire le convenzioni esistenti;
  se una nuova specifica usa altri codici, aggiornare mapping e test.
- Oltre alla presenza locale, il generatore verifica l'URL pubblico del PDF con
  HEAD e fallback GET limitato al primo byte. Non verifica il contenuto completo
  o la correttezza delle pagine; assume output coerente come richiesto.
- HTML CEI futuro, rete non disponibile o celebrazione non ancora pubblicata
  possono impedire la generazione. Il parser è isolato proprio per manutenerlo.
- Ogni celebrazione è indipendente: gli errori non interrompono quelle successive.
  Il riepilogo distingue `OK`, `BOZZA` ed `ERRORE`; il codice di uscita è 1 se
  compare almeno una bozza o un errore.
- `ERRORS_FOUND.md` contiene correzioni manuali proposte e due sospetti di
  paginazione da verificare sui PDF. Nessuna correzione agli `exec.sh`, agli
  script Bash o agli esempi è stata applicata. Non introdurre dipendenze Python
  da quel registro: è documentazione per persone/agenti.
- Leggere `AGENTS.md` per le convenzioni complete e le precauzioni su nomi PDF,
  DELTA, foglie `final`, file preesistenti e rigenerazione degli estratti.

## Intervento del 27 novembre 2026: niente estratti spuri da run.sh

Con la catena di `source` interrotta (Anno B senza genitore) `extract` produceva
`output//-01-I.pdf`: `eval` falliva su `LEVEL1` non definita senza fermare lo
script, e `DELTA` non impostato veniva trattato come 0. Ora `run.sh`:

- prima di creare file valida `THISLEVEL`, ogni `LEVELn`, `DELTA` intero,
  specifica di pagine, codice e descrizione; in caso contrario `abort 5`;
- legge i livelli con l'espansione indiretta, senza `eval`;
- in `pdftk_cmd` rifiuta directory fuori da `$OUTROOT/<livelli>` o basename
  che iniziano con `-`;
- scrive su un file `.tmp.<pid>` e lo rinomina solo se pdftk riesce, così un
  estratto parziale non viene poi saltato come «esistente»; in caso di errore usa
  `abort 6`.

Verifiche: `bash -n run.sh`; esecuzioni su un albero di prova con un falso pdftk
(genitore mancante, `DELTA` mancante, caso corretto in `BOTH`, pdftk fallito).
Nei casi di errore non viene creato alcun file.

## Intervento del 27 novembre 2026: genera_spec.py

Nuovo assistente per scrivere gli `exec.sh` (`genera_spec.py`, pacchetto
`spec_helper/`, test in `tests/test_spec_helper.py`), pensato sia per uso
interattivo sia per un agente (`--json`, correzioni per pagina fisica d'inizio).
Documentazione in README e AGENTS.

Modifiche collegate a `run.sh`: `OUTROOT` accetta `EXTRACT_OUTROOT`; `extract`
termina con `return 0` (registro, punto 11), così `run.sh` restituisce 0 in
modalità PREFIX quando riesce.

Verifiche:

- ANNO_B/TEMPO_DI_AVVENTO proposto automaticamente coincide riga per riga con
  la specifica scritta a mano (figure fisiche 15-16 e 33-34 omesse);
- tutte le cartelle esistenti rigenerate con `--modello` sé stesse e confrontate
  per pagine fisiche: 197 estratti su 216 identici, le differenze sono i
  cumulativi DPDS ed errori reali delle specifiche;
- `verifica` su tutte le foglie con `final`: 197 OK, 8 AVVISO (cumulativi e
  Battesimo A), 11 ERRORE; nessun falso allarme individuato. Errori e righe
  corrette nel registro, punto 19 (confermati anche i sospetti 6 e 7);
- `python3 -m unittest discover -s tests -v`: tutti i test passano.

Le specifiche esistenti **non** sono state corrette né i PDF in `output/`
rigenerati: il registro riporta le righe proposte.

### Albero assistito (`genera_spec.py confronta`)

`assisted/` contiene un albero alternativo rigenerato dal PDF. È versionato
soltanto `assisted/decisioni.json`, inizializzato con i cumulativi
`0624`/`0629`/`0815` di A e C; il resto è ignorato da Git. Codice in
`spec_helper/assisted.py`; nucleo condiviso con `proponi` in
`spec_helper/generate.py`.

- 28 foglie: 15 esistenti, 9 cartelle vuote (B e C), 4 sezioni senza
  cartella (B Tempo Ordinario, Feriale Avvento e Pasqua). Tutte generate senza
  errori; le 158 estrazioni delle cartelle nuove o vuote sono anteprime.
- Risultato: `output/` contro l'attuale `spec/` coincide in 216 file, 1 obsoleto e
  1 orfano. L'attuale `spec/` contro `assisted/` coincide in 201 file, 15 diversi
  e 1 rinominato. Dettagli nel registro, punti 19 e 20.
- Prima esecuzione completa 9 min 51 s, su 8 CPU con pdftk-java; con la cache per
  foglia una nuova esecuzione senza modifiche richiede 55 s. Tre esecuzioni
  (seriale, parallela, con cache) hanno dato rapporti identici.
- Test: `tests/test_spec_helper.py` copre decisioni, scoperta delle foglie,
  costruzione, confronto e cache.

Non sono stati eseguiti commit o push, né modificati o rigenerati i PDF.

## Intervento del 28 novembre 2026: correzioni a spec/

Applicate, su conferma, le correzioni dei punti 2, 3, 19 e 20 di
`ERRORS_FOUND.md` (righe ricavate con `genera_spec.py proponi --stdout --json`):
A NAT 06; A TP 2, 3, 7, 9; C TRI 1; FETF TQ 30-36 e 46; C TO 32 rinominato
`XXXII`; `SANTA_FAMIGLIA` (A e B NAT); A DPDS `0624` cumulativo 491-500.
`verifica` su tutte le foglie: nessun errore, solo i 6 avvisi attesi sui
cumulativi. B NAT e B TQ (aggiunte dall'utente) risultano corrette.
Cambiano nome `DF-C-TO-32-XXXI` → `XXXII` e `DF-A-NAT-02-SANTA_FAMIGLIEA…` →
`…FAMIGLIA…`. `elimina_pdf_obsoleti.sh` ha cancellato da `output/` i 20 PDF
errati o orfani (16 da rigenerare, 4 vecchi nomi incl. `DF-A-TO-19-IX`); poi
`run.sh` li ha rigenerati (19 PDF, `verifica --file` tutti OK). L'utente ha
stabilito (AGENTS.md) che i vecchi link errati possono smettere di funzionare.

## Intervento del 28 novembre 2026: completati DF anni B e C

Generate con `genera_spec.py proponi --json` (nomi dal modello dell'anno A):
B TRI, TP, TO, SDSTO, DA_PROPRIO_DEI_SANTI (con cumulativi 0624, 0629, 0815
via `--cumulativo`), C AVV e NAT. `verifica`: 78 estratti, 75 OK e 3 avvisi
attesi sui cumulativi. Codici e descrizioni identici nei tre anni.
Estratti prodotti in `output/` (78 nuovi PDF). I tre lezionari DF sono ora
coperti per intero.

## Stato al 28 novembre 2026 e prossimi passi (passaggio a un altro agente)

**Repository.** `origin` è ora `https://github.com/bzimage-it/estrazione-lezionari.git`
(il vecchio nome reindirizza). Ultimi commit: correzioni a `spec/` (`0b70be7`),
DF B e C completi (`6e23166`), commit dell'utente su AGENTS.md (`225453c`).
Non tracciati e da lasciare stare: PDF originali, `examples/`, `*Messages*`,
`claude-lastsession.sh`. Da committare: aggiornamenti di questo passaggio
(`HANDOFF.md`, `ERRORS_FOUND.md`, `assisted/decisioni.json` con i cumulativi B).

**Copertura di `spec/`.**

| Ramo | Stato |
|---|---|
| DF anni A, B, C | completi: 8 tempi ciascuno, stessi codici e nomi nei tre anni (A ha in più `OLM`) |
| FETF Natale, Quaresima | completi (15 e 40 estratti) |
| FETF Avvento | **manca**: 25 celebrazioni, fisiche 62-194 del PDF feriale |
| FETF Pasqua | **manca**: 42 celebrazioni, fisiche 462-646 |

`verifica` su tutte le foglie: nessun ERRORE; solo 9 AVVISO attesi sui
cumulativi `0624`/`0629`/`0815` di A, B, C.

**Decisione aperta: nomi per FETF Avvento e Pasqua.** Non esiste un modello,
quindi `proponi` assegna codici progressivi. In `spec/` convivono due stili:
Natale progressivo (`01 Ottava_di_Natale_29_Dicembre`), Quaresima settimana+giorno
(`11 I_Settimana_Lunedi`, `30 III_Settimana_Messa_ad_Libitum`). Proposta fatta
all'utente, **in attesa di risposta**: stile Quaresima, cioè Avvento `11`-`16`,
`21`-`26`, `31`-`36` e ferie `1217`-`1224`; Pasqua `11`-`16` (Ottava) e
`21`-`76` (settimane II-VII); descrizioni tipo `I_Settimana_Lunedi`. Le domeniche
non sono nel feriale. Procedura: `mkdir` della cartella, `proponi --stdout
--json`, poi scrittura con `--correggi FISICA=COD:DESCR` per ogni estratto,
`verifica`, `run.sh <cartella> PREFIX`. Verificare l'ultima celebrazione di
Avvento (24 dicembre, Messa del mattino) e i confini delle sezioni.

**`output/` locale** è allineato a `spec/`: 311 PDF DF + 55 FETF.
**Sito `bzimage.it/lect/`** (gestito dall'utente con FileZilla): risulta da
fare, salvo conferma dell'utente,
1. cancellare i PDF elencati da `./elimina_pdf_obsoleti.sh --lista` (forme PREFIX
   e NOPREFIX); FileZilla non ha script, suggerito `curl -Q "*DELE <percorso>"`;
2. caricare i 19 PDF rigenerati e i 78 nuovi di `output/DF/B` e `output/DF/C`.

**Albero assistito.** `assisted/rapporto.json` e le cartelle generate risalgono
al 27 novembre, prima delle correzioni: rieseguire `python3 genera_spec.py
confronta` (~10 min la prima volta per le foglie cambiate). Atteso: `attuale`
e `assisted` coincidono per tutto DF; differenze solo nelle anteprime FETF
Avvento/Pasqua.

**Ancora aperti nel registro (`ERRORS_FOUND.md`)**, non richiesti finora:
punti 8-10 (etichette negli esempi WhatsApp), 13-15 (`run.sh`, `run_all.sh`),
16-18 (commenti, README storico, `wav2mp3.sh`).
