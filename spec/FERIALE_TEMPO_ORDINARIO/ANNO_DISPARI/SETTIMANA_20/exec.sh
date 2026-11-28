# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=20
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 462-486. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_20
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XX SETTIMANA LUNEDÌ
# stampate 454-456; fisiche 462-464
DELTA=$((462-454))
extract 454-456 1 Lunedi

# XX SETTIMANA MARTEDÌ
# stampate 457-460; fisiche 465-466 468-469; omessa fisica 467 (figura con intestazione tipografica Pagina 1)
extract 457-458 460-461 2 Martedi

# XX SETTIMANA MERCOLEDÌ
# stampate 461-465; fisiche 470-474
DELTA=$((470-461))
extract 461-465 3 Mercoledi

# XX SETTIMANA GIOVEDÌ
# stampate 466-470; fisiche 475-479
extract 466-470 4 Giovedi

# XX SETTIMANA VENERDÌ
# stampate 471-473; fisiche 480-482
extract 471-473 5 Venerdi

# XX SETTIMANA SABATO
# stampate 474-477; fisiche 483-486
extract 474-477 6 Sabato
