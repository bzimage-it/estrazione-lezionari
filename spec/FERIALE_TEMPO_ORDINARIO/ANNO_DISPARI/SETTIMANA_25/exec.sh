# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=25
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 572-590. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_25
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXV SETTIMANA LUNEDÌ
# stampate 562-564; fisiche 572-574
DELTA=$((572-562))
extract 562-564 1 Lunedi

# XXV SETTIMANA MARTEDÌ
# stampate 565-568; fisiche 575-578
extract 565-568 2 Martedi

# XXV SETTIMANA MERCOLEDÌ
# stampate 569-571; fisiche 579-581
extract 569-571 3 Mercoledi

# XXV SETTIMANA GIOVEDÌ
# stampate 572-574; fisiche 582-584
extract 572-574 4 Giovedi

# XXV SETTIMANA VENERDÌ
# stampate 575-577; fisiche 585-587
extract 575-577 5 Venerdi

# XXV SETTIMANA SABATO
# stampate 578-580; fisiche 588-590
extract 578-580 6 Sabato
