# Indicazioni per lavorare sul progetto

## Scopo e vincoli concordati

Il progetto estrae dai lezionari cattolici PDF per singole celebrazioni, omettendo
figure, pagine bianche e pagine non necessarie alla proclamazione. `output/`
rispecchia l'indice dei lezionari in forma abbreviata ed è pubblicabile tale e
quale sotto `https://www.bzimage.it/lect/`. Nomi e percorsi costituiscono quindi
un'interfaccia pubblica: una rinomina cambia i link già distribuiti.
Correggere un nome **errato** (refuso, numero sbagliato) è comunque ammesso:
che i vecchi link errati non siano più raggiungibili è accettato. Non servono
redirect né copie col vecchio nome; il PDF col vecchio nome va eliminato da
`output/` e dal sito (vedere `elimina_pdf_obsoleti.sh`). Restano da evitare
le rinomine non necessarie di nomi corretti.

Il generatore Python prepara file di testo per WhatsApp, su invocazione manuale.
Non sono richiesti cron, invii automatici, pubblicazione o rigenerazione dei PDF.
La copertura di `spec/` è intenzionalmente incompleta e crescerà nel tempo.
Per le date richieste si assume che i PDF siano già presenti e coerenti in
`output/`; un PDF assente deve produrre una bozza chiaramente marcata.

Non includere PDF originali o estratti nei commit. Conservare i file locali
estranei alla modifica; all'inizio di questa attività erano presenti numerosi
PDF, file ausiliari ed esempi non tracciati. `output/`, `wa-msg/`, `.venv/`, le
cache Python e le parti generate di `assisted/` sono esclusi da Git.
Una destinazione personalizzata dei messaggi non è automaticamente esclusa.

## Estrazione Bash e struttura di spec

- Ogni `extract` riuscito crea anche il corrispondente file testuale WhatsApp
  `.wa` in `eseg/`, nella radice del progetto, con la stessa gerarchia breve
  dei PDF. Il basename ha sempre il prefisso completo, anche con `NOPREFIX`
  o `BOTH`: si crea un solo `.wa` per estratto. `eseg/` e i suoi contenuti
  sono destinati a Git; non aggiungerli agli esclusi.
  Si usa `touch` solo se il file non esiste, senza modificare contenuto o
  timestamp dei file presenti. La creazione avviene anche se il PDF esiste
  già ed è saltato; un'estrazione PDF fallita non crea il relativo `.wa`.
  Il contenuto esegetico sarà arricchito da altri processi.
  Le istruzioni per redigerlo e salvarlo nel `.wa` corrispondente sono in
  `eseg/CRITERI_DI_GENERAZIONE.md`: identificare l'estratto, controllare le letture e integrare
  eventuali note esistenti. Dopo ogni compilazione o aggiornamento verificato,
  eseguire `git add` del solo `.wa` elaborato; se non riesce, spiegare il
  motivo e suggerire il comando esatto.
  Ogni nota deve corrispondere esattamente a un PDF, essere riutilizzabile
  senza date civili e contenere complessivamente 600–800 parole. CEI aiuta
  a individuare gli estratti; il PDF determina le letture da commentare.
  `EXTRACT_OUTROOT` non cambia la posizione di `eseg/`: anche le invocazioni
  dell'assistente Python possono aggiungervi i file mancanti.
- `run.sh <directory-in-spec> PREFIX|NOPREFIX|BOTH` si posiziona nella propria
  directory ed esegue tramite `source` un solo `exec.sh`, passando la directory
  del genitore come primo argomento. Non visita da solo le directory figlie.
- Gli estrattori Bash leggono `EXTRACT_SPECROOT` (default `spec`) e
  `EXTRACT_OUTROOT` (default `output`); variabili assenti o vuote usano i default.
  I percorsi relativi sono riferiti al progetto, anche per `run_all.sh` lanciato
  da altrove. `run_all.sh` cerca le foglie nella radice di input configurata;
  `run.sh` privilegia un percorso esplicito esistente, altrimenti cerca un
  argomento relativo sotto `EXTRACT_SPECROOT`. L'assistente Python resta
  ancorato a `spec/`; i PDF originali restano nella directory del progetto.
- Ogni `exec.sh` include prima il genitore con
  `source $1/exec.sh $(dirname $1)`, fino a `spec/exec.sh`, che non include altro.
  Gli script condividono funzioni e variabili: non sono programmi indipendenti.
- `run_all.sh [modalità]` cerca le directory con il marcatore vuoto `final` e
  invoca `run.sh` per ciascuna; la modalità predefinita è `PREFIX`.
  **Semantica richiesta:** `final` identifica una foglia e deve interrompere la
  discesa. **Implementazione corrente:** `find` cerca tutti i marcatori senza
  potare la visita. Non confondere le due cose; vedere `ERRORS_FOUND.md`.
- `SHORT`, `THISLEVEL` e `LEVEL1`, `LEVEL2`, ecc. definiscono l'alberatura breve.
  `DF` significa Domenicale e Festivo; `FETF` significa Feriale Tempi Forti.
  In DF il secondo livello è A/B/C e il terzo è il tempo; in FETF il tempo è
  già al secondo livello. Non assumere profondità identica in tutti i rami.
- `FETO` significa Feriale Tempo Ordinario: `ANNO_DISPARI` usa `D` e
  `ANNO_PARI` usa `P` al secondo livello; `SETTIMANA_01`-`SETTIMANA_34`
  usano `01`-`34` al terzo. Ogni
  settimana è una foglia con `final`, codici `1`-`6` e descrizioni `Lunedi`,
  `Martedi`, ecc. Esempio: `FETO/D/03/FETO-D-03-4-Giovedi.pdf`.
- Tempi: `AVV`, `NAT`, `TQ`, `TRI`, `TP`, `TO`, `SDSTO`, `DPDS`.
  `TRI` è il Triduo pasquale, **non** la Trinità, che è `SDSTO/1`.
- Il lezionario `CELEBRAZIONI_DEI_SANTI` usa `SANTI`. Sotto `PROPRIO` (`PRO`)
  sono foglie i dodici mesi (`01`-`12`); il codice è il solo giorno, con
  suffissi `a`/`b` per vigilia/giorno. `CI` è il Cuore Immacolato, mobile,
  conservato in maggio nella posizione del volume. Il 2 novembre è un unico
  estratto con i tre schemi: la fisica 593 è condivisa dal primo e dal secondo.
  Le pagine con soli rimandi sono riportate come commenti, senza PDF.
- Sotto `SANTI/COM` sono foglie Dedicazione della Chiesa (`DED`), Beata Vergine
  Maria (`BVM`), Martiri (`MAR`), Pastori (`PAS`), Dottori (`DOT`), Vergini
  (`VER`), Santi e Sante (`SS`). Nomi finali `PLFTP-01`, `PLNTP-01`, `SEC-01`,
  `VAN-01`, con il numero originale del volume; nessun riferimento biblico
  nel nome. Salmo e canto restano con la lettura. La firma Bash resta uguale:
  `extract <pagine> PLFTP 01` produce `PLFTP-01.pdf` (più eventuale PREFIX).
- I livelli superiori impostano `MASTER_PDF_URL`, `MASTER_PDF_MD5` e chiamano
  `download_master_pdf`. La copia di lavoro è `<MD5>.pdf`; il checksum vincola
  le specifiche a un PDF preciso. Nell'anno A il livello superiore estrae anche
  `OLM`: le estrazioni non sono necessariamente limitate alle foglie.
- Firma effettiva: `extract <pagine...> <codice> <descrizione>`. Gli ultimi due
  argomenti formano `<codice>-<descrizione>.pdf`. I precedenti sono le specifiche
  di pagine, tradotte da `extract` prima di passare a `pdftk cat`.
- `DELTA` è la differenza fra posizione fisica nel PDF e numerazione stampata;
  viene sommato a ogni numero della specifica. Per saltare una figura indicare
  intervalli disgiunti e riallineare `DELTA` per le estrazioni successive.
  Le pagine non essenziali sono escluse manualmente, non riconosciute dal software.
  Usare aritmetica esplicita, per esempio `DELTA=$((DELTA + 1))`: su una variabile
  Bash normale `DELTA+=1` concatena una stringa.
- `N` è ancora incrementato, ma il padding calcolato non viene usato nel nome.
  I codici (come `01`, `6A`, `0624b`) sono scritti nelle chiamate `extract`.
- `PREFIX` ripete la gerarchia nel basename; `NOPREFIX` la omette; `BOTH` crea
  entrambe le forme. Esempio: `DF/A/TO/DF-A-TO-11-XI.pdf` e
  `DF/A/TO/11-XI.pdf`. Non normalizzare automaticamente maiuscole, zeri o suffissi.
- `extract` interrompe tutto (`abort 5`) se `THISLEVEL`, un `LEVELn`, `DELTA`,
  le pagine, il codice o la descrizione mancano o non sono validi: non deve mai
  produrre file fuori dalla gerarchia (es. `output//-01-I.pdf`). `pdftk` scrive su un
  file temporaneo rinominato solo in caso di successo.
- Un PDF di destinazione già esistente viene saltato. Correggere `exec.sh` non
  aggiorna gli estratti già generati: pianificare una rigenerazione mirata quando
  richiesta, senza cancellare indiscriminatamente `output/`.

Dipendenze effettive dell'estrazione: Bash, curl, pdftk, Perl, sed e utilità
Unix (`md5sum`, `find`, `xargs`, `seq`, ecc.). La documentazione storica nel README
contiene descrizioni superate: confrontarle sempre con il codice.
`find_path.sh` elenca URL degli estratti presenti; `wav2mp3.sh` è un ausiliario
audio con ffmpeg/id3 e può eliminare MP3 di destinazione. Non serve al generatore.

## Assistente per le specifiche (genera_spec.py)

- Codice in `spec_helper/`: `pages.py` (pdftotext, numero stampato, tipo di
  pagina, titolo), `plan.py` (sezioni, celebrazioni, DELTA, righe `extract`),
  `naming.py` (codici/descrizioni), `chain.py` (lettura statica della catena di
  `exec.sh`), `verify.py` (controllo dei PDF estratti), `cli.py`.
- Comandi: `analizza`, `proponi`, `verifica`. Per un agente: `proponi --json
  --stdout`, poi `--correggi/--salta/--unisci/--cumulativo` indicizzati per
  pagina fisica d'inizio, scrittura senza `--stdout`, infine `verifica --json`.
  Non usare `--sovrascrivi` su specifiche scritte a mano senza richiesta.
- `DELTA` è emesso come `DELTA=$((fisica-stampata))` sulla prima pagina di
  ogni estratto quando cambia; dopo una figura interna gli intervalli restano
  nello stesso DELTA e il commento riporta le pagine stampate/fisiche reali.
- Euristiche verificate sui quattro PDF iniziali (DF A/B/C, Feriale): inizio =
  pagina con piede numerato e almeno due righe maiuscole prima di un'etichetta
  di lettura; pagina di avvertenze = «celebrazione» senza alcuna etichetta di
  lettura, non estratta. Rigenerando le cartelle esistenti, 197 estratti su 216
  coincidono pagina per pagina; le differenze sono cumulativi voluti o errori
  reali delle specifiche (registro, punto 19). Un nuovo PDF con layout diverso
  richiede di ricontrollare queste euristiche con `analizza`.
- Verificato anche il Feriale Tempo Ordinario anno dispari, PDF MD5
  `a01a8ac1bef0278a63ddbef6d927b47c`: 204 celebrazioni in 34 settimane.
  Le 12 figure hanno solo l'intestazione «Pagina 1», senza piede: il parser le
  classifica `BIANCA` e le omette correttamente. Gli avvisi di sfasatura dopo
  queste figure sono spiegati dall'intestazione; non correggere le pagine
  delle letture per farle coincidere con quella numerazione. L'indice ha tre
  refusi confermati (vedere `ERRORS_FOUND.md`, punto 21).
- Feriale Tempo Ordinario anno pari: PDF MD5
  `818fc8589b2dae6a2ed68181dda3ca36`, 204 celebrazioni in 34 settimane;
  tutti gli inizi coincidono con l'indice. Anche questo volume contiene 12
  figure con intestazione «Pagina 1», classificate `BIANCA` e omesse
  correttamente. Le pagine fisiche delle figure sono 43, 128, 169, 232, 306,
  451, 568, 645, 650, 689, 776, 781; sono state tutte controllate visivamente.
- I nomi proposti vanno confermati: provengono dal modello dell'altro anno,
  da `lectionary.py` o dal titolo. `genera_wa.py` trova i PDF per codice.
- `spec_helper/saints.py` è l'adapter del PDF Santi MD5
  `1efbb12fbc96c54645cc707468db6b9c` (1132 pagine). `proponi` e `confronta`
  lo selezionano automaticamente per le sue foglie: riconosce date e nomi
  misti nel Proprio e le letture numerate, anche «per i missionari», nei Comuni.
  Nomi e segmentazione derivano dalle convenzioni concordate e dal volume;
  questo adapter non accetta `--correggi/--salta/--unisci/--cumulativo`.
  Gli intervalli e gli SHORT delle foglie restano in `assisted/decisioni.json`.
  Le 28 figure hanno l'intestazione «Pagina 1» e sono classificate `BIANCA`.
  `verifica` riconosce i nomi dei Comuni e controlla la singola lettura con
  salmo/canto, numero e conclusione: non richiede una Messa completa.
- `confronta` crea `assisted/` (vedere README): `assisted/decisioni.json` è
  l'unica parte versionata e l'unica fonte delle scelte manuali dell'albero
  assistito; `assisted/spec`, `assisted/output`, `assisted/attuale` e
  `rapporto.json` sono rigenerati e ignorati da Git. Non correggere a mano
  `assisted/spec`. `assisted/` non sostituisce `spec/`: le correzioni passano in
  `spec/` una per volta, su richiesta, perché i nomi di `output/` sono pubblici.
  La cache degli estratti è `assisted/<albero>/.firme.json`.
- `verifica` imposta `EXTRACT_OUTROOT` (supportato da `run.sh`, default
  `output`) su una cartella temporanea: non tocca `output/`.

## Generatore WhatsApp

- Entrypoint: `genera_wa.py`. Python >= 3.10 e BeautifulSoup da `requirements.txt`.
- CLI: `--date AAAA-MM-GG [AAAA-MM-GG ...]` (anche ripetibile), oppure
  `--next-sundays X` oppure `--next-days N`. `--base-date` accetta una data,
  `today` (default) o `next-sunday`; quest'ultimo seleziona direttamente la
  prossima domenica. Una data ISO o `today` è la base esclusa dalle opzioni
  next. `--base-date` non è valida con `--date` quando non è `today`.
  `--choose AAAA-MM-GG=N` seleziona, con indice da 1, uno dei blocchi liturgici
  completi pubblicati dalla CEI; accetta più valori e può essere ripetuta.
  `--output` ha default `<progetto>/wa-msg`; `--pdf-root` ha default
  `<progetto>/output`. I percorsi espliciti relativi sono relativi alla cwd.
- `wa_messages/fetch.py` gestisce HTTP e redirect. `bzimage.it` uniforma URL di
  siti diversi; analizzare la risposta finale CEI, non la pagina di redirect.
  La destinazione verificata è `www.chiesacattolica.it/liturgia-del-giorno/`
  con parametro `data-liturgia=AAAAMMGG`. Nei messaggi conservare gli URL brevi
  CEI, Vangelodelgiorno e LaChiesa degli esempi.
- **Isolare il parser:** `wa_messages/cei.py` riceve HTML e produce
  `Celebration`, definita in `models.py`. Non deve fare rete, cercare PDF o
  formattare messaggi. L'HTML può cambiare: aggiornare adapter e test insieme.
  Una nuova fonte richiede un proprio adapter con lo stesso contratto.
- CEI è la fonte scelta per titolo, data, colore e collette. La data del corpo
  deve coincidere con quella richiesta. Intestazione globale e URL canonical
  possono riferirsi a un altro giorno: non usarli come dati della celebrazione.
  Non ripiegare silenziosamente su un altro sito o su una data diversa.
- Se CEI presenta più liturgie, senza `--choose` generarle tutte in file con
  suffisso `_1`, `_2`, ecc. La scelta deve delimitare l'intero blocco (titolo,
  colore, sezioni) fino al titolo successivo, senza mescolare dati. Con
  `--choose` generare solo il file senza suffisso. `--choose` non abilita vigilia,
  notte, aurora, ferie o mapping PDF altrimenti non supportati: segnalarli.
- La preghiera è la **colletta**; scegliere la seconda quando disponibile,
  anche se il sito ne presenta tre. Non includere rubriche o altre preghiere;
  conservare il testo della fonte e la sua conclusione, senza inventare formule.
- `wa_messages/lectionary.py` associa il titolo CEI a tempo e codice dell'estratto.
  Per il ciclo usa l'anno A/B/C del titolo; se assente lo calcola tenendo conto
  del cambio alla prima domenica di Avvento. La celebrazione del giorno viene
  dalla CEI: non ricostruire autonomamente tutte le precedenze del calendario.
- Cercare i PDF esistenti secondo la gerarchia DF, senza eseguire o interpretare
  le specifiche Bash. Preferire PREFIX se esiste anche la stessa copia NOPREFIX.
  Se un codice corrisponde a più descrizioni distinte, segnalare l'ambiguità.
  Non scegliere un altro ciclo né una vigilia per compensare un PDF mancante.
- Dopo il controllo locale, verificare anche l'URL pubblico `bzimage.it/lect/`
  prima di scrivere. Usare HEAD e ripiegare su un GET limitato al primo byte se
  HEAD non è supportato. Un errore web deve produrre una bozza per il solo file.
- Il riferimento `[DF,A,TO,11]` usa il codice del file, mentre il titolo può
  contenere `XI`. Etichetta e link provengono dallo stesso `PdfReference`.
- `wa_messages/message.py` conserva lo stile degli esempi. Il promemoria della
  sequenza è presente a Pasqua e Pentecoste; non estenderlo indistintamente a
  tutte le celebrazioni che presentano una sequenza. Racchiudere il titolo dopo
  `➕` fra `*` per il grassetto WhatsApp e la colletta dopo `🙏` fra `_` per il
  corsivo; entrambi devono restare su una sola riga perché la formattazione sia
  continua. Il footer deve essere sempre:

  ```text
  ℹ️Maggiori info:
  https://www.bzimage.it/4W
  ```

- `cli.py` isola ogni celebrazione e scrive atomicamente i file. Il riepilogo
  distingue `OK`, `BOZZA` ed `ERRORE`. Restituire 1 se compare una bozza o un
  errore; 0 soltanto quando riescono tutte.
- PDF locale/pubblico, mapping, colore o colletta mancanti sono recuperabili:
  scrivere la bozza con banner iniziale e avviso nel punto interessato. Rete,
  data discordante o HTML non separabile sono errori senza file.
  Il supporto riguarda domeniche e feste DF riconosciute, non tutti i feriali.

## Verifiche e passaggio di consegne

Eseguire `python3 -m unittest discover -s tests -v` dopo modifiche funzionali.
Per modifiche a `spec_helper/` confrontare anche, sui PDF reali, le proposte con
le cartelle esistenti e rieseguire `verifica` sulle foglie con `final`.
I test offline usano HTML rappresentativo con preghiere inventate e file
temporanei: non dipendono dalla rete o dai PDF personali. Per modifiche al parser
controllare anche poche pagine CEI reali, con una/due/tre collette, e il caso
«Nessun Contenuto Trovato». Tenere gli HTML scaricati fuori dal repository.

Per modifiche agli script Bash eseguire almeno `bash -n` sui file toccati.
Per nuove specifiche o correzioni alle pagine occorre verificare il PDF originale
e l'estratto; non dedurre una paginazione soltanto dai nomi delle celebrazioni.

`ERRORS_FOUND.md` è un registro scritto e mantenuto dagli agenti/persone, con
spiegazioni e righe per correzioni manuali. **Lo script non lo legge né lo
arricchisce.** In questa attività le correzioni agli `exec.sh` sono state richieste
solo come segnalazioni; non applicarle automaticamente. Separare anomalie certe
da sospetti da verificare sulle pagine originali.

Aggiornare `HANDOFF.md` con stato, scelte, verifiche e limiti rilevanti quando
si conclude un intervento. Aggiornare questo file se cambiano le convenzioni.

