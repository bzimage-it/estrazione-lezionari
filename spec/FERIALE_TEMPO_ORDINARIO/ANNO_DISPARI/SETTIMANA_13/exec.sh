# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=13
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da a01a8ac1bef0278a63ddbef6d927b47c.pdf, fisiche 285-309. Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPO_ORDINARIO/ANNO_DISPARI/SETTIMANA_13
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# XIII SETTIMANA LUNEDÌ
# stampate 280-283; fisiche 285-288
DELTA=$((285-280))
extract 280-283 1 Lunedi

# XIII SETTIMANA MARTEDÌ
# stampate 284-287; fisiche 289-292
extract 284-287 2 Martedi

# XIII SETTIMANA MERCOLEDÌ
# stampate 288-291; fisiche 293-296
extract 288-291 3 Mercoledi

# XIII SETTIMANA GIOVEDÌ
# stampate 292-296; fisiche 297-301
extract 292-296 4 Giovedi

# XIII SETTIMANA VENERDÌ
# stampate 297-300; fisiche 302-305
extract 297-300 5 Venerdi

# XIII SETTIMANA SABATO
# stampate 301-304; fisiche 306-309
extract 301-304 6 Sabato
