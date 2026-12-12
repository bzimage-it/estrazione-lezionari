# Passaggio di consegne

Aggiornato: 12 dicembre 2026.

## Controllo del messaggio liturgico associato

Aggiunto a `eseg/CRITERI_DI_GENERAZIONE.md` il controllo del messaggio
`wa-msg/WA-AAAA-MM-GG.txt` (anche con suffissi per più liturgie), verificando
celebrazione e PDF. Se manca, eseguire `genera_wa.py --date` con la data
richiesta e l'eventuale `--choose` verificato; se fallisce, segnalare mancanza,
motivo e comando esatto. Distinguere le bozze dai messaggi completi e
preservare eventuali modifiche manuali nei file già presenti. Nessuna
generazione richiesta in questo intervento documentale; `wa-msg/` resta
esclusa da Git.

## Criteri pubblici della directory esegetica

L'utente ha spostato `ESEG.md` in `eseg/CRITERI_DI_GENERAZIONE.md`.
Aggiunta una premessa per i lettori con origine assistita da IA, possibili
errori, distinzione dalle fonti ufficiali e assenza di revisione umana
implicita. Spiegati file vuoti, rapporto uno a uno con i PDF e aggiornamenti
progressivi. Il documento deve accompagnare la pubblicazione FTP nella
radice dell'alberatura esegetica; i percorsi operativi si riferiscono invece
al progetto sorgente. Aggiornati i rimandi operativi in `AGENTS.md` e
`README.md`; i riferimenti a `ESEG.md` sotto descrivono il nome storico.
Intervento solo documentale, controllato con `git diff --check`.
Esplicitato ulteriormente che le note sono generate in modo assistito
mediante agenti IA e che il documento è soprattutto un'istruzione per
l'agente, pubblicata nella radice dell'alberatura per trasparenza.

## Prima nota esegetica compilata

Per il 13 dicembre 2026 la pagina CEI identifica la III domenica di Avvento,
anno B, colore rosa. Letto integralmente il PDF locale
`output/DF/B/AVV/DF-B-AVV-03-III.pdf` e compilato il corrispondente
`eseg/DF/B/AVV/DF-B-AVV-03-III.wa`, prima vuoto: 696 parole contando gli
elementi separati da spazi, nuovo titolo del modello, nessuna data civile,
collegamento finale al PDF. Verificati riferimenti e assenza di alternative
nell'estratto; consultate anche le annotazioni bibliche USCCB per il commento.
Tentato `git add` del solo `.wa`, come previsto da `ESEG.md`: fallito perché
`.git` è in sola lettura (impossibile creare `index.lock`). Comando da
eseguire localmente: `git add -- eseg/DF/B/AVV/DF-B-AVV-03-III.wa`.

## Formattazione delle istruzioni esegetiche

Convertito `ESEG.md` in Markdown con titoli gerarchici, elenchi e blocchi
testuali per gli esempi WhatsApp, preservando il contenuto delle istruzioni.
Controllata la struttura del documento; nessuna modifica funzionale.

Aggiornate poi le istruzioni di `ESEG.md` per cercare il `.wa` già generato
in `eseg/`, verificare la corrispondenza con PDF e letture CEI e salvarvi il
messaggio WhatsApp in UTF-8. Prevista integrazione delle note presenti e
segnalazione dei casi mancanti o ambigui. Nessuna nota esegetica compilata
in questo intervento; aggiunto il rimando in `AGENTS.md`.
Su richiesta dell'utente, dopo ogni compilazione o aggiornamento verificato
di un `.wa` va eseguito `git add` del singolo file; se non è possibile,
vanno riportati il motivo e il comando esatto da eseguire. Regola aggiunta
in `ESEG.md` e `AGENTS.md`.

Precisato il criterio editoriale: una nota per PDF, contenuto determinato
dall'estratto e CEI come ausilio alla sua identificazione. Note riutilizzabili,
senza date civili, con collegamento finale al PDF e lunghezza obbligatoria
complessiva di 600–800 parole. Sempre una frase minima di contesto per
prima lettura, seconda lettura e Vangelo, subordinata al commento della
pericope. Più PDF pertinenti richiedono altrettante note nei rispettivi `.wa`.

## File esegetici `.wa` — 12 dicembre 2026

Implementata in `run.sh`, dopo ogni estrazione riuscita o salto di un PDF
esistente, la creazione con `touch` del solo `.wa` mancante in
`<progetto>/eseg/<gerarchia breve>/`. Il nome ha sempre il prefisso completo,
con tutte le modalità (`PREFIX`, `NOPREFIX`, `BOTH`). Nessuna modifica al
contenuto o ai timestamp dei file esistenti. `eseg/` è destinata a Git e non
è esclusa; sarà popolata dalle successive esecuzioni, senza generazione
massiva in questo intervento. Il contenuto sarà curato da altri processi.

La destinazione è fissa anche con `EXTRACT_OUTROOT` personalizzato e per le
invocazioni dell'assistente Python. Aggiornati `AGENTS.md` e `README.md`.
Verifiche: `bash -n run.sh` e 115 test offline superati, compresi modalità,
gerarchia a più livelli, lancio da altra directory, PDF già presente,
preservazione del testo e del timestamp, fallimento dell'estrazione.
Test eseguiti in directory temporanee, senza rigenerare PDF personali né
popolare `eseg/` del progetto. Modifiche locali preesistenti conservate.

## Pillole OLM — 7 dicembre 2026, ODS completato

Autorizzata l’elaborazione del PDF locale
`output/DF/A/DF-A-OLM-ORDINAMENTO_DELLE_LETTURE_DELLA_MESSA.pdf` con modello
`pillole.ods`, da conservare immutato. Creati `genera_pillole.py` e
`pillole_olm/`: parser Poppler bbox, lettura dei vocabolari del modello,
accorpamenti espliciti in `scelte.json` e generazione JSON/ODS. Documentazione in
`pillole_olm/README.md`. Nessuna dipendenza Python aggiunta.

Eseguito `python3 genera_pillole.py`: risultato locale ignorato da Git
`wa-msg/pillole-olm.json`, con tutti i §§1–125, 93 pillole OLM più una
editoriale originale, tutte le 123 note
e le tre tabelle finali. Ciascuno dei 123 richiami è presente nel corpo ed è
collegabile alla relativa nota. Eliminati apici dal testo WhatsApp,
intestazioni, piedi e sillabazione di fine riga; ricomposti i capoversi dal
margine giustificato e conservati gli elenchi interni. I paragrafi lunghi non
sono abbreviati. Accorpamenti ammessi soltanto all’interno dell’intera stessa
gerarchia e dello stesso periodo liturgico. Fra questi: 15–16 e 24–27.

Ogni messaggio comincia esattamente con `*💊La pillola del lettore💊*`.
Parte/capitolo usano le etichette originali di `valori`. Dopo la precisazione
dell’utente, le 30 righe esistenti conservano ordine e dati F/G integralmente:
le celle manuali sono copiate come XML, preservando date tipizzate, invii
multipli e note. La pillola editoriale rimane nella posizione originaria.
Le righe già esistenti non vengono fuse; è integrato il §16 nella riga del §15.
I paragrafi mancanti vengono aggiunti in fondo, con F/G vuote.
Il modello non comprende AVVENTO: §§93–94 hanno `N.A.`. L’inizio Parte Prima/
Capitolo II è realmente §11, ma si conservano i valori del modello che
indicano §10.

Creato `pillole-completo.ods` nella directory del progetto con 94 righe di
contenuto, i fogli originali `SEGMENTAZIONE` e `valori`, più `Note` e `Tabelle`.
L’utente ha esplicitamente autorizzato la scrittura ZIP/XML standard in
assenza del runtime della skill. `--output` cambia destinazione e
`--solo-json` evita la scrittura del foglio. Per rigenerare conservando
successive annotazioni usare il file compilato come `--modello` e un altro
`--output`: la generazione sostituisce la destinazione. Originale non modificato.

Verifiche: 112 test offline superati e controlli sul PDF reale. Copertura
completa senza duplicati, nessun paragrafo vuoto, F/G identiche al modello
nelle 30 righe originali e vuote nelle nuove, foglio valori identico,
convalide C/D/E su tutte le righe. Richiami 1–123 presenti e nessuna
intestazione rimasta nei testi. Apertura ed esportazione in PDF con
LibreOffice 24.2 e controllo visivo dei fogli; anteprime sotto `/tmp`.
Modifiche preesistenti di `assisted/decisioni.json` e file estranei conservati.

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
| FETF Avvento | completo in `spec/`: 25 estratti, sezione fisica 62-194 |
| FETF Pasqua | completo in `spec/`: 42 estratti, sezione fisica 462-646 |
| FETO anno dispari | completo in `spec/`: 204 estratti in 34 settimane, fisiche 12-789 |
| FETO anno pari | completo in `spec/`: 204 estratti in 34 settimane, fisiche 13-812 |
| Santi | completo in `spec/`: 117 celebrazioni del Proprio e 204 letture dei Comuni |

`verifica` su tutte le foglie: nessun ERRORE; solo 9 AVVISO attesi sui
cumulativi `0624`/`0629`/`0815` di A, B, C.

**Nomi FETF Avvento e Pasqua (intervento successivo del 28 novembre).**
Adottato lo stile della Quaresima per le due sezioni nuove: Avvento `11`-`16`,
`21`-`26`, `31`-`35` e ferie `1217`-`1224`; Pasqua `11`-`16` per l'Ottava e
`21`-`76` per le settimane II-VII. Descrizioni `I_Settimana_Lunedi`,
`Ottava_di_Pasqua_Lunedi`, `Ferie_di_Avvento_17_Dicembre`; per il 24 dicembre
`Ferie_di_Avvento_24_Dicembre_Messa_del_mattino`. Scelta proposta nella domanda
asincrona e adottata come convenzione ragionevole in assenza di risposta;
non è una conferma esplicita dell'utente. Nel volume non esiste un formulario
separato per il sabato della III settimana di Avvento: non creare il codice 36.

**`output/` locale** contiene 256 PDF DF (incluso OLM) + 55 FETF, 311 totali.
Il conteggio precedente di 311 come soli DF era errato. Le nuove specifiche
Avvento/Pasqua sono verificate tramite estrazioni temporanee: i 67 nuovi PDF
non sono stati generati in `output/` né pubblicati.

**Sito `bzimage.it/lect/`** (gestito dall'utente con FileZilla): risulta da
fare, salvo conferma dell'utente,
1. cancellare i PDF elencati da `./elimina_pdf_obsoleti.sh --lista` (forme PREFIX
   e NOPREFIX); FileZilla non ha script, suggerito `curl -Q "*DELE <percorso>"`;
2. caricare i 19 PDF rigenerati e i 78 nuovi di `output/DF/B` e `output/DF/C`.

**Albero assistito.** `assisted/rapporto.json` e le cartelle generate risalgono
al 27 novembre, prima delle correzioni: rieseguire `python3 genera_spec.py
confronta` (~10 min la prima volta per le foglie cambiate). Dopo il completamento
FETF, verificare anche le differenze di nome fra le
nuove specifiche Avvento/Pasqua e le precedenti anteprime progressive assistite.
Non aggiornare a mano le cartelle generate di `assisted/`.

**Ancora aperti nel registro (`ERRORS_FOUND.md`)**, non richiesti finora:
punti 8-10 (etichette negli esempi WhatsApp), 13-15 (`run.sh`, `run_all.sh`),
16-18 (commenti, README storico, `wav2mp3.sh`).

## Intervento del 28 novembre 2026: completamento FETF in spec/

Controllato il PDF locale `28fa7ce7bc1e72670a3bf7edaebb36da.pdf` (658 pagine):
le 122 celebrazioni dell'indice alle fisiche 649-652 corrispondono, nello stesso
ordine e con gli stessi inizi stampati, alle proposte dell'assistente.
Prima dell'intervento erano presenti soltanto Natale (15) e Quaresima (40).
Aggiunti `TEMPO_DI_AVVENTO` (25) e `TEMPO_DI_PASQUA` (42), ciascuno con
`exec.sh` e marcatore vuoto `final`, mediante `proponi --json --correggi`.
Nessuna modifica alle specifiche esistenti o ai nomi gia pubblici.

Verifiche concluse:

- `genera_spec.py verifica` sui quattro tempi: 122 OK, nessun avviso o errore;
  estrazioni in cartelle temporanee, con conservazione sotto `/tmp/fetf-audit/`.
- Confronto del testo di ogni pagina con le pagine fisiche previste del volume:
  122 estratti, 512 pagine identiche (per Natale usati anche i PDF locali).
- Controllo visivo dell'indice, del 24 dicembre (inizio e conclusione), della
  continuita delle pagine attraverso una figura omessa in Avvento e dell'ultima
  pagina del sabato della VII settimana di Pasqua.
- `bash -n` sui due nuovi `exec.sh`; 80 test offline superati;
  `git diff --check` senza errori.

Il volume omette il sabato della III settimana di Avvento; le avvertenze alla
fisica 145 non sono una celebrazione da estrarre. Il 24 dicembre e la Messa del
mattino (stampate 164-167, fisiche 190-193). Figure e bianche sono omesse.
I nuovi PDF restano soltanto temporanei: per produrli in `output/` eseguire,
quando richiesto, `bash run.sh spec/FERIALE_TEMPI_FORTI/TEMPO_DI_AVVENTO PREFIX`
e l'analogo comando per `TEMPO_DI_PASQUA`. Nessun commit, push o caricamento.

## Intervento del 28 novembre 2026: Feriale Tempo Ordinario anno dispari

Su richiesta di proseguire con un altro volume disponibile, verificati i PDF
locali: sono copie dei quattro volumi gia coperti. Scaricato quindi il nuovo
[PDF ufficiale CEI](https://liturgico.chiesacattolica.it/wp-content/uploads/sites/8/2019/01/21/Lezionario-Feriale-Tempo-Ordinario-Anno-Dispari-light.pdf)
dalla pagina del Feriale Tempo Ordinario anno dispari. Copia locale non
versionata `a01a8ac1bef0278a63ddbef6d927b47c.pdf`: MD5 verificato, 800 pagine.

Nuovo ramo `spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_01`-`34`:
36 script (due genitori e 34 foglie), 34 marcatori vuoti `final`, sei estratti
per settimana. Gerarchia breve `FETO/D/01`-`34`, codici `1`-`6`, descrizioni
`Lunedi`, `Martedi`, `Mercoledi`, `Giovedi`, `Venerdi`, `Sabato`.
Esempio: `FETO/D/03/FETO-D-03-4-Giovedi.pdf`. URL e checksum sono nel genitore
`ANNO_DISPARI/exec.sh`; il livello `FERIALE_TEMPO_ORDINARIO` imposta solo FETO.
Le nuove convenzioni sono documentate in `AGENTS.md`.

Le specifiche sono prodotte dal nucleo CLI di `proponi`, con cache condivisa
del PDF, intervalli fisici per settimana e correzioni esplicite di tutti i nomi.
Aggiunti i 34 intervalli e gli SHORT in `assisted/decisioni.json`:
rigenerazione con modello verificata per tutte le settimane, stessi codici e
descrizioni. Non modificati `spec_helper/` o le cartelle generate di assisted/.

Il volume contiene 204 celebrazioni: 201 inizi corrispondono all'indice, tre
refusi dell'indice sono confermati sulle pagine originali e documentati in
`ERRORS_FOUND.md`, punto 21. Le 12 figure hanno un'intestazione «Pagina 1»:
il parser le classifica `BIANCA`, ma le omette correttamente; i commenti delle
nuove specifiche precisano che sono figure. Controllate visivamente tutte.

Verifiche: `verifica` su tutte le 34 foglie, 204 OK senza avvisi o errori;
confronto delle 766 pagine estratte con quelle previste dell'originale;
controlli visivi delle pagine di confine, dei refusi dell'indice e degli
estratti iniziale/finale; `bash -n` su tutti i 36 script, 80 test offline OK,
`git diff --check` pulito. Rapporti ed estratti in `/tmp/feto-dispari/`.

`output/` e sito restano invariati: i 204 nuovi PDF sono solo temporanei.
`run.sh` esegue una sola settimana; per produrre l'intero nuovo volume in
`output/`, quando richiesto, invocarlo su ciascuna delle 34 foglie (oppure
`run_all.sh` per tutte le foglie del progetto). Non sono stati eseguiti commit
o push; nessun PDF va aggiunto a Git.

## Intervento del 28 novembre 2026: Feriale Tempo Ordinario anno pari

Scaricato il
[PDF ufficiale CEI](https://liturgico.chiesacattolica.it/wp-content/uploads/sites/8/2017/12/22/LEZIONARIO-FERIALE-TEMPO-ORDINARIO-ANNO-PARI.pdf)
dalla [pagina del volume](https://liturgico.chiesacattolica.it/lezionario-tempo-ordinario-anno-pari/).
Copia locale non versionata `818fc8589b2dae6a2ed68181dda3ca36.pdf`, MD5
verificato, 824 pagine fisiche. Le letture occupano le fisiche 13-812,
stampate 11-798, con 12 figure intercalate escluse dagli estratti.

Nuovo ramo `spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_01`-`34`:
35 nuovi script (un genitore e 34 foglie), 34 marcatori vuoti `final`,
204 estratti. Gerarchia breve `FETO/P/01`-`34`, codici `1`-`6` e descrizioni
identici all'anno dispari, usato come modello esplicito per tutte le settimane.
Esempio: `FETO/P/02/FETO-P-02-2-Martedi.pdf`. Il genitore `ANNO_PARI/exec.sh`
fissa URL, MD5 e `SHORT=P`. Aggiunti intervalli e SHORT delle 34 nuove foglie
in `assisted/decisioni.json`; rigenerazione con gli stessi nomi verificata.

Tutte le 204 voci dell'indice corrispondono agli inizi effettivi del volume:
non rilevati refusi di paginazione come nell'anno dispari. Le figure alle
fisiche 43, 128, 169, 232, 306, 451, 568, 645, 650, 689, 776, 781 sono state
controllate visivamente: anche qui hanno l'intestazione «Pagina 1» e vengono
classificate `BIANCA`. I commenti delle specifiche precisano che sono figure;
i DELTA seguono la numerazione reale delle letture. Nessuna modifica al parser.

Verifiche concluse: `verifica` su tutte le 34 foglie, 204 OK senza avvisi o
errori; confronto delle 788 pagine estratte con quelle previste dell'originale,
testo identico pagina per pagina, senza omissioni o duplicati; controlli
visivi dell'indice, di tutte le figure, della continuita attraverso una figura
omessa e degli estratti iniziale/finale; `bash -n` sui 35 nuovi script;
80 test offline OK; struttura delle 34 foglie e corrispondenza dei nomi con
l'anno dispari; `git diff --check` pulito. Rapporti ed estratti temporanei in
`/tmp/feto-pari/`.

`output/` e sito restano invariati; nessun commit o push. Per generare i PDF
definitivi, quando richiesto, invocare `run.sh` su ciascuna delle 34 foglie
del nuovo ramo. Il confronto completo dell'albero `assisted/` resta separato;
le decisioni necessarie alla rigenerazione delle settimane sono gia presenti.

## Intervento del 28 novembre 2026: directory configurabili degli estrattori

Su richiesta, aggiunta `EXTRACT_SPECROOT` (default `spec`) a `run_all.sh` e
`run.sh`; mantenuta la variabile gia esistente `EXTRACT_OUTROOT` (default
`output`). Variabili assenti o vuote usano i default. Percorsi relativi alla
directory del progetto; entrambe le entrypoint possono essere lanciate da
altrove. `run_all.sh` cerca i marcatori `final` nella radice configurata;
`run.sh` conserva i percorsi espliciti esistenti e cerca sotto la radice di
input gli argomenti relativi che non indicano directory esistenti nel progetto.

`run_all.sh` passa i percorsi senza spezzarli sugli spazi, valida la modalita e
segnala l'insuccesso se fallisce una foglia, proseguendo con le altre. Resta
aperto il punto 14 del registro: la ricerca di `final` non pota la visita.
In `run.sh` rimossi gli slash finali della radice di output e passati gli
argomenti a pdftk come array, per supportare destinazioni con spazi conservando
gli intervalli disgiunti e la scrittura atomica.

Documentazione ed esempi di export nel README, sezione «Directory di input e
output»; aggiornate le convenzioni in AGENTS.md. Le variabili riguardano gli
estrattori Bash: l'assistente Python resta su `spec/` e i PDF originali restano
nella directory del progetto. Una destinazione personalizzata non viene
automaticamente ignorata da Git.

Verifiche: `bash -n run.sh run_all.sh`; 88 test offline OK, inclusi 8 nuovi
test sui percorsi (default e valori vuoti, radici relative/assolute, lancio da
altrove, precedenza del percorso esplicito, BOTH, output con spazi e slash
finale, input assente e propagazione degli errori). Verifica reale su FETO/P/02
con input esplicito e `EXTRACT_SPECROOT` inesistente: 6 PDF OK sotto
`/tmp/verifica percorsi estrattori`, senza toccare `output/`. Nessun commit,
push o pubblicazione; `git diff --check` pulito.

## Intervento del 28 novembre 2026: Lezionario per le celebrazioni dei Santi

Scaricato il PDF ufficiale CEI
`https://liturgico.chiesacattolica.it/wp-content/uploads/sites/8/2019/07/11/Lezionario-per-le-celebrazioni-dei-santi-OTTIMIZZATO.pdf`:
1132 pagine, MD5 `1efbb12fbc96c54645cc707468db6b9c`. Copia locale con nome
MD5 non versionata. Il PDF originale e tutti gli estratti restano fuori da Git.

Nuovo ramo `spec/CELEBRAZIONI_DEI_SANTI`: 22 script (tre genitori e 19 foglie)
e 19 marcatori vuoti `final`. Dodici foglie mensili sotto `PROPRIO` (`PRO`),
117 estratti; sette foglie sotto `COMUNI` (`COM`), 204 letture numerate:
Dedicazione (`DED`, nell'anniversario), B. V. Maria (`BVM`), Martiri (`MAR`),
Pastori (`PAS`), Dottori (`DOT`), Vergini (`VER`), Santi e Sante (`SS`).

Nomi concordati: nel Proprio il solo giorno (`02`), con `24a`/`24b` per
vigilia/giorno e nome della celebrazione; nei Comuni `PLFTP-01`, `PLNTP-01`,
`SEC-01`, `VAN-01`, conservando i numeri originali, salmi e canti associati e
le forme alternative della stessa lettura. Nessun riferimento alle pericopi
nei nomi. La firma di `extract` non cambia: famiglia e numero sono i due
ultimi argomenti (es. `extract 765-767 PLFTP 01`). PREFIX e NOPREFIX usano
quindi esattamente i nomi concordati.

Due eccezioni verificate sul volume: il Cuore Immacolato di Maria, mobile,
resta in maggio con codice `CI`; il 2 novembre resta un solo PDF con i tre
schemi, perche la fisica 593 contiene la fine del primo e l'inizio del secondo.
Non si tagliano le pagine e non si tronca il Vangelo. Le 82 pagine di soli
rimandi ai Comuni sono annotate integralmente nei commenti degli `exec.sh`,
senza generare PDF di avvertenze. Le 28 figure, tutte controllate visivamente,
hanno intestazione «Pagina 1» e sono classificate `BIANCA`; vengono omesse.

Nuovo adapter `spec_helper/saints.py`, isolato dalle euristiche DF/Feriali e
vincolato al checksum del volume: date anche minuscole, nomi con congiunzioni
minuscole e segni diacritici separati, letture numerate con rubriche «per i
missionari», ecc. `proponi` e `confronta` lo usano automaticamente. Generazione
deterministica con le convenzioni concordate: niente comandi interattivi di
correzione per queste foglie. In `verify.py`, profili per le singole letture
dei Comuni, con controllo di numero, etichetta, salmo/canto e conclusione;
il Proprio riconosce gli inizi con data. Invariati i controlli per gli altri PDF.
Gli intervalli e gli SHORT delle 19 foglie sono in `assisted/decisioni.json`:
rigenerazione con comandi identici a `spec/` verificata per tutte le foglie.

Verifiche Santi concluse: 321 PDF OK, senza avvisi o errori; 872 pagine estratte
identiche nel testo alle pagine fisiche previste dell'originale; copertura di
tutte le pagine di letture senza omissioni o duplicati. Controllati visivamente
figure, indice, confini e campioni di Proprio e delle quattro serie dei Comuni.
`bash -n` sui 22 script, 98 test offline OK (10 nuovi test dell'adapter),
`git diff --check` pulito. Una rinomina di funzione durante le prime verifiche
ha interrotto tre processi: controlli rieseguiti con codice aggiornato, tutti OK.
Regressione conclusa sui PDF e sulle proposte delle 96 foglie preesistenti:
785 estratti corrispondenti pagina per pagina, nessun errore; soltanto i 9
avvisi attesi sui cumulativi DF. Riutilizzati gli estratti temporanei delle
settimane FETO e delle sezioni FETF gia verificati con queste specifiche;
gli altri estratti sono stati prodotti in nuove directory temporanee.

Rapporti, estratti e anteprime in `/tmp/santi/`; `output/` e sito invariati.
Nessun commit, push o pubblicazione. I PDF definitivi andranno generati, quando
richiesto, invocando `run.sh` sulle 19 foglie. Il confronto completo dei tre
alberi assisted resta separato; la rigenerazione delle nuove foglie e verificata.

### PDF originali conservati nel progetto

Su indicazione dell'utente, spostati da `/tmp/` nella directory del progetto,
con il basename originale delle fonti CEI:

- `Lezionario-per-le-celebrazioni-dei-santi-OTTIMIZZATO.pdf`;
- `Lezionario-Feriale-Tempo-Ordinario-Anno-Dispari-light.pdf`;
- `LEZIONARIO-FERIALE-TEMPO-ORDINARIO-ANNO-PARI.pdf`.

Checksum verificati prima e dopo lo spostamento; conservate le copie con
nome MD5 usate dagli estrattori. Gli altri quattro originali erano gia nella
directory del progetto e hanno checksum coerenti con le specifiche.
Tutti questi PDF restano locali, da non aggiungere ai commit. Le vecchie
posizioni dei tre originali sotto `/tmp/` non sono piu disponibili; rapporti,
estratti e anteprime temporanee restano nelle rispettive cartelle di verifica.
