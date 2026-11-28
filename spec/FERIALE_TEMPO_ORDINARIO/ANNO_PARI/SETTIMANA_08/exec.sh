# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=08
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 180-202. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_08
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# VIII SETTIMANA LUNEDÌ
# stampate 175-178; fisiche 180-183
DELTA=$((180-175))
extract 175-178 1 Lunedi

# VIII SETTIMANA MARTEDÌ
# stampate 179-181; fisiche 184-186
extract 179-181 2 Martedi

# VIII SETTIMANA MERCOLEDÌ
# stampate 182-185; fisiche 187-190
extract 182-185 3 Mercoledi

# VIII SETTIMANA GIOVEDÌ
# stampate 186-189; fisiche 191-194
extract 186-189 4 Giovedi

# VIII SETTIMANA VENERDÌ
# stampate 190-193; fisiche 195-198
extract 190-193 5 Venerdi

# VIII SETTIMANA SABATO
# stampate 194-197; fisiche 199-202
extract 194-197 6 Sabato
