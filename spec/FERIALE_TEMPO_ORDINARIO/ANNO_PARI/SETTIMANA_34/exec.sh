# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=34
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 792-812. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_34
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXXIV SETTIMANA LUNEDÌ
# stampate 778-780; fisiche 792-794
DELTA=$((792-778))
extract 778-780 1 Lunedi

# XXXIV SETTIMANA MARTEDÌ
# stampate 781-783; fisiche 795-797
extract 781-783 2 Martedi

# XXXIV SETTIMANA MERCOLEDÌ
# stampate 784-786; fisiche 798-800
extract 784-786 3 Mercoledi

# XXXIV SETTIMANA GIOVEDÌ
# stampate 787-790; fisiche 801-804
extract 787-790 4 Giovedi

# XXXIV SETTIMANA VENERDÌ
# stampate 791-794; fisiche 805-808
extract 791-794 5 Venerdi

# XXXIV SETTIMANA SABATO
# stampate 795-798; fisiche 809-812
extract 795-798 6 Sabato
