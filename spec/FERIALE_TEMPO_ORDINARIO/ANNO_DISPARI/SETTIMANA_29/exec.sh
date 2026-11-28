# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=29
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 658-678. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_29
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXIX SETTIMANA LUNEDÌ
# stampate 647-649; fisiche 658-660
DELTA=$((658-647))
extract 647-649 1 Lunedi

# XXIX SETTIMANA MARTEDÌ
# stampate 650-652; fisiche 661-663; omessa fisica 664 (figura con intestazione tipografica Pagina 1)
extract 650-652 2 Martedi

# XXIX SETTIMANA MERCOLEDÌ
# stampate 653-656; fisiche 665-668
DELTA=$((665-653))
extract 653-656 3 Mercoledi

# XXIX SETTIMANA GIOVEDÌ
# stampate 657-659; fisiche 669-671
extract 657-659 4 Giovedi

# XXIX SETTIMANA VENERDÌ
# stampate 660-662; fisiche 672-674
extract 660-662 5 Venerdi

# XXIX SETTIMANA SABATO
# stampate 663-666; fisiche 675-678
extract 663-666 6 Sabato
