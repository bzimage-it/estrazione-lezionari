# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=30
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 679-696. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_30
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXX SETTIMANA LUNEDÌ
# stampate 667-669; fisiche 679-681
DELTA=$((679-667))
extract 667-669 1 Lunedi

# XXX SETTIMANA MARTEDÌ
# stampate 670-672; fisiche 682-684
extract 670-672 2 Martedi

# XXX SETTIMANA MERCOLEDÌ
# stampate 673-675; fisiche 685-687
extract 673-675 3 Mercoledi

# XXX SETTIMANA GIOVEDÌ
# stampate 676-678; fisiche 688-690
extract 676-678 4 Giovedi

# XXX SETTIMANA VENERDÌ
# stampate 679-681; fisiche 691-693
extract 679-681 5 Venerdi

# XXX SETTIMANA SABATO
# stampate 682-684; fisiche 694-696
extract 682-684 6 Sabato
