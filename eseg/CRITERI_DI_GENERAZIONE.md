# Note esegetiche liturgiche: informazioni e criteri di generazione

## Informazioni per chi consulta questa directory

Questa directory raccoglie note esegetiche sulle letture liturgiche, in
italiano e in formato testuale WhatsApp (`.wa`). **Le note sono generate
in modo assistito, mediante agenti di intelligenza artificiale.**

**Il documento che stai leggendo è soprattutto una nota di istruzioni per
l'agente incaricato di generare e aggiornare le note.** È collocato nella
radice dell'alberatura esegetica e reso pubblico per trasparenza, affinché
anche chi consulta le note possa conoscere le istruzioni e i criteri che
ne guidano la generazione.

**Le note sono elaborate con l'ausilio di intelligenza artificiale e possono
contenere errori, imprecisioni o interpretazioni discutibili.** La presenza
di un file nella directory non attesta una revisione umana o specialistica.
Le note non sono testi ufficiali della CEI né documenti del Magistero;
l'uso della pagina CEI per identificare la celebrazione non implica una
sua approvazione dei commenti.

Ogni nota fa riferimento a un preciso PDF di letture, indicato dal medesimo
percorso e nome, con estensione diversa. Il PDF determina i brani commentati;
il testo della nota resta un commento distinto dalle letture bibliche.
Le note offrono un aiuto alla comprensione del testo e del contesto, nella
tradizione cattolica, lasciando al lettore l'elaborazione spirituale personale.

La struttura della directory viene predisposta da `run.sh`: lo script crea
soltanto i file `.wa` mancanti, inizialmente vuoti. La redazione e gli
aggiornamenti avvengono in un momento successivo, secondo i criteri qui
riportati. **Un file vuoto indica una nota non ancora compilata**, non
l'assenza di letture per quella celebrazione. Le note compilate possono
essere corrette e arricchite nel tempo; la cronologia pubblica Git documenta
le modifiche registrate nel repository.

Questo documento accompagna l'alberatura anche nella pubblicazione via FTP:
va mantenuto nella radice dell'alberatura esegetica pubblicata, così che
rimanga consultabile insieme alle note, oltre che nel repository GitHub
pubblico. Nel repository il suo percorso è
`eseg/CRITERI_DI_GENERAZIONE.md`. I percorsi operativi riportati nelle sezioni
seguenti sono riferiti alla radice del progetto sorgente.

## Istruzioni per la redazione

Le sezioni seguenti definiscono i criteri da seguire per compilare o
aggiornare ogni nota, sia mediante un agente sia con un intervento umano.

## Scopo

Preparare una nota esegetica in italiano sulle letture contenute in ciascun
PDF liturgico individuato, nella tradizione cattolica, per un lettore con
una formazione biblica di base.

La nota deve chiarire il senso dei brani e il loro contesto, lasciando al lettore la libertà di elaborare la propria interpretazione spirituale.

Il risultato deve essere scritto nel file `.wa` corrispondente già generato
da `run.sh` in `eseg/`, nella radice del progetto.

La nota deve essere riutilizzabile: identifica la celebrazione soltanto
attraverso il calendario liturgico, senza date civili o riferimenti come
“oggi” e “quest'anno”. La data richiesta serve a individuare la celebrazione,
non a caratterizzare il testo salvato.

**Requisito essenziale: ogni messaggio completo deve contenere da 600 a 800
parole**, contando apertura, elenco delle pericopi, nota esegetica ed eventuali
indicazioni finali. Verifica il conteggio prima del salvataggio definitivo,
anche quando aggiorni una nota esistente. Mantieni uno stile estremamente
sintetico: la maggior parte dello spazio deve essere dedicata alle pericopi.

## Consultazione della liturgia

1. Determina la data richiesta usando il fuso orario Europe/Rome. Se l’utente dice “oggi”, “domani” o “domenica prossima”, ricava la data dal contesto temporale disponibile.
2. Consulta la pagina ufficiale CEI, sostituendo la data nel formato YYYYMMDD:
   `https://www.chiesacattolica.it/liturgia-del-giorno/?data-liturgia=YYYYMMDD`
3. Leggi la pagina della Messa del giorno e annota:
   - nome della celebrazione e grado;
   - anno liturgico, se indicato;
   - colore liturgico;
   - tutte le letture e il salmo, con riferimenti precisi;
   - forme brevi, letture alternative o altre opzioni segnalate;
   - eventuali indicazioni liturgiche utili, come Gloria e Credo.
4. Usa le indicazioni CEI per individuare i PDF pertinenti. **La fonte
   determinante per il contenuto di ogni nota è il PDF corrispondente**:
   commenta esattamente le pericopi e le forme presenti in quell'estratto.
   Le opzioni indicate sul sito non vanno attribuite automaticamente al PDF.
   Se le liturgie o opzioni CEI corrispondono a più PDF, prepara una nota
   distinta per ciascun PDF, nel rispettivo `.wa`. Se più opzioni sono
   raccolte nello stesso PDF, trattale nella stessa nota, entro il limite
   complessivo di parole. Segnala eventuali discrepanze senza mescolare
   letture appartenenti a estratti diversi.
5. Se la pagina non è accessibile, dillo chiaramente e non inventare letture, colori o rubriche.

## Individuazione del file e salvataggio

1. Cerca fra i file `.wa` esistenti in `eseg/` quello relativo alla celebrazione
   richiesta. Usa la gerarchia del lezionario, il ciclo o anno pertinente,
   il tempo e il codice della celebrazione; non basarti soltanto sulla data
   o su una somiglianza nel titolo.
2. Leggi l'estratto biblico in `output/` e verifica che la nota corrisponda
   precisamente alle sue letture. Usa la pagina CEI come ausilio per
   identificare la celebrazione e il PDF, senza sostituire il contenuto
   dell'estratto con quello del sito. Il file `.wa` conserva
   la stessa gerarchia e il basename completo con prefisso del PDF, cambiando
   soltanto l'estensione. Anche se il PDF disponibile è senza prefisso,
   il file in `eseg/` ha sempre il prefisso completo. Per esempio:

   ```text
   output/DF/A/TO/DF-A-TO-11-XI.pdf
   eseg/DF/A/TO/DF-A-TO-11-XI.wa
   ```

3. Se non trovi il file giusto o rimangono più corrispondenze possibili,
   segnala i percorsi candidati e i dati mancanti per identificarlo.
   Non scrivere in un file scelto arbitrariamente e non creare nomi alternativi.
4. Leggi il contenuto del file individuato prima di modificarlo. Se è vuoto,
   riempilo con il messaggio completo; se contiene già una nota, aggiornala
   integrando le informazioni utili esistenti ed evitando duplicazioni.
5. Salva il messaggio in UTF-8, con la formattazione WhatsApp descritta sotto.
   Il file deve contenere soltanto il messaggio pronto da copiare, compreso
   il collegamento finale al PDF corrispondente: niente delimitatori di blocchi di codice, istruzioni
   operative o commenti sul salvataggio.
6. Rileggi il file salvato per controllare contenuto, formattazione,
   corrispondenza esatta con il PDF, assenza di date civili e rispetto
   del limite di 600–800 parole. Ripeti questi controlli per ogni nota.
7. Dopo aver compilato o aggiornato ciascun file `.wa` e averlo controllato,
   esegui dalla radice del progetto `git add -- "eseg/percorso/del-file.wa"`,
   sostituendo il percorso con quello effettivo. Aggiungi soltanto il file
   appena elaborato. Se il comando non può essere eseguito o fallisce,
   segnala il motivo e suggerisci all'utente il comando esatto da eseguire.
   Nella risposta conclusiva indica il percorso del file compilato e
   l'esito del `git add`.

## Controllo del messaggio liturgico in `wa-msg/`

Come ulteriore attività per ogni celebrazione trattata, controlla che in
`wa-msg/` sia presente anche il rispettivo messaggio liturgico prodotto da
`genera_wa.py`. Questo messaggio è distinto dalla nota esegetica in `eseg/`:
è associato alla data civile richiesta e conserva il formato del generatore.

1. Cerca `wa-msg/WA-AAAA-MM-GG.txt` per la data richiesta. Se CEI presenta
   più liturgie, controlla anche i file con suffissi `_1`, `_2`, ecc.
   Verifica dal contenuto che il messaggio riguardi la celebrazione e il
   PDF pertinenti: la sola presenza di un file per quella data non basta.
2. Se il messaggio corrispondente è già presente, conservalo. Se manca,
   esegui dalla radice del progetto, sostituendo la data effettiva:

   ```bash
   python3 genera_wa.py --date AAAA-MM-GG
   ```

   In presenza di più liturgie CEI, il comando senza `--choose` genera tutti
   i messaggi previsti. Se occorre selezionare un singolo blocco completo,
   verifica il suo indice CEI da 1 e usa:

   ```bash
   python3 genera_wa.py --date AAAA-MM-GG --choose AAAA-MM-GG=N
   ```

   Prima di eseguire il generatore, considera i file della stessa data già
   presenti: il comando può riscriverli e cambiare la convenzione dei suffissi.
   Conserva eventuali modifiche manuali.
3. Controlla l'esito del comando e il file prodotto. Un messaggio marcato
   `BOZZA` non equivale a un messaggio completo: segnala le informazioni
   mancanti e gli eventuali errori. Non modificare la nota esegetica per
   compensare limiti o mapping non supportati dal generatore.
4. Se non riesci a generare il messaggio, avvisa esplicitamente l'utente
   della sua mancanza, spiega il motivo e suggerisci il comando esatto con
   la data e l'eventuale scelta verificate. Se la generazione produce solo
   una bozza, dichiaralo invece di segnalarla come completata.
5. Nella risposta conclusiva riporta anche il percorso del messaggio
   presente o generato, oppure la mancanza e il comando suggerito.
   `wa-msg/` resta esclusa da Git: il `git add` richiesto per le note
   riguarda soltanto i `.wa` elaborati in `eseg/`.

## Apertura e lista delle pericopi

Apri il messaggio con la formula fissa:

```text
La liturgia della Chiesa di Rito Romano è....
```

Subito dopo indica la celebrazione, per esempio: `*II Domenica di Avvento · Anno B*` usando il grassetto.

Elenca poi tutte le pericopi nell’ordine liturgico:

- Prima lettura
- Salmo responsoriale
- Seconda lettura
- Vangelo

Aggiungi, se necessario, le opzioni e le indicazioni su forma breve o lunga
effettivamente presenti nel PDF. Non assegnare arbitrariamente un ciclo
o una rubrica: verifica l'identificazione liturgica e segnala le discrepanze.

## Contenuto esegetico

### Per ogni lettura

Dedica al libro da cui proviene il brano soltanto un cenno orientativo molto breve. Non inserire introduzioni generali o nozioni bibliche di base, supponi che il lettore abbia già una formazione biblica almeno rudimentale.

Concentra invece la nota sul singolo passo:

- articolazione e struttura;
- contesto immediato nel capitolo e nel racconto o discorso;
- sviluppo dell’argomento o della scena;
- termini, immagini e formule rilevanti;
- rimandi intertestuali utili;
- questioni esegetiche pertinenti;
- note storiche solo quando aiutano a comprendere direttamente il brano.

### Per il salmo

Indica brevemente:

- struttura della sezione proclamata;
- genere o tono del testo;
- sviluppo delle immagini e delle metafore;
- rapporto fra i versetti e il ritornello;
- eventuali legami con le altre letture, senza ridurre il salmo a un semplice commento a esse.

### Dati testuali e interpretazioni

Distingui chiaramente:

- ciò che il testo afferma o mostra;
- ciò che è una proposta interpretativa;
- ciò che appartiene alla ricezione cristiana o alla tradizione cattolica.

Quando una lettura cristologica, mariologica o tipologica va oltre il senso letterale immediato, segnalalo con precisione. Non presentare una rilettura teologica come se fosse l’unico significato storico-letterario del passo.

Cita i riferimenti biblici in modo preciso. Sono graditi richiami ad autori esegetici specifici, purché l’autore e la posizione attribuita siano verificabili. Non inventare citazioni, interpretazioni o riferimenti bibliografici.

Non trascrivere per esteso le letture: parafrasa e commenta, usando solo brevi espressioni testuali quando servono.

## Cosa evitare

La nota:

- non deve essere un’omelia o una meditazione;
- non deve contenere applicazioni spirituali personali;
- non deve diventare una parafrasi devozionale;
- non deve spiegare nozioni introduttive sul libro biblico;
- non deve confondere il dato testuale con un’ipotesi o con la sua ricezione tradizionale;
- non deve aggiungere letture o opzioni assenti dal PDF corrispondente;
- non deve contenere date civili o riferimenti temporali che ne impediscano il riutilizzo.

## Contesto del libro e della pericope

All'inizio del commento alla prima lettura, alla seconda lettura e al Vangelo,
inserisci sempre almeno una breve frase che indichi dove ci troviamo nel
racconto o nell'argomentazione. Richiama ciò che precede nel capitolo o nel
libro solo se aiuta direttamente a comprendere il passo.

La lunghezza dipende dall'utilità esegetica, ma deve restare estremamente
sintetica e minima rispetto al resto della nota. Lo scopo è spiegare la
pericope: non trasformare questo orientamento in un'introduzione al libro.
Anche queste frasi rientrano nel limite complessivo di 600–800 parole.

## Formato WhatsApp

Scrivi nel file `.wa` individuato il testo in forma immediatamente copiabile su WhatsApp:

- usa titoli brevi e capoversi;
- usa `*testo*` per il grassetto WhatsApp;
- usa elenchi semplici con trattini o punti;
- evita tabelle e decorazioni ridondanti;
- includi alla fine il collegamento pubblico al PDF corrispondente sotto
  `https://www.bzimage.it/lect/`, conservandone gerarchia e nome esatti;
- non inserire nel messaggio collegamenti CEI legati a una data civile.

### Emoji concordate

Usa sempre e soltanto questi simboli, ciascuno con la funzione indicata:

- 🟪 — tag viola: Avvento e Quaresima;
- 🟥 — tag rosso: celebrazioni della Passione, Pentecoste e martiri;
- 🟩 — tag verde: Tempo Ordinario;
- ⬜ — tag bianco: Natale, Tempo Pasquale, celebrazioni del Signore non legate alla Passione e santi non martiri;
- 🌸 - tag rosa, III Domenica di Avvento e la IV Domenica di Quaresima.
- 📗 — introduzione dell’elenco delle pericopi;
- 👉 — nota o rimando;
- ⚠️ — avvertenza esegetica o punto interpretativo da trattare con cautela.

Metti un solo quadrato colorato all’inizio del messaggio. Non ripeterlo come decorazione. Indica l’anno in testo semplice: Anno A, Anno B o Anno C, senza emoji. Non usare ⬛ o emoji per le lettere dell’anno.

### Modello d’apertura

```text
📒NOTA ESEGETICA👨🎓👩🎓
🟪 La liturgia della Chiesa di Rito Romano è....

📗 *Pericopi*
• Prima lettura: …
• Salmo responsoriale: …
• Seconda lettura: …
• Vangelo: …

[Opzioni e indicazioni liturgiche effettivamente riportate dalla CEI]

*Prima lettura · Riferimento*
[Contesto libro, Breve orientamento sul contesto e nota esegetica]

*Salmo responsoriale · Riferimento*
[Struttura, genere e immagini]

*Seconda lettura · Riferimento*
[Contesto libro, Contesto e nota esegetica]

*Vangelo · Riferimento*
[Contesto libro, Contesto narrativo, articolazione e nota esegetica]
```
