# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=20
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 482-507. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_20
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XX SETTIMANA LUNEDÌ
# stampate 474-477; fisiche 482-485
DELTA=$((482-474))
extract 474-477 1 Lunedi

# XX SETTIMANA MARTEDÌ
# stampate 478-482; fisiche 486-490
extract 478-482 2 Martedi

# XX SETTIMANA MERCOLEDÌ
# stampate 483-487; fisiche 491-495
extract 483-487 3 Mercoledi

# XX SETTIMANA GIOVEDÌ
# stampate 488-491; fisiche 496-499
extract 488-491 4 Giovedi

# XX SETTIMANA VENERDÌ
# stampate 492-495; fisiche 500-503
extract 492-495 5 Venerdi

# XX SETTIMANA SABATO
# stampate 496-499; fisiche 504-507
extract 496-499 6 Sabato
