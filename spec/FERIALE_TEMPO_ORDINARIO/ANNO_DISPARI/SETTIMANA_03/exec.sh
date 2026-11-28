# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=03
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 52-75. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_03
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# III SETTIMANA LUNEDÌ
# stampate 51-54; fisiche 52-55
DELTA=$((52-51))
extract 51-54 1 Lunedi

# III SETTIMANA MARTEDÌ
# stampate 55-58; fisiche 56-59
extract 55-58 2 Martedi

# III SETTIMANA MERCOLEDÌ
# stampate 59-62; fisiche 60-63; omessa fisica 64 (figura con intestazione tipografica Pagina 1)
extract 59-62 3 Mercoledi

# III SETTIMANA GIOVEDÌ
# stampate 63-65; fisiche 65-67
DELTA=$((65-63))
extract 63-65 4 Giovedi

# III SETTIMANA VENERDÌ
# stampate 66-69; fisiche 68-71
extract 66-69 5 Venerdi

# III SETTIMANA SABATO
# stampate 70-73; fisiche 72-75
extract 70-73 6 Sabato
