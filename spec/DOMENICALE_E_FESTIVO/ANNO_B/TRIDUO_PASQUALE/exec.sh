# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=TRI
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 77a22eec2d03b55693d79991e1e1d017.pdf, sezione «TRIDUO_PASQUALE». Verificare con: python3 genera_spec.py verifica spec/DOMENICALE_E_FESTIVO/ANNO_B/TRIDUO_PASQUALE
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# GIOVEDÌ SANTO — Alla Messa vespertina «Cena del Signore»
# stampate 137-141; fisiche 161-165
DELTA=$((161-137))
extract 137-141 1 Giovedi_Santo_Vespertina_Cena_del_Signore

# VENERDÌ SANTO «PASSIONE DEL SIGNORE»
# stampate 142-153; fisiche 166-172 175-179; omesse fisiche 173-174 (figura)
extract 142-148 151-155 2 Venerdi_Santo_Passione_del_Signore

# DOMENICA DI PASQUA «RISURREZIONE DEL SIGNORE» — Veglia pasquale nella Notte Santa
# stampate 154-183; fisiche 180-209; omesse fisiche 210-212 (bianca/figura)
DELTA=$((180-154))
extract 154-183 3 Domenica_Di_Pasqua_Veglia_della_Notte
