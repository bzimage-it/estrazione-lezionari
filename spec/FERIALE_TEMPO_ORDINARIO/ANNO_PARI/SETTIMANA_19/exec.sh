# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=19
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 455-481. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_19
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XIX SETTIMANA LUNEDÌ
# stampate 447-450; fisiche 455-458
DELTA=$((455-447))
extract 447-450 1 Lunedi

# XIX SETTIMANA MARTEDÌ
# stampate 451-454; fisiche 459-462
extract 451-454 2 Martedi

# XIX SETTIMANA MERCOLEDÌ
# stampate 455-458; fisiche 463-466
extract 455-458 3 Mercoledi

# XIX SETTIMANA GIOVEDÌ
# stampate 459-463; fisiche 467-471
extract 459-463 4 Giovedi

# XIX SETTIMANA VENERDÌ
# stampate 464-469; fisiche 472-477
extract 464-469 5 Venerdi

# XIX SETTIMANA SABATO
# stampate 470-473; fisiche 478-481
extract 470-473 6 Sabato
