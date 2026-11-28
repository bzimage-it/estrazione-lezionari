# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=21
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 487-507. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_21
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXI SETTIMANA LUNEDÌ
# stampate 478-480; fisiche 487-489
DELTA=$((487-478))
extract 478-480 1 Lunedi

# XXI SETTIMANA MARTEDÌ
# stampate 481-483; fisiche 490-492
extract 481-483 2 Martedi

# XXI SETTIMANA MERCOLEDÌ
# stampate 484-486; fisiche 493-495
extract 484-486 3 Mercoledi

# XXI SETTIMANA GIOVEDÌ
# stampate 487-490; fisiche 496-499
extract 487-490 4 Giovedi

# XXI SETTIMANA VENERDÌ
# stampate 491-494; fisiche 500-503
extract 491-494 5 Venerdi

# XXI SETTIMANA SABATO
# stampate 495-498; fisiche 504-507
extract 495-498 6 Sabato
