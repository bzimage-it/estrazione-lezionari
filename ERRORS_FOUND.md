# Incongruenze rilevate

Rilevazione: 20 settembre 2026. Registro manuale dell'analisi del repository.
Il generatore WhatsApp **non legge, non crea e non aggiorna** questo file.
Gli `exec.sh`, gli altri script Bash e gli esempi non sono stati corretti.
Le lacune di copertura di `spec/` sono attese e non sono di per sé errori.

Le sostituzioni seguenti sono proposte per interventi manuali. Cambiare un nome
richiede di valutare i link già distribuiti; cambiare le pagine richiede di
rigenerare l'estratto, perché `run.sh` salta i PDF già esistenti.

## Correzioni certe nelle specifiche

### 1. Anno A: XIX domenica indicata come IX

File: `spec/DOMENICALE_E_FESTIVO/ANNO_A/TEMPO_ORDINARIO/exec.sh`.
Il codice 19 è coerente con XIX, non IX. Sostituire:

```bash
extract 406-409 19 IX
```

con:

```bash
extract 406-409 19 XIX
```

Il basename passa da `DF-A-TO-19-IX.pdf` a `DF-A-TO-19-XIX.pdf`.

### 2. Anno C: XXXII domenica indicata come XXXI

File: `spec/DOMENICALE_E_FESTIVO/ANNO_C/TEMPO_ORDINARIO/exec.sh`.
Sostituire:

```bash
extract 414-418 32 XXXI
```

con:

```bash
extract 414-418 32 XXXII
```

Il basename passa da `DF-C-TO-32-XXXI.pdf` a `DF-C-TO-32-XXXII.pdf`.

### 3. Anno A: refuso nel nome della Santa Famiglia

File: `spec/DOMENICALE_E_FESTIVO/ANNO_A/TEMPO_DI_NATALE/exec.sh`.
Sostituire:

```bash
extract 106-110 02 SANTA_FAMIGLIEA_DI_GESU_MARIA_E_GIUSEPPE
```

con:

```bash
extract 106-110 02 SANTA_FAMIGLIA_DI_GESU_MARIA_E_GIUSEPPE
```

La correzione cambia anche l'URL del PDF. Lo stesso refuso compare in commenti
copiati in altri script e nel README; i commenti non influenzano gli estratti.

### 4. Anno A, Tempo Ordinario: incremento DELTA come concatenazione

File: `spec/DOMENICALE_E_FESTIVO/ANNO_A/TEMPO_ORDINARIO/exec.sh`.
Subito dopo l'estrazione della XXX domenica, sostituire:

```bash
DELTA+=1
```

con:

```bash
DELTA=$((DELTA + 1))
```

`DELTA` non è dichiarata intera: il valore precedente 28 diventa la stringa 281,
invece di 29. Le estrazioni successive (31–34) ricevono quindi un offset errato.
Le forme `let DELTA+=1` usate altrove eseguono invece l'aritmetica.

### 5. Anno B: inizializzazione non conforme alla catena di source

File: `spec/DOMENICALE_E_FESTIVO/ANNO_B/exec.sh`.
Il blocco iniziale omette inclusione del genitore e `THISLEVEL=2`. La directory
non ha ancora foglie, ma il problema va risolto prima di aggiungerle. Sostituire:

```bash
SHORT=B
LEVEL2=$SHORT
```

con:

```bash
source $1/exec.sh $(dirname $1)
SHORT=B
THISLEVEL=2
LEVEL2=$SHORT
```

URL, checksum e chiamata di download rimangono quelli esistenti.

## Paginazioni sospette: verificare il PDF prima di correggere

### 6. Anno A, II domenica di Pasqua: intervallo apparentemente copiato dall'anno C

File: `spec/DOMENICALE_E_FESTIVO/ANNO_A/TEMPO_DI_PASQUA/exec.sh`.
Riga da verificare:

```bash
extract 193-196 199 2 II
```

È identica alla riga dell'anno C, mentre nell'anno A le estrazioni circostanti
usano pagine da 243 in poi. Con il `DELTA=19` in quel punto seleziona le pagine
fisiche 212–215 e 218: un forte indizio di errore. **Non è stata verificata la
paginazione del PDF originale**: non è proposta una riga sostitutiva inventata.
Controllare anche il riallineamento di DELTA fra la II e la III domenica.

### 7. Feriale Quaresima: DELTA negativo alla III settimana

File: `spec/FERIALE_TEMPI_FORTI/TEMPO_DI_QUARESIMA/exec.sh`.
Riga da verificare:

```bash
DELTA=$((236-302))
```

Produce -66 e riporta la pagina logica 302 alla pagina fisica 236, mentre gli
offset vicini sono positivi. Verificare la pagina fisica corrispondente alla
302 del documento; non sostituire 236 con un numero ipotizzato. Riesaminare
gli estratti della III settimana prima di considerarli corretti.

## Riferimenti incoerenti negli esempi WhatsApp

Questi casi riguardano gli esempi, **non gli exec.sh**. I link PDF dei tre esempi
seguenti sono coerenti con i titoli; è errata l'etichetta fra parentesi quadre.
Il nuovo generatore usa uniformemente il codice del file come ultimo campo.

### 8. Pentecoste, 24 maggio 2026

File: `examples/WA-2026-05-24.txt`. Sostituire:

```text
🟢Lezionario [DF,A,TP,6A]
```

con:

```text
🟢Lezionario [DF,A,TP,9]
```

`6A` è l'Ascensione; il PDF della Messa del giorno di Pentecoste ha codice `9`.

### 9. Trinità, 31 maggio 2026

File: `examples/WA-2026-05-31.txt`. Sostituire:

```text
🟢Lezionario [DF,A,TRI]
```

con:

```text
🟢Lezionario [DF,A,SDSTO,1]
```

`TRI` significa Triduo pasquale; la Trinità è la prima celebrazione di `SDSTO`.

### 10. XI domenica del Tempo Ordinario, 14 giugno 2026

File: `examples/WA-2026-06-14.txt`. Sostituire:

```text
🟢Lezionario [DF,A,TO,IX]
```

con:

```text
🟢Lezionario [DF,A,TO,11]
```

Nel formato romano dell'esempio la correzione equivalente sarebbe `XI`, non
`IX`. Qui `11` segue la convenzione uniforme del nuovo generatore.

## Altri problemi certi del codice e della documentazione

### 11. run.sh: stato di uscita errato in modalità PREFIX

`extract` termina con:

```bash
[[ $PREFIXMODE == NOPREFIX || $PREFIXMODE == BOTH ]] && pdftk_cmd "$odir" ""  "$ofile-$extra"
```

In modalità `PREFIX` il test è falso e la funzione restituisce 1 anche quando
il PDF è stato generato correttamente. Se la foglia termina con `extract`,
`source ... || exit 3` fa terminare `run.sh` con codice 3.
Sostituire la riga finale sopra con queste due righe:

```bash
[[ $PREFIXMODE == NOPREFIX || $PREFIXMODE == BOTH ]] && pdftk_cmd "$odir" ""  "$ofile-$extra"
return 0
```

Inserirle prima della parentesi graffa finale di `extract`. Gli errori effettivi
di pdftk continuano a passare da `abort`.

### 12. run.sh: abort invocato senza codice numerico

Dentro `pdftk_cmd`, sostituire:

```bash
$cmd || abort "aborted command pdftk"
```

con:

```bash
$cmd || abort 5 "aborted command pdftk"
```

`abort` richiede come primo parametro un codice numerico. Attualmente usa il
messaggio come argomento di `exit`, perdendo anche il messaggio dopo `shift`.

### 13. run.sh: confronto lessicografico del numero di argomenti

Dentro `extract`, sostituire:

```bash
while [[ $# > 2 ]]; do
```

con:

```bash
while (( $# > 2 )); do
```

`>` dentro `[[ ]]` confronta stringhe: per esempio `10` risulta minore di `2`.
Gli attuali intervalli brevi non raggiungono il caso, ma estrazioni con molti
intervalli verrebbero interpretate male.

### 14. run_all.sh: final non interrompe la visita

Sostituire:

```bash
find spec -name final -printf "%h\n" > $tmp
```

con:

```bash
find spec -type d -exec test -f '{}/final' \; -print -prune > "$tmp"
```

La seconda forma visita l'albero ma non scende sotto una directory marcata
come foglia. Nell'albero attuale non sono stati trovati marcatori annidati,
quindi la differenza è soprattutto importante per l'evoluzione di `spec`.

### 15. Messaggi diagnostici inesatti in run.sh

Per il controllo di pdftk, sostituire:

```bash
which pdftk || abort 1 "curl command not available; install"
```

con:

```bash
which pdftk || abort 1 "pdftk command not available; install"
```

Nel ramo della modalità non valida, sostituire:

```bash
abort 4 "invalid param 2: PREFIX or NOPREFIX"
```

con:

```bash
abort 4 "invalid param 2: PREFIX, NOPREFIX or BOTH"
```

### 16. Commento errato prima della Settimana Santa feriale

File: `spec/FERIALE_TEMPI_FORTI/TEMPO_DI_QUARESIMA/exec.sh`.
Solo il commento `# 5a settimana:` immediatamente precedente
`DELTA=$((447-399))` va sostituito con:

```bash
# Settimana Santa:
```

Non cambiare il commento della vera V settimana più in alto.

### 17. README storico: descrizioni superate

Le sezioni precedenti alla nuova documentazione WhatsApp descrivono `N` come
parte del nome e mostrano chiamate `extract` con un solo argomento finale.
L'implementazione attuale richiede invece **codice e descrizione** e non usa N
nel basename. La frase che colloca gli errori su stdin/stdout va corretta in
stdout/stderr. I requisiti effettivi includono anche Perl e utilità Unix.
Questi punti sono documentati correttamente in `AGENTS.md`; una revisione
completa del README storico rimane distinta dall'aggiunta del generatore.

### 18. Ausiliario wav2mp3.sh: sintassi d'uso eseguita come comando

Nel ramo senza descrizione, sostituire:

```bash
sintax: $0 "<DIR> <DESCRIPTION>"
```

con:

```bash
printf 'Uso: %s <DIR> <DESCRIPTION>\n' "$0" >&2
```

`sintax:` viene cercato come eseguibile anziché stampare l'uso. Lo script audio
non è coinvolto nell'estrazione o nella generazione WhatsApp.

## Risolto durante questa attività

Il vecchio `.gitignore` conteneva solo `*~`: `output/` non era tracciata, ma non
era neppure esplicitamente ignorata. Sono state aggiunte le esclusioni per
`output/`, `wa-msg/`, `.venv/` e `__pycache__/`. Nessun PDF è stato rimosso.
