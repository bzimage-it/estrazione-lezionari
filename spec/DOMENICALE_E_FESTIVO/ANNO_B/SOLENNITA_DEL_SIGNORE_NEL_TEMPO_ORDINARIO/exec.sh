# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=SDSTO
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 77a22eec2d03b55693d79991e1e1d017.pdf, sezione «SOLENNITA_DEL_SIGNORE_NEL_TEMPO_ORDINARIO». Verificare con: python3 genera_spec.py verifica spec/DOMENICALE_E_FESTIVO/ANNO_B/SOLENNITA_DEL_SIGNORE_NEL_TEMPO_ORDINARIO
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# I DOMENICA DOPO PENTECOSTE SOLENNITÀ DELLA SS. TRINITÀ
# stampate 247-250; fisiche 293-296
DELTA=$((293-247))
extract 247-250 1 Solennita_della_SS_Trinita

# II DOMENICA DOPO PENTECOSTE SOLENNITÀ DEL SS. CORPO E SANGUE DI CRISTO
# stampate 251-257; fisiche 297-303
extract 251-257 2 Solennita_del_SS_Corpo_e_Sangue_di_Cristo

# VENERDÌ DOPO LA II DOMENICA DOPO PENTECOSTE SOLENNITÀ DEL SACRATISSIMO CUORE DI GESÙ
# stampate 258-262; fisiche 304-308
extract 258-262 3 Sacratissimo_Cuore_di_Gesu
