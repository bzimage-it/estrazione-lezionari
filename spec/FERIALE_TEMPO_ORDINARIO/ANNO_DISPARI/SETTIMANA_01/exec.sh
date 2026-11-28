# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=01
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 12-31. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_01
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# I SETTIMANA LUNEDÌ
# stampate 11-13; fisiche 12-14
DELTA=$((12-11))
extract 11-13 1 Lunedi

# I SETTIMANA MARTEDÌ
# stampate 14-17; fisiche 15-18
extract 14-17 2 Martedi

# I SETTIMANA MERCOLEDÌ
# stampate 18-21; fisiche 19-22
extract 18-21 3 Mercoledi

# I SETTIMANA GIOVEDÌ
# stampate 22-24; fisiche 23-25
extract 22-24 4 Giovedi

# I SETTIMANA VENERDÌ
# stampate 25-27; fisiche 26-28
extract 25-27 5 Venerdi

# I SETTIMANA SABATO
# stampate 28-30; fisiche 29-31
extract 28-30 6 Sabato
