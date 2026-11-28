# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=03
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, sezione «MARZO».
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# 7 MARZO SANTE PERPETUA e FELICITA
# stampate 164-167; fisiche 168-171
DELTA=$((168-164))
extract 164-167 07 SANTE_PERPETUA_e_FELICITA

# 19 MARZO SAN GIUSEPPE SPOSO DELLA BEATA VERGINE MARIA
# stampate 172-177; fisiche 176-180 182; omesse fisiche 181 (bianca)
extract 172-176 178 19 SAN_GIUSEPPE_SPOSO_DELLA_BEATA_VERGINE_MARIA

# 25 MARZO ANNUNCIAZIONE DEL SIGNORE
# stampate 179-183; fisiche 184-188; omesse fisiche 189-190 (bianca)
DELTA=$((184-179))
extract 179-183 25 ANNUNCIAZIONE_DEL_SIGNORE

# Solo rimandi ai Comuni, non estratto: fisiche 167
# 4 MARZO
# SAN CASIMIRO
# Dal Comune dei santi:
# Fil 3, 8-14             (pag. 1017)
# Salmo 14 (15)           (pag. 1008)
# Gv 15, 9-17             (pag. 1076)

# Solo rimandi ai Comuni, non estratto: fisiche 172
# 8 MARZO
# SAN GIOVANNI DI DIO
# religioso
# Dal Comune dei santi [per i religiosi; per gli operatori di misericordia]:
# 1 Gv 3, 14-18           (pag. 1031)
# Salmo 111 (112)         (pag. 1032)
# Mt 25, 31-40            (pag. 1057)

# Solo rimandi ai Comuni, non estratto: fisiche 173
# 9 MARZO
# SANTA FRANCESCA ROMANA
# religiosa
# Dal Comune delle sante:
# Pr 31, 10-13.19-20.30-31         (pag. 975)
# Salmo 33 (34)                    (pag. 970)
# Mt 22, 34-40                     (pag. 1049)

# Solo rimandi ai Comuni, non estratto: fisiche 174
# 17 MARZO
# SAN PATRIZIO
# vescovo
# Dal Comune dei pastori [per i missionari]:
# 1 Pt 4, 7-11            (pag. 1029)
# Salmo 95 (96)           (pag. 848)
# Lc 5, 1-11              (pag. 879)

# Solo rimandi ai Comuni, non estratto: fisiche 175
# 18 MARZO
# SAN CIRILLO DI GERUSALEMME
# vescovo e dottore della Chiesa
# Dal Comune dei pastori o dei dottori della Chiesa:
# 1 Gv 5, 1-5             (pag. 1035)
# Salmo 18 (19)           (pag. 908)
# Gv 15, 1-8              (pag. 1074)

# Solo rimandi ai Comuni, non estratto: fisiche 183
# 23 MARZO
# SAN TURIBIO DE MOGROVEJO
# vescovo
# Dal Comune dei pastori:
# 2 Tm 1, 13-14; 2, 1-3 (pag. 865)
# Salmo 95 (96)           (pag. 864)
# Mt 9, 35-38             (pag. 871)
