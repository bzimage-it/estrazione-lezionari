# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=12
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 259-284. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_12
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XII SETTIMANA LUNEDÌ
# stampate 255-257; fisiche 259-261
DELTA=$((259-255))
extract 255-257 1 Lunedi

# XII SETTIMANA MARTEDÌ
# stampate 258-261; fisiche 262-265
extract 258-261 2 Martedi

# XII SETTIMANA MERCOLEDÌ
# stampate 262-265; fisiche 266-269
extract 262-265 3 Mercoledi

# XII SETTIMANA GIOVEDÌ
# stampate 266-270; fisiche 270-274
extract 266-270 4 Giovedi

# XII SETTIMANA VENERDÌ
# stampate 271-274; fisiche 275-278
extract 271-274 5 Venerdi

# XII SETTIMANA SABATO
# stampate 275-279; fisiche 279-280 282-284; omessa fisica 281 (figura con intestazione tipografica Pagina 1)
extract 275-276 278-280 6 Sabato
