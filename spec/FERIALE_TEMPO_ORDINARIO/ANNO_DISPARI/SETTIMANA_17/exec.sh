# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=17
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 381-405. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_17
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XVII SETTIMANA LUNEDÌ
# stampate 375-378; fisiche 381-382 384-385; omessa fisica 383 (figura con intestazione tipografica Pagina 1)
DELTA=$((381-375))
extract 375-376 378-379 1 Lunedi

# XVII SETTIMANA MARTEDÌ
# stampate 379-382; fisiche 386-389
DELTA=$((386-379))
extract 379-382 2 Martedi

# XVII SETTIMANA MERCOLEDÌ
# stampate 383-385; fisiche 390-392
extract 383-385 3 Mercoledi

# XVII SETTIMANA GIOVEDÌ
# stampate 386-390; fisiche 393-397
extract 386-390 4 Giovedi

# XVII SETTIMANA VENERDÌ
# stampate 391-394; fisiche 398-401
extract 391-394 5 Venerdi

# XVII SETTIMANA SABATO
# stampate 395-398; fisiche 402-405
extract 395-398 6 Sabato
