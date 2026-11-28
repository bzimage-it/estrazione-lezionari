# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=06
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, sezione «GIUGNO».
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# 1 GIUGNO SAN GIUSTINO
# stampate 257-260; fisiche 267-270
DELTA=$((267-257))
extract 257-260 01 SAN_GIUSTINO

# 3 GIUGNO SAN CARLO LWANGA
# stampate 262-265; fisiche 272-275
extract 262-265 03 SAN_CARLO_LWANGA

# 5 GIUGNO SAN BONIFACIO
# stampate 266-268; fisiche 276-278
extract 266-268 05 SAN_BONIFACIO

# 11 GIUGNO SAN BARNABA
# stampate 271-275; fisiche 281-285
extract 271-275 11 SAN_BARNABA

# 13 GIUGNO SANT’ANTONIO DI PADOVA
# stampate 276-279; fisiche 286-289
extract 276-279 13 SANT_ANTONIO_DI_PADOVA

# 21 GIUGNO SAN LUIGI GONZAGA
# stampate 281-283; fisiche 291-293
extract 281-283 21 SAN_LUIGI_GONZAGA

# 22 GIUGNO SAN PAOLINO DI NOLA
# stampate 284-286; fisiche 294-296
extract 284-286 22 SAN_PAOLINO_DI_NOLA

# 24 GIUGNO NATIVITÀ DI SAN GIOVANNI BATTISTA Alla Messa vespertina nella vigilia
# stampate 288-294; fisiche 298-304
extract 288-294 24a NATIVITA_DI_SAN_GIOVANNI_BATTISTA_Alla_Messa_vespertina_nella_vigilia

# 24 GIUGNO NATIVITÀ DI SAN GIOVANNI BATTISTA Alla Messa del giorno
# stampate 295-300; fisiche 305-310; omesse fisiche 311 (bianca)
extract 295-300 24b NATIVITA_DI_SAN_GIOVANNI_BATTISTA_Alla_Messa_del_giorno

# 28 GIUGNO SANT’IRENEO
# stampate 302-305; fisiche 313-316
DELTA=$((313-302))
extract 302-305 28 SANT_IRENEO

# 29 GIUGNO SANTI PIETRO E PAOLO APOSTOLI Alla Messa vespertina nella vigilia
# stampate 306-310; fisiche 317-319 321-322; omesse fisiche 320 (bianca)
extract 306-308 310-311 29a SANTI_PIETRO_E_PAOLO_APOSTOLI_Alla_Messa_vespertina_nella_vigilia

# 29 GIUGNO SANTI PIETRO E PAOLO APOSTOLI Alla Messa del giorno
# stampate 311-316; fisiche 323-324 326-329; omesse fisiche 325 (bianca)
DELTA=$((323-311))
extract 311-312 314-317 29b SANTI_PIETRO_E_PAOLO_APOSTOLI_Alla_Messa_del_giorno

# 30 GIUGNO SANTI PRIMI MARTIRI DELLA CHIESA ROMANA
# stampate 317-320; fisiche 330-333
DELTA=$((330-317))
extract 317-320 30 SANTI_PRIMI_MARTIRI_DELLA_CHIESA_ROMANA

# Solo rimandi ai Comuni, non estratto: fisiche 271
# 2 GIUGNO
# SANTI MARCELLINO e PIETRO
# martiri
# Dal Comune dei martiri:
# 2 Cor 6, 4-10           (pag. 792)
# Salmo 123 (124)         (pag. 783)
# Gv 17, 11b-19           (pag. 814)

# Solo rimandi ai Comuni, non estratto: fisiche 279
# 6 GIUGNO
# SAN NORBERTO
# vescovo
# Dal Comune dei pastori o dei santi [per i religiosi]:
# Ez 34, 11-16            (pag. 836)
# Salmo 22 (23)           (pag. 837)
# Lc 14, 25-33            (pag. 1072)

# Solo rimandi ai Comuni, non estratto: fisiche 280
# 9 GIUGNO
# SANT’EFREM
# diacono e dottore della Chiesa
# Dal Comune dei dottori della Chiesa:
# Col 3, 12-17            (pag. 1021)
# Salmo 36 (37)           (pag. 900)
# Lc 6, 43-45             (pag. 928)

# Solo rimandi ai Comuni, non estratto: fisiche 290
# 19 GIUGNO
# SAN ROMUALDO
# abate
# Dal Comune dei santi [per i religiosi]:
# Fil 3, 8-10             (pag. 1017)
# Salmo 130 (131)         (pag. 1028)
# Lc 14, 25-33            (pag. 1072)

# Solo rimandi ai Comuni, non estratto: fisiche 297
# 22 GIUGNO
# SANTI GIOVANNI FISHER, vescovo
# e TOMMASO MORE, martiri
# Dal comune dei martiri:
# 1 Pt 4, 12-19           (pag. 802)
# Salmo 125 (126)         (pag. 803)
# Mt 10, 34-39            (pag. 810)

# Solo rimandi ai Comuni, non estratto: fisiche 312
# 27 GIUGNO
# SAN CIRILLO DI ALESSANDRIA
# vescovo e dottore della Chiesa
# Dal comune dei pastori o dei dottori della Chiesa:
# 2 Tm 4, 1-5             (pag. 867)
# Salmo 88 (89)           (pag. 866)
# Mt 5, 13-19             (pag. 919)
