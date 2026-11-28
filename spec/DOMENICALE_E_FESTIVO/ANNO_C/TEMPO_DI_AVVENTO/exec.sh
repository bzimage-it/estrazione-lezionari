# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=AVV
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 191392a3cde0f1ff189242c41d8d64e4.pdf, sezione «TEMPO_DI_AVVENTO». Verificare con: python3 genera_spec.py verifica spec/DOMENICALE_E_FESTIVO/ANNO_C/TEMPO_DI_AVVENTO
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# I DOMENICA DI AVVENTO
# stampate 11-14; fisiche 13-14 17-18; omesse fisiche 15-16 (figura)
DELTA=$((13-11))
extract 11-12 15-16 01 I

# II DOMENICA DI AVVENTO
# stampate 15-19; fisiche 19-23
DELTA=$((19-15))
extract 15-19 02 II

# III DOMENICA DI AVVENTO
# stampate 20-23; fisiche 24-27
extract 20-23 03 III

# IV DOMENICA DI AVVENTO
# stampate 24-27; fisiche 28 31-33; omesse fisiche 29-30 34 (bianca/figura)
extract 24 27-29 04 IV
