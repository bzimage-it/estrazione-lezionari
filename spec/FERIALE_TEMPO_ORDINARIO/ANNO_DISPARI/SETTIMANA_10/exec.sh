# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=10
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 218-236. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_10
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# X SETTIMANA LUNEDÌ
# stampate 214-217; fisiche 218-221
DELTA=$((218-214))
extract 214-217 1 Lunedi

# X SETTIMANA MARTEDÌ
# stampate 218-220; fisiche 222-224
extract 218-220 2 Martedi

# X SETTIMANA MERCOLEDÌ
# stampate 221-223; fisiche 225-227
extract 221-223 3 Mercoledi

# X SETTIMANA GIOVEDÌ
# stampate 224-226; fisiche 228-230
extract 224-226 4 Giovedi

# X SETTIMANA VENERDÌ
# stampate 227-229; fisiche 231-233
extract 227-229 5 Venerdi

# X SETTIMANA SABATO
# stampate 230-232; fisiche 234-236
extract 230-232 6 Sabato
