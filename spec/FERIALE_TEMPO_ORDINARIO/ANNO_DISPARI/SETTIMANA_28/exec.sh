# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=28
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 640-657. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_28
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXVIII SETTIMANA LUNEDÌ
# stampate 629-631; fisiche 640-642
DELTA=$((640-629))
extract 629-631 1 Lunedi

# XXVIII SETTIMANA MARTEDÌ
# stampate 632-634; fisiche 643-645
extract 632-634 2 Martedi

# XXVIII SETTIMANA MERCOLEDÌ
# stampate 635-637; fisiche 646-648
extract 635-637 3 Mercoledi

# XXVIII SETTIMANA GIOVEDÌ
# stampate 638-640; fisiche 649-651
extract 638-640 4 Giovedi

# XXVIII SETTIMANA VENERDÌ
# stampate 641-643; fisiche 652-654
extract 641-643 5 Venerdi

# XXVIII SETTIMANA SABATO
# stampate 644-646; fisiche 655-657
extract 644-646 6 Sabato
