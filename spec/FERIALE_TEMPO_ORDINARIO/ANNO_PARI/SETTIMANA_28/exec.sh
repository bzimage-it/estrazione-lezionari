# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=28
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 663-683. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_28
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXVIII SETTIMANA LUNEDÌ
# stampate 652-654; fisiche 663-665
DELTA=$((663-652))
extract 652-654 1 Lunedi

# XXVIII SETTIMANA MARTEDÌ
# stampate 655-657; fisiche 666-668
extract 655-657 2 Martedi

# XXVIII SETTIMANA MERCOLEDÌ
# stampate 658-660; fisiche 669-671
extract 658-660 3 Mercoledi

# XXVIII SETTIMANA GIOVEDÌ
# stampate 661-664; fisiche 672-675
extract 661-664 4 Giovedi

# XXVIII SETTIMANA VENERDÌ
# stampate 665-668; fisiche 676-679
extract 665-668 5 Venerdi

# XXVIII SETTIMANA SABATO
# stampate 669-672; fisiche 680-683
extract 669-672 6 Sabato
