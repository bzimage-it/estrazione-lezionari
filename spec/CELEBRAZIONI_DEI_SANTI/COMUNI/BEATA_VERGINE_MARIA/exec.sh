# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=BVM
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, fisiche 733-792.
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# PLFTP-01
# stampate 705-706; fisiche 735-736
DELTA=$((735-705))
extract 705-706 PLFTP 01

# PLFTP-02
# stampate 707-708; fisiche 737-738
extract 707-708 PLFTP 02

# PLFTP-03
# stampate 709-710; fisiche 739-740
extract 709-710 PLFTP 03

# PLFTP-04
# stampate 711-712; fisiche 741-742
extract 711-712 PLFTP 04

# PLFTP-05
# stampate 713-714; fisiche 743-744
extract 713-714 PLFTP 05

# PLFTP-06
# stampate 715-717; fisiche 745-747
extract 715-717 PLFTP 06

# PLFTP-07
# stampate 718-719; fisiche 748-749
extract 718-719 PLFTP 07

# PLFTP-08
# stampate 720-721; fisiche 750-751
extract 720-721 PLFTP 08

# PLFTP-09
# stampate 722-723; fisiche 752-753
extract 722-723 PLFTP 09

# PLFTP-10
# stampate 724-725; fisiche 754-755
extract 724-725 PLFTP 10

# PLFTP-11
# stampate 726-727; fisiche 756-757
extract 726-727 PLFTP 11

# PLNTP-01
# stampate 728-729; fisiche 758-759
extract 728-729 PLNTP 01

# PLNTP-02
# stampate 730-731; fisiche 760-761
extract 730-731 PLNTP 02

# PLNTP-03
# stampate 732-733; fisiche 762-763
extract 732-733 PLNTP 03

# SEC-01
# stampate 734-735; fisiche 764-765
extract 734-735 SEC 01

# SEC-02
# stampate 736-737; fisiche 766-767
extract 736-737 SEC 02

# SEC-03
# stampate 738-739; fisiche 768-769
extract 738-739 SEC 03

# SEC-04
# stampate 740-741; fisiche 770-771
extract 740-741 SEC 04

# VAN-01
# stampate 742-744; fisiche 772-774
extract 742-744 VAN 01

# VAN-02
# stampate 745-746; fisiche 775-776
extract 745-746 VAN 02

# VAN-03
# stampate 747; fisiche 777
extract 747 VAN 03

# VAN-04
# stampate 748-749; fisiche 778-779
extract 748-749 VAN 04

# VAN-05
# stampate 750-751; fisiche 780-781
extract 750-751 VAN 05

# VAN-06
# stampate 752-753; fisiche 782-783
extract 752-753 VAN 06

# VAN-07
# stampate 754; fisiche 784
extract 754 VAN 07

# VAN-08
# stampate 755-756; fisiche 785-786
extract 755-756 VAN 08

# VAN-09
# stampate 757-758; fisiche 787-788
extract 757-758 VAN 09

# VAN-10
# stampate 759; fisiche 789
extract 759 VAN 10

# VAN-11
# stampate 760-761; fisiche 790-791
extract 760-761 VAN 11

# VAN-12
# stampate 762; fisiche 792
extract 762 VAN 12
