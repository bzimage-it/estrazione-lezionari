# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=14
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 325-348. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_14
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XIV SETTIMANA LUNEDÌ
# stampate 318-321; fisiche 325-328
DELTA=$((325-318))
extract 318-321 1 Lunedi

# XIV SETTIMANA MARTEDÌ
# stampate 322-325; fisiche 329-332
extract 322-325 2 Martedi

# XIV SETTIMANA MERCOLEDÌ
# stampate 326-328; fisiche 333-335
extract 326-328 3 Mercoledi

# XIV SETTIMANA GIOVEDÌ
# stampate 329-332; fisiche 336-339
extract 329-332 4 Giovedi

# XIV SETTIMANA VENERDÌ
# stampate 333-337; fisiche 340-344
extract 333-337 5 Venerdi

# XIV SETTIMANA SABATO
# stampate 338-341; fisiche 345-348
extract 338-341 6 Sabato
