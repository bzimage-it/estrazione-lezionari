# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=26
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 591-615. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_26
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXVI SETTIMANA LUNEDÌ
# stampate 581-584; fisiche 591-594
DELTA=$((591-581))
extract 581-584 1 Lunedi

# XXVI SETTIMANA MARTEDÌ
# stampate 585-587; fisiche 595-597
extract 585-587 2 Martedi

# XXVI SETTIMANA MERCOLEDÌ
# stampate 588-592; fisiche 598-602
extract 588-592 3 Mercoledi

# XXVI SETTIMANA GIOVEDÌ
# stampate 593-597; fisiche 603-604 606-608; omessa fisica 605 (figura con intestazione tipografica Pagina 1)
extract 593-594 596-598 4 Giovedi

# XXVI SETTIMANA VENERDÌ
# stampate 598-600; fisiche 609-611
DELTA=$((609-598))
extract 598-600 5 Venerdi

# XXVI SETTIMANA SABATO
# stampate 601-604; fisiche 612-615
extract 601-604 6 Sabato
