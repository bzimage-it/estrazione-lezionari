# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=10
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 226-248. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_10
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# X SETTIMANA LUNEDÌ
# stampate 221-224; fisiche 226-229
DELTA=$((226-221))
extract 221-224 1 Lunedi

# X SETTIMANA MARTEDÌ
# stampate 225-228; fisiche 230-231 233-234; omessa fisica 232 (figura con intestazione tipografica Pagina 1)
extract 225-226 228-229 2 Martedi

# X SETTIMANA MERCOLEDÌ
# stampate 229-232; fisiche 235-238
DELTA=$((235-229))
extract 229-232 3 Mercoledi

# X SETTIMANA GIOVEDÌ
# stampate 233-235; fisiche 239-241
extract 233-235 4 Giovedi

# X SETTIMANA VENERDÌ
# stampate 236-239; fisiche 242-245
extract 236-239 5 Venerdi

# X SETTIMANA SABATO
# stampate 240-242; fisiche 246-248
extract 240-242 6 Sabato
