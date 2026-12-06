.class public final LX/6CX;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static volatile L:Ljava/lang/String;

.field public static volatile LB:Ljava/lang/String;

.field public static volatile LBL:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final LC:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final LCC:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final LCCII:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final LCI:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final LD:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .registers 47

    .prologue
    .line 0
    new-instance v0, Ljava/util/HashSet;

    .line 2
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 5
    new-instance v1, Ljava/util/HashSet;

    .line 7
    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 10
    const-string v2, ""

    .line 12
    sput-object v2, LX/6CX;->L:Ljava/lang/String;

    .line 14
    const/4 v2, 0x0

    .line 15
    sput-object v2, LX/6CX;->LB:Ljava/lang/String;

    .line 17
    const-string v2, "JP"

    .line 19
    const-string v3, "HK"

    .line 21
    const-string v4, "ID"

    .line 23
    const-string v5, "MO"

    .line 25
    const-string v6, "TW"

    .line 27
    const-string v7, "KR"

    .line 29
    const-string v8, "VN"

    .line 31
    const-string v9, "TH"

    .line 33
    const-string v10, "PH"

    .line 35
    const-string v11, "MY"

    .line 37
    const-string v12, "SG"

    .line 39
    const-string v13, "KH"

    .line 41
    const-string v14, "LA"

    .line 43
    const-string v15, "MM"

    .line 45
    const-string v16, "CN"

    .line 47
    filled-new-array/range {v2 .. v16}, [Ljava/lang/String;

    .line 50
    move-result-object v2

    .line 51
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 54
    move-result-object v2

    .line 55
    sput-object v2, LX/6CX;->LC:Ljava/util/List;

    .line 57
    const-string v2, "NG"

    .line 59
    const-string v3, "ZA"

    .line 61
    const-string v4, "KE"

    .line 63
    const-string v5, "SN"

    .line 65
    const-string v6, "GH"

    .line 67
    const-string v7, "ML"

    .line 69
    const-string v8, "UG"

    .line 71
    const-string v9, "TZ"

    .line 73
    const-string v10, "ET"

    .line 75
    const-string v11, "CI"

    .line 77
    filled-new-array/range {v2 .. v11}, [Ljava/lang/String;

    .line 80
    move-result-object v2

    .line 81
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 84
    move-result-object v2

    .line 85
    sput-object v2, LX/6CX;->LCC:Ljava/util/List;

    .line 87
    const-string v2, "NG"

    .line 89
    const-string v3, "ZA"

    .line 91
    const-string v4, "KE"

    .line 93
    const-string v5, "SN"

    .line 95
    const-string v6, "GH"

    .line 97
    const-string v7, "ML"

    .line 99
    const-string v8, "UG"

    .line 101
    const-string v9, "TZ"

    .line 103
    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    .line 106
    move-result-object v2

    .line 107
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 110
    move-result-object v2

    .line 111
    sput-object v2, LX/6CX;->LCCII:Ljava/util/List;

    .line 113
    const-string v2, "US"

    .line 115
    const-string v3, "AS"

    .line 117
    const-string v4, "VI"

    .line 119
    const-string v5, "MP"

    .line 121
    const-string v6, "PR"

    .line 123
    const-string v7, "GU"

    .line 125
    const-string v8, "PW"

    .line 127
    const-string v9, "MH"

    .line 129
    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    .line 132
    move-result-object v2

    .line 133
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 136
    move-result-object v2

    .line 137
    sput-object v2, LX/6CX;->LCI:Ljava/util/List;

    .line 139
    const-string v2, "AL"

    .line 141
    const-string v3, "AD"

    .line 143
    const-string v4, "AT"

    .line 145
    const-string v5, "BE"

    .line 147
    const-string v6, "BG"

    .line 149
    const-string v7, "HR"

    .line 151
    const-string v8, "CZ"

    .line 153
    const-string v9, "DK"

    .line 155
    const-string v10, "EE"

    .line 157
    const-string v11, "FO"

    .line 159
    const-string v12, "FI"

    .line 161
    const-string v13, "FR"

    .line 163
    const-string v14, "DE"

    .line 165
    const-string v15, "GI"

    .line 167
    const-string v16, "GR"

    .line 169
    const-string v17, "GG"

    .line 171
    const-string v18, "VA"

    .line 173
    const-string v19, "HU"

    .line 175
    const-string v20, "IS"

    .line 177
    const-string v21, "IE"

    .line 179
    const-string v22, "IM"

    .line 181
    const-string v23, "IT"

    .line 183
    const-string v24, "JE"

    .line 185
    const-string v25, "LV"

    .line 187
    const-string v26, "LI"

    .line 189
    const-string v27, "LT"

    .line 191
    const-string v28, "LU"

    .line 193
    const-string v29, "MT"

    .line 195
    const-string v30, "MC"

    .line 197
    const-string v31, "NL"

    .line 199
    const-string v32, "MK"

    .line 201
    const-string v33, "NO"

    .line 203
    const-string v34, "PL"

    .line 205
    const-string v35, "PT"

    .line 207
    const-string v36, "RO"

    .line 209
    const-string v37, "SM"

    .line 211
    const-string v38, "RS"

    .line 213
    const-string v39, "SK"

    .line 215
    const-string v40, "SI"

    .line 217
    const-string v41, "ES"

    .line 219
    const-string v42, "SJ"

    .line 221
    const-string v43, "SE"

    .line 223
    const-string v44, "CH"

    .line 225
    const-string v45, "GB"

    .line 227
    const-string v46, "AX"

    .line 229
    filled-new-array/range {v2 .. v46}, [Ljava/lang/String;

    .line 232
    move-result-object v2

    .line 233
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 236
    move-result-object v3

    .line 237
    new-instance v2, Ljava/util/HashSet;

    .line 239
    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 242
    sput-object v2, LX/6CX;->LD:Ljava/util/Set;

    .line 244
    const-string v2, "TW"

    .line 246
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 249
    const-string v2, "JP"

    .line 251
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 254
    const-string v2, "KR"

    .line 256
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 259
    const-string v2, "ID"

    .line 261
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 264
    const-string v2, "VN"

    .line 266
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 269
    const-string v2, "PH"

    .line 271
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 274
    const-string v2, "MY"

    .line 276
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 279
    const-string v2, "LA"

    .line 281
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 284
    const-string v2, "MM"

    .line 286
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 289
    const-string v2, "KH"

    .line 291
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 294
    const-string v2, "MO"

    .line 296
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 299
    const-string v2, "SG"

    .line 301
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 304
    const-string v2, "HK"

    .line 306
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 309
    const-string v2, "TH"

    .line 311
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 314
    const-string v10, "AU"

    .line 316
    invoke-virtual {v0, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 319
    const-string v2, "NZ"

    .line 321
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 324
    const-string v8, "SA"

    .line 326
    invoke-virtual {v0, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 329
    const-string v4, "AE"

    .line 331
    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 334
    const-string v3, "KW"

    .line 336
    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 339
    const-string v29, "BH"

    .line 341
    move-object/from16 v2, v29

    .line 343
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 346
    const-string v28, "QA"

    .line 348
    move-object/from16 v2, v28

    .line 350
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 353
    const-string v27, "OM"

    .line 355
    move-object/from16 v2, v27

    .line 357
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 360
    const-string v9, "MA"

    .line 362
    invoke-virtual {v0, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 365
    const-string v7, "DZ"

    .line 367
    invoke-virtual {v0, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 370
    const-string v26, "TN"

    .line 372
    move-object/from16 v2, v26

    .line 374
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 377
    const-string v6, "EG"

    .line 379
    invoke-virtual {v0, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 382
    const-string v25, "LB"

    .line 384
    move-object/from16 v2, v25

    .line 386
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 389
    const-string v24, "IQ"

    .line 391
    move-object/from16 v2, v24

    .line 393
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 396
    const-string v23, "JO"

    .line 398
    move-object/from16 v2, v23

    .line 400
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 403
    const-string v5, "SD"

    .line 405
    invoke-virtual {v0, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 408
    const-string v22, "DJ"

    .line 410
    move-object/from16 v2, v22

    .line 412
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 415
    const-string v21, "LY"

    .line 417
    move-object/from16 v2, v21

    .line 419
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 422
    const-string v2, "PS"

    .line 424
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 427
    const-string v20, "SY"

    .line 429
    move-object/from16 v2, v20

    .line 431
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 434
    const-string v19, "YE"

    .line 436
    move-object/from16 v2, v19

    .line 438
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 441
    const-string v18, "SO"

    .line 443
    move-object/from16 v2, v18

    .line 445
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 448
    const-string v17, "MR"

    .line 450
    move-object/from16 v2, v17

    .line 452
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 455
    const-string v16, "KM"

    .line 457
    move-object/from16 v2, v16

    .line 459
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 462
    const-string v14, "CZ"

    .line 464
    invoke-virtual {v0, v14}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 467
    const-string v2, "RO"

    .line 469
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 472
    const-string v11, "HU"

    .line 474
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 477
    const-string v11, "SK"

    .line 479
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 482
    const-string v11, "SI"

    .line 484
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 487
    const-string v11, "HR"

    .line 489
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 492
    const-string v11, "BG"

    .line 494
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 497
    const-string v13, "ZA"

    .line 499
    invoke-virtual {v0, v13}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 502
    const-string v11, "NG"

    .line 504
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 507
    const-string v11, "KE"

    .line 509
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 512
    const-string v11, "ET"

    .line 514
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 517
    const-string v11, "TZ"

    .line 519
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 522
    const-string v11, "UG"

    .line 524
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 527
    const-string v11, "GH"

    .line 529
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 532
    const-string v11, "SN"

    .line 534
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 537
    const-string v12, "CL"

    .line 539
    invoke-virtual {v0, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 542
    const-string v11, "PE"

    .line 544
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 547
    const-string v15, "BR"

    .line 549
    invoke-virtual {v1, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 552
    const-string v15, "US"

    .line 554
    invoke-virtual {v1, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 557
    const-string v15, "IN"

    .line 559
    invoke-virtual {v1, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 562
    const-string v15, "RU"

    .line 564
    invoke-virtual {v1, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 567
    const-string v15, "GB"

    .line 569
    invoke-virtual {v1, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 572
    const-string v15, "PT"

    .line 574
    invoke-virtual {v1, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 577
    const-string v15, "ES"

    .line 579
    invoke-virtual {v1, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 582
    invoke-virtual {v1, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 585
    const-string v10, "IT"

    .line 587
    invoke-virtual {v1, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 590
    const-string v10, "MX"

    .line 592
    invoke-virtual {v1, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 595
    const-string v10, "TR"

    .line 597
    invoke-virtual {v1, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 600
    const-string v15, "CA"

    .line 602
    invoke-virtual {v1, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 605
    const-string v15, "DE"

    .line 607
    invoke-virtual {v1, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 610
    const-string v15, "AR"

    .line 612
    invoke-virtual {v1, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 615
    const-string v15, "MN"

    .line 617
    invoke-virtual {v1, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 620
    invoke-virtual {v1, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 623
    const-string v15, "CO"

    .line 625
    invoke-virtual {v1, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 628
    const-string v15, "PL"

    .line 630
    invoke-virtual {v1, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 633
    const-string v15, "SE"

    .line 635
    invoke-virtual {v1, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 638
    const-string v15, "NO"

    .line 640
    invoke-virtual {v1, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 643
    const-string v15, "DK"

    .line 645
    invoke-virtual {v1, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 648
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 651
    invoke-virtual {v1, v14}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 654
    const-string v2, "FR"

    .line 656
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 659
    const-string v2, "NL"

    .line 661
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 664
    const-string v2, "BE"

    .line 666
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 669
    const-string v2, "IE"

    .line 671
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 674
    const-string v2, "LK"

    .line 676
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 679
    const-string v2, "PK"

    .line 681
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 684
    const-string v2, "BD"

    .line 686
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 689
    invoke-virtual {v1, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 692
    invoke-virtual {v1, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 695
    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 698
    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 701
    invoke-virtual {v1, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 704
    invoke-virtual {v1, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 707
    invoke-virtual {v1, v13}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 710
    invoke-virtual {v1, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 713
    invoke-virtual {v1, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 716
    invoke-virtual {v1, v0}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    .line 719
    new-instance v1, Ljava/util/HashSet;

    .line 721
    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 724
    invoke-virtual {v1, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 727
    invoke-virtual {v1, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 730
    invoke-virtual {v1, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 733
    invoke-virtual {v1, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 736
    move-object/from16 v0, v24

    .line 738
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 741
    invoke-virtual {v1, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 744
    move-object/from16 v0, v19

    .line 746
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 749
    move-object/from16 v0, v20

    .line 751
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 754
    const-string v0, "TD"

    .line 756
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 759
    move-object/from16 v0, v26

    .line 761
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 764
    move-object/from16 v0, v18

    .line 766
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 769
    move-object/from16 v0, v21

    .line 771
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 774
    move-object/from16 v0, v23

    .line 776
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 779
    const-string v0, "ER"

    .line 781
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 784
    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 787
    move-object/from16 v0, v25

    .line 789
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 792
    move-object/from16 v0, v17

    .line 794
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 797
    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 800
    move-object/from16 v0, v27

    .line 802
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 805
    move-object/from16 v0, v28

    .line 807
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 810
    move-object/from16 v0, v22

    .line 812
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 815
    move-object/from16 v0, v29

    .line 817
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 820
    move-object/from16 v0, v16

    .line 822
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 825
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

# patched v4: master region override -> bin/mt/janitor/Region.L
.method public static L()Ljava/lang/String;
    .registers 1

    invoke-static {}, Lbin/mt/janitor/Region;->L()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static final LB()Ljava/lang/String;
    .registers 3

    .prologue
    .line 0
    invoke-static {}, LX/6CX;->LC()Ljava/lang/String;

    .line 3
    move-result-object v1

    .line 4
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_21

    .line 10
    const/4 v2, 0x0

    .line 11
    invoke-static {v2}, Lcom/ss/android/ugc/aweme/service/impl/I18nManagerServiceImpl;->createI18nManagerServicebyMonsterPlugin(Z)Lcom/ss/android/ugc/aweme/language/I18nManagerService;

    .line 14
    move-result-object v0

    .line 15
    invoke-interface {v0}, Lcom/ss/android/ugc/aweme/language/I18nManagerService;->getSysRegion()Ljava/lang/String;

    .line 18
    move-result-object v1

    .line 19
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_21

    .line 25
    invoke-static {v2}, Lcom/ss/android/ugc/aweme/service/impl/I18nManagerServiceImpl;->createI18nManagerServicebyMonsterPlugin(Z)Lcom/ss/android/ugc/aweme/language/I18nManagerService;

    .line 28
    move-result-object v0

    .line 29
    invoke-interface {v0}, Lcom/ss/android/ugc/aweme/language/I18nManagerService;->getRegion()Ljava/lang/String;

    .line 32
    move-result-object v1

    .line 33
    :cond_21
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 36
    move-result v0

    .line 37
    if-eqz v0, :cond_29

    .line 39
    const-string v1, ""

    .line 41
    :cond_29
    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    .line 44
    move-result-object v0

    .line 45
    return-object v0
.end method

.method public static final LC()Ljava/lang/String;
    .registers 4

    .prologue
    .line 0
    invoke-static {}, LX/5ru;->L()Z

    .line 3
    move-result v0

    .line 4
    const-string v2, ""

    .line 6
    const/4 v3, 0x0

    .line 7
    if-eqz v0, :cond_1e

    .line 9
    sget-object v1, LX/0Pd;->LBL:Landroid/app/Application;

    .line 11
    const-string v0, "debug_new_user_mode_sp"

    .line 13
    invoke-static {v1, v3, v0}, LX/8Vj;->L(Landroid/content/Context;ILjava/lang/String;)Landroid/content/SharedPreferences;

    .line 16
    move-result-object v1

    .line 17
    const-string v0, "mock_region"

    .line 19
    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 22
    move-result-object v1

    .line 23
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 26
    move-result v0

    .line 27
    if-nez v0, :cond_1e

    .line 29
    return-object v1

    .line 30
    :cond_1e
    invoke-static {}, LX/5ru;->L()Z

    .line 33
    move-result v0

    .line 34
    if-eqz v0, :cond_2d

    .line 36
    sget-object v1, LX/6CY;->LB:Ljava/lang/String;

    .line 38
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 41
    move-result v0

    .line 42
    if-nez v0, :cond_2d

    .line 44
    return-object v1

    .line 45
    :cond_2d
    invoke-static {}, LX/5ru;->L()Z

    .line 48
    move-result v0

    .line 49
    if-eqz v0, :cond_4a

    .line 51
    sget-object v1, LX/5bD;->L:LX/5bE;

    .line 53
    const-class v0, Lcom/ss/android/ugc/aweme/local/test/LocalTestApi;

    .line 55
    invoke-virtual {v1, v0, v3}, LX/5bE;->LBL(Ljava/lang/Class;Z)Ljava/lang/Object;

    .line 58
    move-result-object v1

    .line 59
    check-cast v1, Lcom/ss/android/ugc/aweme/local/test/LocalTestApi;

    .line 61
    sget-object v0, LX/0Pd;->LBL:Landroid/app/Application;

    .line 63
    invoke-interface {v1, v0}, Lcom/ss/android/ugc/aweme/local/test/LocalTestApi;->getSelectedRegion(Landroid/content/Context;)Ljava/lang/String;

    .line 66
    move-result-object v1

    .line 67
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 70
    move-result v0

    .line 71
    if-nez v0, :cond_4a

    .line 73
    return-object v1

    .line 74
    :cond_4a
    sget-object v0, LX/6CX;->LB:Ljava/lang/String;

    .line 76
    if-eqz v0, :cond_51

    .line 78
    sget-object v0, LX/6CX;->LB:Ljava/lang/String;

    .line 80
    return-object v0

    .line 81
    :cond_51
    :try_start_51
    sget-object v1, LX/0Pd;->LBL:Landroid/app/Application;

    .line 83
    const-string v0, "phone"

    .line 85
    invoke-virtual {v1, v0}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 88
    move-result-object v0

    .line 89
    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 91
    nop

    .line 92
    invoke-static {v0}, LX/0qy;->LC(Landroid/telephony/TelephonyManager;)Ljava/lang/String;

    .line 95
    move-result-object v2

    .line 96
    goto :goto_65
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_61} :catch_61

    .line 97
    :catch_61
    move-exception v0

    .line 98
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 101
    :goto_65
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 104
    move-result v0

    .line 105
    if-nez v0, :cond_6f

    .line 107
    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    .line 110
    move-result-object v2

    .line 111
    :cond_6f
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 114
    move-result v0

    .line 115
    if-nez v0, :cond_77

    .line 117
    sput-object v2, LX/6CX;->LB:Ljava/lang/String;

    .line 119
    :cond_77
    return-object v2
.end method

.method public static LCC()Ljava/lang/String;
    .registers 3

    .prologue
    .line 0
    invoke-static {}, LX/5ru;->L()Z

    .line 3
    move-result v0

    .line 4
    if-eqz v0, :cond_32

    .line 6
    sget-object v2, LX/5bD;->L:LX/5bE;

    .line 8
    const-class v0, Lcom/ss/android/ugc/aweme/local/test/LocalTestApi;

    .line 10
    const/4 v1, 0x0

    .line 11
    invoke-virtual {v2, v0, v1}, LX/5bE;->LBL(Ljava/lang/Class;Z)Ljava/lang/Object;

    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Lcom/ss/android/ugc/aweme/local/test/LocalTestApi;

    .line 17
    invoke-interface {v0}, Lcom/ss/android/ugc/aweme/local/test/LocalTestApi;->isSelectedRegionEnable()Z

    .line 20
    move-result v0

    .line 21
    if-eqz v0, :cond_32

    .line 23
    const-class v0, Lcom/ss/android/ugc/aweme/local/test/LocalTestApi;

    .line 25
    invoke-virtual {v2, v0, v1}, LX/5bE;->LBL(Ljava/lang/Class;Z)Ljava/lang/Object;

    .line 28
    move-result-object v1

    .line 29
    check-cast v1, Lcom/ss/android/ugc/aweme/local/test/LocalTestApi;

    .line 31
    sget-object v0, LX/0Pd;->LBL:Landroid/app/Application;

    .line 33
    invoke-interface {v1, v0}, Lcom/ss/android/ugc/aweme/local/test/LocalTestApi;->getSelectedRegion(Landroid/content/Context;)Ljava/lang/String;

    .line 36
    move-result-object v1

    .line 37
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 40
    move-result v0

    .line 41
    if-nez v0, :cond_32

    .line 43
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 45
    invoke-virtual {v1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 48
    move-result-object v0

    .line 49
    return-object v0

    .line 50
    :cond_32
    sget-object v1, LX/48I;->LBL:Ljava/lang/String;

    .line 52
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 54
    invoke-virtual {v1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 57
    move-result-object v0

    .line 58
    return-object v0
.end method

.method public static final LCCII()Ljava/lang/String;
    .registers 2

    .prologue
    .line 0
    const/4 v0, 0x0

    .line 1
    invoke-static {v0}, Lcom/ss/android/ugc/aweme/service/impl/I18nManagerServiceImpl;->createI18nManagerServicebyMonsterPlugin(Z)Lcom/ss/android/ugc/aweme/language/I18nManagerService;

    .line 4
    move-result-object v0

    .line 5
    invoke-interface {v0}, Lcom/ss/android/ugc/aweme/language/I18nManagerService;->getSysRegion()Ljava/lang/String;

    .line 8
    move-result-object v1

    .line 9
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_11

    .line 15
    const-string v1, ""

    .line 17
    :cond_11
    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    .line 20
    move-result-object v0

    .line 21
    return-object v0
.end method

.method public static LD()Z
    .registers 3

    .prologue
    .line 0
    sget-object v0, LX/6CX;->LBL:Ljava/util/List;

    .line 2
    if-eqz v0, :cond_1a

    .line 4
    sget-object v0, LX/6CX;->LBL:Ljava/util/List;

    .line 6
    check-cast v0, Ljava/util/ArrayList;

    .line 8
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 11
    move-result v1

    .line 12
    const/4 v0, 0x1

    .line 13
    if-lt v1, v0, :cond_1a

    .line 15
    sget-object v1, LX/6CX;->LBL:Ljava/util/List;

    .line 17
    :goto_11
    invoke-static {}, LX/6CX;->L()Ljava/lang/String;

    .line 20
    move-result-object v0

    .line 21
    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 24
    move-result v0

    .line 25
    return v0

    .line 26
    :cond_1a
    const-class v2, LX/6CX;

    .line 28
    monitor-enter v2

    .line 29
    :try_start_1d
    sget-object v0, LX/6CX;->LBL:Ljava/util/List;

    .line 31
    if-eqz v0, :cond_2b

    .line 33
    sget-object v0, LX/6CX;->LBL:Ljava/util/List;

    .line 35
    check-cast v0, Ljava/util/ArrayList;

    .line 37
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 40
    move-result v0

    .line 41
    if-gtz v0, :cond_57

    .line 43
    :cond_2b
    new-instance v0, Ljava/util/ArrayList;

    .line 45
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 48
    sput-object v0, LX/6CX;->LBL:Ljava/util/List;

    .line 50
    sget-object v1, LX/8j4;->L:LX/9yY;

    .line 52
    invoke-interface {v1}, LX/9yY;->getValue()Ljava/lang/Object;

    .line 55
    move-result-object v0

    .line 56
    check-cast v0, Ljava/lang/String;

    .line 58
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 61
    move-result v0

    .line 62
    if-nez v0, :cond_59

    .line 64
    invoke-interface {v1}, LX/9yY;->getValue()Ljava/lang/Object;

    .line 67
    move-result-object v1

    .line 68
    check-cast v1, Ljava/lang/String;

    .line 70
    const-string v0, ","

    .line 72
    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 75
    move-result-object v0

    .line 76
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 79
    move-result-object v1

    .line 80
    sget-object v0, LX/6CX;->LBL:Ljava/util/List;

    .line 82
    check-cast v0, Ljava/util/ArrayList;

    .line 84
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 87
    :cond_57
    :goto_57
    monitor-exit v2

    .line 88
    goto :goto_63

    .line 89
    :cond_59
    sget-object v1, LX/6CX;->LBL:Ljava/util/List;

    .line 91
    sget-object v0, LX/6CX;->LC:Ljava/util/List;

    .line 93
    check-cast v1, Ljava/util/ArrayList;

    .line 95
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 98
    goto :goto_57
    :try_end_63
    .catchall {:try_start_1d .. :try_end_63} :catchall_66

    .line 99
    :goto_63
    sget-object v1, LX/6CX;->LBL:Ljava/util/List;

    .line 101
    goto :goto_11

    .line 102
    :catchall_66
    move-exception v0

    .line 103
    :try_start_67
    monitor-exit v2
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_66

    .line 104
    throw v0
.end method
