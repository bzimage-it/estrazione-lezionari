# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=TQ
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 77a22eec2d03b55693d79991e1e1d017.pdf, sezione «TEMPO_DI_QUARESIMA». Verificare con: python3 genera_spec.py verifica spec/DOMENICALE_E_FESTIVO/ANNO_B/TEMPO_DI_QUARESIMA
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# I DOMENICA DI QUARESIMA
# stampate 87-90; fisiche 101-102 105-106; omesse fisiche 103-104 (figura)
DELTA=$((101-87))
extract 87-88 91-92 1 I

# II DOMENICA DI QUARESIMA
# stampate 91-94; fisiche 107-108 111-112; omesse fisiche 109-110 (figura)
DELTA=$((107-91))
extract 91-92 95-96 2 II

# III DOMENICA DI QUARESIMA
# stampate 95-101; fisiche 113-119
DELTA=$((113-95))
extract 95-101 3 III

# IV DOMENICA DI QUARESIMA
# stampate 102-106; fisiche 120-122 125-126; omesse fisiche 123-124 (figura)
extract 102-104 107-108 4 IV

# V DOMENICA DI QUARESIMA
# stampate 107-111; fisiche 127-131
DELTA=$((127-107))
extract 107-111 5 V

# DOMENICA DELLE PALME: PASSIONE DEL SIGNORE
# stampate 112-128; fisiche 132 135-150; omesse fisiche 133-134 (figura)
extract 112 115-130 6 Domenica_delle_Palme_Passione_del_Signore

# GIOVEDÌ DELLA SETTIMANA SANTA — Alla Messa del Crisma
# stampate 129-133; fisiche 151-155; omesse fisiche 156 (bianca)
DELTA=$((151-129))
extract 129-133 7 Giovedi_della_Settimana_Santa_Messa_del_Crisma
