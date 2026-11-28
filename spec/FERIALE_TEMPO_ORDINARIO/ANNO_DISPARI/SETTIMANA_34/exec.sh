# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=34
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 765-789. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_34
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXXIV SETTIMANA LUNEDÌ
# stampate 752-755; fisiche 765-768
DELTA=$((765-752))
extract 752-755 1 Lunedi

# XXXIV SETTIMANA MARTEDÌ
# stampate 756-759; fisiche 769-772
extract 756-759 2 Martedi

# XXXIV SETTIMANA MERCOLEDÌ
# stampate 760-763; fisiche 773-776
extract 760-763 3 Mercoledi

# XXXIV SETTIMANA GIOVEDÌ
# stampate 764-768; fisiche 777-781
extract 764-768 4 Giovedi

# XXXIV SETTIMANA VENERDÌ
# stampate 769-772; fisiche 782-785
extract 769-772 5 Venerdi

# XXXIV SETTIMANA SABATO
# stampate 773-776; fisiche 786-789
extract 773-776 6 Sabato
