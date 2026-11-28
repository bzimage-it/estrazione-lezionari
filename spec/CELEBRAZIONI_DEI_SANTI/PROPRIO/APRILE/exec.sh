# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=04
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, sezione «APRILE».
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# 7 APRILE SAN GIOVANNI BATTISTA DE LA SALLE
# stampate 190-192; fisiche 196-198
DELTA=$((196-190))
extract 190-192 07 SAN_GIOVANNI_BATTISTA_DE_LA_SALLE

# 11 APRILE SANTO STANISLAO
# stampate 193-196; fisiche 199-202
extract 193-196 11 SANTO_STANISLAO

# 25 APRILE SAN MARCO EVANGELISTA
# stampate 201-204; fisiche 207-208 210-211; omesse fisiche 209 (bianca)
extract 201-202 204-205 25 SAN_MARCO_EVANGELISTA

# 29 APRILE SANTA CATERINA DA SIENA
# stampate 206-208; fisiche 213 215-216; omesse fisiche 214 (bianca)
DELTA=$((213-206))
extract 206 208-209 29 SANTA_CATERINA_DA_SIENA

# Solo rimandi ai Comuni, non estratto: fisiche 193
# 2 APRILE
# SAN FRANCESCO DA PAOLA
# eremita
# Dal Comune dei santi [per i religiosi]:
# Fil 3, 8-14             (pag. 1017)
# Salmo 15 (16)           (pag. 1018)
# Lc 12, 32-34            (pag. 1069)

# Solo rimandi ai Comuni, non estratto: fisiche 194
# 4 APRILE
# SANT’ISIDORO
# vescovo e dottore della Chiesa
# Dal Comune dei pastori o dei dottori della Chiesa:
# 2 Cor 4, 1-2.5-7        (pag. 855)
# Salmo 36 (37)           (pag. 898)
# Lc 6, 43-45             (pag. 928)

# Solo rimandi ai Comuni, non estratto: fisiche 195
# 5 APRILE
# SAN VINCENZO FERRER
# sacerdote
# Dal Comune dei pastori [per i missionari]:
# 2 Tm 4, 1-5             (pag. 867)
# Salmo 39 (40)           (pag. 856)
# Lc 12, 35-40            (pag. 1070)

# Solo rimandi ai Comuni, non estratto: fisiche 203
# 13 APRILE
# SAN MARTINO I
# papa e martire
# Dal Comune dei martiri o dei pastori [per un papa]:
# 2 Tm 2, 8-13; 3, 10-12           (pag. 794)
# Salmo 125 (126)                  (pag. 803)
# Gv 15, 18-21                     (pag. 813)

# Solo rimandi ai Comuni, non estratto: fisiche 204
# 21 APRILE
# SANT’ANSELMO
# vescovo e dottore della Chiesa
# Dal Comune dei pastori o dei dottori della Chiesa:
# Ef 3, 14-19             (pag. 1013)
# Salmo 33 (34)           (pag. 1012)
# Mt 7, 21-29             (pag. 921)

# Solo rimandi ai Comuni, non estratto: fisiche 205
# 23 APRILE
# SAN GIORGIO
# martire
# Dal Comune dei martiri:
# Ap 21, 5-7              (pag. 784)
# Salmo 125 (126)         (pag. 785)
# Lc 9, 23-26             (pag. 811)
# 23 APRILE
# SANT’ADALBERTO
# vescovo e martire
# Dal Comune dei pastori o dei martiri:
# 2 Cor 6, 4-10           (pag. 792)
# Salmo 30 (31)           (pag. 793)
# Gv 10, 11-16            (pag. 885)

# Solo rimandi ai Comuni, non estratto: fisiche 206
# 24 APRILE
# SAN FEDELE DA SIGMARINGEN
# sacerdote e martire
# Dal Comune dei martiri o dei pastori:
# Col 1, 24-29            (pag. 861)
# Salmo 33 (34)           (pag. 777)
# Gv 17, 20-26            (pag. 1078)

# Solo rimandi ai Comuni, non estratto: fisiche 212
# 28 APRILE
# SAN PIETRO CHANEL
# sacerdote e martire
# Dal Comune dei martiri o dei pastori [per i missionari]:
# 1 Cor 1, 18-25          (pag. 847)
# Salmo 116 (117)         (pag. 858)
# Mc 1, 14-20             (pag. 876)
# 28 APRILE
# SAN LUIGI MARIA GRIGNION
# DE MONTFORT
# sacerdote
# Dal Comune dei pastori [per i missionari]:
# 1 Cor 1, 18-25          (pag. 847)
# Salmo 39 (40)           (pag. 856)
# Mt 28, 16-20            (pag. 875)

# Solo rimandi ai Comuni, non estratto: fisiche 217
# 30 APRILE
# SAN PIO V
# papa
# Dal Comune dei pastori [per un papa]:
# 1 Cor 4, 1-5            (pag. 849)
# Salmo 109 (110)         (pag. 862)
# Gv 21, 15-17            (pag. 888)
