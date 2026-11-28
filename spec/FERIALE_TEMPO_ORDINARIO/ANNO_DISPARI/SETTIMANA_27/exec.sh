# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=27
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 616-639. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_27
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXVII SETTIMANA LUNEDÌ
# stampate 605-609; fisiche 616-620
DELTA=$((616-605))
extract 605-609 1 Lunedi

# XXVII SETTIMANA MARTEDÌ
# stampate 610-612; fisiche 621-623
extract 610-612 2 Martedi

# XXVII SETTIMANA MERCOLEDÌ
# stampate 613-616; fisiche 624-627
extract 613-616 3 Mercoledi

# XXVII SETTIMANA GIOVEDÌ
# stampate 617-620; fisiche 628-631
extract 617-620 4 Giovedi

# XXVII SETTIMANA VENERDÌ
# stampate 621-624; fisiche 632-635
extract 621-624 5 Venerdi

# XXVII SETTIMANA SABATO
# stampate 625-628; fisiche 636-639
extract 625-628 6 Sabato
