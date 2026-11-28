# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=07
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, sezione «LUGLIO».
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# 3 LUGLIO SAN TOMMASO APOSTOLO
# stampate 323-326; fisiche 336-339; omesse fisiche 340 (bianca)
DELTA=$((336-323))
extract 323-326 03 SAN_TOMMASO_APOSTOLO

# 6 LUGLIO SANTA MARIA GORETTI
# stampate 329-331; fisiche 343-345
DELTA=$((343-329))
extract 329-331 06 SANTA_MARIA_GORETTI

# 11 LUGLIO SAN BENEDETTO
# stampate 333-336; fisiche 347-350
extract 333-336 11 SAN_BENEDETTO

# 15 LUGLIO SAN BONAVENTURA
# stampate 339-341; fisiche 353-355
extract 339-341 15 SAN_BONAVENTURA

# 20 LUGLIO SANT’APOLLINARE
# stampate 343-346; fisiche 357-360
extract 343-346 20 SANT_APOLLINARE

# 22 LUGLIO SANTA MARIA MADDALENA
# stampate 348-352; fisiche 362-366
extract 348-352 22 SANTA_MARIA_MADDALENA

# 23 LUGLIO SANTA BRIGIDA
# stampate 353-356; fisiche 367-370
extract 353-356 23 SANTA_BRIGIDA

# 25 LUGLIO SAN GIACOMO APOSTOLO
# stampate 358-362; fisiche 372-376; omesse fisiche 377 (bianca)
extract 358-362 25 SAN_GIACOMO_APOSTOLO

# 26 LUGLIO SANTI GIOACCHINO e ANNA
# stampate 363-365; fisiche 378-380
DELTA=$((378-363))
extract 363-365 26 SANTI_GIOACCHINO_e_ANNA

# 29 LUGLIO SANTA MARTA
# stampate 366-370; fisiche 381-385
extract 366-370 29 SANTA_MARTA

# 31 LUGLIO SANT’IGNAZIO DI LOYOLA
# stampate 372-375; fisiche 387-390; omesse fisiche 391 (bianca)
extract 372-375 31 SANT_IGNAZIO_DI_LOYOLA

# Solo rimandi ai Comuni, non estratto: fisiche 341
# 4 LUGLIO
# SANTA ELISABETTA
# DI PORTOGALLO
# Dal Comune delle sante [per gli operatori di misericordia]:
# 1 Gv 3, 14-18           (pag. 1031)
# Salmo 111 (112)         (pag. 1032)
# Mt 25, 31-46            (pag. 1055)

# Solo rimandi ai Comuni, non estratto: fisiche 342
# 5 LUGLIO
# SANT’ANTONIO MARIA ZACCARIA
# sacerdote
# Dal Comune dei pastori o dei santi [per gli educatori e per i religiosi]:
# 2 Tm 1, 13-14; 2, 1-3             (pag. 865)
# Salmo 1                           (pag. 974)
# Mc 10, 13-16                      (pag. 1060)

# Solo rimandi ai Comuni, non estratto: fisiche 346
# 9 LUGLIO
# SANTI AGOSTINO ZHAO RONG, sacerdote
# e COMPAGNI, martiri
# Dal Comune dei martiri:
# 1 Gv 5, 1-5             (pag. 804)
# Salmo 125 (126)         (pag. 803)
# Gv 12, 24-26            (pag. 812)

# Solo rimandi ai Comuni, non estratto: fisiche 351
# 13 LUGLIO
# SANT’ENRICO
# Dal Comune dei santi:
# Mic 6, 6-8               (pag. 988)
# Salmo 1                  (pag. 974)
# Mt 7, 21-27              (pag. 1040)

# Solo rimandi ai Comuni, non estratto: fisiche 352
# 14 LUGLIO
# SAN CAMILLO DE LELLIS
# sacerdote
# Dal Comune dei santi [per gli operatori di misericordia]:
# 1 Gv 3, 14-18           (pag. 1031)
# Salmo 111 (112)         (pag. 1032)
# Gv 15, 9-17             (pag. 1076)

# Solo rimandi ai Comuni, non estratto: fisiche 356
# 16 LUGLIO
# BEATA VERGINE MARIA
# DEL MONTE CARMELO
# Dal Comune della beata Vergine Maria:
# Zc 2, 14-17                               (pag. 726)
# Salmo Responsoriale: Lc 1, 46-55          (pag. 719)
# Mt 12, 46-50                              (pag. 747)

# Solo rimandi ai Comuni, non estratto: fisiche 361
# 21 LUGLIO
# SAN LORENZO DA BRINDISI
# sacerdote e dottore della Chiesa
# Dal Comune dei pastori o dei dottori della Chiesa:
# 2 Cor 4, 1-2.5-7                 (pag. 855)
# Salmo 39 (40)                    (pag. 856)
# Mc 4, 1-10.13-20                 (pag. 925)

# Solo rimandi ai Comuni, non estratto: fisiche 371
# 24 LUGLIO
# -
# SAN CHARBEL MAKHLUF
# sacerdote
# Dal Comune dei pastori o dei santi:
# Sir 3, 19-26                     (pag. 979)
# Salmo 14 (15)                    (pag. 989)
# Mt 19, 27-29                     (pag. 1048)

# Solo rimandi ai Comuni, non estratto: fisiche 386
# 30 LUGLIO
# SAN PIETRO CRISOLOGO
# vescovo e dottore della Chiesa
# Dal Comune dei pastori o dei dottori della Chiesa:
# Ef 3, 8-12              (pag. 911)
# Salmo 118 (119)         (pag. 916)
# Lc 6, 43-45             (pag. 928)
