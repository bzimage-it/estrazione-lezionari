# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=11
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, sezione «NOVEMBRE».
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# 1 NOVEMBRE TUTTI I SANTI
# stampate 557-562; fisiche 582-587; omesse fisiche 588 (bianca)
DELTA=$((582-557))
extract 557-562 01 TUTTI_I_SANTI

# 2 NOVEMBRE COMMEMORAZIONE DI TUTTI I FEDELI DEFUNTI
# stampate 563-576; fisiche 589-602
DELTA=$((589-563))
extract 563-576 02 COMMEMORAZIONE_DI_TUTTI_I_FEDELI_DEFUNTI

# 4 NOVEMBRE SAN CARLO BORROMEO
# stampate 578-581; fisiche 604-607
extract 578-581 04 SAN_CARLO_BORROMEO

# 9 NOVEMBRE DEDICAZIONE DELLA BASILICA LATERANENSE
# stampate 582-585; fisiche 608-611
extract 582-585 09 DEDICAZIONE_DELLA_BASILICA_LATERANENSE

# 10 NOVEMBRE SAN LEONE MAGNO
# stampate 586-588; fisiche 612-614
extract 586-588 10 SAN_LEONE_MAGNO

# 11 NOVEMBRE SAN MARTINO DI TOURS
# stampate 589-592; fisiche 615-618
extract 589-592 11 SAN_MARTINO_DI_TOURS

# 12 NOVEMBRE SAN GIOSAFAT
# stampate 593-596; fisiche 619-622
extract 593-596 12 SAN_GIOSAFAT

# 17 NOVEMBRE SANT’ELISABETTA DI UNGHERIA
# stampate 599-602; fisiche 625-628
extract 599-602 17 SANT_ELISABETTA_DI_UNGHERIA

# 18 NOVEMBRE DEDICAZIONE DELLE BASILICHE DEI SANTI PIETRO E PAOLO APOSTOLI
# stampate 603-606; fisiche 629-632
extract 603-606 18 DEDICAZIONE_DELLE_BASILICHE_DEI_SANTI_PIETRO_E_PAOLO_APOSTOLI

# 21 NOVEMBRE PRESENTAZIONE DELLA BEATA VERGINE MARIA
# stampate 607-610; fisiche 633-636; omesse fisiche 637 (bianca)
extract 607-610 21 PRESENTAZIONE_DELLA_BEATA_VERGINE_MARIA

# 22 NOVEMBRE SANTA CECILIA
# stampate 611-613; fisiche 638-640
DELTA=$((638-611))
extract 611-613 22 SANTA_CECILIA

# 24 NOVEMBRE SANTI ANDREA DUNG-LAC e COMPAGNI
# stampate 615-618; fisiche 642-645
extract 615-618 24 SANTI_ANDREA_DUNG_LAC_e_COMPAGNI

# 30 NOVEMBRE SANT’ANDREA APOSTOLO
# stampate 620-622; fisiche 647-649; omesse fisiche 650 (bianca)
extract 620-622 30 SANT_ANDREA_APOSTOLO

# Solo rimandi ai Comuni, non estratto: fisiche 603
# 3 NOVEMBRE
# SAN MARTINO DE PORRES
# religioso
# Dal Comune dei santi [per i religiosi]:
# Fil 4, 4-9                (pag. 1019)
# Salmo 130 (131)           (pag. 1028)
# Mt 22, 34-40              (pag. 1049)

# Solo rimandi ai Comuni, non estratto: fisiche 623
# 15 NOVEMBRE
# SANT’ALBERTO MAGNO
# vescovo e dottore della Chiesa
# Dal Comune dei pastori o dei dottori della Chiesa:
# Sir 15, 1-6                (pag. 897)
# Salmo 118 (119)            (pag. 896)
# Mt 13, 47-52               (pag. 923)

# Solo rimandi ai Comuni, non estratto: fisiche 624
# 16 NOVEMBRE
# SANTA MARGHERITA DI SCOZIA
# Dal Comune delle sante [per gli operatori di misericordia]:
# Is 58, 6-11                (pag. 983)
# Salmo 111 (112)            (pag. 985)
# Gv 15, 9-17                (pag. 1076)
# 16 NOVEMBRE
# SANTA GELTRUDE
# vergine
# Dal Comune delle vergini o delle sante [per i religiosi]:
# Ef 3, 14-19                (pag. 1013)
# Salmo 22 (23)              (pag. 995)
# Gv 15, 1-8                 (pag. 1074)

# Solo rimandi ai Comuni, non estratto: fisiche 641
# 23 NOVEMBRE
# SAN CLEMENTE I
# papa e martire
# Dal Comune dei martiri o dei pastori [per un papa]:
# 1 Pt 5, 1-4                (pag. 869)
# Salmo 88 (89)              (pag. 866)
# Mt 16, 13-19               (pag. 872)
# 23 NOVEMBRE
# SAN COLOMBANO
# abate
# Dal Comune dei pastori [per i missionari] o dei santi [per i religiosi]:
# Is 52, 7-10                (pag. 828)
# Salmo 95 (96)              (pag. 829)
# Lc 9, 57-62                (pag. 1066)

# Solo rimandi ai Comuni, non estratto: fisiche 646
# 25 NOVEMBRE
# SANTA CATERINA DI ALESSANDRIA
# vergine e martire
# Dal Comune dei martiri o delle vergini:
# Ap 21, 5-7                (pag. 784)
# Salmo 123 (124)           (pag. 783)
# Mt 10, 28-33              (pag. 809)
