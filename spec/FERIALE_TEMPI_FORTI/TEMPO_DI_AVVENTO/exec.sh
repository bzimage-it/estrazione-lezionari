# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=AVV
THISLEVEL=2
LEVEL2=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 28fa7ce7bc1e72670a3bf7edaebb36da.pdf, sezione «TEMPO_DI_AVVENTO». Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPI_FORTI/TEMPO_DI_AVVENTO
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# I SETTIMANA DI AVVENTO LUNEDÌ
# stampate 61-66; fisiche 63-68
DELTA=$((63-61))
extract 61-66 11 I_Settimana_Lunedi

# I SETTIMANA DI AVVENTO MARTEDÌ
# stampate 67-70; fisiche 69-70 73-74; omesse fisiche 71-72 (figura)
extract 67-68 71-72 12 I_Settimana_Martedi

# I SETTIMANA DI AVVENTO MERCOLEDÌ
# stampate 71-74; fisiche 75-78
DELTA=$((75-71))
extract 71-74 13 I_Settimana_Mercoledi

# I SETTIMANA DI AVVENTO GIOVEDÌ
# stampate 75-78; fisiche 79-82
extract 75-78 14 I_Settimana_Giovedi

# I SETTIMANA DI AVVENTO VENERDÌ
# stampate 79-82; fisiche 83-86
extract 79-82 15 I_Settimana_Venerdi

# I SETTIMANA DI AVVENTO SABATO
# stampate 83-86; fisiche 87-88 91-92; omesse fisiche 89-90 (figura)
extract 83-84 87-88 16 I_Settimana_Sabato

# II SETTIMANA DI AVVENTO LUNEDÌ
# stampate 87-91; fisiche 93-94 97-99; omesse fisiche 95-96 (figura)
DELTA=$((93-87))
extract 87-88 91-93 21 II_Settimana_Lunedi

# II SETTIMANA DI AVVENTO MARTEDÌ
# stampate 92-95; fisiche 100-103
DELTA=$((100-92))
extract 92-95 22 II_Settimana_Martedi

# II SETTIMANA DI AVVENTO MERCOLEDÌ
# stampate 96-98; fisiche 104-106
extract 96-98 23 II_Settimana_Mercoledi

# II SETTIMANA DI AVVENTO GIOVEDÌ
# stampate 99-102; fisiche 107-110
extract 99-102 24 II_Settimana_Giovedi

# II SETTIMANA DI AVVENTO VENERDÌ
# stampate 103-105; fisiche 111-113
extract 103-105 25 II_Settimana_Venerdi

# II SETTIMANA DI AVVENTO SABATO
# stampate 106-108; fisiche 114 117-118; omesse fisiche 115-116 (figura)
extract 106 109-110 26 II_Settimana_Sabato

# III SETTIMANA DI AVVENTO LUNEDÌ
# stampate 109-113; fisiche 119-120 123-125; omesse fisiche 121-122 (figura)
DELTA=$((119-109))
extract 109-110 113-115 31 III_Settimana_Lunedi

# III SETTIMANA DI AVVENTO MARTEDÌ
# stampate 114-117; fisiche 126-129
DELTA=$((126-114))
extract 114-117 32 III_Settimana_Martedi

# III SETTIMANA DI AVVENTO MERCOLEDÌ
# stampate 118-122; fisiche 130-134
extract 118-122 33 III_Settimana_Mercoledi

# III SETTIMANA DI AVVENTO GIOVEDÌ
# stampate 123-127; fisiche 135-139
extract 123-127 34 III_Settimana_Giovedi

# III SETTIMANA DI AVVENTO VENERDÌ
# stampate 128-131; fisiche 140-143; omesse fisiche 144 (bianca)
extract 128-131 35 III_Settimana_Venerdi

# Il volume non contiene un sabato della III settimana (codice 36):
# dopo il venerdi passa alle ferie del 17-24 dicembre. La pagina fisica 145
# contiene solo avvertenze per queste ferie e non viene estratta.

# FERIE DI AVVENTO 17 DICEMBRE
# stampate 134-138; fisiche 146-148 151-152; omesse fisiche 149-150 (figura)
extract 134-136 139-140 1217 Ferie_di_Avvento_17_Dicembre

# FERIE DI AVVENTO 18 DICEMBRE
# stampate 139-141; fisiche 153-154 157; omesse fisiche 155-156 (figura)
DELTA=$((153-139))
extract 139-140 143 1218 Ferie_di_Avvento_18_Dicembre

# FERIE DI AVVENTO 19 DICEMBRE
# stampate 142-146; fisiche 158-160 163-164; omesse fisiche 161-162 (figura)
DELTA=$((158-142))
extract 142-144 147-148 1219 Ferie_di_Avvento_19_Dicembre

# FERIE DI AVVENTO 20 DICEMBRE
# stampate 147-149; fisiche 165-166 169; omesse fisiche 167-168 (figura)
DELTA=$((165-147))
extract 147-148 151 1220 Ferie_di_Avvento_20_Dicembre

# FERIE DI AVVENTO 21 DICEMBRE
# stampate 150-155; fisiche 170-174 177; omesse fisiche 175-176 (figura)
DELTA=$((170-150))
extract 150-154 157 1221 Ferie_di_Avvento_21_Dicembre

# FERIE DI AVVENTO 22 DICEMBRE
# stampate 156-159; fisiche 178-180 183; omesse fisiche 181-182 (figura)
DELTA=$((178-156))
extract 156-158 161 1222 Ferie_di_Avvento_22_Dicembre

# FERIE DI AVVENTO 23 DICEMBRE
# stampate 160-163; fisiche 184-186 189; omesse fisiche 187-188 (figura)
DELTA=$((184-160))
extract 160-162 165 1223 Ferie_di_Avvento_23_Dicembre

# FERIE DI AVVENTO 24 DICEMBRE — Alla Messa del mattino
# stampate 164-167; fisiche 190-193; omesse fisiche 194 (bianca)
DELTA=$((190-164))
extract 164-167 1224 Ferie_di_Avvento_24_Dicembre_Messa_del_mattino
