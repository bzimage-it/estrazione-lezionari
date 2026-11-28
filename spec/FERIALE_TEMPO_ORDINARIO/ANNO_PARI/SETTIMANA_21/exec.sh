# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=21
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 508-528. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_21
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXI SETTIMANA LUNEDÌ
# stampate 500-502; fisiche 508-510
DELTA=$((508-500))
extract 500-502 1 Lunedi

# XXI SETTIMANA MARTEDÌ
# stampate 503-505; fisiche 511-513
extract 503-505 2 Martedi

# XXI SETTIMANA MERCOLEDÌ
# stampate 506-508; fisiche 514-516
extract 506-508 3 Mercoledi

# XXI SETTIMANA GIOVEDÌ
# stampate 509-512; fisiche 517-520
extract 509-512 4 Giovedi

# XXI SETTIMANA VENERDÌ
# stampate 513-516; fisiche 521-524
extract 513-516 5 Venerdi

# XXI SETTIMANA SABATO
# stampate 517-520; fisiche 525-528
extract 517-520 6 Sabato
