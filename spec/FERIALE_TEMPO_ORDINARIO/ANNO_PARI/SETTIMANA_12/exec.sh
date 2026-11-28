# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=12
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 276-300. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_12
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XII SETTIMANA LUNEDÌ
# stampate 270-272; fisiche 276-278
DELTA=$((276-270))
extract 270-272 1 Lunedi

# XII SETTIMANA MARTEDÌ
# stampate 273-276; fisiche 279-282
extract 273-276 2 Martedi

# XII SETTIMANA MERCOLEDÌ
# stampate 277-279; fisiche 283-285
extract 277-279 3 Mercoledi

# XII SETTIMANA GIOVEDÌ
# stampate 280-284; fisiche 286-290
extract 280-284 4 Giovedi

# XII SETTIMANA VENERDÌ
# stampate 285-288; fisiche 291-294
extract 285-288 5 Venerdi

# XII SETTIMANA SABATO
# stampate 289-294; fisiche 295-300
extract 289-294 6 Sabato
