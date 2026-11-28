# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=06
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 136-155. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_06
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# VI SETTIMANA LUNEDÌ
# stampate 132-134; fisiche 136-138
DELTA=$((136-132))
extract 132-134 1 Lunedi

# VI SETTIMANA MARTEDÌ
# stampate 135-137; fisiche 139-141
extract 135-137 2 Martedi

# VI SETTIMANA MERCOLEDÌ
# stampate 138-140; fisiche 142-144
extract 138-140 3 Mercoledi

# VI SETTIMANA GIOVEDÌ
# stampate 141-143; fisiche 145-147
extract 141-143 4 Giovedi

# VI SETTIMANA VENERDÌ
# stampate 144-147; fisiche 148-151
extract 144-147 5 Venerdi

# VI SETTIMANA SABATO
# stampate 148-151; fisiche 152-155
extract 148-151 6 Sabato
