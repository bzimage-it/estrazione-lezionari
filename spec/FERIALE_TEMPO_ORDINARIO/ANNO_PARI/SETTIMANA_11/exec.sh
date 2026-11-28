# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=11
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 249-275. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_11
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XI SETTIMANA LUNEDÌ
# stampate 243-246; fisiche 249-252
DELTA=$((249-243))
extract 243-246 1 Lunedi

# XI SETTIMANA MARTEDÌ
# stampate 247-250; fisiche 253-256
extract 247-250 2 Martedi

# XI SETTIMANA MERCOLEDÌ
# stampate 251-255; fisiche 257-261
extract 251-255 3 Mercoledi

# XI SETTIMANA GIOVEDÌ
# stampate 256-260; fisiche 262-266
extract 256-260 4 Giovedi

# XI SETTIMANA VENERDÌ
# stampate 261-264; fisiche 267-270
extract 261-264 5 Venerdi

# XI SETTIMANA SABATO
# stampate 265-269; fisiche 271-275
extract 265-269 6 Sabato
