# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=07
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 818fc8589b2dae6a2ed68181dda3ca36.pdf, fisiche 156-179. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_PARI/SETTIMANA_07
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# VII SETTIMANA LUNEDÌ
# stampate 152-155; fisiche 156-159
DELTA=$((156-152))
extract 152-155 1 Lunedi

# VII SETTIMANA MARTEDÌ
# stampate 156-160; fisiche 160-164
extract 156-160 2 Martedi

# VII SETTIMANA MERCOLEDÌ
# stampate 161-163; fisiche 165-167
extract 161-163 3 Mercoledi

# VII SETTIMANA GIOVEDÌ
# stampate 164-167; fisiche 168 170-172; omessa fisica 169 (figura con intestazione tipografica Pagina 1)
extract 164 166-168 4 Giovedi

# VII SETTIMANA VENERDÌ
# stampate 168-171; fisiche 173-176
DELTA=$((173-168))
extract 168-171 5 Venerdi

# VII SETTIMANA SABATO
# stampate 172-174; fisiche 177-179
extract 172-174 6 Sabato
