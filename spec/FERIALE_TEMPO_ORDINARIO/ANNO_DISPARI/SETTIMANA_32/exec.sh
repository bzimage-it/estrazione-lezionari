# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=32
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 718-740. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_32
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXXII SETTIMANA LUNEDÌ
# stampate 706-708; fisiche 718-720
DELTA=$((718-706))
extract 706-708 1 Lunedi

# XXXII SETTIMANA MARTEDÌ
# stampate 709-711; fisiche 721-722 724; omessa fisica 723 (figura con intestazione tipografica Pagina 1)
extract 709-710 712 2 Martedi

# XXXII SETTIMANA MERCOLEDÌ
# stampate 712-715; fisiche 725-728
DELTA=$((725-712))
extract 712-715 3 Mercoledi

# XXXII SETTIMANA GIOVEDÌ
# stampate 716-719; fisiche 729-732
extract 716-719 4 Giovedi

# XXXII SETTIMANA VENERDÌ
# stampate 720-723; fisiche 733-736
extract 720-723 5 Venerdi

# XXXII SETTIMANA SABATO
# stampate 724-727; fisiche 737-740
extract 724-727 6 Sabato
