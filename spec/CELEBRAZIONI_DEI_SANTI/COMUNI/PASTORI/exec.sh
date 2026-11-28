# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=PAS
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, fisiche 847-920.
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# PLFTP-01
# stampate 819-820; fisiche 849-850
DELTA=$((849-819))
extract 819-820 PLFTP 01

# PLFTP-02
# stampate 821-822; fisiche 851-852
extract 821-822 PLFTP 02

# PLFTP-03
# stampate 823-825; fisiche 853-855
extract 823-825 PLFTP 03

# PLFTP-04
# stampate 826-827; fisiche 856-857
extract 826-827 PLFTP 04

# PLFTP-05
# stampate 828-829; fisiche 858-859
extract 828-829 PLFTP 05

# PLFTP-06
# stampate 830-831; fisiche 860-861
extract 830-831 PLFTP 06

# PLFTP-07
# stampate 832-833; fisiche 862-863
extract 832-833 PLFTP 07

# PLFTP-08
# stampate 834-835; fisiche 864-865
extract 834-835 PLFTP 08

# PLFTP-09
# stampate 836-837; fisiche 866-867
extract 836-837 PLFTP 09

# PLNTP-01
# stampate 838-839; fisiche 868-869
extract 838-839 PLNTP 01

# PLNTP-02
# stampate 840-841; fisiche 870-871
extract 840-841 PLNTP 02

# PLNTP-03
# stampate 842-843; fisiche 872-873
extract 842-843 PLNTP 03

# SEC-01
# stampate 844-846; fisiche 874-876
extract 844-846 SEC 01

# SEC-02
# stampate 847-848; fisiche 877-878
extract 847-848 SEC 02

# SEC-03
# stampate 849-850; fisiche 879-880
extract 849-850 SEC 03

# SEC-04
# stampate 851-852; fisiche 881-882
extract 851-852 SEC 04

# SEC-05
# stampate 853-854; fisiche 883-884
extract 853-854 SEC 05

# SEC-06
# stampate 855-856; fisiche 885-886
extract 855-856 SEC 06

# SEC-07
# stampate 857-858; fisiche 887-888
extract 857-858 SEC 07

# SEC-08
# stampate 859-860; fisiche 889-890
extract 859-860 SEC 08

# SEC-09
# stampate 861-862; fisiche 891-892
extract 861-862 SEC 09

# SEC-10
# stampate 863-864; fisiche 893-894
extract 863-864 SEC 10

# SEC-11
# stampate 865-866; fisiche 895-896
extract 865-866 SEC 11

# SEC-12
# stampate 867-868; fisiche 897-898
extract 867-868 SEC 12

# SEC-13
# stampate 869-870; fisiche 899-900
extract 869-870 SEC 13

# VAN-01
# stampate 871; fisiche 901
extract 871 VAN 01

# VAN-02
# stampate 872-873; fisiche 902-903
extract 872-873 VAN 02

# VAN-03
# stampate 874; fisiche 904
extract 874 VAN 03

# VAN-04
# stampate 875; fisiche 905
extract 875 VAN 04

# VAN-05
# stampate 876; fisiche 906
extract 876 VAN 05

# VAN-06
# stampate 877-878; fisiche 907-908
extract 877-878 VAN 06

# VAN-07
# stampate 879-880; fisiche 909-910
extract 879-880 VAN 07

# VAN-08
# stampate 881-882; fisiche 911-912
extract 881-882 VAN 08

# VAN-09
# stampate 883-884; fisiche 913-914
extract 883-884 VAN 09

# VAN-10
# stampate 885; fisiche 915
extract 885 VAN 10

# VAN-11
# stampate 886-887; fisiche 916-917
extract 886-887 VAN 11

# VAN-12
# stampate 888-889; fisiche 918-919; omesse fisiche 920 (bianca)
extract 888-889 VAN 12
