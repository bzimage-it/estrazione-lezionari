# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=32
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 747-766. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_32
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXXII SETTIMANA LUNEDÌ
# stampate 735-738; fisiche 747-750
DELTA=$((747-735))
extract 735-738 1 Lunedi

# XXXII SETTIMANA MARTEDÌ
# stampate 739-741; fisiche 751-753
extract 739-741 2 Martedi

# XXXII SETTIMANA MERCOLEDÌ
# stampate 742-745; fisiche 754-757
extract 742-745 3 Mercoledi

# XXXII SETTIMANA GIOVEDÌ
# stampate 746-748; fisiche 758-760
extract 746-748 4 Giovedi

# XXXII SETTIMANA VENERDÌ
# stampate 749-751; fisiche 761-763
extract 749-751 5 Venerdi

# XXXII SETTIMANA SABATO
# stampate 752-754; fisiche 764-766
extract 752-754 6 Sabato
