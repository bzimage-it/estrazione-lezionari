# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=24
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 575-597. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_24
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXIV SETTIMANA LUNEDÌ
# stampate 566-570; fisiche 575-579
DELTA=$((575-566))
extract 566-570 1 Lunedi

# XXIV SETTIMANA MARTEDÌ
# stampate 571-573; fisiche 580-582
extract 571-573 2 Martedi

# XXIV SETTIMANA MERCOLEDÌ
# stampate 574-577; fisiche 583-586
extract 574-577 3 Mercoledi

# XXIV SETTIMANA GIOVEDÌ
# stampate 578-581; fisiche 587-590
extract 578-581 4 Giovedi

# XXIV SETTIMANA VENERDÌ
# stampate 582-584; fisiche 591-593
extract 582-584 5 Venerdi

# XXIV SETTIMANA SABATO
# stampate 585-588; fisiche 594-597
extract 585-588 6 Sabato
