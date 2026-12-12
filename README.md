# repository estratti lezionari

Nell'ambito della liturgia cattolica sono presenti online diversi PDF per i lezionari usati nelle proclamazioni luturgiche. 
Questo progetto mira a:

- individuare un o più versioni utili di questi lezionari, disponibili online pubblicamente
- estrarre da ciascuno di essi le letture di ciascuna liturgia in modo mirato
- razionalizzare in una struttura appropriata di directory i file da rendere disponibili singolarmente secondo i critieri di partizionamento tipici della liturgia (tipo di lezionari, ciclo annuale, tempo liturgico ...)

# posso vedere un risultato concreto ?

Si, per vedere un possibile risultato dell'elaborazione di questo programma puoi visitare la url: https://www.bzimage.it/lect e navitare la directory (parziale) più recentemente generata da questo programma.

# cosa NON pubblichiamo

Probabilmente non verrebbe violato il copyright se questo progetto pubblicasse i singoli PDF così segnmentati. Tuttavia per ragioni di opportunità e semplicità ed evitare eventuali contestazioni, e in attesa di una maggiore chiarezza, in questo repository *non* verranno pubblicati i PDF, né quelli originari né quelli 'segmentati', ma solo le procedure per generarli.

# cosa si può fare con questo programma

- scaricare i file PDF direttamente dagli URL pubblici
- definire quali pagine estrarre esattamente oppure seguire le specifiche già fornine nel repository
- lanciare il programma di partizionamento generando i file PDF singoli per ogni elemento della directory di specifica oppure dalla proprie spefifiche

# requisiti

- distribuzione linux recente
- comandi:
  * bash
  * curl
  * pdftk

# struttura della directory di specifica 'spec'

nella directory ```spec``` è indicaa un'alberatura di directory che riproduce fedelmente la gerarchia dei lezionari.
a ogni livello è presente uno script ```exec.sh``` che viene automaticamente eseguito mediante comando ```source``` di bash quando si indica la rispettiva directory.
ciasuno di questi file include a sua volta (sempre tramite source) anche il file ```exec.sh``` di livello superiore (directory padre) e così via fino alla directory immediatamente sottostante ```spec```.
in questo modo ciascun livello inferiore eseguirà automaticamente i livelli superiori per prima cosa.

# directory 'finali'

la prsenza di un file vuoto di nome 'final' delle directory di specifica segnala che la directory è appunto consideraa come finale in modo che possa essere eseguita dallo script ```run_all.sh``` il quale invocherà il comando ```run.sh``` per tutte queste directory, di livello 'più profondo'.

# come generare gli estratti

mediante il comando ```run.sh``` può essere 'eseguita' una qualunque directory in spec, ad esempio:

```bash run.sh spec/DOMENICALE_E_FESTIVO/ANNO_A/TEMPO_DI_NATALE/ BOTH 2> /dev/null```

eseguirà lo script ```exec.sh``` dentro ```spec/DOMENICALE_E_FESTIVO/ANNO_A/TEMPO_DI_NATALE/```

per eseguire tutte i livello finali dare semplicemente il comando:

```bash run_all.sh```

gli output sono generati nella cartella ```output```. Questa non fa parte del repository e rimane a disposizione dell'utente.

## Testi esegetici WhatsApp in `eseg/`

Le [informazioni per i lettori e i criteri di generazione](eseg/CRITERI_DI_GENERAZIONE.md)
descrivono origine, limiti e modalità di redazione delle note, anche con
ausilio di intelligenza artificiale. Il documento accompagna le note nella
radice dell'alberatura esegetica pubblicata via FTP.

Ogni estrazione riuscita prepara anche un file testuale `.wa` nella directory
`eseg/`, destinata a essere versionata insieme ai suoi contenuti. La gerarchia
è quella breve dei PDF; il nome contiene sempre il prefisso completo:

```text
output/DF/A/TO/DF-A-TO-11-XI.pdf
eseg/DF/A/TO/DF-A-TO-11-XI.wa
```

`run.sh` crea le directory necessarie e usa `touch` solo per i file mancanti.
I file esistenti conservano contenuto e timestamp: altri processi arricchiranno
il testo di informazione esegetica in formato WhatsApp.
Il `.wa` mancante viene creato anche quando il PDF è già presente e saltato;
se l'estrazione PDF fallisce, il relativo `.wa` non viene creato.

Con `PREFIX`, `NOPREFIX` e `BOTH` viene sempre creato un solo `.wa` con prefisso.
`eseg/` resta nella radice del progetto, indipendentemente dalla directory di
lancio e da `EXTRACT_OUTROOT`. Questo vale anche quando `run.sh` è invocato
da `run_all.sh` o dall'assistente Python (`verifica` e `confronta`).

## Directory di input e output

Gli estrattori Bash accettano due variabili di ambiente:

| Variabile | Default | Uso |
|---|---|---|
| `EXTRACT_SPECROOT` | `spec` | Radice dell'albero di specifiche, con il proprio `exec.sh` e i marcatori `final`. |
| `EXTRACT_OUTROOT` | `output` | Directory dove scrivere gli estratti, conservando la gerarchia breve. |

Se una variabile è assente o vuota viene usato il default. I percorsi possono
essere assoluti; quelli relativi sono risolti dalla directory del progetto,
anche quando gli script vengono lanciati da un'altra directory.
Le variabili configurano l'estrazione Bash; la posizione dei PDF originali
resta la directory del progetto e l'assistente Python continua a lavorare su
`spec/`.

```bash
# Tutte le foglie di un albero alternativo, con output separato.
export EXTRACT_SPECROOT=assisted/spec
export EXTRACT_OUTROOT=assisted/output
bash run_all.sh PREFIX

# Una sola foglia, relativa alla radice configurata.
bash run.sh DOMENICALE_E_FESTIVO/ANNO_A/TEMPO_DI_NATALE PREFIX

# Oppure configura soltanto questa invocazione.
EXTRACT_SPECROOT=spec EXTRACT_OUTROOT=/tmp/estratti bash run_all.sh BOTH

# Ripristina i default per le invocazioni successive.
unset EXTRACT_SPECROOT EXTRACT_OUTROOT
```

`run_all.sh` cerca i marcatori nell'albero indicato da `EXTRACT_SPECROOT`.
`run.sh` mantiene la precedenza di un percorso esplicito esistente (per esempio
`spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_01` o un percorso assoluto);
se l'argomento relativo non indica una directory esistente dalla radice del
progetto, viene cercato sotto `EXTRACT_SPECROOT`.
Una directory di output personalizzata non è automaticamente esclusa da Git.

# comando run
Gli script si posizionano nella directory del progetto e possono essere
lanciati anche da un'altra directory, indicando il percorso dello script.

sintassi del comando run:

```bash run.sh <spec-dir> <prefix-mode>```

* ```<spec-dir>``` è la directory di specifica, può essere a qualunque livello della directory spec. il path è cons
* ```<prefix-mode>``` può valere una di queste stringhe
* * ```PREFIX``` : indica di anteporre un prefisso di categoria sintentica al nome del file generato
  * ```NOPREFIX``` : indica di non antepore alcun prefisso di categoria sintetica al nome del file generato
  * ```BOTH``` : indica di generare entrambi i file, con e senza prefisso sintetico.

il prefisso sintentico contiene la medesima informazione della directory di output ovvero la forma "breve" delle alberature, definita dentro gli script ```exec.sh```

## output

Lo script produce in ```stdout``` i messaggi principali e in ```stderr``` quelli di dettaglio maggiormente verbosi. 
Per diminuire la verbosità dei messaggi semplicemente redirezionare ```stderr``` su ```/dev/null```.

In caso di ```abort()``` il messaggio di errore viene stampato sia su ```stdin``` che ```stdout```.

# requisiti dei file exec.sh

*PRECISAZIONE:* in questo contesto per _directory corrente_ si intende quella dove il file stesso è localizzato, non quella da cui è eseguito lo script ```run.sh```

## priorità al livello superiore

La prima istruzione deve essere:

```source $1/exec.sh $(dirname $1)```

questo fa si che possa essere eseguito prima quello della directory superiore. Fa eccezione il file ```spec/exec.sh``` che è al livello più alto (0) e non ha questa istruzione.

## variabili di ambiente

possono essere definite le seguenti variabili d'ambiente

* *SHORT*
  nome "breve" della directory corrente, tipicamente poche lettere in maiuscolo
* *THISLEVEL*
  numero intero contenente il numero di livello della directory corrente
* *LEVEL<N>*
  possono essere definte diversi nomi LEVEL1 , LEVEL2 .... che è lo stesso valore precedentemente impostato con SHORT
  ogni file ```exec.sh``` definisce quello del proprio livello di directory
* *MASTER_PDF_URL*
  contiene la url completa del documento master da scaricare da internet 
* *MASTER_PDF_MD5* 
  contiene l'MD5SUM (si veda comando md5sum) di 32 caratteri esadecimali per autenticare la correttezza del file stesso.
* *DELTA* , numero intero. Contiene la differenza di numerazione fra il PDF e la numerazione interna del documento. impostando questa variabile è possibile specificare in estrazione dei numeri più sensati e coerenti con la numerazione interna. Questa variabile viene tipicamente impostata più volte: quando sono presenti delle figure (che non sono numerate nei lezionari) è necessario incrementarla del numero di queste pagine presenti nell'estratto per riallineare la numerazione.
* *N* , numero intero. Contiene il valore iniziale della numerazione automatica nei documenti generati (inizio del nome del file). il valore viene 'paddato' a 2 (printf "%02d").

possono essere invocate le seguenti funzioni ```bash``` rese disponibili da ```run.sh```:

* ```download_master_pdf```
  (nessun parametro). se in precedenza sono state definite entrambe MASTER_PDF_URL e MASTER_PDF_MD5 provvede a garantire che il file master sia disponbile e sia coerente con la firma del MD5SUM dichiarata in MASTER_PDF_MD5.
* ```extract <spec1> [ <spec2> ... ] <name>```
  effettua l'estrazione delle pagine date in specifica e assegna il nome indicto in <name>: questo andrà a costituire la parte finale nel nome del file generato. Le specifiche sono le stesse del comando ```cat``` di ```pdftk```. 

# un esempio

focalizziamo l'attenzione sul lezionario 'Domenicale e Festivo' , volume dell' Anno A, Tempo di Natale.
la directory di spec si chiamerà:

```spec/DOMENICALE_E_FESTIVO/ANNO_A/TEMPO_DI_NATALE/```

e gli script ```exec.sh``` interessati sono:

## spec/DOMENICALE_E_FESTIVO/exec.sh
contiene semplicemente il nome breve di questo livello DF che sta appunto per 'Domenica e Festivo' e il LIVELLO1 pari a questo valore:
```
source $1/exec.sh $(dirname $1)
SHORT=DF
THISLEVEL=1
LEVEL1=$SHORT
```
## spec/DOMENICALE_E_FESTIVO/ANNO_A/exec.sh
a questo livello definiamo il nome breve "A" per "ANNO A" e le informazioni sul file master da scaricare, poi invochiamo lo scariamento con ```download_master_pdf```:

```
source $1/exec.sh $(dirname $1)

SHORT=A
THISLEVEL=2
LEVEL2=$SHORT

MASTER_PDF_URL="https://liturgico.chiesacattolica.it/wp-content/uploads/sites/8/2018/05/17/Lezionario_Do_Fest_Anno_A_light.pdf"
MASTER_PDF_MD5=a3926bb6eaa492440da1cecf7bdaee39

download_master_pdf
```

## spec/DOMENICALE_E_FESTIVO/ANNO_A/TEMPO_DI_NATALE/exec.sh

definiamo il livello 3 e diamo il nome breve "NAT" che sta per "Tempo di Natale". Impostiamo il valore iniziale N=1 (verrà poi incrementato automaticamente). Imposto il valore ```DELTA=4 ``` in quanto osservo che questo PDF ha una diffenza inziale di 4 numeri.

Poi invoco le prime estrazioni: le pagine di riferimento indicate con ```extract``` non sono quelle del PDF, ma quelle mostrate nella pagine interne. Quando una pagina contiene disallineamenti (esempio figure non numerate) bisogna incrementare DELTA del valore corrispettivo in modo da poter ricominciare con il comando ```extract``` successivo la numerazione allineata.

```
source $1/exec.sh $(dirname $1)
  
SHORT=NAT
THISLEVEL=3
LEVEL3=$SHORT
N=1
  
# imposto la differenza di numerazone iniziale fra quella "vera" del PDF
# e quella mostata dalla prima pagina che voglio estrarre:
DELTA=4
  
extract 83-89 NATALE_DEL_SIGNORE_Alla_Messa_vespertina_della_vigilia
extract 90-94 NATALE_DEL_SIGNORE_Alla_Messa_della_notte
extract 95-96 98-99 NATALE_DEL_SIGNORE_Alla_Messa_dell_aurora
  
# la precedente estrazione conteneva una pagina di figure non numerata,
# aggiugiamo quindi 1 e riallineando così il delta per le prossime estrazioni:
DELTA=$(($DELTA+1))
  
extract 99-105 NATALE_DEL_SIGNORE_Alla_Messa_del_giorno
extract 106-110 SANTA_FAMIGLIA_DI_GESU_MARIA_E_GIUSEPPE
extract 111-112 114-115 SOLENNITA_DI_MARIA_SANTISSIMA_MADRE_DI_DIO
.....
```

## Come darci una mano

Se conosci il sistema linux, contattaci, puoi collaborare attivamente a sviluppare questo progetto. 

Se *non conosci* linux o non ne hai dimestichezza puoi contribuire mediante un lavoro manuale che ci è necessario per calcolare la giusta impaginazione delle specifiche, sarà necessario qualche solo quale operaiozne di visualizzazione del PDF, con le opportune istruzioni. Contattaci !
  



# Assistente per le specifiche (genera_spec.py)

`genera_spec.py` aiuta a scrivere l'`exec.sh` di una cartella di `spec/` leggendo
il PDF del lezionario. Richiede Python >= 3.10 e `pdftotext` (poppler-utils);
`verifica` richiede anche ciò che serve a `run.sh` (pdftk, ecc.).

La numerazione stampata non coincide con quella fisica del PDF: ci sono pagine
introduttive e, fra le celebrazioni, figure artistiche con una pagina bianca,
non numerate nel lezionario ma presenti nel PDF. Il programma ricava per ogni
pagina fisica il numero stampato (piede o intestazione «Pagina N»), riconosce
figure e bianche (nessun testo), pagine di sezione e inizio di ogni celebrazione
(titolo maiuscolo su almeno due righe), e calcola `DELTA = fisica - stampata`.

```bash
# Tabella fisica/stampata/DELTA/tipo, per controllare a vista una zona del PDF.
python3 genera_spec.py analizza 77a22eec2d03b55693d79991e1e1d017.pdf --stampate 9-40

# Propone l'exec.sh della cartella; chiede conferma per ogni celebrazione.
python3 genera_spec.py proponi spec/DOMENICALE_E_FESTIVO/ANNO_B/TEMPO_DI_NATALE

# Esegue il vero run.sh in una cartella temporanea e controlla i PDF prodotti.
python3 genera_spec.py verifica spec/DOMENICALE_E_FESTIVO/ANNO_B/TEMPO_DI_NATALE
```

`proponi`:

- usa il PDF `<MD5>.pdf` indicato dagli `exec.sh` superiori (o `--pdf`, che deve
  avere lo stesso MD5) e controlla che la catena di `source` sia integra;
- prende l'intervallo dalla pagina di sezione con il nome della cartella
  (`TEMPO_DI_NATALE` → «TEMPO DI NATALE»), oppure da `--sezione`, `--stampate`
  o `--fisiche`;
- propone codice e descrizione prendendoli dalla stessa cartella di un altro anno
  (o da `--modello`), poi dalle regole di `wa_messages/lectionary.py`, infine
  dal titolo; i nomi sono pubblici, quindi controllarli;
- in modo interattivo: Invio accetta, `c`/`d` cambiano codice/descrizione,
  `s` salta, `u` unisce con la successiva, `+` aggiunge un cumulativo (come
  `0624` accanto a `0624a`/`0624b`), `q` annulla;
- scrive `exec.sh` e il marcatore `final`; non sovrascrive un `exec.sh` esistente
  senza `--sovrascrivi` (copia in `exec.sh~`); `--stdout` stampa soltanto.

`verifica` segnala, per ogni PDF: pagine non numerate (figure), bianche o di
sezione, salti nella numerazione, prima pagina che non apre una celebrazione,
inizio di altre celebrazioni, assenza delle letture o del Vangelo, Vangelo non
concluso da «Parola del Signore». Con `--file` controlla PDF già estratti.

Uso non interattivo (script, agenti): `--json` stampa un risultato JSON su stdout
e i messaggi su stderr. Le correzioni si indicano con la pagina fisica d'inizio
della celebrazione, riportata nella proposta (`fisica_inizio`):

```bash
python3 genera_spec.py proponi spec/.../DAL_PROPRIO_DEI_SANTI --json --stdout \
    --cumulativo 485=0624:24_GIU_NATIVITA_DI_SAN_GIOVANNI_BATTISTA \
    --correggi 523=1101:1_NOV_Tutti_i_Santi --salta 531 --unisci 541
python3 genera_spec.py verifica spec/.../DAL_PROPRIO_DEI_SANTI --json
```

Codici di uscita: 0 riuscito, 1 avvisi/errori negli estratti o file non scritto,
2 uso errato (cartella, PDF, intervallo, pagina d'inizio inesistente).

## Lezionario per le celebrazioni dei Santi

`spec/CELEBRAZIONI_DEI_SANTI/` usa il PDF ufficiale CEI vincolato all'MD5
`1efbb12fbc96c54645cc707468db6b9c`. Le foglie sono i dodici mesi del Proprio
e le sette categorie dei Comuni. `genera_spec.py proponi` riconosce questo
volume tramite l'adapter `spec_helper/saints.py`, usato anche da `confronta`.

| Ramo | Organizzazione e nomi |
|---|---|
| `SANTI/PRO/01`–`12` | Un PDF per celebrazione con letture, codice del giorno `02`, oppure `24a`/`24b` per vigilia/giorno, seguito dal nome. |
| `SANTI/COM/DED`, `BVM`, `MAR`, `PAS`, `DOT`, `VER`, `SS` | Un PDF per lettura numerata: `PLFTP-01`, `PLNTP-01`, `SEC-01`, `VAN-01`. |

`PLFTP` e `PLNTP` indicano le prime letture fuori del tempo pasquale e nel
tempo pasquale; `SEC` le seconde letture e `VAN` i Vangeli. Si conserva il
numero del volume; salmo e canto associati restano nello stesso estratto.
Esempi: `SANTI/COM/MAR/SANTI-COM-MAR-VAN-01.pdf` in PREFIX e
`SANTI/COM/MAR/VAN-01.pdf` in NOPREFIX. Non si aggiungono riferimenti biblici
ai nomi dei Comuni.

Le pagine del Proprio con soli rimandi ai Comuni sono documentate negli
`exec.sh` senza creare PDF. Il Cuore Immacolato, mobile, ha codice `CI` ed è
collocato in maggio come nel volume. Il 2 novembre conserva insieme i tre
schemi, che condividono una pagina fisica. L'adapter produce automaticamente
nomi e divisioni concordate e non usa i comandi interattivi di correzione.
`verifica` applica ai Comuni i controlli di lettura singola, numero e chiusura;
agli altri rami conserva i controlli della celebrazione completa.

```bash
python3 genera_spec.py proponi spec/CELEBRAZIONI_DEI_SANTI/PROPRIO/GENNAIO --stdout --json
python3 genera_spec.py verifica spec/CELEBRAZIONI_DEI_SANTI/COMUNI/MARTIRI --json
```

## Albero assistito: genera_spec.py confronta

`confronta` rigenera dal PDF un albero alternativo e lo confronta con quello
attuale, senza toccare `spec/` né `output/`:

| Percorso | Contenuto | Git |
|---|---|---|
| `assisted/decisioni.json` | scelte non deducibili dal PDF (cumulativi, rinomine, salti, intervalli) | versionato |
| `assisted/spec/` | `exec.sh` proposti; livelli superiori copiati da `spec/` | ignorato |
| `assisted/output/` | estratti di `run.sh` su `assisted/spec/` | ignorato |
| `assisted/attuale/` | estratti di `run.sh` sull'attuale `spec/` | ignorato |
| `assisted/rapporto.json` | rapporto dell'ultima esecuzione | ignorato |

Le foglie sono le cartelle di `spec/` con `final`, le cartelle foglia vuote e le
sezioni del PDF ancora senza cartella (anteprima, per esempio
`ANNO_B/TEMPO_ORDINARIO`). Non modificare a mano `assisted/spec`: viene ricreato
a ogni esecuzione. Le scelte vanno in `decisioni.json`:

```json
{
  "cartelle_escluse": [],
  "cartelle": {
    "DOMENICALE_E_FESTIVO/ANNO_C/DAL_PROPRIO_DEI_SANTI": {
      "nota": "Cumulativi vigilia + giorno.",
      "cumulativo": ["497=0624:24_GIU_NATIVITA_DI_SAN_GIOVANNI_BATTISTA"],
      "correggi": [], "salta": [], "unisci": []
    }
  }
}
```

I numeri sono le pagine fisiche d'inizio delle celebrazioni, come in `proponi`.
Il rapporto contiene tre parti:

1. `output/` rispetto a quanto produce oggi `spec/`: estratti obsoleti (generati
   prima di una correzione e mai rigenerati) o non più prodotti;
2. `spec/` attuale rispetto ad `assisted/`: `diverso`, `rinominato` (stesso
   contenuto, nome diverso), solo da una parte, anteprime delle cartelle nuove;
3. `verifica` sugli estratti di `assisted/output`.

Il confronto è sul testo pagina per pagina, non sui byte (pdftk non produce
file identici). Per default codici e descrizioni vengono da `spec/`, quindi il
confronto riguarda le pagine; `--senza-modello` misura anche i nomi proposti.

```bash
python3 genera_spec.py confronta                    # tutto; esito 0 solo se nessuna differenza
python3 genera_spec.py confronta --solo spec/DOMENICALE_E_FESTIVO/ANNO_B/TEMPO_DI_NATALE
python3 genera_spec.py confronta --json             # per un agente
```

La prima esecuzione completa richiede circa 10 minuti (pdftk-java). Le
successive riusano gli estratti delle foglie il cui `exec.sh` non è cambiato
(i commenti non contano); se cambiano `run.sh` o i livelli superiori si rigenera
tutto. `--da-capo` ignora la cache; `--senza-attuale` salta la parte 1;
`--paralleli N` limita le esecuzioni contemporanee di `run.sh`.

# Generare messaggi WhatsApp

`genera_wa.py` prepara un file UTF-8 `WA-AAAA-MM-GG.txt` per ciascuna data,
con lo stile degli esempi in `examples/`. L'invocazione è manuale: il programma
non invia messaggi e non pianifica esecuzioni.

## Installazione

Servono Python 3.10 o successivo, i dati di fuso orario Europe/Rome normalmente
presenti su Linux e BeautifulSoup 4. Dalla directory del progetto:

```bash
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
```

Nei comandi seguenti usare `.venv/bin/python` al posto di `python3` se si è
installata la dipendenza nell'ambiente virtuale.

## Comandi

```bash
# Una data o una lista di date; --date può anche essere ripetuto.
python3 genera_wa.py --date 2026-05-31
python3 genera_wa.py --date 2026-05-17 2026-05-24 2026-05-31 2026-06-14

# Le prossime tre domeniche; se oggi è domenica, si parte dalla successiva.
python3 genera_wa.py --next-sundays 3

# I prossimi sette giorni, esclusa la data base.
python3 genera_wa.py --next-days 7

# Le prossime tre domeniche calcolate da una data base esplicita.
python3 genera_wa.py --next-sundays 3 --base-date 2026-09-20

# La prossima domenica e quella seguente.
python3 genera_wa.py --next-sundays 2 --base-date next-sunday

# Scegliere la seconda liturgia CEI per una data che ne presenta più di una.
python3 genera_wa.py --base-date 2026-06-14 --next-sundays 10 --choose 2026-06-28=2

# Più scelte nello stesso comando.
python3 genera_wa.py --date 2026-06-28 2026-12-25 --choose 2026-06-28=2 2026-12-25=3

# Directory di destinazione personalizzata.
python3 genera_wa.py --next-sundays 1 --output messaggi/

# Eventuale directory alternativa dei PDF già estratti.
python3 genera_wa.py --date 2026-05-31 --pdf-root /percorso/output

python3 genera_wa.py --help
```

Il default è `wa-msg/` nella directory del progetto. Anche il default dei PDF,
`output/`, è relativo al progetto, indipendentemente dalla directory di lancio.
I percorsi relativi passati esplicitamente con `--output` o `--pdf-root` sono
invece relativi alla directory di lancio. I duplicati nella lista delle date
vengono eliminati conservandone l'ordine. Non c'è un'opzione `--year`.

`--next-sundays X` genera le prossime X domeniche; `--next-days N` genera i
prossimi N giorni di calendario. Entrambe escludono la data base. `--base-date`
accetta una data ISO, `today` (default, fuso Europe/Rome) oppure `next-sunday`.
Quest'ultimo valore identifica direttamente la prossima domenica, quindi
`--next-sundays 1 --base-date next-sunday` genera quella domenica. `--base-date`
non è valida insieme a `--date` quando contiene una data o `next-sunday`.

Quando la pagina CEI contiene più liturgie complete, `--choose AAAA-MM-GG=N`
seleziona la numero N, contando da 1 nell'ordine mostrato dalla pagina. L'opzione
accetta più valori e può essere ripetuta. Ogni data scelta deve appartenere alle
date elaborate e non può comparire due volte. Senza `--choose`, vengono generate
tutte le liturgie in file numerati, per esempio `WA-2026-06-28_1.txt` e
`WA-2026-06-28_2.txt`. Un eventuale vecchio file senza suffisso non viene
cancellato e viene segnalato a terminale. Con `--choose` si genera soltanto il
file senza suffisso della liturgia selezionata.

La scelta separa correttamente titolo, colore e colletta, ma non rende supportato
un tipo di Messa che il catalogo non sa associare a un PDF. Vigilia, notte,
aurora, ferie, formulari alternativi e altre celebrazioni non riconosciute
continuano quindi a essere segnalati come anomalie da gestire manualmente.
Collette introdotte da «Oppure», forme brevi, letture e antifone alternative
sono parti interne della stessa liturgia e non ricevono un numero `--choose`.

## Fonte e regole del messaggio

Il programma segue il redirect `https://www.bzimage.it/cei/AAAA-MM-GG` e legge
**la pagina finale CEI**. Questa è la fonte scelta per data, celebrazione,
colore e colletta. Per esempio, il 31/05/2026 il redirect raggiunge
[la liturgia CEI del giorno](https://www.chiesacattolica.it/liturgia-del-giorno/?data-liturgia=20260531).
La data nel corpo della pagina viene verificata: una risposta HTTP riuscita
non basta a garantire che sia stata restituita la liturgia richiesta.

La preghiera è sempre la colletta: la seconda quando disponibile, altrimenti
l'unica presente. Se le collette sono tre, viene comunque scelta la seconda.
Rubriche e altre preghiere vengono escluse; si conserva la conclusione fornita
dalla CEI, senza aggiungere puntini o formule assenti nella fonte.
Il titolo dopo `➕` è racchiuso fra asterischi per il grassetto WhatsApp; la
colletta dopo `🙏` è racchiusa fra underscore per il corsivo. Entrambi sono
normalizzati su una sola riga, così la formattazione resta continua.

Il titolo CEI determina la celebrazione da associare al PDF, comprese le feste
che sostituiscono una domenica. Per A/B/C si usa l'indicazione nel titolo; quando
manca, si calcola il ciclo tenendo conto del cambio alla prima domenica di
Avvento. Non si ricostruiscono autonomamente tutte le precedenze del calendario.

Nei messaggi rimangono i tre collegamenti uniformi CEI, Vangelodelgiorno e
LaChiesa. Questi ultimi due non sono fonti alternative automatiche del parser.
A Pasqua e Pentecoste è aggiunto il promemoria della sequenza. Il footer è fisso:

```text
ℹ️Maggiori info:
https://www.bzimage.it/4W
```

## PDF e gestione degli errori

Il programma **non esegue `run.sh`, non scarica lezionari e non legge `spec/`**:
i PDF necessari devono essere già presenti e coerenti in `output/`, secondo
le convenzioni dei codici di estrazione. Per esempio:

```text
output/DF/A/TO/DF-A-TO-11-XI.pdf
output/DF/A/TO/11-XI.pdf
```

Sono riconosciute le forme PREFIX e NOPREFIX. Se esistono entrambe le copie
dello stesso estratto, viene preferita PREFIX. Due descrizioni diverse per
lo stesso codice sono invece un'ambiguità e causano errore.

Etichetta e URL del lezionario sono ricavati dalla stessa scelta: per esempio
`[DF,A,TO,11]` per il codice `11`, mentre il titolo conserva `XI`. Il nome effettivo
del file viene preservato e codificato per l'URL. Per le feste con estratti
separati, la Messa del giorno è preferita all'eventuale PDF cumulativo; una
vigilia non viene usata come ripiego.

Dopo il controllo locale, il programma verifica anche l'URL pubblico
`https://www.bzimage.it/lect/...`. Prova prima una richiesta HTTP `HEAD`; se il
server non la supporta, usa una richiesta `GET` limitata al primo byte. Se il
file non è raggiungibile, il messaggio viene comunque scritto come bozza.

Sono supportate le domeniche e le feste DF riconosciute in
`wa_messages/lectionary.py`. Le date esplicite possono anche essere feste non
domenicali riconosciute, ma non è un generatore per tutti i giorni feriali.
Una nuova convenzione di codici o celebrazione richiede di aggiornare il mapping.
La copertura incompleta di `spec/` è normale: ciò che conta è il PDF disponibile.

PDF locale mancante o ambiguo, celebrazione non riconosciuta, vigilia, PDF
pubblico non raggiungibile, colore assente e colletta assente producono una
`BOZZA`. Il file contiene in apertura `⚠️ MESSAGGIO DA COMPLETARE ⚠️` e un
avviso specifico nel punto da correggere. Non vengono inventati link o testi.

Rete o pagina CEI non disponibile, data errata e HTML che non permette di
separare con sicurezza le celebrazioni producono invece `ERRORE`, senza file.

Ogni data viene elaborata indipendentemente: un errore non interrompe le date
successive e i messaggi riusciti vengono comunque creati o sostituiti
atomicamente. Al termine, il riepilogo su stderr distingue `OK`, `BOZZA` ed
`ERRORE`; le liturgie multiple sono identificate anche con `#1`, `#2`, ecc. I
percorsi generati restano su stdout. Il codice d'uscita è 0 solo se tutti i file
sono `OK`, 1 se esiste almeno una bozza o un errore e 2 per argomenti non validi.

## Manutenzione e test

La parte soggetta ai cambiamenti HTML è separata:

| File | Responsabilità |
| --- | --- |
| `wa_messages/cei.py` | Parser CEI, puro: HTML in ingresso, dati normalizzati in uscita |
| `wa_messages/fetch.py` | Richieste HTTP e redirect |
| `wa_messages/models.py` | Contratto dei dati della celebrazione |
| `wa_messages/lectionary.py` | Associazione alla gerarchia e ai codici dei PDF |
| `wa_messages/message.py` | Formato WhatsApp e footer |
| `wa_messages/cli.py` | Date richieste e scrittura dei messaggi |

Per adattarsi a un cambiamento del sito, modificare il parser e i test senza
mescolare rete, ricerca dei PDF o template. Un nuovo sito richiederebbe un
adapter separato che restituisca lo stesso tipo `Celebration`.

```bash
python3 -m unittest discover -s tests -v
```

I test sono offline, usano testi liturgici inventati e non richiedono i PDF
personali né `pdftk`. Per verificare un cambiamento HTML, aggiungere anche un
controllo su poche pagine CEI reali con una, due e tre collette.

Le istruzioni complessive del progetto sono in [AGENTS.md](AGENTS.md), lo stato
del lavoro in [HANDOFF.md](HANDOFF.md) e le incongruenze preesistenti con proposte
di correzione manuale in [ERRORS_FOUND.md](ERRORS_FOUND.md). Quest'ultimo non è
letto o aggiornato dal generatore. Le sezioni storiche precedenti del README
contengono dettagli superati, elencati nel registro degli errori; in particolare
`extract` richiede oggi due argomenti finali, codice e descrizione, e `N` non
contribuisce più al nome del file.

Per l’estrazione delle pillole WhatsApp dall’OLM e i relativi accorpamenti,
vedere [pillole_olm/README.md](pillole_olm/README.md).
