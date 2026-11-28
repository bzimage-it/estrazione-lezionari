# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=08
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 166-189. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_08
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# VIII SETTIMANA LUNEDÌ
# stampate 163-166; fisiche 166-169
DELTA=$((166-163))
extract 163-166 1 Lunedi

# VIII SETTIMANA MARTEDÌ
# stampate 167-169; fisiche 170-172
extract 167-169 2 Martedi

# VIII SETTIMANA MERCOLEDÌ
# stampate 170-173; fisiche 173-176
extract 170-173 3 Mercoledi

# VIII SETTIMANA GIOVEDÌ
# stampate 174-178; fisiche 177-181
extract 174-178 4 Giovedi

# VIII SETTIMANA VENERDÌ
# stampate 179-182; fisiche 182-185
extract 179-182 5 Venerdi

# VIII SETTIMANA SABATO
# stampate 183-186; fisiche 186-189
extract 183-186 6 Sabato
