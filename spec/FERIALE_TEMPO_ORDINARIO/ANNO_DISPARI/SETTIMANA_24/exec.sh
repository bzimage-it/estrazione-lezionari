# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=24
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 550-571. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_24
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXIV SETTIMANA LUNEDÌ
# stampate 540-542; fisiche 550-552
DELTA=$((550-540))
extract 540-542 1 Lunedi

# XXIV SETTIMANA MARTEDÌ
# stampate 543-546; fisiche 553-556
extract 543-546 2 Martedi

# XXIV SETTIMANA MERCOLEDÌ
# stampate 547-549; fisiche 557-559
extract 547-549 3 Mercoledi

# XXIV SETTIMANA GIOVEDÌ
# stampate 550-553; fisiche 560-563
extract 550-553 4 Giovedi

# XXIV SETTIMANA VENERDÌ
# stampate 554-557; fisiche 564-567
extract 554-557 5 Venerdi

# XXIV SETTIMANA SABATO
# stampate 558-561; fisiche 568-571
extract 558-561 6 Sabato
