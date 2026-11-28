# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=11
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 237-258. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_11
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XI SETTIMANA LUNEDÌ
# stampate 233-235; fisiche 237-239
DELTA=$((237-233))
extract 233-235 1 Lunedi

# XI SETTIMANA MARTEDÌ
# stampate 236-238; fisiche 240-242
extract 236-238 2 Martedi

# XI SETTIMANA MERCOLEDÌ
# stampate 239-242; fisiche 243-246
extract 239-242 3 Mercoledi

# XI SETTIMANA GIOVEDÌ
# stampate 243-247; fisiche 247-251
extract 243-247 4 Giovedi

# XI SETTIMANA VENERDÌ
# stampate 248-250; fisiche 252-254
extract 248-250 5 Venerdi

# XI SETTIMANA SABATO
# stampate 251-254; fisiche 255-258
extract 251-254 6 Sabato
