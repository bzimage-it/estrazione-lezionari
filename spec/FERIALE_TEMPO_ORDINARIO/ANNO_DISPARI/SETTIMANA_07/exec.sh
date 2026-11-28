# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=07
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 144-165. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_07
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# VII SETTIMANA LUNEDÌ
# stampate 141-144; fisiche 144-147
DELTA=$((144-141))
extract 141-144 1 Lunedi

# VII SETTIMANA MARTEDÌ
# stampate 145-149; fisiche 148-152
extract 145-149 2 Martedi

# VII SETTIMANA MERCOLEDÌ
# stampate 150-152; fisiche 153-155
extract 150-152 3 Mercoledi

# VII SETTIMANA GIOVEDÌ
# stampate 153-155; fisiche 156-158
extract 153-155 4 Giovedi

# VII SETTIMANA VENERDÌ
# stampate 156-159; fisiche 159-162
extract 156-159 5 Venerdi

# VII SETTIMANA SABATO
# stampate 160-162; fisiche 163-165
extract 160-162 6 Sabato
