# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=14
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 310-335. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_14
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XIV SETTIMANA LUNEDÌ
# stampate 305-308; fisiche 310-311 313-314; omessa fisica 312 (figura con intestazione tipografica Pagina 1)
DELTA=$((310-305))
extract 305-306 308-309 1 Lunedi

# XIV SETTIMANA MARTEDÌ
# stampate 309-312; fisiche 315-318
DELTA=$((315-309))
extract 309-312 2 Martedi

# XIV SETTIMANA MERCOLEDÌ
# stampate 313-316; fisiche 319-322
extract 313-316 3 Mercoledi

# XIV SETTIMANA GIOVEDÌ
# stampate 317-320; fisiche 323-326
extract 317-320 4 Giovedi

# XIV SETTIMANA VENERDÌ
# stampate 321-324; fisiche 327-330
extract 321-324 5 Venerdi

# XIV SETTIMANA SABATO
# stampate 325-329; fisiche 331-335
extract 325-329 6 Sabato
