# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=TP
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 77a22eec2d03b55693d79991e1e1d017.pdf, sezione «TEMPO_DI_PASQUA». Verificare con: python3 genera_spec.py verifica spec/DOMENICALE_E_FESTIVO/ANNO_B/TEMPO_DI_PASQUA
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# DOMENICA DI PASQUA «RISURREZIONE DEL SIGNORE» — Alla Messa del giorno
# stampate 187-194; fisiche 215-216 219-222 225-226; omesse fisiche 217-218 223-224 (figura)
DELTA=$((215-187))
extract 187-188 191-194 197-198 1 Domenica_di_Pasqua_messa_del_giorno

# II DOMENICA DI PASQUA (O DELLA DIVINA MISERICORDIA)
# stampate 195-199; fisiche 227-228 231-233; omesse fisiche 229-230 (figura)
DELTA=$((227-195))
extract 195-196 199-201 2 II

# III DOMENICA DI PASQUA
# stampate 200-203; fisiche 234 237-239; omesse fisiche 235-236 (figura)
DELTA=$((234-200))
extract 200 203-205 3 III

# IV DOMENICA DI PASQUA
# stampate 204-207; fisiche 240 243-245; omesse fisiche 241-242 (figura)
DELTA=$((240-204))
extract 204 207-209 4 IV

# V DOMENICA DI PASQUA
# stampate 208-212; fisiche 246-250; omesse fisiche 251-252 (figura)
DELTA=$((246-208))
extract 208-212 5 V

# VI DOMENICA DI PASQUA
# stampate 213-216; fisiche 253-256; omesse fisiche 257-258 (figura)
DELTA=$((253-213))
extract 213-216 6 VI

# ASCENSIONE DEL SIGNORE
# stampate 217-222; fisiche 259-264
DELTA=$((259-217))
extract 217-222 6A Ascensione_del_Signore

# VII DOMENICA DI PASQUA
# stampate 223-227; fisiche 265-269
extract 223-227 7 VII

# DOMENICA DI PENTECOSTE — Alla Messa vespertina nella vigilia
# stampate 228-238; fisiche 270 273-282; omesse fisiche 271-272 (figura)
extract 228 231-240 8 Domenica_di_Pentecoste_Vespertina_nella_Vigilia

# DOMENICA DI PENTECOSTE — Alla Messa del giorno
# stampate 239-244; fisiche 283-284 287-290; omesse fisiche 285-286 (figura)
DELTA=$((283-239))
extract 239-240 243-246 9 Domenica_di_Pentecoste
