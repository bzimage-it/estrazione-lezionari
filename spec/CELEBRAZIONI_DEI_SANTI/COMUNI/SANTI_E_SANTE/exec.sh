# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=SS
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, fisiche 981-1110.
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# PLFTP-01
# stampate 953-954; fisiche 983-984
DELTA=$((983-953))
extract 953-954 PLFTP 01

# PLFTP-02
# stampate 955-956; fisiche 985-986
extract 955-956 PLFTP 02

# PLFTP-03
# stampate 957-958; fisiche 987-988
extract 957-958 PLFTP 03

# PLFTP-04
# stampate 959-960; fisiche 989-990
extract 959-960 PLFTP 04

# PLFTP-05
# stampate 961-963; fisiche 991-993
extract 961-963 PLFTP 05

# PLFTP-06
# stampate 964-965; fisiche 994-995
extract 964-965 PLFTP 06

# PLFTP-07
# stampate 966-967; fisiche 996-997
extract 966-967 PLFTP 07

# PLFTP-08
# stampate 968-970; fisiche 998-1000
extract 968-970 PLFTP 08

# PLFTP-09
# stampate 971-972; fisiche 1001-1002
extract 971-972 PLFTP 09

# PLFTP-10
# stampate 973-974; fisiche 1003-1004
extract 973-974 PLFTP 10

# PLFTP-11
# stampate 975-976; fisiche 1005-1006
extract 975-976 PLFTP 11

# PLFTP-12
# stampate 977-978; fisiche 1007-1008
extract 977-978 PLFTP 12

# PLFTP-13
# stampate 979-980; fisiche 1009-1010
extract 979-980 PLFTP 13

# PLFTP-14
# stampate 981-982; fisiche 1011-1012
extract 981-982 PLFTP 14

# PLFTP-15
# stampate 983-985; fisiche 1013-1015
extract 983-985 PLFTP 15

# PLFTP-16
# stampate 986-987; fisiche 1016-1017
extract 986-987 PLFTP 16

# PLFTP-17
# stampate 988-989; fisiche 1018-1019
extract 988-989 PLFTP 17

# PLFTP-18
# stampate 990-991; fisiche 1020-1021
extract 990-991 PLFTP 18

# PLNTP-01
# stampate 992-993; fisiche 1022-1023
extract 992-993 PLNTP 01

# PLNTP-02
# stampate 994-995; fisiche 1024-1025
extract 994-995 PLNTP 02

# PLNTP-03
# stampate 996-997; fisiche 1026-1027
extract 996-997 PLNTP 03

# PLNTP-04
# stampate 998-999; fisiche 1028-1029
extract 998-999 PLNTP 04

# SEC-01
# stampate 1000-1001; fisiche 1030-1031
extract 1000-1001 SEC 01

# SEC-02
# stampate 1002-1003; fisiche 1032-1033
extract 1002-1003 SEC 02

# SEC-03
# stampate 1004-1006; fisiche 1034-1036
extract 1004-1006 SEC 03

# SEC-04
# stampate 1007-1008; fisiche 1037-1038
extract 1007-1008 SEC 04

# SEC-05
# stampate 1009-1010; fisiche 1039-1040
extract 1009-1010 SEC 05

# SEC-06
# stampate 1011-1012; fisiche 1041-1042
extract 1011-1012 SEC 06

# SEC-07
# stampate 1013-1014; fisiche 1043-1044
extract 1013-1014 SEC 07

# SEC-08
# stampate 1015-1016; fisiche 1045-1046
extract 1015-1016 SEC 08

# SEC-09
# stampate 1017-1018; fisiche 1047-1048
extract 1017-1018 SEC 09

# SEC-10
# stampate 1019-1020; fisiche 1049-1050
extract 1019-1020 SEC 10

# SEC-11
# stampate 1021-1022; fisiche 1051-1052
extract 1021-1022 SEC 11

# SEC-12
# stampate 1023-1024; fisiche 1053-1054
extract 1023-1024 SEC 12

# SEC-13
# stampate 1025-1026; fisiche 1055-1056
extract 1025-1026 SEC 13

# SEC-14
# stampate 1027-1028; fisiche 1057-1058
extract 1027-1028 SEC 14

# SEC-15
# stampate 1029-1030; fisiche 1059-1060
extract 1029-1030 SEC 15

# SEC-16
# stampate 1031-1032; fisiche 1061-1062
extract 1031-1032 SEC 16

# SEC-17
# stampate 1033-1034; fisiche 1063-1064
extract 1033-1034 SEC 17

# SEC-18
# stampate 1035-1036; fisiche 1065-1066
extract 1035-1036 SEC 18

# VAN-01
# stampate 1037-1038; fisiche 1067-1068
extract 1037-1038 VAN 01

# VAN-02
# stampate 1039; fisiche 1069
extract 1039 VAN 02

# VAN-03
# stampate 1040-1041; fisiche 1070-1071
extract 1040-1041 VAN 03

# VAN-04
# stampate 1042; fisiche 1072
extract 1042 VAN 04

# VAN-05
# stampate 1043; fisiche 1073
extract 1043 VAN 05

# VAN-06
# stampate 1044; fisiche 1074
extract 1044 VAN 06

# VAN-07
# stampate 1045; fisiche 1075
extract 1045 VAN 07

# VAN-08
# stampate 1046-1047; fisiche 1076-1077
extract 1046-1047 VAN 08

# VAN-09
# stampate 1048; fisiche 1078
extract 1048 VAN 09

# VAN-10
# stampate 1049; fisiche 1079
extract 1049 VAN 10

# VAN-11
# stampate 1050-1051; fisiche 1080-1081
extract 1050-1051 VAN 11

# VAN-12
# stampate 1052-1054; fisiche 1082-1084
extract 1052-1054 VAN 12

# VAN-13
# stampate 1055-1057; fisiche 1085-1087
extract 1055-1057 VAN 13

# VAN-14
# stampate 1058; fisiche 1088
extract 1058 VAN 14

# VAN-15
# stampate 1059; fisiche 1089
extract 1059 VAN 15

# VAN-16
# stampate 1060; fisiche 1090
extract 1060 VAN 16

# VAN-17
# stampate 1061-1063; fisiche 1091-1093
extract 1061-1063 VAN 17

# VAN-18
# stampate 1064-1065; fisiche 1094-1095
extract 1064-1065 VAN 18

# VAN-19
# stampate 1066-1067; fisiche 1096-1097
extract 1066-1067 VAN 19

# VAN-20
# stampate 1068; fisiche 1098
extract 1068 VAN 20

# VAN-21
# stampate 1069; fisiche 1099
extract 1069 VAN 21

# VAN-22
# stampate 1070-1071; fisiche 1100-1101
extract 1070-1071 VAN 22

# VAN-23
# stampate 1072-1073; fisiche 1102-1103
extract 1072-1073 VAN 23

# VAN-24
# stampate 1074-1075; fisiche 1104-1105
extract 1074-1075 VAN 24

# VAN-25
# stampate 1076-1077; fisiche 1106-1107
extract 1076-1077 VAN 25

# VAN-26
# stampate 1078-1079; fisiche 1108-1109; omesse fisiche 1110 (bianca)
extract 1078-1079 VAN 26
