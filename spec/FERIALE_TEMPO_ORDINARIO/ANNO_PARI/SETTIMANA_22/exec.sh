# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=22
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 529-551. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_22
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXII SETTIMANA LUNEDÌ
# stampate 521-524; fisiche 529-532
DELTA=$((529-521))
extract 521-524 1 Lunedi

# XXII SETTIMANA MARTEDÌ
# stampate 525-528; fisiche 533-536
extract 525-528 2 Martedi

# XXII SETTIMANA MERCOLEDÌ
# stampate 529-532; fisiche 537-540
extract 529-532 3 Mercoledi

# XXII SETTIMANA GIOVEDÌ
# stampate 533-536; fisiche 541-544
extract 533-536 4 Giovedi

# XXII SETTIMANA VENERDÌ
# stampate 537-540; fisiche 545-548
extract 537-540 5 Venerdi

# XXII SETTIMANA SABATO
# stampate 541-543; fisiche 549-551
extract 541-543 6 Sabato
