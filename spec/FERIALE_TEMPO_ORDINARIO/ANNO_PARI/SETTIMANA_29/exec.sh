# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=29
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 684-706. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_29
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXIX SETTIMANA LUNEDÌ
# stampate 673-676; fisiche 684-687
DELTA=$((684-673))
extract 673-676 1 Lunedi

# XXIX SETTIMANA MARTEDÌ
# stampate 677-680; fisiche 688 690-692; omessa fisica 689 (figura con intestazione tipografica Pagina 1)
extract 677 679-681 2 Martedi

# XXIX SETTIMANA MERCOLEDÌ
# stampate 681-684; fisiche 693-696
DELTA=$((693-681))
extract 681-684 3 Mercoledi

# XXIX SETTIMANA GIOVEDÌ
# stampate 685-687; fisiche 697-699
extract 685-687 4 Giovedi

# XXIX SETTIMANA VENERDÌ
# stampate 688-690; fisiche 700-702
extract 688-690 5 Venerdi

# XXIX SETTIMANA SABATO
# stampate 691-694; fisiche 703-706
extract 691-694 6 Sabato
