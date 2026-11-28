# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=03
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 62-86. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_03
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# III SETTIMANA LUNEDÌ
# stampate 59-61; fisiche 62-64
DELTA=$((62-59))
extract 59-61 1 Lunedi

# III SETTIMANA MARTEDÌ
# stampate 62-64; fisiche 65-67
extract 62-64 2 Martedi

# III SETTIMANA MERCOLEDÌ
# stampate 65-69; fisiche 68-72
extract 65-69 3 Mercoledi

# III SETTIMANA GIOVEDÌ
# stampate 70-73; fisiche 73-76
extract 70-73 4 Giovedi

# III SETTIMANA VENERDÌ
# stampate 74-78; fisiche 77-81
extract 74-78 5 Venerdi

# III SETTIMANA SABATO
# stampate 79-83; fisiche 82-86
extract 79-83 6 Sabato
