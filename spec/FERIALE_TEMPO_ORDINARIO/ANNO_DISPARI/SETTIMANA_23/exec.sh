# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=23
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 530-549. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_23
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXIII SETTIMANA LUNEDÌ
# stampate 520-522; fisiche 530-532
DELTA=$((530-520))
extract 520-522 1 Lunedi

# XXIII SETTIMANA MARTEDÌ
# stampate 523-526; fisiche 533-536
extract 523-526 2 Martedi

# XXIII SETTIMANA MERCOLEDÌ
# stampate 527-529; fisiche 537-539
extract 527-529 3 Mercoledi

# XXIII SETTIMANA GIOVEDÌ
# stampate 530-533; fisiche 540-543
extract 530-533 4 Giovedi

# XXIII SETTIMANA VENERDÌ
# stampate 534-536; fisiche 544-546
extract 534-536 5 Venerdi

# XXIII SETTIMANA SABATO
# stampate 537-539; fisiche 547-549
extract 537-539 6 Sabato
