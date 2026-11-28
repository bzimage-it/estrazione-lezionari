# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=13
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 301-324. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_13
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XIII SETTIMANA LUNEDÌ
# stampate 295-298; fisiche 301-304
DELTA=$((301-295))
extract 295-298 1 Lunedi

# XIII SETTIMANA MARTEDÌ
# stampate 299-302; fisiche 305 307-309; omessa fisica 306 (figura con intestazione tipografica Pagina 1)
extract 299 301-303 2 Martedi

# XIII SETTIMANA MERCOLEDÌ
# stampate 303-306; fisiche 310-313
DELTA=$((310-303))
extract 303-306 3 Mercoledi

# XIII SETTIMANA GIOVEDÌ
# stampate 307-310; fisiche 314-317
extract 307-310 4 Giovedi

# XIII SETTIMANA VENERDÌ
# stampate 311-314; fisiche 318-321
extract 311-314 5 Venerdi

# XIII SETTIMANA SABATO
# stampate 315-317; fisiche 322-324
extract 315-317 6 Sabato
