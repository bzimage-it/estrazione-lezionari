# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=25
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 598-617. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_25
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXV SETTIMANA LUNEDÌ
# stampate 589-591; fisiche 598-600
DELTA=$((598-589))
extract 589-591 1 Lunedi

# XXV SETTIMANA MARTEDÌ
# stampate 592-594; fisiche 601-603
extract 592-594 2 Martedi

# XXV SETTIMANA MERCOLEDÌ
# stampate 595-597; fisiche 604-606
extract 595-597 3 Mercoledi

# XXV SETTIMANA GIOVEDÌ
# stampate 598-601; fisiche 607-610
extract 598-601 4 Giovedi

# XXV SETTIMANA VENERDÌ
# stampate 602-604; fisiche 611-613
extract 602-604 5 Venerdi

# XXV SETTIMANA SABATO
# stampate 605-608; fisiche 614-617
extract 605-608 6 Sabato
