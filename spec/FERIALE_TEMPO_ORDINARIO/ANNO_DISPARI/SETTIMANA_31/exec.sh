# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=31
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 697-717. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_31
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXXI SETTIMANA LUNEDÌ
# stampate 685-687; fisiche 697-699
DELTA=$((697-685))
extract 685-687 1 Lunedi

# XXXI SETTIMANA MARTEDÌ
# stampate 688-691; fisiche 700-703
extract 688-691 2 Martedi

# XXXI SETTIMANA MERCOLEDÌ
# stampate 692-694; fisiche 704-706
extract 692-694 3 Mercoledi

# XXXI SETTIMANA GIOVEDÌ
# stampate 695-697; fisiche 707-709
extract 695-697 4 Giovedi

# XXXI SETTIMANA VENERDÌ
# stampate 698-701; fisiche 710-713
extract 698-701 5 Venerdi

# XXXI SETTIMANA SABATO
# stampate 702-705; fisiche 714-717
extract 702-705 6 Sabato
