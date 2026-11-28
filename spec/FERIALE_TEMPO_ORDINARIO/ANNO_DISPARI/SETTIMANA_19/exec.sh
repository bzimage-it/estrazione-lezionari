# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=19
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 436-461. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_19
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XIX SETTIMANA LUNEDÌ
# stampate 429-432; fisiche 436-439
DELTA=$((436-429))
extract 429-432 1 Lunedi

# XIX SETTIMANA MARTEDÌ
# stampate 433-436; fisiche 440-443
extract 433-436 2 Martedi

# XIX SETTIMANA MERCOLEDÌ
# stampate 437-440; fisiche 444-445 447-448; omessa fisica 446 (figura con intestazione tipografica Pagina 1)
extract 437-438 440-441 3 Mercoledi

# XIX SETTIMANA GIOVEDÌ
# stampate 441-445; fisiche 449-453
DELTA=$((449-441))
extract 441-445 4 Giovedi

# XIX SETTIMANA VENERDÌ
# stampate 446-449; fisiche 454-457
extract 446-449 5 Venerdi

# XIX SETTIMANA SABATO
# stampate 450-453; fisiche 458-461
extract 450-453 6 Sabato
