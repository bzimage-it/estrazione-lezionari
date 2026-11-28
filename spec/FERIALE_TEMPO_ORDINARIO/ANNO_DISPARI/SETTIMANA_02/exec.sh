# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=02
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 32-51. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_02
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# II SETTIMANA LUNEDÌ
# stampate 31-33; fisiche 32-34
DELTA=$((32-31))
extract 31-33 1 Lunedi

# II SETTIMANA MARTEDÌ
# stampate 34-36; fisiche 35-37
extract 34-36 2 Martedi

# II SETTIMANA MERCOLEDÌ
# stampate 37-39; fisiche 38-40
extract 37-39 3 Mercoledi

# II SETTIMANA GIOVEDÌ
# stampate 40-43; fisiche 41-44
extract 40-43 4 Giovedi

# II SETTIMANA VENERDÌ
# stampate 44-47; fisiche 45-48
extract 44-47 5 Venerdi

# II SETTIMANA SABATO
# stampate 48-50; fisiche 49-51
extract 48-50 6 Sabato
