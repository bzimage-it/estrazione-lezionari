# the firt line "source" conf is always the same:
source $1/exec.sh $(dirname $1)

SHORT=TO
THISLEVEL=3
LEVEL3=$SHORT
N=1

# Generato con genera_spec.py il 2026-11-28 da 77a22eec2d03b55693d79991e1e1d017.pdf, sezione «TEMPO_ORDINARIO». Verificare con: python3 genera_spec.py verifica spec/DOMENICALE_E_FESTIVO/ANNO_B/TEMPO_ORDINARIO
# DELTA = pagina fisica nel PDF - pagina stampata nel lezionario, calcolato
# sulla prima pagina di ogni estratto. Figure e pagine bianche non numerate
# sono omesse: in quel caso i numeri dopo la figura restano nello stesso DELTA
# e il commento riporta le pagine stampate e fisiche effettive.

# II DOMENICA DEL TEMPO ORDINARIO
# stampate 265-268; fisiche 311-314
DELTA=$((311-265))
extract 265-268 02 II

# III DOMENICA DEL TEMPO ORDINARIO
# stampate 269-272; fisiche 315-318
extract 269-272 03 III

# IV DOMENICA DEL TEMPO ORDINARIO
# stampate 273-276; fisiche 319-322; omesse fisiche 323-324 (figura)
extract 273-276 04 IV

# V DOMENICA DEL TEMPO ORDINARIO
# stampate 277-280; fisiche 325-328; omesse fisiche 329-330 (figura)
DELTA=$((325-277))
extract 277-280 05 V

# VI DOMENICA DEL TEMPO ORDINARIO
# stampate 281-284; fisiche 331-334
DELTA=$((331-281))
extract 281-284 06 VI

# VII DOMENICA DEL TEMPO ORDINARIO
# stampate 285-289; fisiche 335-339
extract 285-289 07 VII

# VIII DOMENICA DEL TEMPO ORDINARIO
# stampate 290-293; fisiche 340-343
extract 290-293 08 VIII

# IX DOMENICA DEL TEMPO ORDINARIO
# stampate 294-298; fisiche 344-348
extract 294-298 09 IX

# X DOMENICA DEL TEMPO ORDINARIO
# stampate 299-304; fisiche 349-354
extract 299-304 10 X

# XI DOMENICA DEL TEMPO ORDINARIO
# stampate 305-308; fisiche 355-358
extract 305-308 11 XI

# XII DOMENICA DEL TEMPO ORDINARIO
# stampate 309-312; fisiche 359-362
extract 309-312 12 XII

# XIII DOMENICA DEL TEMPO ORDINARIO
# stampate 313-318; fisiche 363-366 369-370; omesse fisiche 367-368 (figura)
extract 313-316 319-320 13 XIII

# XIV DOMENICA DEL TEMPO ORDINARIO
# stampate 319-322; fisiche 371-374
DELTA=$((371-319))
extract 319-322 14 XIV

# XV DOMENICA DEL TEMPO ORDINARIO
# stampate 323-328; fisiche 375-380
extract 323-328 15 XV

# XVI DOMENICA DEL TEMPO ORDINARIO
# stampate 329-332; fisiche 381-384
extract 329-332 16 XVI

# XVII DOMENICA DEL TEMPO ORDINARIO
# stampate 333-337; fisiche 385-389
extract 333-337 17 XVII

# XVIII DOMENICA DEL TEMPO ORDINARIO
# stampate 338-342; fisiche 390-394
extract 338-342 18 XVIII

# XIX DOMENICA DEL TEMPO ORDINARIO
# stampate 343-346; fisiche 395-396 399-400; omesse fisiche 397-398 (figura)
extract 343-344 347-348 19 XIX

# XX DOMENICA DEL TEMPO ORDINARIO
# stampate 347-350; fisiche 401-402 405-406; omesse fisiche 403-404 (figura)
DELTA=$((401-347))
extract 347-348 351-352 20 XX

# XXI DOMENICA DEL TEMPO ORDINARIO
# stampate 351-355; fisiche 407-408 411-413; omesse fisiche 409-410 (figura)
DELTA=$((407-351))
extract 351-352 355-357 21 XXI

# XXII DOMENICA DEL TEMPO ORDINARIO
# stampate 356-360; fisiche 414-418
DELTA=$((414-356))
extract 356-360 22 XXII

# XXIII DOMENICA DEL TEMPO ORDINARIO
# stampate 361-364; fisiche 419-422
extract 361-364 23 XXIII

# XXIV DOMENICA DEL TEMPO ORDINARIO
# stampate 365-368; fisiche 423-426
extract 365-368 24 XXIV

# XXV DOMENICA DEL TEMPO ORDINARIO
# stampate 369-372; fisiche 427-430; omesse fisiche 431-432 (figura)
extract 369-372 25 XXV

# XXVI DOMENICA DEL TEMPO ORDINARIO
# stampate 373-376; fisiche 433-436
DELTA=$((433-373))
extract 373-376 26 XXVI

# XXVII DOMENICA DEL TEMPO ORDINARIO
# stampate 377-381; fisiche 437-441
extract 377-381 27 XXVII

# XXVIII DOMENICA DEL TEMPO ORDINARIO
# stampate 382-387; fisiche 442-447
extract 382-387 28 XXVIII

# XXIX DOMENICA DEL TEMPO ORDINARIO
# stampate 388-392; fisiche 448-452
extract 388-392 29 XXIX

# XXX DOMENICA DEL TEMPO ORDINARIO
# stampate 393-396; fisiche 453-456
extract 393-396 30 XXX

# XXXI DOMENICA DEL TEMPO ORDINARIO
# stampate 397-401; fisiche 457-461
extract 397-401 31 XXXI

# XXXII DOMENICA DEL TEMPO ORDINARIO
# stampate 402-406; fisiche 462-466
extract 402-406 32 XXXII

# XXXIII DOMENICA DEL TEMPO ORDINARIO
# stampate 407-410; fisiche 467-468 471-472; omesse fisiche 469-470 (figura)
extract 407-408 411-412 33 XXXIII

# XXXIV E ULTIMA DOMENICA DELL’ANNO LITURGICO SOLENNITÀ DI NOSTRO SIGNORE GESÙ CRISTO RE DELL’UNIVERSO
# stampate 411-414; fisiche 473-476
DELTA=$((473-411))
extract 411-414 34 XXXIV_Solennita_di_NSG_Re_dell_Universo
