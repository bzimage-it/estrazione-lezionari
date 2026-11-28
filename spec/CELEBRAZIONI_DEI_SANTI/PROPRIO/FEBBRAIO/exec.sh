# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=02
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, sezione «FEBBRAIO».
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# 2 FEBBRAIO PRESENTAZIONE DEL SIGNORE
# stampate 125-130; fisiche 128-133; omesse fisiche 134 (bianca)
DELTA=$((128-125))
extract 125-130 02 PRESENTAZIONE_DEL_SIGNORE

# 5 FEBBRAIO SANT’AGATA
# stampate 132-134; fisiche 136-138
DELTA=$((136-132))
extract 132-134 05 SANT_AGATA

# 6 FEBBRAIO SAN PAOLO MIKI e COMPAGNI
# stampate 135-138; fisiche 139-142
extract 135-138 06 SAN_PAOLO_MIKI_e_COMPAGNI

# 10 FEBBRAIO SANTA SCOLASTICA
# stampate 140-143; fisiche 144-147
extract 140-143 10 SANTA_SCOLASTICA

# 11 FEBBRAIO BEATA VERGINE MARIA DI LOURDES
# stampate 144-146; fisiche 148-150
extract 144-146 11 BEATA_VERGINE_MARIA_DI_LOURDES

# 14 FEBBRAIO SANTI CIRILLO e METODIO
# stampate 147-150; fisiche 151-154
extract 147-150 14 SANTI_CIRILLO_e_METODIO

# 22 FEBBRAIO CATTEDRA DI SAN PIETRO APOSTOLO
# stampate 153-156; fisiche 157-160
extract 153-156 22 CATTEDRA_DI_SAN_PIETRO_APOSTOLO

# 23 FEBBRAIO SAN POLICARPO
# stampate 157-159; fisiche 161-163; omesse fisiche 164 (bianca)
extract 157-159 23 SAN_POLICARPO

# Solo rimandi ai Comuni, non estratto: fisiche 135
# 3 FEBBRAIO
# SAN BIAGIO
# vescovo e martire
# Dal Comune dei martiri o dei pastori:
# Rm 5, 1-5                (pag. 786)
# Salmo 116 (117)          (pag. 858)
# Mc 16, 15-20             (pag. 877)
# 3 FEBBRAIO
# SANT’ANSGARIO (OSCAR)
# vescovo
# Dal Comune dei pastori [per i missionari]:
# Is 52, 7-10              (pag. 828)
# Salmo 95 (96)            (pag. 829)
# Mc 1, 14-20              (pag. 876)

# Solo rimandi ai Comuni, non estratto: fisiche 143
# 8 FEBBRAIO
# SAN GIROLAMO EMILIANI
# Dal Comune dei santi [per gli educatori]:
# Tb 12, 6-13             (pag. 968)
# Salmo 33 (34)           (pag. 970)
# Mc 10, 17-30            (pag. 1061)
# 8 FEBBRAIO
# SANTA GIUSEPPINA BAKHITA
# vergine
# Dal Comune delle vergini:
# 1 Cor 7, 25-35          (pag. 940)
# Salmo 44 (45)           (pag. 942)
# Mt 25, 1-13             (pag. 947)

# Solo rimandi ai Comuni, non estratto: fisiche 155
# 17 FEBBRAIO
# SANTI SETTE FONDATORI
# DELL’ORDINE DEI SERVI
# DELLA BEATA VERGINE MARIA
# Dal Comune dei santi [per i religiosi]:
# Rm 8, 26-30             (pag. 1000)
# Salmo 33 (34)           (pag. 1001)
# Mt 19, 27-29            (pag. 1048)

# Solo rimandi ai Comuni, non estratto: fisiche 156
# 21 FEBBRAIO
# SAN PIER DAMIANI
# vescovo e dottore della Chiesa
# Dal Comune dei dottori della Chiesa, o dei pastori, o dei santi:
# 2 Tm 4, 1-5             (pag. 867)
# Salmo 15 (16)           (pag. 854)
# Gv 15, 1-8              (pag. 1074)
