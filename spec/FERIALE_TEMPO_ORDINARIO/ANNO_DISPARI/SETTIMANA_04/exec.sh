# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=04
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 76-97. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_04
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# IV SETTIMANA LUNEDÌ
# stampate 74-77; fisiche 76-79
DELTA=$((76-74))
extract 74-77 1 Lunedi

# IV SETTIMANA MARTEDÌ
# stampate 78-81; fisiche 80-83
extract 78-81 2 Martedi

# IV SETTIMANA MERCOLEDÌ
# stampate 82-85; fisiche 84-87
extract 82-85 3 Mercoledi

# IV SETTIMANA GIOVEDÌ
# stampate 86-88; fisiche 88-90
extract 86-88 4 Giovedi

# IV SETTIMANA VENERDÌ
# stampate 89-92; fisiche 91-94
extract 89-92 5 Venerdi

# IV SETTIMANA SABATO
# stampate 93-95; fisiche 95-97
extract 93-95 6 Sabato
