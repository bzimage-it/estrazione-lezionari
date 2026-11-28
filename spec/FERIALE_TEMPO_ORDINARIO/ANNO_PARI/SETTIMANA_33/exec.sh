# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=33
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 767-791. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_33
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXXIII SETTIMANA LUNEDÌ
# stampate 755-758; fisiche 767-770
DELTA=$((767-755))
extract 755-758 1 Lunedi

# XXXIII SETTIMANA MARTEDÌ
# stampate 759-762; fisiche 771-774
extract 759-762 2 Martedi

# XXXIII SETTIMANA MERCOLEDÌ
# stampate 763-766; fisiche 775 777-779; omessa fisica 776 (figura con intestazione tipografica Pagina 1)
extract 763 765-767 3 Mercoledi

# XXXIII SETTIMANA GIOVEDÌ
# stampate 767-770; fisiche 780 782-784; omessa fisica 781 (figura con intestazione tipografica Pagina 1)
DELTA=$((780-767))
extract 767 769-771 4 Giovedi

# XXXIII SETTIMANA VENERDÌ
# stampate 771-773; fisiche 785-787
DELTA=$((785-771))
extract 771-773 5 Venerdi

# XXXIII SETTIMANA SABATO
# stampate 774-777; fisiche 788-791
extract 774-777 6 Sabato
