# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=08
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, sezione «AGOSTO».
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# 1 AGOSTO SANT’ALFONSO MARIA DE’ LIGUORI
# stampate 379-381; fisiche 394-396
DELTA=$((394-379))
extract 379-381 01 SANT_ALFONSO_MARIA_DE_LIGUORI

# 4 AGOSTO SAN GIOVANNI MARIA VIANNEY
# stampate 383-385; fisiche 398-400
extract 383-385 04 SAN_GIOVANNI_MARIA_VIANNEY

# 6 AGOSTO TRASFIGURAZIONE DEL SIGNORE
# stampate 387-394; fisiche 402-409; omesse fisiche 410 (bianca)
extract 387-394 06 TRASFIGURAZIONE_DEL_SIGNORE

# 8 AGOSTO SAN DOMENICO
# stampate 396-399; fisiche 412-415
DELTA=$((412-396))
extract 396-399 08 SAN_DOMENICO

# 9 AGOSTO SANTA TERESA BENEDETTA DELLA CROCE
# stampate 400-403; fisiche 416-419
extract 400-403 09 SANTA_TERESA_BENEDETTA_DELLA_CROCE

# 10 AGOSTO SAN LORENZO
# stampate 404-406; fisiche 420-422
extract 404-406 10 SAN_LORENZO

# 11 AGOSTO SANTA CHIARA
# stampate 407-409; fisiche 423-425
extract 407-409 11 SANTA_CHIARA

# 14 AGOSTO SAN MASSIMILIANO MARIA KOLBE
# stampate 412-415; fisiche 428-431
extract 412-415 14 SAN_MASSIMILIANO_MARIA_KOLBE

# 15 AGOSTO ASSUNZIONE DELLA BEATA VERGINE MARIA Alla Messa vespertina nella vigilia
# stampate 416-420; fisiche 432-436; omesse fisiche 437 (bianca)
extract 416-420 15a ASSUNZIONE_DELLA_BEATA_VERGINE_MARIA_Alla_Messa_vespertina_nella_vigilia

# 15 AGOSTO ASSUNZIONE DELLA BEATA VERGINE MARIA Alla Messa del giorno
# stampate 421-426; fisiche 438-439 441-444; omesse fisiche 440 (bianca)
DELTA=$((438-421))
extract 421-422 424-427 15b ASSUNZIONE_DELLA_BEATA_VERGINE_MARIA_Alla_Messa_del_giorno

# 20 AGOSTO SAN BERNARDO
# stampate 429-432; fisiche 447-450
DELTA=$((447-429))
extract 429-432 20 SAN_BERNARDO

# 21 AGOSTO SAN PIO X
# stampate 433-436; fisiche 451-454
extract 433-436 21 SAN_PIO_X

# 22 AGOSTO BEATA VERGINE MARIA REGINA
# stampate 437-441; fisiche 455-459
extract 437-441 22 BEATA_VERGINE_MARIA_REGINA

# 24 AGOSTO SAN BARTOLOMEO APOSTOLO
# stampate 443-446; fisiche 461-464; omesse fisiche 465 (bianca)
extract 443-446 24 SAN_BARTOLOMEO_APOSTOLO

# 27 AGOSTO SANTA MONICA
# stampate 448-450; fisiche 467-469
DELTA=$((467-448))
extract 448-450 27 SANTA_MONICA

# 28 AGOSTO SANT’AGOSTINO
# stampate 451-453; fisiche 470-472
extract 451-453 28 SANT_AGOSTINO

# 29 AGOSTO MARTIRIO DI SAN GIOVANNI BATTISTA
# stampate 454-457; fisiche 473-476; omesse fisiche 477 (bianca)
extract 454-457 29 MARTIRIO_DI_SAN_GIOVANNI_BATTISTA

# Solo rimandi ai Comuni, non estratto: fisiche 397
# 2 AGOSTO
# SANT’EUSEBIO DI VERCELLI
# vescovo
# Dal Comune dei pastori:
# 1 Gv 5, 1-5             (pag. 804)
# Salmo 88 (89)           (pag. 825)
# Mt 5, 1-12a             (pag. 1037)
# 2 AGOSTO
# SAN PIETRO GIULIANO EYMARD
# sacerdote
# Dal Comune dei pastori o dei santi [per i religiosi]:
# At 4, 32-35             (pag. 992)
# Salmo 33 (34)           (pag. 997)
# Gv 15, 1-8              (pag. 1074)

# Solo rimandi ai Comuni, non estratto: fisiche 401
# 5 AGOSTO
# DEDICAZIONE DELLA BASILICA
# DI SANTA MARIA MAGGIORE
# Dal Comune della beata Vergine Maria:
# Ap 21, 1-5a                               (pag. 732)
# Salmo Respons. Gdt 13, 18-19              (pag. 706)
# Lc 11, 27-28                              (pag. 759)

# Solo rimandi ai Comuni, non estratto: fisiche 411
# 7 AGOSTO
# SAN SISTO II, papa
# e COMPAGNI, martiri
# Dal Comune dei martiri:
# Sap 3, 1-9              (pag. 774)
# Salmo 125 (126)         (pag. 785)
# Mt 10, 28-33            (pag. 809)
# 7 AGOSTO
# SAN GAETANO
# sacerdote
# Dal Comune dei pastori o dei santi [per i religiosi]:
# Sir 2, 7-13             (pag. 977)
# Salmo 111               (pag. 978)
# Lc 12, 32-34            (pag. 1069)

# Solo rimandi ai Comuni, non estratto: fisiche 426
# 12 AGOSTO
# SANTA GIOVANNA FRANCESCA
# DE CHANTAL
# religiosa
# Dal Comune dei santi e delle sante [per i religiosi]:
# Pr 31, 10-13.19-20.30-31         (pag. 975)
# Salmo 130 (131)                  (pag. 980)
# Mc 3, 31-35                      (pag. 1058)

# Solo rimandi ai Comuni, non estratto: fisiche 427
# 13 AGOSTO
# SANTI PONZIANO, papa
# e IPPOLITO, sacerdote
# martiri
# Dal Comune dei martiri o dei pastori:
# 1 Pt 4, 12-19           (pag. 802)
# Salmo 123 (124)         (pag. 783)
# Gv 15, 18-21            (pag. 813)

# Solo rimandi ai Comuni, non estratto: fisiche 445
# 16 AGOSTO
# SANTO STEFANO DI UNGHERIA
# Dal Comune dei santi:
# Dt 6, 3-9               (pag. 957)
# Salmo 111 (112)         (pag. 978)
# Mt 25, 14-30            (pag. 1052)

# Solo rimandi ai Comuni, non estratto: fisiche 446
# 19 AGOSTO
# SAN GIOVANNI EUDES
# sacerdote
# Dal Comune dei pastori o dei santi:
# Ef 3, 14-19             (pag. 1013)
# Salmo 130 (131)         (pag. 1028)
# Mt 11, 25-30            (pag. 1042)

# Solo rimandi ai Comuni, non estratto: fisiche 460
# 23 AGOSTO
# SANTA ROSA DA LIMA
# vergine
# Dal Comune delle vergini o delle sante [per i religiosi]:
# 2 Cor 10, 17 – 11, 2     (pag. 943)
# Salmo 148                (pag. 944)
# Mt 13, 44-46             (pag. 1043)

# Solo rimandi ai Comuni, non estratto: fisiche 466
# 25 AGOSTO
# SAN LUDOVICO
# Dal Comune dei santi:
# Is 58, 6-11             (pag. 983)
# Salmo 111 (112)         (pag. 985)
# Mt 22, 34-40            (pag. 1049)
# 25 AGOSTO
# SAN GIUSEPPE CALASANZIO
# sacerdote
# Dal Comune dei pastori o dei santi [per gli educatori]:
# 1 Cor 12, 31 – 13, 13 (pag. 1004)
# Salmo 33 (34)           (pag. 1012)
# Mt 18, 1-5              (pag. 1045)
