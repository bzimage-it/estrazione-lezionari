# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=NAT
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 191392a3cde0f1ff189242c41d8d64e4.pdf, sezione «TEMPO_DI_NATALE». Verificare con: python3 genera_spec.py verifica spec/DOMENICALE_E_FESTIVO/ANNO_C/TEMPO_DI_NATALE
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# NATALE DEL SIGNORE — Alla Messa vespertina nella vigilia
# stampate 31-37; fisiche 37-43
DELTA=$((37-31))
extract 31-37 01a NATALE_DEL_SIGNORE_Alla_Messa_vespertina_della_vigilia

# NATALE DEL SIGNORE — Alla Messa della notte
# stampate 38-42; fisiche 44-48
extract 38-42 01b NATALE_DEL_SIGNORE_Alla_Messa_della_notte

# NATALE DEL SIGNORE — Alla Messa dell’aurora
# stampate 43-46; fisiche 49-50 53-54; omesse fisiche 51-52 (figura)
extract 43-44 47-48 01c NATALE_DEL_SIGNORE_Alla_Messa_dell_aurora

# NATALE DEL SIGNORE — Alla Messa del giorno
# stampate 47-53; fisiche 55-61
DELTA=$((55-47))
extract 47-53 01d NATALE_DEL_SIGNORE_Alla_Messa_del_giorno

# DOMENICA FRA L’OTTAVA DEL NATALE SANTA FAMIGLIA DI GESÙ MARIA E GIUSEPPE
# stampate 54-58; fisiche 62-66
extract 54-58 02 SANTA_FAMIGLIA_DI_GESU_MARIA_E_GIUSEPPE

# 1 GENNAIO SOLENNITÀ DI MARIA SANTISSIMA MADRE DI DIO
# stampate 59-62; fisiche 67-68 71-72; omesse fisiche 69-70 (figura)
extract 59-60 63-64 03 SOLENNITA_DI_MARIA_SANTISSIMA_MADRE_DI_DIO

# II DOMENICA DOPO NATALE
# stampate 63-69; fisiche 73-79
DELTA=$((73-63))
extract 63-69 04 II_Domenica_dopo_il_Natale

# EPIFANIA DEL SIGNORE
# stampate 70-74; fisiche 80-82 85-86; omesse fisiche 83-84 (figura)
extract 70-72 75-76 05 Epifania_del_Signore

# DOMENICA DOPO L’EPIFANIA BATTESIMO DEL SIGNORE
# stampate 75-79; fisiche 87-88 91-93; omesse fisiche 89-90 94 (bianca/figura)
DELTA=$((87-75))
extract 75-76 79-81 06 Battesimo_del_Signore
