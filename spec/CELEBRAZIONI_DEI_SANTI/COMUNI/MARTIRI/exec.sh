# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=MAR
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, fisiche 793-846.
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# PLFTP-01
# stampate 765-766; fisiche 795-796
DELTA=$((795-765))
extract 765-766 PLFTP 01

# PLFTP-02
# stampate 767-769; fisiche 797-799
extract 767-769 PLFTP 02

# PLFTP-03
# stampate 770-771; fisiche 800-801
extract 770-771 PLFTP 03

# PLFTP-04
# stampate 772-773; fisiche 802-803
extract 772-773 PLFTP 04

# PLFTP-05
# stampate 774-775; fisiche 804-805
extract 774-775 PLFTP 05

# PLFTP-06
# stampate 776-777; fisiche 806-807
extract 776-777 PLFTP 06

# PLNTP-01
# stampate 778-779; fisiche 808-809
extract 778-779 PLNTP 01

# PLNTP-02
# stampate 780-781; fisiche 810-811
extract 780-781 PLNTP 02

# PLNTP-03
# stampate 782-783; fisiche 812-813
extract 782-783 PLNTP 03

# PLNTP-04
# stampate 784-785; fisiche 814-815
extract 784-785 PLNTP 04

# SEC-01
# stampate 786-787; fisiche 816-817
extract 786-787 SEC 01

# SEC-02
# stampate 788-789; fisiche 818-819
extract 788-789 SEC 02

# SEC-03
# stampate 790-791; fisiche 820-821
extract 790-791 SEC 03

# SEC-04
# stampate 792-793; fisiche 822-823
extract 792-793 SEC 04

# SEC-05
# stampate 794-795; fisiche 824-825
extract 794-795 SEC 05

# SEC-06
# stampate 796-797; fisiche 826-827
extract 796-797 SEC 06

# SEC-07
# stampate 798-799; fisiche 828-829
extract 798-799 SEC 07

# SEC-08
# stampate 800-801; fisiche 830-831
extract 800-801 SEC 08

# SEC-09
# stampate 802-803; fisiche 832-833
extract 802-803 SEC 09

# SEC-10
# stampate 804-805; fisiche 834-835
extract 804-805 SEC 10

# VAN-01
# stampate 806-807; fisiche 836-837
extract 806-807 VAN 01

# VAN-02
# stampate 808-809; fisiche 838-839
extract 808-809 VAN 02

# VAN-03
# stampate 810; fisiche 840
extract 810 VAN 03

# VAN-04
# stampate 811; fisiche 841
extract 811 VAN 04

# VAN-05
# stampate 812; fisiche 842
extract 812 VAN 05

# VAN-06
# stampate 813; fisiche 843
extract 813 VAN 06

# VAN-07
# stampate 814-815; fisiche 844-845; omesse fisiche 846 (bianca)
extract 814-815 VAN 07
