# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=09
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 203-225. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_09
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# IX SETTIMANA LUNEDÌ
# stampate 198-201; fisiche 203-206
DELTA=$((203-198))
extract 198-201 1 Lunedi

# IX SETTIMANA MARTEDÌ
# stampate 202-205; fisiche 207-210
extract 202-205 2 Martedi

# IX SETTIMANA MERCOLEDÌ
# stampate 206-209; fisiche 211-214
extract 206-209 3 Mercoledi

# IX SETTIMANA GIOVEDÌ
# stampate 210-213; fisiche 215-218
extract 210-213 4 Giovedi

# IX SETTIMANA VENERDÌ
# stampate 214-216; fisiche 219-221
extract 214-216 5 Venerdi

# IX SETTIMANA SABATO
# stampate 217-220; fisiche 222-225
extract 217-220 6 Sabato
