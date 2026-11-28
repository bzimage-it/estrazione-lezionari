# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=27
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 640-662. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_27
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XXVII SETTIMANA LUNEDÌ
# stampate 631-634; fisiche 640-643
DELTA=$((640-631))
extract 631-634 1 Lunedi

# XXVII SETTIMANA MARTEDÌ
# stampate 635-638; fisiche 644 646-648; omessa fisica 645 (figura con intestazione tipografica Pagina 1)
extract 635 637-639 2 Martedi

# XXVII SETTIMANA MERCOLEDÌ
# stampate 639-641; fisiche 649 651-652; omessa fisica 650 (figura con intestazione tipografica Pagina 1)
DELTA=$((649-639))
extract 639 641-642 3 Mercoledi

# XXVII SETTIMANA GIOVEDÌ
# stampate 642-644; fisiche 653-655
DELTA=$((653-642))
extract 642-644 4 Giovedi

# XXVII SETTIMANA VENERDÌ
# stampate 645-648; fisiche 656-659
extract 645-648 5 Venerdi

# XXVII SETTIMANA SABATO
# stampate 649-651; fisiche 660-662
extract 649-651 6 Sabato
