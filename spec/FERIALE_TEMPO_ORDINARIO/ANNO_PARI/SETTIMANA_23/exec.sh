# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=23
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 552-574. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_23
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXIII SETTIMANA LUNEDÌ
# stampate 544-546; fisiche 552-554
DELTA=$((552-544))
extract 544-546 1 Lunedi

# XXIII SETTIMANA MARTEDÌ
# stampate 547-550; fisiche 555-558
extract 547-550 2 Martedi

# XXIII SETTIMANA MERCOLEDÌ
# stampate 551-554; fisiche 559-562
extract 551-554 3 Mercoledi

# XXIII SETTIMANA GIOVEDÌ
# stampate 555-558; fisiche 563-566
extract 555-558 4 Giovedi

# XXIII SETTIMANA VENERDÌ
# stampate 559-562; fisiche 567 569-571; omessa fisica 568 (figura con intestazione tipografica Pagina 1)
extract 559 561-563 5 Venerdi

# XXIII SETTIMANA SABATO
# stampate 563-565; fisiche 572-574
DELTA=$((572-563))
extract 563-565 6 Sabato
