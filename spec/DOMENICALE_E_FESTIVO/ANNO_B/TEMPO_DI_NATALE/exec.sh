# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=NAT
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 77a22eec2d03b55693d79991e1e1d017.pdf, sezione «TEMPO_DI_NATALE». Verificare con: python3 genera_spec.py verifica spec/DOMENICALE_E_FESTIVO/ANNO_B/TEMPO_DI_NATALE
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# NATALE DEL SIGNORE — Alla Messa vespertina nella vigilia
# stampate 33-39; fisiche 39-45
DELTA=$((39-33))
extract 33-39 01a NATALE_DEL_SIGNORE_Alla_Messa_vespertina_della_vigilia

# NATALE DEL SIGNORE — Alla Messa della notte
# stampate 40-44; fisiche 46-50; omesse fisiche 51-52 (figura)
extract 40-44 01b NATALE_DEL_SIGNORE_Alla_Messa_della_notte

# NATALE DEL SIGNORE — Alla Messa dell’aurora
# stampate 45-48; fisiche 53-56
DELTA=$((53-45))
extract 45-48 01c NATALE_DEL_SIGNORE_Alla_Messa_dell_aurora

# NATALE DEL SIGNORE — Alla Messa del giorno
# stampate 49-56; fisiche 57-64
extract 49-56 01d NATALE_DEL_SIGNORE_Alla_Messa_del_giorno

# DOMENICA FRA L’OTTAVA DEL NATALE SANTA FAMIGLIA DI GESÙ MARIA E GIUSEPPE
# stampate 57-62; fisiche 65-70
extract 57-62 02 SANTA_FAMIGLIEA_DI_GESU_MARIA_E_GIUSEPPE

# 1 GENNAIO SOLENNITÀ DI MARIA SANTISSIMA MADRE DI DIO
# stampate 63-66; fisiche 71-72 75-76; omesse fisiche 73-74 (figura)
extract 63-64 67-68 03 SOLENNITA_DI_MARIA_SANTISSIMA_MADRE_DI_DIO

# II DOMENICA DOPO NATALE
# stampate 67-73; fisiche 77-83
DELTA=$((77-67))
extract 67-73 04 II_Domenica_dopo_il_Natale

# EPIFANIA DEL SIGNORE
# stampate 74-78; fisiche 84-86 89-90; omesse fisiche 87-88 (figura)
extract 74-76 79-80 05 Epifania_del_Signore

# DOMENICA DOPO L’EPIFANIA BATTESIMO DEL SIGNORE
# stampate 79-83; fisiche 91-92 95-97; omesse fisiche 93-94 98 (bianca/figura)
DELTA=$((91-79))
extract 79-80 83-85 06 Battesimo_del_Signore
