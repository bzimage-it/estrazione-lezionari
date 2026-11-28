# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=09
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 190-217. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_09
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# IX SETTIMANA LUNEDÌ
# stampate 187-190; fisiche 190-193
DELTA=$((190-187))
extract 187-190 1 Lunedi

# IX SETTIMANA MARTEDÌ
# stampate 191-194; fisiche 194-197
extract 191-194 2 Martedi

# IX SETTIMANA MERCOLEDÌ
# stampate 195-199; fisiche 198-202
extract 195-199 3 Mercoledi

# IX SETTIMANA GIOVEDÌ
# stampate 200-204; fisiche 203-205 207-208; omessa fisica 206 (figura con intestazione tipografica Pagina 1)
extract 200-202 204-205 4 Giovedi

# IX SETTIMANA VENERDÌ
# stampate 205-208; fisiche 209-212
DELTA=$((209-205))
extract 205-208 5 Venerdi

# IX SETTIMANA SABATO
# stampate 209-213; fisiche 213-217
extract 209-213 6 Sabato
