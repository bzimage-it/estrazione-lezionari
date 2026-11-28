# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=05
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 112-135. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_05
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# V SETTIMANA LUNEDÌ
# stampate 109-112; fisiche 112-115
DELTA=$((112-109))
extract 109-112 1 Lunedi

# V SETTIMANA MARTEDÌ
# stampate 113-116; fisiche 116-119
extract 113-116 2 Martedi

# V SETTIMANA MERCOLEDÌ
# stampate 117-120; fisiche 120-123
extract 117-120 3 Mercoledi

# V SETTIMANA GIOVEDÌ
# stampate 121-124; fisiche 124-127; omessa fisica 128 (figura con intestazione tipografica Pagina 1)
extract 121-124 4 Giovedi

# V SETTIMANA VENERDÌ
# stampate 125-127; fisiche 129-131
DELTA=$((129-125))
extract 125-127 5 Venerdi

# V SETTIMANA SABATO
# stampate 128-131; fisiche 132-135
extract 128-131 6 Sabato
