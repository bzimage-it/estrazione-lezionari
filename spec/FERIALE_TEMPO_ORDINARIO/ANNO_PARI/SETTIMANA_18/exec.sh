# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=18
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 425-454. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_18
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XVIII SETTIMANA LUNEDÌ
# stampate 418-424; fisiche 425-431
DELTA=$((425-418))
extract 418-424 1 Lunedi

# XVIII SETTIMANA MARTEDÌ
# stampate 425-430; fisiche 432-437
extract 425-430 2 Martedi

# XVIII SETTIMANA MERCOLEDÌ
# stampate 431-434; fisiche 438-441
extract 431-434 3 Mercoledi

# XVIII SETTIMANA GIOVEDÌ
# stampate 435-438; fisiche 442-445
extract 435-438 4 Giovedi

# XVIII SETTIMANA VENERDÌ
# stampate 439-442; fisiche 446-449
extract 439-442 5 Venerdi

# XVIII SETTIMANA SABATO
# stampate 443-446; fisiche 450 452-454; omessa fisica 451 (figura con intestazione tipografica Pagina 1)
extract 443 445-447 6 Sabato
