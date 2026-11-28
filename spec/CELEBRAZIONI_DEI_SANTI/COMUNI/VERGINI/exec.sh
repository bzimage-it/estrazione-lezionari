# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=VER
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, fisiche 959-980.
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# PLFTP-01
# stampate 931-932; fisiche 961-962
DELTA=$((961-931))
extract 931-932 PLFTP 01

# PLFTP-02
# stampate 933-934; fisiche 963-964
extract 933-934 PLFTP 02

# PLNTP-01
# stampate 935-937; fisiche 965-967
extract 935-937 PLNTP 01

# PLNTP-02
# stampate 938-939; fisiche 968-969
extract 938-939 PLNTP 02

# SEC-01
# stampate 940-942; fisiche 970-972
extract 940-942 SEC 01

# SEC-02
# stampate 943-944; fisiche 973-974
extract 943-944 SEC 02

# VAN-01
# stampate 945-946; fisiche 975-976
extract 945-946 VAN 01

# VAN-02
# stampate 947-948; fisiche 977-978
extract 947-948 VAN 02

# VAN-03
# stampate 949; fisiche 979; omesse fisiche 980 (bianca)
extract 949 VAN 03
