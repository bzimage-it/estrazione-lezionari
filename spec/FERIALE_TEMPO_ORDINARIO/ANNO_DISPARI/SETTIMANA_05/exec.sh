# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=05
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 98-120. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_05
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# V SETTIMANA LUNEDÌ
# stampate 96-99; fisiche 98-101
DELTA=$((98-96))
extract 96-99 1 Lunedi

# V SETTIMANA MARTEDÌ
# stampate 100-104; fisiche 102-106
extract 100-104 2 Martedi

# V SETTIMANA MERCOLEDÌ
# stampate 105-108; fisiche 107-110
extract 105-108 3 Mercoledi

# V SETTIMANA GIOVEDÌ
# stampate 109-111; fisiche 111-113
extract 109-111 4 Giovedi

# V SETTIMANA VENERDÌ
# stampate 112-114; fisiche 114-116
extract 112-114 5 Venerdi

# V SETTIMANA SABATO
# stampate 115-118; fisiche 117-120
extract 115-118 6 Sabato
