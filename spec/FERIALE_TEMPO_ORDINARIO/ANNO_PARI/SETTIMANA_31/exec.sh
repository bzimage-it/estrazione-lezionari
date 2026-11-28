# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=31
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 727-746. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_31
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXXI SETTIMANA LUNEDÌ
# stampate 715-717; fisiche 727-729
DELTA=$((727-715))
extract 715-717 1 Lunedi

# XXXI SETTIMANA MARTEDÌ
# stampate 718-721; fisiche 730-733
extract 718-721 2 Martedi

# XXXI SETTIMANA MERCOLEDÌ
# stampate 722-724; fisiche 734-736
extract 722-724 3 Mercoledi

# XXXI SETTIMANA GIOVEDÌ
# stampate 725-727; fisiche 737-739
extract 725-727 4 Giovedi

# XXXI SETTIMANA VENERDÌ
# stampate 728-730; fisiche 740-742
extract 728-730 5 Venerdi

# XXXI SETTIMANA SABATO
# stampate 731-734; fisiche 743-746
extract 731-734 6 Sabato
