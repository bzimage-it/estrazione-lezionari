# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=06
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 121-143. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_06
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# VI SETTIMANA LUNEDÌ
# stampate 119-122; fisiche 121-122 124-125; omessa fisica 123 (figura con intestazione tipografica Pagina 1)
DELTA=$((121-119))
extract 119-120 122-123 1 Lunedi

# VI SETTIMANA MARTEDÌ
# stampate 123-125; fisiche 126-128
DELTA=$((126-123))
extract 123-125 2 Martedi

# VI SETTIMANA MERCOLEDÌ
# stampate 126-129; fisiche 129-132
extract 126-129 3 Mercoledi

# VI SETTIMANA GIOVEDÌ
# stampate 130-134; fisiche 133-137
extract 130-134 4 Giovedi

# VI SETTIMANA VENERDÌ
# stampate 135-137; fisiche 138-140
extract 135-137 5 Venerdi

# VI SETTIMANA SABATO
# stampate 138-140; fisiche 141-143
extract 138-140 6 Sabato
