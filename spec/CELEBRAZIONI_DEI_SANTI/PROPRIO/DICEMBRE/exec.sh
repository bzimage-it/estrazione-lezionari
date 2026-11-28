# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=12
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, sezione «DICEMBRE».
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# 3 DICEMBRE SAN FRANCESCO SAVERIO
# stampate 625-627; fisiche 653-655
DELTA=$((653-625))
extract 625-627 03 SAN_FRANCESCO_SAVERIO

# 7 DICEMBRE SANT’AMBROGIO
# stampate 630-633; fisiche 658-661
extract 630-633 07 SANT_AMBROGIO

# 8 DICEMBRE IMMACOLATA CONCEZIONE DELLA BEATA VERGINE MARIA
# stampate 634-638; fisiche 662-666
extract 634-638 08 IMMACOLATA_CONCEZIONE_DELLA_BEATA_VERGINE_MARIA

# 13 DICEMBRE SANTA LUCIA
# stampate 642-645; fisiche 670-673
extract 642-645 13 SANTA_LUCIA

# 14 DICEMBRE SAN GIOVANNI DELLA CROCE
# stampate 646-650; fisiche 674-678
extract 646-650 14 SAN_GIOVANNI_DELLA_CROCE

# 26 DICEMBRE SANTO STEFANO PRIMO MARTIRE
# stampate 653-657; fisiche 681-682 684-686; omesse fisiche 683 (bianca)
extract 653-654 656-658 26 SANTO_STEFANO_PRIMO_MARTIRE

# 27 DICEMBRE SAN GIOVANNI APOSTOLO ed EVANGELISTA
# stampate 658-660; fisiche 687 689-690; omesse fisiche 688 (bianca)
DELTA=$((687-658))
extract 658 660-661 27 SAN_GIOVANNI_APOSTOLO_ed_EVANGELISTA

# 28 DICEMBRE SANTI INNOCENTI MARTIRI
# stampate 661-664; fisiche 691-694
DELTA=$((691-661))
extract 661-664 28 SANTI_INNOCENTI_MARTIRI

# 30 dicembre SANTA FAMIGLIA DI GESÙ MARIA E GIUSEPPE
# stampate 666-669; fisiche 696-699
extract 666-669 30 SANTA_FAMIGLIA_DI_GESU_MARIA_E_GIUSEPPE

# Solo rimandi ai Comuni, non estratto: fisiche 656
# 4 DICEMBRE
# SAN GIOVANNI DAMASCENO
# sacerdote e dottore della Chiesa
# Dal Comune dei pastori o dei dottori della Chiesa:
# 2 Tm 1, 13-14; 2, 1-3            (pag. 865)
# Salmo 18 (19)                    (pag. 894)
# Mt 25, 14-30                     (pag. 1052)

# Solo rimandi ai Comuni, non estratto: fisiche 657
# 6 DICEMBRE
# SAN NICOLA
# vescovo
# Dal Comune dei pastori:
# Is 6, 1-8                 (pag. 826)
# Salmo 39 (40)             (pag. 827)
# Lc 10, 1-9                (pag. 881)

# Solo rimandi ai Comuni, non estratto: fisiche 667
# 9 DICEMBRE
# SAN GIOVANNI DIEGO
# CUAUHTLATOATZIN
# Dal Comune dei santi

# Solo rimandi ai Comuni, non estratto: fisiche 668
# 11 DICEMBRE
# SAN DAMASO I
# papa
# Dal Comune dei pastori [per un papa]:
# At 20, 17-18a.28-32.36           (pag. 840)
# Salmo 109 (110)                  (pag. 862)
# Gv 15, 9-17                      (pag. 886)

# Solo rimandi ai Comuni, non estratto: fisiche 669
# 12 DICEMBRE
# BEATA VERGINE MARIA
# DI GUADALUPE
# Dal Comune della beata Vergine Maria:
# Is 7, 10-14; 8, 10c                          (pag. 718)
# Salmo Responsoriale:    1 Sam 2, 1.4-8       (pag. 727)
# Lc 1, 39-47                                  (pag. 750)

# Solo rimandi ai Comuni, non estratto: fisiche 679
# 21 DICEMBRE
# SAN PIETRO CANISIO
# sacerdote e dottore della Chiesa
# Dal Comune dei pastori o dei dottori della Chiesa:
# 2 Tm 4, 1-5             (pag. 867)
# Salmo 39 (40)           (pag. 856)
# Mt 5, 13-19             (pag. 919)

# Solo rimandi ai Comuni, non estratto: fisiche 680
# 23 DICEMBRE
# SAN GIOVANNI DA KETI
# c
# sacerdote
# Dal Comune dei pastori o dei santi [per gli operatori di misericordia]:
# Gc 2, 14-17             (pag. 1025)
# Salmo 111 (112)         (pag. 1026)
# Lc 6, 27-38             (pag. 1064)

# Solo rimandi ai Comuni, non estratto: fisiche 695
# 29 DICEMBRE
# SAN TOMMASO BECKET
# vescovo e martire
# Dal Comune dei martiri o dei pastori:
# 2 Tm 2, 8-13; 3, 10-12           (pag. 794)
# Salmo 33 (34)                    (pag. 799)
# Mt 16, 24-27                     (pag. 1044)

# Solo rimandi ai Comuni, non estratto: fisiche 700
# 31 DICEMBRE
# SAN SILVESTRO I
# papa
# Dal Comune dei pastori [per un papa]:
# Ez 34, 11-16            (pag. 836)
# Salmo 22 (23)           (pag. 837)
# Mt 16, 13-19            (pag. 872)
