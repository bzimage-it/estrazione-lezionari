# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=01
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, sezione «GENNAIO».
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# 1 GENNAIO MARIA SANTISSIMA MADRE DI DIO
# stampate 77-80; fisiche 79-82
DELTA=$((79-77))
extract 77-80 01 MARIA_SANTISSIMA_MADRE_DI_DIO

# 2 GENNAIO SANTI BASILIO MAGNO e GREGORIO NAZIANZENO
# stampate 81-84; fisiche 83-86
extract 81-84 02 SANTI_BASILIO_MAGNO_e_GREGORIO_NAZIANZENO

# 3 GENNAIO SANTISSIMO NOME DI GESÙ
# stampate 85-88; fisiche 87-90
extract 85-88 03 SANTISSIMO_NOME_DI_GESU

# 13 GENNAIO SANT’ILARIO
# stampate 90-93; fisiche 92-95
extract 90-93 13 SANT_ILARIO

# 17 GENNAIO SANT’ANTONIO
# stampate 94-96; fisiche 96-98
extract 94-96 17 SANT_ANTONIO

# 21 GENNAIO SANT’AGNESE
# stampate 98-100; fisiche 100-102
extract 98-100 21 SANT_AGNESE

# 24 GENNAIO SAN FRANCESCO DI SALES
# stampate 102-104; fisiche 104-106
extract 102-104 24 SAN_FRANCESCO_DI_SALES

# 25 GENNAIO CONVERSIONE DI SAN PAOLO APOSTOLO
# stampate 105-110; fisiche 107-110 112-113; omesse fisiche 111 (bianca)
extract 105-108 110-111 25 CONVERSIONE_DI_SAN_PAOLO_APOSTOLO

# 26 GENNAIO SANTI TIMOTEO e TITO
# stampate 111-114; fisiche 114-117
DELTA=$((114-111))
extract 111-114 26 SANTI_TIMOTEO_e_TITO

# 28 GENNAIO SAN TOMMASO D’AQUINO
# stampate 116-118; fisiche 119-121
extract 116-118 28 SAN_TOMMASO_D_AQUINO

# 31 GENNAIO SAN GIOVANNI BOSCO
# stampate 119-121; fisiche 122-124; omesse fisiche 125 (bianca)
extract 119-121 31 SAN_GIOVANNI_BOSCO

# Solo rimandi ai Comuni, non estratto: fisiche 91
# 7 GENNAIO
# SAN RAIMONDO DI PEÑAFORT
# sacerdote
# Dal Comune dei pastori:
# 2 Cor 5, 14-20          (pag. 857)
# Salmo 102 (103)         (pag. 967)
# Lc 12, 35-40            (pag. 1070)

# Solo rimandi ai Comuni, non estratto: fisiche 99
# 20 GENNAIO
# SAN FABIANO
# papa e martire
# Dal Comune dei martiri o dei pastori [per un papa]:
# 1 Pt 5, 1-4             (pag. 869)
# Salmo 39 (40)           (pag. 856)
# Gv 21, 15-17            (pag. 888)
# 20 GENNAIO
# SAN SEBASTIANO
# martire
# Dal Comune dei martiri:
# 1 Pt 3, 14-17           (pag. 800)
# Salmo 33 (34)           (pag. 799)
# Mt 10, 28-33            (pag. 809)

# Solo rimandi ai Comuni, non estratto: fisiche 103
# 22 GENNAIO
# SAN VINCENZO
# diacono e martire
# Dal Comune dei martiri:
# 2 Cor 4, 7-15           (pag. 790)
# Salmo 33 (34)           (pag. 777)
# Mt 10, 17-22            (pag. 807)

# Solo rimandi ai Comuni, non estratto: fisiche 118
# 27 GENNAIO
# SANT’ANGELA MERICI
# vergine
# Dal Comune delle vergini o delle sante [per gli educatori]:
# 1 Pt 4, 7-11    (pag. 1029)
# Salmo 148       (pag. 937)
# Mc 9, 33-37     (pag. 1059)
