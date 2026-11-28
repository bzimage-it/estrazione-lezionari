# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=26
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 618-639. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_26
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXVI SETTIMANA LUNEDÌ
# stampate 609-612; fisiche 618-621
DELTA=$((618-609))
extract 609-612 1 Lunedi

# XXVI SETTIMANA MARTEDÌ
# stampate 613-616; fisiche 622-625
extract 613-616 2 Martedi

# XXVI SETTIMANA MERCOLEDÌ
# stampate 617-619; fisiche 626-628
extract 617-619 3 Mercoledi

# XXVI SETTIMANA GIOVEDÌ
# stampate 620-622; fisiche 629-631
extract 620-622 4 Giovedi

# XXVI SETTIMANA VENERDÌ
# stampate 623-626; fisiche 632-635
extract 623-626 5 Venerdi

# XXVI SETTIMANA SABATO
# stampate 627-630; fisiche 636-639
extract 627-630 6 Sabato
