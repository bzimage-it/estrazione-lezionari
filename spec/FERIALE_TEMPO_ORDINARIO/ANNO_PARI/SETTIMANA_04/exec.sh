# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=04
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 87-111. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_04
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# IV SETTIMANA LUNEDÌ
# stampate 84-88; fisiche 87-91
DELTA=$((87-84))
extract 84-88 1 Lunedi

# IV SETTIMANA MARTEDÌ
# stampate 89-92; fisiche 92-95
extract 89-92 2 Martedi

# IV SETTIMANA MERCOLEDÌ
# stampate 93-97; fisiche 96-100
extract 93-97 3 Mercoledi

# IV SETTIMANA GIOVEDÌ
# stampate 98-100; fisiche 101-103
extract 98-100 4 Giovedi

# IV SETTIMANA VENERDÌ
# stampate 101-105; fisiche 104-108
extract 101-105 5 Venerdi

# IV SETTIMANA SABATO
# stampate 106-108; fisiche 109-111
extract 106-108 6 Sabato
