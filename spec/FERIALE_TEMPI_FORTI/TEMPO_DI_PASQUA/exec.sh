# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=TP
THISLEVEL=2
LEVEL2=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 28fa7ce7bc1e72670a3bf7edaebb36da.pdf, sezione «TEMPO_DI_PASQUA». Verificare con: python3 genera_spec.py verifica spec/FERIALE_TEMPI_FORTI/TEMPO_DI_PASQUA
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# OTTAVA DI PASQUA LUNEDÌ
# stampate 415-420; fisiche 463-468
DELTA=$((463-415))
extract 415-420 11 Ottava_di_Pasqua_Lunedi

# OTTAVA DI PASQUA MARTEDÌ
# stampate 421-424; fisiche 469-472
extract 421-424 12 Ottava_di_Pasqua_Martedi

# OTTAVA DI PASQUA MERCOLEDÌ
# stampate 425-428; fisiche 473-476
extract 425-428 13 Ottava_di_Pasqua_Mercoledi

# OTTAVA DI PASQUA GIOVEDÌ
# stampate 429-433; fisiche 477-481
extract 429-433 14 Ottava_di_Pasqua_Giovedi

# OTTAVA DI PASQUA VENERDÌ
# stampate 434-438; fisiche 482-486; omesse fisiche 487-488 (figura)
extract 434-438 15 Ottava_di_Pasqua_Venerdi

# OTTAVA DI PASQUA SABATO
# stampate 439-442; fisiche 489-492
DELTA=$((489-439))
extract 439-442 16 Ottava_di_Pasqua_Sabato

# II SETTIMANA DI PASQUA LUNEDÌ
# stampate 443-447; fisiche 493-497
extract 443-447 21 II_Settimana_Lunedi

# II SETTIMANA DI PASQUA MARTEDÌ
# stampate 448-450; fisiche 498-500
extract 448-450 22 II_Settimana_Martedi

# II SETTIMANA DI PASQUA MERCOLEDÌ
# stampate 451-455; fisiche 501-505
extract 451-455 23 II_Settimana_Mercoledi

# II SETTIMANA DI PASQUA GIOVEDÌ
# stampate 456-458; fisiche 506 509-510; omesse fisiche 507-508 (figura)
extract 456 459-460 24 II_Settimana_Giovedi

# II SETTIMANA DI PASQUA VENERDÌ
# stampate 459-463; fisiche 511-515
DELTA=$((511-459))
extract 459-463 25 II_Settimana_Venerdi

# II SETTIMANA DI PASQUA SABATO
# stampate 464-466; fisiche 516-518
extract 464-466 26 II_Settimana_Sabato

# III SETTIMANA DI PASQUA LUNEDÌ
# stampate 467-470; fisiche 519-522
extract 467-470 31 III_Settimana_Lunedi

# III SETTIMANA DI PASQUA MARTEDÌ
# stampate 471-474; fisiche 523-524 527-528; omesse fisiche 525-526 (figura)
extract 471-472 475-476 32 III_Settimana_Martedi

# III SETTIMANA DI PASQUA MERCOLEDÌ
# stampate 475-477; fisiche 529-531
DELTA=$((529-475))
extract 475-477 33 III_Settimana_Mercoledi

# III SETTIMANA DI PASQUA GIOVEDÌ
# stampate 478-482; fisiche 532-536
extract 478-482 34 III_Settimana_Giovedi

# III SETTIMANA DI PASQUA VENERDÌ
# stampate 483-486; fisiche 537-538 541-542; omesse fisiche 539-540 (figura)
extract 483-484 487-488 35 III_Settimana_Venerdi

# III SETTIMANA DI PASQUA SABATO
# stampate 487-491; fisiche 543-547
DELTA=$((543-487))
extract 487-491 36 III_Settimana_Sabato

# IV SETTIMANA DI PASQUA LUNEDÌ
# stampate 492-496; fisiche 548-552
extract 492-496 41 IV_Settimana_Lunedi

# IV SETTIMANA DI PASQUA MARTEDÌ
# stampate 497-499; fisiche 553-555
extract 497-499 42 IV_Settimana_Martedi

# IV SETTIMANA DI PASQUA MERCOLEDÌ
# stampate 500-503; fisiche 556-559
extract 500-503 43 IV_Settimana_Mercoledi

# IV SETTIMANA DI PASQUA GIOVEDÌ
# stampate 504-507; fisiche 560-563
extract 504-507 44 IV_Settimana_Giovedi

# IV SETTIMANA DI PASQUA VENERDÌ
# stampate 508-510; fisiche 564-566
extract 508-510 45 IV_Settimana_Venerdi

# IV SETTIMANA DI PASQUA SABATO
# stampate 511-514; fisiche 567-570
extract 511-514 46 IV_Settimana_Sabato

# V SETTIMANA DI PASQUA LUNEDÌ
# stampate 515-519; fisiche 571-572 575-577; omesse fisiche 573-574 (figura)
extract 515-516 519-521 51 V_Settimana_Lunedi

# V SETTIMANA DI PASQUA MARTEDÌ
# stampate 520-522; fisiche 578-580
DELTA=$((578-520))
extract 520-522 52 V_Settimana_Martedi

# V SETTIMANA DI PASQUA MERCOLEDÌ
# stampate 523-526; fisiche 581-584
extract 523-526 53 V_Settimana_Mercoledi

# V SETTIMANA DI PASQUA GIOVEDÌ
# stampate 527-530; fisiche 585-588
extract 527-530 54 V_Settimana_Giovedi

# V SETTIMANA DI PASQUA VENERDÌ
# stampate 531-533; fisiche 589-591
extract 531-533 55 V_Settimana_Venerdi

# V SETTIMANA DI PASQUA SABATO
# stampate 534-536; fisiche 592-594
extract 534-536 56 V_Settimana_Sabato

# VI SETTIMANA DI PASQUA LUNEDÌ
# stampate 537-539; fisiche 595-597
extract 537-539 61 VI_Settimana_Lunedi

# VI SETTIMANA DI PASQUA MARTEDÌ
# stampate 540-543; fisiche 598-601
extract 540-543 62 VI_Settimana_Martedi

# VI SETTIMANA DI PASQUA MERCOLEDÌ
# stampate 544-547; fisiche 602-605
extract 544-547 63 VI_Settimana_Mercoledi

# VI SETTIMANA DI PASQUA GIOVEDÌ
# stampate 548-551; fisiche 606-609
extract 548-551 64 VI_Settimana_Giovedi

# VI SETTIMANA DI PASQUA VENERDÌ
# stampate 552-554; fisiche 610 613-614; omesse fisiche 611-612 (figura)
extract 552 555-556 65 VI_Settimana_Venerdi

# VI SETTIMANA DI PASQUA SABATO
# stampate 555-557; fisiche 615-617
DELTA=$((615-555))
extract 555-557 66 VI_Settimana_Sabato

# VII SETTIMANA DI PASQUA LUNEDÌ
# stampate 558-560; fisiche 618-620
extract 558-560 71 VII_Settimana_Lunedi

# VII SETTIMANA DI PASQUA MARTEDÌ
# stampate 561-565; fisiche 621-625
extract 561-565 72 VII_Settimana_Martedi

# VII SETTIMANA DI PASQUA MERCOLEDÌ
# stampate 566-570; fisiche 626-630
extract 566-570 73 VII_Settimana_Mercoledi

# VII SETTIMANA DI PASQUA GIOVEDÌ
# stampate 571-575; fisiche 631-635
extract 571-575 74 VII_Settimana_Giovedi

# VII SETTIMANA DI PASQUA VENERDÌ
# stampate 576-579; fisiche 636-639
extract 576-579 75 VII_Settimana_Venerdi

# VII SETTIMANA DI PASQUA SABATO
# stampate 580-583; fisiche 640 643-645; omesse fisiche 641-642 646 (bianca/figura)
extract 580 583-585 76 VII_Settimana_Sabato
