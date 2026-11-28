# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=33
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 741-764. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_33
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXXIII SETTIMANA LUNEDÌ
# stampate 728-731; fisiche 741-744
DELTA=$((741-728))
extract 728-731 1 Lunedi

# XXXIII SETTIMANA MARTEDÌ
# stampate 732-735; fisiche 745-748
extract 732-735 2 Martedi

# XXXIII SETTIMANA MERCOLEDÌ
# stampate 736-740; fisiche 749-753
extract 736-740 3 Mercoledi

# XXXIII SETTIMANA GIOVEDÌ
# stampate 741-744; fisiche 754-757
extract 741-744 4 Giovedi

# XXXIII SETTIMANA VENERDÌ
# stampate 745-747; fisiche 758-760
extract 745-747 5 Venerdi

# XXXIII SETTIMANA SABATO
# stampate 748-751; fisiche 761-764
extract 748-751 6 Sabato
