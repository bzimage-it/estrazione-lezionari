# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=09
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, sezione «SETTEMBRE».
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# 3 SETTEMBRE SAN GREGORIO MAGNO
# stampate 461-463; fisiche 480-482
DELTA=$((480-461))
extract 461-463 03 SAN_GREGORIO_MAGNO

# 8 SETTEMBRE NATIVITÀ DELLA BEATA VERGINE MARIA
# stampate 464-469; fisiche 483-488
extract 464-469 08 NATIVITA_DELLA_BEATA_VERGINE_MARIA

# 13 SETTEMBRE SAN GIOVANNI CRISOSTOMO
# stampate 472-476; fisiche 491-495
extract 472-476 13 SAN_GIOVANNI_CRISOSTOMO

# 14 SETTEMBRE ESALTAZIONE DELLA SANTA CROCE
# stampate 477-481; fisiche 496-497 499-501; omesse fisiche 498 (bianca)
extract 477-478 480-482 14 ESALTAZIONE_DELLA_SANTA_CROCE

# 15 SETTEMBRE BEATA VERGINE MARIA ADDOLORATA
# stampate 482-487; fisiche 502-506 508; omesse fisiche 507 (bianca)
DELTA=$((502-482))
extract 482-486 488 15 BEATA_VERGINE_MARIA_ADDOLORATA

# 16 SETTEMBRE SANTI CORNELIO e CIPRIANO
# stampate 488-491; fisiche 509-512
DELTA=$((509-488))
extract 488-491 16 SANTI_CORNELIO_e_CIPRIANO

# 20 SETTEMBRE SANTI ANDREA KIM TAEGON e PAOLO CHONG HASANG e COMPAGNI
# stampate 494-497; fisiche 515-518
extract 494-497 20 SANTI_ANDREA_KIM_TAEGON_e_PAOLO_CHONG_HASANG_e_COMPAGNI

# 21 SETTEMBRE SAN MATTEO APOSTOLO ed EVANGELISTA
# stampate 498-500; fisiche 519-521; omesse fisiche 522 (bianca)
extract 498-500 21 SAN_MATTEO_APOSTOLO_ed_EVANGELISTA

# 23 SETTEMBRE SAN PIO DA PIETRELCINA
# stampate 501-503; fisiche 523-525
DELTA=$((523-501))
extract 501-503 23 SAN_PIO_DA_PIETRELCINA

# 27 SETTEMBRE SAN VINCENZO DE’ PAOLI
# stampate 505-507; fisiche 527-529
extract 505-507 27 SAN_VINCENZO_DE_PAOLI

# 29 SETTEMBRE SANTI ARCANGELI MICHELE GABRIELE e RAFFAELE
# stampate 509-513; fisiche 531-535
extract 509-513 29 SANTI_ARCANGELI_MICHELE_GABRIELE_e_RAFFAELE

# 30 SETTEMBRE SAN GIROLAMO
# stampate 514-516; fisiche 536-538
extract 514-516 30 SAN_GIROLAMO

# Solo rimandi ai Comuni, non estratto: fisiche 489
# 9 SETTEMBRE
# SAN PIETRO CLAVER
# sacerdote
# Dal Comune dei pastori o dei santi [per gli operatori di misericordia]:
# Is 58, 6-11     (pag. 983)
# Salmo 1         (pag. 1016)
# Mt 25, 31-40 (pag. 1057)

# Solo rimandi ai Comuni, non estratto: fisiche 490
# 12 SETTEMBRE
# SANTISSIMO NOME DI MARIA
# Dal Comune della beata Vergine Maria:
# Gal 4, 4-7                              (pag. 738)
# Oppure: Ef 1, 3-6.11-12                 (pag. 740)
# Salmo Responsoriale: Lc 1, 46-54        (pag. 723)
# Lc 1, 39-47                             (pag. 750)

# Solo rimandi ai Comuni, non estratto: fisiche 513
# 17 SETTEMBRE
# SAN ROBERTO BELLARMINO
# vescovo e dottore della Chiesa
# Dal Comune dei pastori o dei dottori della Chiesa:
# Sap 7, 7-10. 15-16     (pag. 895)
# Salmo 18 (19)          (pag. 894)
# Mt 7, 21-29            (pag. 921)

# Solo rimandi ai Comuni, non estratto: fisiche 514
# 19 SETTEMBRE
# SAN GENNARO
# vescovo e martire
# Dal Comune dei martiri o dei pastori:
# Eb 10, 32-36            (pag. 796)
# Salmo 125 (126)         (pag. 803)
# Gv 12, 24-26            (pag. 812)

# Solo rimandi ai Comuni, non estratto: fisiche 526
# 26 SETTEMBRE
# SANTI COSMA e DAMIANO
# martiri
# Dal Comune dei martiri:
# Sap 3, 1-9              (pag. 774)
# Salmo 125 (126)         (pag. 803)
# Mt 10, 28-33            (pag. 809)

# Solo rimandi ai Comuni, non estratto: fisiche 530
# 28 SETTEMBRE
# SAN VENCESLAO
# martire
# Dal Comune dei martiri:
# 1 Pt 3, 14-17            (pag. 800)
# Salmo 125 (126)          (pag. 803)
# Mt 10, 34-39             (pag. 810)
# 28 SETTEMBRE
# SANTI LORENZO RUIZ e COMPAGNI
# martiri
# Dal Comune dei martiri
# 2 Mac 7, 1-2.9-14        (pag. 770)
# Salmo 33 (34)            (pag. 799)
# Gv 15, 18-21             (pag. 813)
