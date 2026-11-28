# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=15
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 349-375. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_15
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XV SETTIMANA LUNEDÌ
# stampate 342-346; fisiche 349-353
DELTA=$((349-342))
extract 342-346 1 Lunedi

# XV SETTIMANA MARTEDÌ
# stampate 347-350; fisiche 354-357
extract 347-350 2 Martedi

# XV SETTIMANA MERCOLEDÌ
# stampate 351-354; fisiche 358-361
extract 351-354 3 Mercoledi

# XV SETTIMANA GIOVEDÌ
# stampate 355-358; fisiche 362-365
extract 355-358 4 Giovedi

# XV SETTIMANA VENERDÌ
# stampate 359-363; fisiche 366-370
extract 359-363 5 Venerdi

# XV SETTIMANA SABATO
# stampate 364-368; fisiche 371-375
extract 364-368 6 Sabato
