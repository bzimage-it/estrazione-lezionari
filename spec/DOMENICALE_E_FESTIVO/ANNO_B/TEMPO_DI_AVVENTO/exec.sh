# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=AVV
THISLEVEL=3
LEVEL3=$SHORT
N=13

# imposto la differenza di numerazone iniziale fra quella "vera" del PDF
# e quella mostata dalla prima pagina che voglio estrarre:

# TEMPO DI AVVENTO
DELTA=$((13-11))

extract 11-12 15-17 01 I
DELTA=$((20-16))
extract 16-21 02 II
extract 22-26 03 III
extract 27-28 31-32 04 IV























