# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=DPDS
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 77a22eec2d03b55693d79991e1e1d017.pdf, sezione «DA_PROPRIO_DEI_SANTI». Verificare con: python3 genera_spec.py verifica spec/DOMENICALE_E_FESTIVO/ANNO_B/DA_PROPRIO_DEI_SANTI
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# 2 FEBBRAIO PRESENTAZIONE DEL SIGNORE
# stampate 417-422; fisiche 479-484
DELTA=$((479-417))
extract 417-422 0202 2_FEB_PRESENTAZIONE_DEL_SIGNORE

# 24 GIUGNO NATIVITÀ DI SAN GIOVANNI BATTISTA (cumulativo)
# stampate 423-432; fisiche 485-494
extract 423-432 0624 24_GIU_NATIVITA_DI_SAN_GIOVANNI_BATTISTA

# 24 GIUGNO NATIVITÀ DI SAN GIOVANNI BATTISTA — Alla Messa vespertina nella vigilia
# stampate 423-427; fisiche 485-489
extract 423-427 0624a 24_GIU_NATIVITA_DI_SAN_GIOVANNI_BATTISTA_Alla_messa_vespertina_nella_vigilia

# 24 GIUGNO NATIVITÀ DI SAN GIOVANNI BATTISTA — Alla Messa del giorno
# stampate 428-432; fisiche 490-494
extract 428-432 0624b 24_GIU_NATIVITA_DI_SAN_GIOVANNI_BATTISTA_Alla_messa_del_giorno

# 29 GIUGNO SANTI PIETRO E PAOLO APOSTOLI (cumulativo)
# stampate 433-443; fisiche 495-505
extract 433-443 0629 29_GIU_SANTI_PIETRO_E_PAOLO_APOSTOLI

# 29 GIUGNO SANTI PIETRO E PAOLO APOSTOLI — Alla Messa vespertina nella vigilia
# stampate 433-437; fisiche 495-499
extract 433-437 0629a 29_GIU_SANTI_PIETRO_E_PAOLO_APOSTOLI_Alla_messa_vespertina_nella_vigilia

# 29 GIUGNO SANTI PIETRO E PAOLO APOSTOLI — Alla Messa del giorno
# stampate 438-443; fisiche 500-505
extract 438-443 0629b 29_GIU_SANTI_PIETRO_E_PAOLO_APOSTOLI_Alla_messa_del_giorno

# 6 AGOSTO TRASFIGURAZIONE DEL SIGNORE
# stampate 444-447; fisiche 506-509
extract 444-447 0806 6_AGO_TRASFIGURAZIONE_DEL_SIGNORE

# 15 AGOSTO ASSUNZIONE DELLA BEATA VERGINE MARIA (cumulativo)
# stampate 448-456; fisiche 510-518
extract 448-456 0815 15_AGO_Assunzione_della_BVM

# 15 AGOSTO ASSUNZIONE DELLA BEATA VERGINE MARIA — Alla Messa vespertina nella vigilia
# stampate 448-451; fisiche 510-513
extract 448-451 0815a 15_AGO_Assunzione_della_BVM_Alla_messa_vespertina_nella_vigilia

# 15 AGOSTO ASSUNZIONE DELLA BEATA VERGINE MARIA — Alla Messa del giorno
# stampate 452-456; fisiche 514-518
extract 452-456 0815b 15_AGO_Assunzione_della_BVM_Alla_messa_del_giorno

# 14 SETTEMBRE ESALTAZIONE DELLA SANTA CROCE
# stampate 457-460; fisiche 519-522
extract 457-460 0914 14_SET_Esaltazione_della_Santa_Croce

# 1 NOVEMBRE TUTTI I SANTI
# stampate 461-464; fisiche 523-526
extract 461-464 1101 1_NOV_Tutti_i_Santi

# 2 NOVEMBRE COMMEMORAZIONE DI TUTTI I FEDELI DEFUNTI
# stampate 465-478; fisiche 527-540
extract 465-478 1102 2_NOV_Commemorazione_di_Tutti_i_fedeli_defunti

# 9 NOVEMBRE DEDICAZIONE DELLA BASILICA LATERANENSE
# stampate 479-482; fisiche 541-544
extract 479-482 1109 9_NOV_Dedicazione_della_Basilica_Lateranense

# 8 DICEMBRE IMMACOLATA CONCEZIONE DELLA BEATA VERGINE MARIA
# stampate 483-487; fisiche 545-549; omesse fisiche 550 (bianca)
extract 483-487 1208 8_DIC_Immacolata_Concezione_della_BVM
