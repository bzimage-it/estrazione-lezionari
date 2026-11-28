# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=DED
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 1efbb12fbc96c54645cc707468db6b9c.pdf, fisiche 703-732.
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# PLFTP-01
# stampate 675-676; fisiche 705-706
DELTA=$((705-675))
extract 675-676 PLFTP 01

# PLFTP-02
# stampate 677-678; fisiche 707-708
extract 677-678 PLFTP 02

# PLFTP-03
# stampate 679-680; fisiche 709-710
extract 679-680 PLFTP 03

# PLFTP-04
# stampate 681-682; fisiche 711-712
extract 681-682 PLFTP 04

# PLFTP-05
# stampate 683-684; fisiche 713-714
extract 683-684 PLFTP 05

# PLNTP-01
# stampate 685-686; fisiche 715-716
extract 685-686 PLNTP 01

# PLNTP-02
# stampate 687-688; fisiche 717-718
extract 687-688 PLNTP 02

# PLNTP-03
# stampate 689-690; fisiche 719-720
extract 689-690 PLNTP 03

# SEC-01
# stampate 691; fisiche 721
extract 691 SEC 01

# SEC-02
# stampate 692; fisiche 722
extract 692 SEC 02

# SEC-03
# stampate 693; fisiche 723
extract 693 SEC 03

# SEC-04
# stampate 694; fisiche 724
extract 694 SEC 04

# VAN-01
# stampate 695-696; fisiche 725-726
extract 695-696 VAN 01

# VAN-02
# stampate 697-698; fisiche 727-728
extract 697-698 VAN 02

# VAN-03
# stampate 699-700; fisiche 729-730
extract 699-700 VAN 03

# VAN-04
# stampate 701; fisiche 731; omesse fisiche 732 (bianca)
extract 701 VAN 04
