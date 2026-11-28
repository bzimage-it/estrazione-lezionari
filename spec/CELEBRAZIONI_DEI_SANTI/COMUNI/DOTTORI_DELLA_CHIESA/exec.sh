# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=DOT
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, fisiche 921-958.
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# PLFTP-01
# stampate 893-894; fisiche 923-924
DELTA=$((923-893))
extract 893-894 PLFTP 01

# PLFTP-02
# stampate 895-896; fisiche 925-926
extract 895-896 PLFTP 02

# PLFTP-03
# stampate 897-898; fisiche 927-928
extract 897-898 PLFTP 03

# PLFTP-04
# stampate 899-900; fisiche 929-930
extract 899-900 PLFTP 04

# PLNTP-01
# stampate 901-902; fisiche 931-932
extract 901-902 PLNTP 01

# PLNTP-02
# stampate 903-904; fisiche 933-934
extract 903-904 PLNTP 02

# SEC-01
# stampate 905-906; fisiche 935-936
extract 905-906 SEC 01

# SEC-02
# stampate 907-908; fisiche 937-938
extract 907-908 SEC 02

# SEC-03
# stampate 909-910; fisiche 939-940
extract 909-910 SEC 03

# SEC-04
# stampate 911-912; fisiche 941-942
extract 911-912 SEC 04

# SEC-05
# stampate 913-914; fisiche 943-944
extract 913-914 SEC 05

# SEC-06
# stampate 915-916; fisiche 945-946
extract 915-916 SEC 06

# SEC-07
# stampate 917-918; fisiche 947-948
extract 917-918 SEC 07

# VAN-01
# stampate 919-920; fisiche 949-950
extract 919-920 VAN 01

# VAN-02
# stampate 921-922; fisiche 951-952
extract 921-922 VAN 02

# VAN-03
# stampate 923; fisiche 953
extract 923 VAN 03

# VAN-04
# stampate 924; fisiche 954
extract 924 VAN 04

# VAN-05
# stampate 925-927; fisiche 955-957
extract 925-927 VAN 05

# VAN-06
# stampate 928; fisiche 958
extract 928 VAN 06
