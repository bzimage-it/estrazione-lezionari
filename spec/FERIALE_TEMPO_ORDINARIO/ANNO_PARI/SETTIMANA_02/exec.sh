# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=02
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 37-61. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_02
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# II SETTIMANA LUNEDÌ
# stampate 35-38; fisiche 37-40
DELTA=$((37-35))
extract 35-38 1 Lunedi

# II SETTIMANA MARTEDÌ
# stampate 39-42; fisiche 41-42 44-45; omessa fisica 43 (figura con intestazione tipografica Pagina 1)
extract 39-40 42-43 2 Martedi

# II SETTIMANA MERCOLEDÌ
# stampate 43-46; fisiche 46-49
DELTA=$((46-43))
extract 43-46 3 Mercoledi

# II SETTIMANA GIOVEDÌ
# stampate 47-50; fisiche 50-53
extract 47-50 4 Giovedi

# II SETTIMANA VENERDÌ
# stampate 51-54; fisiche 54-57
extract 51-54 5 Venerdi

# II SETTIMANA SABATO
# stampate 55-58; fisiche 58-61
extract 55-58 6 Sabato
