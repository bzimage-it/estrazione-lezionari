# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=18
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 406-435. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_18
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XVIII SETTIMANA LUNEDÌ
# stampate 399-404; fisiche 406-411
DELTA=$((406-399))
extract 399-404 1 Lunedi

# XVIII SETTIMANA MARTEDÌ
# stampate 405-410; fisiche 412-417
extract 405-410 2 Martedi

# XVIII SETTIMANA MERCOLEDÌ
# stampate 411-415; fisiche 418-422
extract 411-415 3 Mercoledi

# XVIII SETTIMANA GIOVEDÌ
# stampate 416-420; fisiche 423-427
extract 416-420 4 Giovedi

# XVIII SETTIMANA VENERDÌ
# stampate 421-424; fisiche 428-431
extract 421-424 5 Venerdi

# XVIII SETTIMANA SABATO
# stampate 425-428; fisiche 432-435
extract 425-428 6 Sabato
