# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=30
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 707-726. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_30
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXX SETTIMANA LUNEDÌ
# stampate 695-698; fisiche 707-710
DELTA=$((707-695))
extract 695-698 1 Lunedi

# XXX SETTIMANA MARTEDÌ
# stampate 699-701; fisiche 711-713
extract 699-701 2 Martedi

# XXX SETTIMANA MERCOLEDÌ
# stampate 702-704; fisiche 714-716
extract 702-704 3 Mercoledi

# XXX SETTIMANA GIOVEDÌ
# stampate 705-708; fisiche 717-720
extract 705-708 4 Giovedi

# XXX SETTIMANA VENERDÌ
# stampate 709-711; fisiche 721-723
extract 709-711 5 Venerdi

# XXX SETTIMANA SABATO
# stampate 712-714; fisiche 724-726
extract 712-714 6 Sabato
