# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=01
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 13-36. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_01
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# I SETTIMANA LUNEDÌ
# stampate 11-13; fisiche 13-15
DELTA=$((13-11))
extract 11-13 1 Lunedi

# I SETTIMANA MARTEDÌ
# stampate 14-18; fisiche 16-20
extract 14-18 2 Martedi

# I SETTIMANA MERCOLEDÌ
# stampate 19-23; fisiche 21-25
extract 19-23 3 Mercoledi

# I SETTIMANA GIOVEDÌ
# stampate 24-27; fisiche 26-29
extract 24-27 4 Giovedi

# I SETTIMANA VENERDÌ
# stampate 28-31; fisiche 30-33
extract 28-31 5 Venerdi

# I SETTIMANA SABATO
# stampate 32-34; fisiche 34-36
extract 32-34 6 Sabato
