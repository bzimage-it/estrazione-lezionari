# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=15
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 336-357. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_15
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XV SETTIMANA LUNEDÌ
# stampate 330-333; fisiche 336-339
DELTA=$((336-330))
extract 330-333 1 Lunedi

# XV SETTIMANA MARTEDÌ
# stampate 334-337; fisiche 340-343
extract 334-337 2 Martedi

# XV SETTIMANA MERCOLEDÌ
# stampate 338-340; fisiche 344-346
extract 338-340 3 Mercoledi

# XV SETTIMANA GIOVEDÌ
# stampate 341-344; fisiche 347-350
extract 341-344 4 Giovedi

# XV SETTIMANA VENERDÌ
# stampate 345-348; fisiche 351-354
extract 345-348 5 Venerdi

# XV SETTIMANA SABATO
# stampate 349-351; fisiche 355-357
extract 349-351 6 Sabato
