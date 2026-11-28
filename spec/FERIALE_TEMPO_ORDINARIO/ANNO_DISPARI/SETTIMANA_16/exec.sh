# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=16
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 358-380. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_16
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XVI SETTIMANA LUNEDÌ
# stampate 352-355; fisiche 358-361
DELTA=$((358-352))
extract 352-355 1 Lunedi

# XVI SETTIMANA MARTEDÌ
# stampate 356-359; fisiche 362-365
extract 356-359 2 Martedi

# XVI SETTIMANA MERCOLEDÌ
# stampate 360-363; fisiche 366-369
extract 360-363 3 Mercoledi

# XVI SETTIMANA GIOVEDÌ
# stampate 364-367; fisiche 370-373
extract 364-367 4 Giovedi

# XVI SETTIMANA VENERDÌ
# stampate 368-371; fisiche 374-377
extract 368-371 5 Venerdi

# XVI SETTIMANA SABATO
# stampate 372-374; fisiche 378-380
extract 372-374 6 Sabato
