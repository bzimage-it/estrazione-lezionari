# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=05
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, sezione «MAGGIO».
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# 1 MAGGIO SAN GIUSEPPE LAVORATORE
# stampate 213-217; fisiche 221-225
DELTA=$((221-213))
extract 213-217 01 SAN_GIUSEPPE_LAVORATORE

# 2 MAGGIO SANT’ATANASIO
# stampate 218-220; fisiche 226-228
extract 218-220 02 SANT_ATANASIO

# 3 MAGGIO SANTI FILIPPO E GIACOMO APOSTOLI
# stampate 221-224; fisiche 229-232; omesse fisiche 233 (bianca)
extract 221-224 03 SANTI_FILIPPO_E_GIACOMO_APOSTOLI

# 14 MAGGIO SAN MATTIA APOSTOLO
# stampate 227-231; fisiche 236-237 239-241; omesse fisiche 238 (bianca)
DELTA=$((236-227))
extract 227-228 230-232 14 SAN_MATTIA_APOSTOLO

# 20 MAGGIO SAN BERNARDINO DA SIENA
# stampate 233-235; fisiche 243-245
DELTA=$((243-233))
extract 233-235 20 SAN_BERNARDINO_DA_SIENA

# 26 MAGGIO SAN FILIPPO NERI
# stampate 240-243; fisiche 250-253
extract 240-243 26 SAN_FILIPPO_NERI

# 31 MAGGIO VISITAZIONE DELLA BEATA VERGINE MARIA
# stampate 245-249; fisiche 255-259
extract 245-249 31 VISITAZIONE_DELLA_BEATA_VERGINE_MARIA

# SABATO DOPO LA SOLENNITÀ DEL S. CUORE DI GESÙ CUORE IMMACOLATO DELLA BEATA VERGINE MARIA
# stampate 250-253; fisiche 260-263; omesse fisiche 264 (bianca)
extract 250-253 CI CUORE_IMMACOLATO_DELLA_BEATA_VERGINE_MARIA

# Solo rimandi ai Comuni, non estratto: fisiche 234
# 12 MAGGIO
# SANTI NEREO E ACHILLEO
# martiri
# Dal Comune dei martiri:
# Ap 7, 9-17              (pag. 780)
# Salmo 123 (124)         (pag. 783)
# Mt 10, 17-22            (pag. 807)
# 12 MAGGIO
# SAN PANCRAZIO
# martire
# Dal Comune dei martiri:
# Ap 19, 1.5-9a           (pag. 996)
# Salmo 102 (103)         (pag. 967)
# Mt 11, 25-30            (pag. 1042)

# Solo rimandi ai Comuni, non estratto: fisiche 235
# 13 MAGGIO
# BEATA VERGINE MARIA DI FATIMA
# Dal Comune della beata Vergine Maria:
# Is 61, 9-11             (pag. 722)
# Salmo 44 (45)           (pag. 731)
# Lc 11, 27-28            (pag. 759)

# Solo rimandi ai Comuni, non estratto: fisiche 242
# 18 MAGGIO
# SAN GIOVANNI I
# papa e martire
# Dal Comune dei martiri o dei pastori [per un papa]:
# Ap 3, 14b.20-22         (pag. 994)
# Salmo 22 (23)           (pag. 995)
# Lc 22, 24-30            (pag. 883)

# Solo rimandi ai Comuni, non estratto: fisiche 246
# 21 MAGGIO
# SANTI CRISTOFORO MAGALLANES
# sacerdote e COMPAGNI, martiri
# Dal Comune dei martiri:
# Ap 7, 9-17              (pag. 780)
# Salmo 33 (34)           (pag. 799)
# Gv 12, 24-26            (pag. 812)

# Solo rimandi ai Comuni, non estratto: fisiche 247
# 22 MAGGIO
# SANTA RITA DA CASCIA
# religiosa
# Dal Comune dei santi e delle sante [per i religiosi]:
# Fil 4, 4-9               (pag. 1019)
# Salmo 1                  (pag. 974)
# Lc 6, 27-38              (pag. 1064)

# Solo rimandi ai Comuni, non estratto: fisiche 248
# 25 MAGGIO
# SAN BEDA VENERABILE
# sacerdote e dottore della Chiesa
# Dal Comune dei pastori o dei dottori della Chiesa:
# 1 Cor 2, 10b-16         (pag. 909)
# Salmo 118 (119)         (pag. 896)
# Mt 7, 21-29             (pag. 921)
# 25 MAGGIO
# SAN GREGORIO VII
# papa
# Dal Comune dei pastori [per un papa]:
# At 20, 17-18a.28-32.36           (pag. 840)
# Salmo 109 (110)                  (pag. 868)
# Mt 16, 13-19                     (pag. 872)

# Solo rimandi ai Comuni, non estratto: fisiche 249
# 25 MAGGIO
# SANTA MARIA MADDALENA
# DE’ PAZZI
# vergine
# Dal Comune delle vergini o dei santi [per i religiosi]:
# 1 Cor 7, 25-35          (pag. 940)
# Salmo 148               (pag. 944)
# Mc 3, 31-35             (pag. 1058)

# Solo rimandi ai Comuni, non estratto: fisiche 254
# 27 MAGGIO
# SANT’AGOSTINO DI CANTERBURY
# vescovo
# Dal Comune dei pastori [per i missionari]:
# 1 Ts 2, 2b-8            (pag. 863)
# Salmo 95 (96)           (pag. 864)
# Mt 9, 35-38             (pag. 871)
