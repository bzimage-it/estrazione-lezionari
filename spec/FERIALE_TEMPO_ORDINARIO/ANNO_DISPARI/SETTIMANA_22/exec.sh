# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=22
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 508-529. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_22
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXII SETTIMANA LUNEDÌ
# stampate 499-502; fisiche 508-511; omessa fisica 512 (figura con intestazione tipografica Pagina 1)
DELTA=$((508-499))
extract 499-502 1 Lunedi

# XXII SETTIMANA MARTEDÌ
# stampate 503-506; fisiche 513-516
DELTA=$((513-503))
extract 503-506 2 Martedi

# XXII SETTIMANA MERCOLEDÌ
# stampate 507-509; fisiche 517-519
extract 507-509 3 Mercoledi

# XXII SETTIMANA GIOVEDÌ
# stampate 510-512; fisiche 520-522
extract 510-512 4 Giovedi

# XXII SETTIMANA VENERDÌ
# stampate 513-516; fisiche 523-526
extract 513-516 5 Venerdi

# XXII SETTIMANA SABATO
# stampate 517-519; fisiche 527-529
extract 517-519 6 Sabato
