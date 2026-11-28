# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=17
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 402-424. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_17
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XVII SETTIMANA LUNEDÌ
# stampate 395-398; fisiche 402-405
DELTA=$((402-395))
extract 395-398 1 Lunedi

# XVII SETTIMANA MARTEDÌ
# stampate 399-402; fisiche 406-409
extract 399-402 2 Martedi

# XVII SETTIMANA MERCOLEDÌ
# stampate 403-406; fisiche 410-413
extract 403-406 3 Mercoledi

# XVII SETTIMANA GIOVEDÌ
# stampate 407-409; fisiche 414-416
extract 407-409 4 Giovedi

# XVII SETTIMANA VENERDÌ
# stampate 410-413; fisiche 417-420
extract 410-413 5 Venerdi

# XVII SETTIMANA SABATO
# stampate 414-417; fisiche 421-424
extract 414-417 6 Sabato
