# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=10
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, sezione «OTTOBRE».
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# 1 OTTOBRE SANTA TERESA DI GESÙ BAMBINO
# stampate 519-521; fisiche 541-543
DELTA=$((541-519))
extract 519-521 01 SANTA_TERESA_DI_GESU_BAMBINO

# 2 OTTOBRE SANTI ANGELI CUSTODI
# stampate 522-525; fisiche 544-547
extract 522-525 02 SANTI_ANGELI_CUSTODI

# 4 OTTOBRE SAN FRANCESCO D’ASSISI
# stampate 526-528; fisiche 548-550; omesse fisiche 551 (bianca)
extract 526-528 04 SAN_FRANCESCO_D_ASSISI

# 7 OTTOBRE BEATA VERGINE MARIA DEL ROSARIO
# stampate 530-533; fisiche 553-556
DELTA=$((553-530))
extract 530-533 07 BEATA_VERGINE_MARIA_DEL_ROSARIO

# 15 OTTOBRE SANTA TERESA D’AVILA
# stampate 536-539; fisiche 559-562
extract 536-539 15 SANTA_TERESA_D_AVILA

# 17 OTTOBRE SANT’IGNAZIO DI ANTIOCHIA
# stampate 541-544; fisiche 564-567
extract 541-544 17 SANT_IGNAZIO_DI_ANTIOCHIA

# 18 OTTOBRE SAN LUCA EVANGELISTA
# stampate 545-548; fisiche 568-571; omesse fisiche 572 (bianca)
extract 545-548 18 SAN_LUCA_EVANGELISTA

# 28 OTTOBRE SANTI SIMONE E GIUDA APOSTOLI
# stampate 552-554; fisiche 576 578-579; omesse fisiche 577 (bianca)
DELTA=$((576-552))
extract 552 554-555 28 SANTI_SIMONE_E_GIUDA_APOSTOLI

# Solo rimandi ai Comuni, non estratto: fisiche 552
# 6 OTTOBRE
# SAN BRUNO
# sacerdote
# Dal Comune dei pastori o dei santi [per i religiosi]:
# Fil 3, 8-14             (pag. 1017)
# Salmo 1                 (pag. 1016)
# Lc 9, 57-62             (pag. 1066)

# Solo rimandi ai Comuni, non estratto: fisiche 557
# 9 OTTOBRE
# SAN DIONIGI, vescovo
# e COMPAGNI, martiri
# Dal Comune dei martiri:
# 2 Cor 6, 4-10           (pag. 792)
# Salmo 125 (126)         (pag. 791)
# Mt 5, 13-16             (pag. 1039)
# 9 OTTOBRE
# SAN GIOVANNI LEONARDI
# sacerdote
# Dal Comune dei pastori o dei santi [per gli operatori di misericordia]:
# 2 Cor 4, 1-2. 5-7       (pag. 855)
# Salmo 95 (96)           (pag. 852)
# Lc 5, 1-11              (pag. 879)

# Solo rimandi ai Comuni, non estratto: fisiche 558
# 14 OTTOBRE
# SAN CALLISTO I
# papa e martire
# Dal Comune dei martiri o dei pastori:
# 1 Pt 5, 1-4             (pag. 869)
# Salmo 39 (40)           (pag. 856)
# Lc 22, 24-30            (pag. 883)

# Solo rimandi ai Comuni, non estratto: fisiche 563
# 16 OTTOBRE
# SANTA EDVIGE
# religiosa
# Dal Comune delle sante [per i religiosi]:
# Sir 26, 1-4.16-21       (pag. 981)
# Salmo 127 (128)         (pag. 982)
# Mc 3, 31-35             (pag. 1058)
# 16 OTTOBRE
# SANTA MARGHERITA MARIA
# ALACOQUE
# vergine
# Dal Comune delle vergini o delle sante [per i religiosi]:
# Ef 3, 14-19             (pag. 1013)
# Salmo 22 (23)           (pag. 995)
# Mt 11, 25-30            (pag. 1042)

# Solo rimandi ai Comuni, non estratto: fisiche 573
# 19 OTTOBRE
# SANTI GIOVANNI DE BRÉBEUF
# e ISACCO JOGUES, sacerdoti
# e COMPAGNI, martiri
# Dal Comune dei martiri o dei pastori [per i missionari]:
# 2 Cor 4, 7-15           (pag. 790)
# Salmo 125 (126)         (pag. 791)
# Mt 28, 16-20            (pag. 875)
# 19 OTTOBRE
# SAN PAOLO DELLA CROCE
# sacerdote
# Dal Comune dei pastori o dei santi [per i religiosi]:
# 1 Cor 1, 18-25          (pag. 847)
# Salmo 116 (117)         (pag. 858)
# Mt 16, 24-27            (pag. 1044)

# Solo rimandi ai Comuni, non estratto: fisiche 574
# 23 OTTOBRE
# SAN GIOVANNI DA CAPESTRANO
# sacerdote
# Dal Comune dei pastori [per i missionari]:
# 2 Cor 5, 14-20          (pag. 857)
# Salmo 15 (16)           (pag. 854)
# Lc 9, 57-62             (pag. 1066)

# Solo rimandi ai Comuni, non estratto: fisiche 575
# 24 OTTOBRE
# SANT’ANTONIO MARIA CLARET
# vescovo
# Dal Comune dei pastori [per i missionari]:
# Is 52, 7-10             (pag. 828)
# Salmo 95 (96)           (pag. 829)
# Mc 1, 14-20             (pag. 876)
