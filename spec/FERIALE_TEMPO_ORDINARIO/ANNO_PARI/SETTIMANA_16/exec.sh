# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=16
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 376-401. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_16
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XVI SETTIMANA LUNEDÌ
# stampate 369-373; fisiche 376-380
DELTA=$((376-369))
extract 369-373 1 Lunedi

# XVI SETTIMANA MARTEDÌ
# stampate 374-376; fisiche 381-383
extract 374-376 2 Martedi

# XVI SETTIMANA MERCOLEDÌ
# stampate 377-381; fisiche 384-388
extract 377-381 3 Mercoledi

# XVI SETTIMANA GIOVEDÌ
# stampate 382-386; fisiche 389-393
extract 382-386 4 Giovedi

# XVI SETTIMANA VENERDÌ
# stampate 387-389; fisiche 394-396
extract 387-389 5 Venerdi

# XVI SETTIMANA SABATO
# stampate 390-394; fisiche 397-401
extract 390-394 6 Sabato
