.class public Lcom/app/orsozoxi/saints/SaintsHelper;
.super Ljava/lang/Object;
.source "SaintsHelper.java"


# static fields
.field public static ARBA_NAQOS:I = 0x2

.field public static EPSALYAT:I = 0x6

.field public static HTENYAT:I = 0x3

.field public static MDYAH:I = 0x5

.field public static MRAD_APRAKSIS:I = 0x4

.field public static MRAD_ENGIL:I = 0x7

.field public static ZOXOLOGY:I = 0x1

.field public static ZOXOLOGY_SUB_APSALMODY_SANAWY:I = 0xa

.field public static ZOXOLOGY_SUB_ASHYA:I = 0xc

.field public static ZOXOLOGY_SUB_BAKER:I = 0xb


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addSaintToIndex(Ljava/util/ArrayList;Ljava/lang/String;[Ljava/lang/String;ZI)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;",
            ">;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "ZI)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 548
    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_4

    .line 550
    aget-object v1, p2, v0

    invoke-static {v1}, Lcom/app/orsozoxi/saints/SaintsHelper;->getIdFromFloatCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 556
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string/jumbo v4, "\u0630\u0643\u0635\u0648\u0644\u0648\u062c\u064a\u0629 "

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    .line 557
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 559
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getTitle()Ljava/lang/String;

    move-result-object v1

    .line 560
    const-string/jumbo v2, "\u0630\u0643\u0635\u0648\u0644\u0648\u062c\u064a\u0629"

    const-string v5, ""

    invoke-virtual {v1, v2, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 561
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u0648"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 562
    sget v2, Lcom/app/orsozoxi/saints/SaintsHelper;->ZOXOLOGY:I

    if-ne p4, v2, :cond_1

    .line 564
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setTitle(Ljava/lang/String;)V

    goto :goto_2

    .line 568
    :cond_1
    invoke-virtual {v3, v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setTitle(Ljava/lang/String;)V

    goto :goto_2

    .line 577
    :cond_2
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;-><init>()V

    .line 578
    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setId(Ljava/lang/String;)V

    .line 580
    sget v1, Lcom/app/orsozoxi/saints/SaintsHelper;->ZOXOLOGY:I

    if-ne p4, v1, :cond_3

    .line 582
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setTitle(Ljava/lang/String;)V

    goto :goto_1

    .line 586
    :cond_3
    invoke-virtual {v2, p1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setTitle(Ljava/lang/String;)V

    .line 588
    :goto_1
    invoke-virtual {v2, p3}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setReadFromZoksologyOfApsalmodySanawy(Z)V

    .line 589
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method public static addSaintsToIndexes(Landroid/app/Activity;Lcom/ibm/icu/util/CopticCalendar;Ljava/util/ArrayList;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/util/ArrayList;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/ibm/icu/util/CopticCalendar;",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;",
            ">;I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v9, p2

    move/from16 v8, p3

    move-object/from16 v10, p6

    .line 224
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object v9

    .line 228
    :cond_0
    invoke-static {v1}, Lcom/app/orsozoxi/saints/SaintsHelper;->loadFavoriteSaints(Landroid/app/Activity;)Ljava/util/ArrayList;

    move-result-object v11

    .line 230
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v12, 0x0

    move v13, v12

    .line 231
    :goto_0
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v13, v0, :cond_10

    .line 234
    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 235
    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v14, 0x1

    xor-int/2addr v0, v14

    .line 236
    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v15, p4

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    and-int/2addr v0, v2

    if-eqz v0, :cond_f

    .line 243
    :try_start_0
    invoke-virtual {v1}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    move-object/from16 v2, p5

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 245
    new-instance v3, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v3, v0}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 248
    new-instance v0, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {v0, v3}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    .line 251
    invoke-virtual {v0, v12}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object v0

    .line 253
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;-><init>()V

    .line 254
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;-><init>()V

    .line 256
    invoke-virtual {v0}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object v0

    .line 257
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 258
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 259
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 260
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 262
    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    .line 264
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 266
    sget v3, Lcom/app/orsozoxi/saints/SaintsHelper;->ZOXOLOGY:I

    if-ne v8, v3, :cond_c

    const/16 v3, 0x18

    .line 269
    invoke-virtual {v4, v3}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4

    .line 272
    const-string v6, ""

    const-string v7, "orsozoxi"

    if-eqz v3, :cond_3

    .line 273
    :try_start_1
    invoke-virtual {v7}, Ljava/lang/String;->getBytes()[B

    move-result-object v14

    .line 274
    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v12

    .line 273
    invoke-static {v1, v14, v12}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v12

    goto :goto_2

    :cond_3
    move-object v12, v6

    :goto_2
    if-eqz v3, :cond_b

    .line 276
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_b

    .line 278
    invoke-virtual {v7}, Ljava/lang/String;->getBytes()[B

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    const/4 v14, 0x0

    .line 279
    :try_start_2
    invoke-virtual {v4, v14}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v18
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :try_start_3
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v14

    .line 278
    invoke-static {v1, v3, v14}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 280
    invoke-static {v3}, Lcom/app/orsozoxi/saints/SaintsHelper;->getIdFromFloatCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 282
    invoke-virtual {v7}, Ljava/lang/String;->getBytes()[B

    move-result-object v14

    move-object/from16 v18, v0

    const/4 v0, 0x1

    .line 283
    invoke-virtual {v4, v0}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v0

    .line 282
    invoke-static {v1, v14, v0}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 286
    const-string v14, " "

    invoke-virtual {v12, v14, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    .line 288
    const-string v14, "-"

    invoke-virtual {v12, v14}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    const/16 v14, 0x19

    .line 291
    invoke-virtual {v4, v14}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v14

    if-eqz v14, :cond_4

    .line 293
    invoke-virtual {v7}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    invoke-virtual {v14}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v6, v7}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 294
    :cond_4
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    const-string v14, "all"

    invoke-virtual {v7, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    const-string v14, "all_"

    invoke-virtual {v7, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_7

    .line 297
    sget v6, Lcom/app/orsozoxi/saints/SaintsHelper;->ZOXOLOGY_SUB_BAKER:I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    move/from16 v14, p7

    if-ne v14, v6, :cond_6

    :try_start_4
    const-string v6, "1"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    array-length v6, v12
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    const/4 v7, 0x1

    if-ne v6, v7, :cond_5

    const/16 v17, 0x0

    :try_start_5
    aget-object v6, v12, v17
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    :try_start_6
    invoke-static {v6}, Lcom/app/orsozoxi/saints/SaintsHelper;->getIdFromFloatCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "300"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    sget v6, Lcom/app/orsozoxi/saints/SaintsHelper;->ZOXOLOGY:I

    if-ne v8, v6, :cond_6

    .line 298
    const-string v6, "420"
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    const/16 v17, 0x0

    :try_start_7
    aput-object v6, v12, v17

    goto :goto_3

    :cond_5
    const/16 v17, 0x0

    goto :goto_4

    :catch_0
    move-exception v0

    goto/16 :goto_6

    :cond_6
    const/16 v17, 0x0

    :goto_3
    const/4 v7, 0x1

    .line 300
    :goto_4
    invoke-static {v5, v0, v12, v7, v8}, Lcom/app/orsozoxi/saints/SaintsHelper;->addSaintToIndex(Ljava/util/ArrayList;Ljava/lang/String;[Ljava/lang/String;ZI)V

    goto :goto_5

    :cond_7
    move/from16 v14, p7

    const/16 v17, 0x0

    .line 302
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v7, "all_50"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_9

    const-string v6, "kyama_sun"

    invoke-virtual {v10, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string/jumbo v6, "sham_nessim"

    invoke-virtual {v10, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string/jumbo v6, "sun_toma"

    invoke-virtual {v10, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string v6, "kyama_sun_2"

    .line 303
    invoke-virtual {v10, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string v6, "sats_50"

    invoke-virtual {v10, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string/jumbo v6, "soud"

    invoke-virtual {v10, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string v6, "kyama_mon"

    invoke-virtual {v10, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string v6, "kyama_"

    .line 304
    invoke-virtual {v10, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string v6, "kyama_sun_"

    invoke-virtual {v10, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_9

    :cond_8
    const/4 v7, 0x1

    .line 306
    invoke-static {v5, v0, v12, v7, v8}, Lcom/app/orsozoxi/saints/SaintsHelper;->addSaintToIndex(Ljava/util/ArrayList;Ljava/lang/String;[Ljava/lang/String;ZI)V

    .line 308
    :cond_9
    :goto_5
    invoke-static {v11, v3, v8}, Lcom/app/orsozoxi/saints/SaintsHelper;->isSaintIdInPreferences(Ljava/util/ArrayList;Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_a

    const/4 v3, 0x1

    .line 310
    invoke-static {v5, v0, v12, v3, v8}, Lcom/app/orsozoxi/saints/SaintsHelper;->addSaintToIndex(Ljava/util/ArrayList;Ljava/lang/String;[Ljava/lang/String;ZI)V

    move/from16 v16, v3

    goto :goto_7

    :cond_a
    const/16 v16, 0x1

    const/4 v3, 0x1

    move-object/from16 v2, p1

    move-object v6, v0

    move-object v7, v12

    .line 314
    invoke-static/range {v1 .. v8}, Lcom/app/orsozoxi/saints/SaintsHelper;->isSaintEvent(Landroid/app/Activity;Lcom/ibm/icu/util/CopticCalendar;ZLorg/apache/poi/hssf/usermodel/HSSFRow;Ljava/util/ArrayList;Ljava/lang/String;[Ljava/lang/String;I)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    goto :goto_7

    :catch_1
    move-exception v0

    goto :goto_8

    :catch_2
    move-exception v0

    move/from16 v17, v14

    move/from16 v14, p7

    goto :goto_8

    :catch_3
    move-exception v0

    move/from16 v14, p7

    :goto_6
    const/16 v17, 0x0

    goto :goto_8

    :cond_b
    move/from16 v14, p7

    move-object/from16 v18, v0

    const/16 v16, 0x1

    const/16 v17, 0x0

    goto :goto_7

    :cond_c
    move-object/from16 v18, v0

    move/from16 v17, v12

    move/from16 v16, v14

    move/from16 v14, p7

    :goto_7
    move-object/from16 v1, p0

    move/from16 v8, p3

    move-object/from16 v2, p5

    move/from16 v14, v16

    move/from16 v12, v17

    move-object/from16 v0, v18

    goto/16 :goto_1

    :cond_d
    move/from16 v14, p7

    move/from16 v17, v12

    goto :goto_9

    :catch_4
    move-exception v0

    move/from16 v14, p7

    move/from16 v17, v12

    .line 409
    :goto_8
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_9

    :cond_e
    move-object/from16 v15, p4

    :cond_f
    move/from16 v14, p7

    move/from16 v17, v12

    .line 414
    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_9
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v1, p0

    move/from16 v8, p3

    move/from16 v12, v17

    goto/16 :goto_0

    :cond_10
    return-object v5
.end method

.method public static getArbaNaqosList(Landroid/app/Activity;Lcom/ibm/icu/util/CopticCalendar;Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/ibm/icu/util/CopticCalendar;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v8, p3

    .line 423
    sget v7, Lcom/app/orsozoxi/saints/SaintsHelper;->ARBA_NAQOS:I

    .line 425
    invoke-static {v0}, Lcom/app/orsozoxi/saints/SaintsHelper;->loadFavoriteSaints(Landroid/app/Activity;)Ljava/util/ArrayList;

    move-result-object v9

    .line 427
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 430
    :try_start_0
    invoke-virtual {v0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    move-object/from16 v3, p2

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 432
    new-instance v3, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v3, v2}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 435
    new-instance v2, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {v2, v3}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 v10, 0x0

    .line 438
    invoke-virtual {v2, v10}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object v2

    .line 440
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;-><init>()V

    .line 441
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;-><init>()V

    .line 443
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object v11

    .line 444
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 445
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 446
    :cond_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 447
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 449
    :cond_1
    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 451
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    const/4 v2, 0x2

    .line 454
    invoke-virtual {v3, v2}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 457
    const-string v6, ""

    const-string v12, "orsozoxi"

    if-eqz v5, :cond_2

    .line 458
    :try_start_1
    invoke-virtual {v12}, Ljava/lang/String;->getBytes()[B

    move-result-object v13

    .line 459
    invoke-virtual {v5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v14

    .line 458
    invoke-static {v0, v13, v14}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v13

    goto :goto_1

    :cond_2
    move-object v13, v6

    :goto_1
    if-eqz v5, :cond_b

    .line 461
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_b

    .line 464
    invoke-virtual {v12}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    .line 465
    invoke-virtual {v3, v10}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v14

    invoke-virtual {v14}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v14

    .line 464
    invoke-static {v0, v5, v14}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 466
    invoke-static {v5}, Lcom/app/orsozoxi/saints/SaintsHelper;->getIdFromFloatCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 468
    invoke-virtual {v12}, Ljava/lang/String;->getBytes()[B

    move-result-object v14

    const/4 v15, 0x1

    .line 469
    invoke-virtual {v3, v15}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v15

    invoke-virtual {v15}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v15

    .line 468
    invoke-static {v0, v14, v15}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 472
    const-string v15, " "

    invoke-virtual {v13, v15, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    .line 474
    const-string v15, "-"

    invoke-virtual {v13, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    const/4 v15, 0x3

    .line 476
    invoke-virtual {v3, v15}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v16

    if-eqz v16, :cond_3

    .line 480
    invoke-virtual {v12}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    .line 481
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v12

    .line 480
    invoke-static {v0, v6, v12}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 483
    :cond_3
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v12

    const-string v15, "all"

    invoke-virtual {v12, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v12

    const-string v15, "all_"

    invoke-virtual {v12, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_4

    .line 485
    invoke-static {v4, v14, v13, v10, v7}, Lcom/app/orsozoxi/saints/SaintsHelper;->addSaintToIndex(Ljava/util/ArrayList;Ljava/lang/String;[Ljava/lang/String;ZI)V

    goto/16 :goto_2

    .line 487
    :cond_4
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v12

    const-string v15, "all_kiak"

    invoke-virtual {v12, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-virtual {v1, v2}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v2

    const/4 v12, 0x3

    if-ne v2, v12, :cond_5

    const/4 v2, 0x5

    .line 490
    invoke-virtual {v1, v2}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v2

    const/16 v6, 0x1d

    if-ge v2, v6, :cond_9

    const-string v2, "barmoon_melad_"

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "eid_melad_"

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "eid_melad_after_"

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    .line 492
    invoke-static {v4, v14, v13, v10, v7}, Lcom/app/orsozoxi/saints/SaintsHelper;->addSaintToIndex(Ljava/util/ArrayList;Ljava/lang/String;[Ljava/lang/String;ZI)V

    goto/16 :goto_2

    .line 496
    :cond_5
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v12, "baramoun_milad"

    invoke-virtual {v2, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "barmoon_melad"

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 498
    invoke-static {v4, v14, v13, v10, v7}, Lcom/app/orsozoxi/saints/SaintsHelper;->addSaintToIndex(Ljava/util/ArrayList;Ljava/lang/String;[Ljava/lang/String;ZI)V

    goto :goto_2

    .line 500
    :cond_6
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v12, "baramoun_ghatas"

    invoke-virtual {v2, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    const-string v2, "barmoon_gotas"

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 502
    invoke-static {v4, v14, v13, v10, v7}, Lcom/app/orsozoxi/saints/SaintsHelper;->addSaintToIndex(Ljava/util/ArrayList;Ljava/lang/String;[Ljava/lang/String;ZI)V

    goto :goto_2

    .line 504
    :cond_7
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v6, "all_50"

    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_9

    const-string v2, "kyama_sun"

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string/jumbo v2, "sham_nessim"

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string/jumbo v2, "sun_toma"

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string v2, "kyama_sun_2"

    .line 505
    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string v2, "sats_50"

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string/jumbo v2, "soud"

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string v2, "kyama_mon"

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 507
    :cond_8
    invoke-static {v4, v14, v13, v10, v7}, Lcom/app/orsozoxi/saints/SaintsHelper;->addSaintToIndex(Ljava/util/ArrayList;Ljava/lang/String;[Ljava/lang/String;ZI)V

    .line 509
    :cond_9
    :goto_2
    invoke-static {v9, v5, v7}, Lcom/app/orsozoxi/saints/SaintsHelper;->isSaintIdInPreferences(Ljava/util/ArrayList;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 511
    invoke-static {v4, v14, v13, v10, v7}, Lcom/app/orsozoxi/saints/SaintsHelper;->addSaintToIndex(Ljava/util/ArrayList;Ljava/lang/String;[Ljava/lang/String;ZI)V

    goto :goto_3

    :cond_a
    const/4 v2, 0x0

    move-object v6, v13

    move-object v5, v14

    .line 515
    invoke-static/range {v0 .. v7}, Lcom/app/orsozoxi/saints/SaintsHelper;->isSaintEvent(Landroid/app/Activity;Lcom/ibm/icu/util/CopticCalendar;ZLorg/apache/poi/hssf/usermodel/HSSFRow;Ljava/util/ArrayList;Ljava/lang/String;[Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_b
    :goto_3
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_0

    :cond_c
    return-object v4

    :catch_0
    move-exception v0

    .line 524
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-object v4
.end method

.method private static getIdFromFloatCell(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 596
    const-string v0, ""

    if-eqz p0, :cond_1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 599
    :cond_0
    invoke-static {p0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    float-to-int p0, p0

    .line 602
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    return-object v0
.end method

.method private static isSaintEidDateEqualToday(Lcom/ibm/icu/util/CopticCalendar;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 607
    invoke-static {p1}, Lcom/app/orsozoxi/saints/SaintsHelper;->getIdFromFloatCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 608
    invoke-static {p2}, Lcom/app/orsozoxi/saints/SaintsHelper;->getIdFromFloatCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 609
    invoke-static {p1}, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 611
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 612
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 614
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    const/4 v0, 0x5

    .line 615
    invoke-virtual {p0, v0}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    sub-int/2addr p2, p1

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p0

    if-ne p2, p0, :cond_0

    return p1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static isSaintEvent(Landroid/app/Activity;Lcom/ibm/icu/util/CopticCalendar;ZLorg/apache/poi/hssf/usermodel/HSSFRow;Ljava/util/ArrayList;Ljava/lang/String;[Ljava/lang/String;I)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/ibm/icu/util/CopticCalendar;",
            "Z",
            "Lorg/apache/poi/hssf/usermodel/HSSFRow;",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;",
            ">;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 v0, 0x1a

    :goto_0
    const/16 v1, 0x32

    if-ge v0, v1, :cond_1

    .line 532
    invoke-virtual {p3, v0}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v1

    if-eqz v1, :cond_0

    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p3, v1}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 533
    invoke-virtual {p3, v0}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 534
    invoke-virtual {p3, v1}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 536
    const-string v2, "orsozoxi"

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    .line 537
    invoke-virtual {p3, v0}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v4

    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v4

    .line 536
    invoke-static {p0, v3, v4}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 538
    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    .line 539
    invoke-virtual {p3, v1}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v1

    .line 538
    invoke-static {p0, v2, v1}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 536
    invoke-static {p1, v3, v1}, Lcom/app/orsozoxi/saints/SaintsHelper;->isSaintEidDateEqualToday(Lcom/ibm/icu/util/CopticCalendar;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 540
    invoke-static {p4, p5, p6, p2, p7}, Lcom/app/orsozoxi/saints/SaintsHelper;->addSaintToIndex(Ljava/util/ArrayList;Ljava/lang/String;[Ljava/lang/String;ZI)V

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static isSaintIdInPreferences(Ljava/util/ArrayList;Ljava/lang/String;I)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/saints/NewSaints;",
            ">;",
            "Ljava/lang/String;",
            "I)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    move v1, v0

    .line 627
    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_8

    .line 629
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/saints/NewSaints;

    invoke-virtual {v2}, Lcom/app/orsozoxi/saints/NewSaints;->getSaintId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 630
    sget v2, Lcom/app/orsozoxi/saints/SaintsHelper;->ZOXOLOGY:I

    const/4 v3, 0x1

    if-ne p2, v2, :cond_1

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/saints/NewSaints;

    invoke-virtual {v2}, Lcom/app/orsozoxi/saints/NewSaints;->isZoxologyAdded()Z

    move-result v2

    if-eqz v2, :cond_1

    return v3

    .line 633
    :cond_1
    sget v2, Lcom/app/orsozoxi/saints/SaintsHelper;->ARBA_NAQOS:I

    if-ne p2, v2, :cond_2

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/saints/NewSaints;

    invoke-virtual {v2}, Lcom/app/orsozoxi/saints/NewSaints;->isArbaNaqosAdded()Z

    move-result v2

    if-eqz v2, :cond_2

    return v3

    .line 637
    :cond_2
    sget v2, Lcom/app/orsozoxi/saints/SaintsHelper;->HTENYAT:I

    if-ne p2, v2, :cond_3

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/saints/NewSaints;

    invoke-virtual {v2}, Lcom/app/orsozoxi/saints/NewSaints;->isHtenyatAdded()Z

    move-result v2

    if-eqz v2, :cond_3

    return v3

    .line 641
    :cond_3
    sget v2, Lcom/app/orsozoxi/saints/SaintsHelper;->MRAD_APRAKSIS:I

    if-ne p2, v2, :cond_4

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/saints/NewSaints;

    invoke-virtual {v2}, Lcom/app/orsozoxi/saints/NewSaints;->isMradApraksisAdded()Z

    move-result v2

    if-eqz v2, :cond_4

    return v3

    .line 645
    :cond_4
    sget v2, Lcom/app/orsozoxi/saints/SaintsHelper;->MDYAH:I

    if-ne p2, v2, :cond_5

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/saints/NewSaints;

    invoke-virtual {v2}, Lcom/app/orsozoxi/saints/NewSaints;->isMdyahAdded()Z

    move-result v2

    if-eqz v2, :cond_5

    return v3

    .line 649
    :cond_5
    sget v2, Lcom/app/orsozoxi/saints/SaintsHelper;->EPSALYAT:I

    if-ne p2, v2, :cond_6

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/saints/NewSaints;

    invoke-virtual {v2}, Lcom/app/orsozoxi/saints/NewSaints;->isEpsalyatAdded()Z

    move-result v2

    if-eqz v2, :cond_6

    return v3

    .line 653
    :cond_6
    sget v2, Lcom/app/orsozoxi/saints/SaintsHelper;->MRAD_ENGIL:I

    if-ne p2, v2, :cond_7

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/saints/NewSaints;

    invoke-virtual {v2}, Lcom/app/orsozoxi/saints/NewSaints;->isMradEngilAdded()Z

    move-result v2

    if-eqz v2, :cond_7

    return v3

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_8
    return v0
.end method

.method private static loadFavoriteSaints(Landroid/app/Activity;)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/saints/NewSaints;",
            ">;"
        }
    .end annotation

    .line 66
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/saints/NewSaintPrefs;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 67
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/app/orsozoxi/saints/NewSaintPrefs;

    if-eqz p0, :cond_0

    .line 68
    invoke-virtual {p0}, Lcom/app/orsozoxi/saints/NewSaintPrefs;->getSaintsList()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 70
    invoke-virtual {p0}, Lcom/app/orsozoxi/saints/NewSaintPrefs;->getSaintsList()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    .line 76
    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public static readSaintsSheetAndReturnSaintsSelectionsList(Landroid/app/Activity;Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/saints/SaintsCurrentSelections;",
            ">;"
        }
    .end annotation

    .line 83
    const-string v0, "orsozoxi"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 85
    invoke-static {p0}, Lcom/app/orsozoxi/saints/SaintsHelper;->loadFavoriteSaints(Landroid/app/Activity;)Ljava/util/ArrayList;

    move-result-object v2

    .line 88
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 90
    new-instance v3, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v3, p1}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 93
    new-instance p1, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {p1, v3}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 v3, 0x0

    .line 96
    invoke-virtual {p1, v3}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object p1

    .line 98
    new-instance v4, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-direct {v4}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;-><init>()V

    .line 99
    new-instance v4, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-direct {v4}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;-><init>()V

    .line 101
    invoke-virtual {p1}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object p1

    .line 102
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 103
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 104
    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 105
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 107
    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    .line 109
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 111
    new-instance v5, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;

    invoke-direct {v5}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;-><init>()V

    .line 113
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    .line 114
    invoke-virtual {v4, v3}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v7

    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v7

    .line 113
    invoke-static {p0, v6, v7}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 115
    invoke-static {v6}, Lcom/app/orsozoxi/saints/SaintsHelper;->getIdFromFloatCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 117
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v7

    const/4 v8, 0x1

    .line 118
    invoke-virtual {v4, v8}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v9

    invoke-virtual {v9}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v9

    .line 117
    invoke-static {p0, v7, v9}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v9, 0x18

    .line 121
    invoke-virtual {v4, v9}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 124
    const-string v10, ""

    if-eqz v9, :cond_2

    .line 125
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v11

    .line 126
    invoke-virtual {v9}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v12

    .line 125
    invoke-static {p0, v11, v12}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v11
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :cond_2
    move-object v11, v10

    .line 128
    :goto_1
    const-string v12, "all_50"

    const-string v13, "all"

    if-eqz v9, :cond_5

    :try_start_2
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_5

    const/16 v9, 0x19

    .line 130
    invoke-virtual {v4, v9}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v9

    if-eqz v9, :cond_4

    .line 132
    invoke-virtual {v9}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_4

    .line 134
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v11

    .line 135
    invoke-virtual {v9}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v9

    .line 134
    invoke-static {p0, v11, v9}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 137
    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_3

    .line 138
    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_3

    .line 140
    invoke-virtual {v5, v6}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setSaintId(Ljava/lang/String;)V

    .line 141
    invoke-virtual {v5, v7}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setSaintName(Ljava/lang/String;)V

    .line 142
    invoke-virtual {v5, v8}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setZoxologyAvailable(Z)V

    .line 143
    sget v9, Lcom/app/orsozoxi/saints/SaintsHelper;->ZOXOLOGY:I

    invoke-static {v2, v6, v9}, Lcom/app/orsozoxi/saints/SaintsHelper;->isSaintIdInPreferences(Ljava/util/ArrayList;Ljava/lang/String;I)Z

    move-result v9

    invoke-virtual {v5, v9}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setZoxologyAdded(Z)V

    goto :goto_2

    .line 147
    :cond_3
    invoke-virtual {v5, v8}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setDefaultZoxology(Z)V

    goto :goto_2

    .line 152
    :cond_4
    invoke-virtual {v5, v6}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setSaintId(Ljava/lang/String;)V

    .line 153
    invoke-virtual {v5, v7}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setSaintName(Ljava/lang/String;)V

    .line 154
    invoke-virtual {v5, v8}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setZoxologyAvailable(Z)V

    .line 155
    sget v9, Lcom/app/orsozoxi/saints/SaintsHelper;->ZOXOLOGY:I

    invoke-static {v2, v6, v9}, Lcom/app/orsozoxi/saints/SaintsHelper;->isSaintIdInPreferences(Ljava/util/ArrayList;Ljava/lang/String;I)Z

    move-result v9

    invoke-virtual {v5, v9}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setZoxologyAdded(Z)V

    :cond_5
    :goto_2
    const/4 v9, 0x2

    .line 161
    invoke-virtual {v4, v9}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v9

    if-eqz v9, :cond_6

    .line 165
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v10

    .line 166
    invoke-virtual {v9}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v11

    .line 165
    invoke-static {p0, v10, v11}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v10

    :cond_6
    if-eqz v9, :cond_9

    .line 168
    invoke-virtual {v10}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_9

    const/4 v9, 0x3

    .line 170
    invoke-virtual {v4, v9}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v4

    if-eqz v4, :cond_8

    .line 172
    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_8

    .line 174
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v9

    .line 175
    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v4

    .line 174
    invoke-static {p0, v9, v4}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 177
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_7

    .line 178
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    const-string v10, "all_kiak"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_7

    .line 179
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    const-string v10, "baramoun_milad"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_7

    .line 180
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    const-string v10, "baramoun_ghatas"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_7

    .line 181
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 183
    invoke-virtual {v5, v6}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setSaintId(Ljava/lang/String;)V

    .line 184
    invoke-virtual {v5, v7}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setSaintName(Ljava/lang/String;)V

    .line 185
    invoke-virtual {v5, v8}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setArbaNaqosAvailable(Z)V

    .line 186
    sget v4, Lcom/app/orsozoxi/saints/SaintsHelper;->ARBA_NAQOS:I

    invoke-static {v2, v6, v4}, Lcom/app/orsozoxi/saints/SaintsHelper;->isSaintIdInPreferences(Ljava/util/ArrayList;Ljava/lang/String;I)Z

    move-result v4

    invoke-virtual {v5, v4}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setArbaNaqosAdded(Z)V

    goto :goto_3

    .line 190
    :cond_7
    invoke-virtual {v5, v8}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setDefaultArbaNaqos(Z)V

    goto :goto_3

    .line 195
    :cond_8
    invoke-virtual {v5, v6}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setSaintId(Ljava/lang/String;)V

    .line 196
    invoke-virtual {v5, v7}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setSaintName(Ljava/lang/String;)V

    .line 197
    invoke-virtual {v5, v8}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setArbaNaqosAvailable(Z)V

    .line 198
    sget v4, Lcom/app/orsozoxi/saints/SaintsHelper;->ARBA_NAQOS:I

    invoke-static {v2, v6, v4}, Lcom/app/orsozoxi/saints/SaintsHelper;->isSaintIdInPreferences(Ljava/util/ArrayList;Ljava/lang/String;I)Z

    move-result v4

    invoke-virtual {v5, v4}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setArbaNaqosAdded(Z)V

    .line 206
    :cond_9
    :goto_3
    invoke-virtual {v5}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->getSaintName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 208
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_0

    :cond_a
    return-object v1

    :catch_0
    move-exception p0

    .line 215
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return-object v1
.end method

.method public static saveFavoriteSaints(Landroid/app/Activity;Ljava/util/ArrayList;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/saints/SaintsCurrentSelections;",
            ">;)V"
        }
    .end annotation

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 45
    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 47
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;

    invoke-virtual {v2}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isZoxologyAdded()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;

    invoke-virtual {v2}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isArbaNaqosAdded()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 49
    :cond_0
    new-instance v2, Lcom/app/orsozoxi/saints/NewSaints;

    invoke-direct {v2}, Lcom/app/orsozoxi/saints/NewSaints;-><init>()V

    .line 50
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;

    invoke-virtual {v3}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->getSaintId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/saints/NewSaints;->setSaintId(Ljava/lang/String;)V

    .line 51
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;

    invoke-virtual {v3}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->getSaintName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/saints/NewSaints;->setSaintName(Ljava/lang/String;)V

    .line 52
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;

    invoke-virtual {v3}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isZoxologyAdded()Z

    move-result v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/saints/NewSaints;->setZoxologyAdded(Z)V

    .line 53
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;

    invoke-virtual {v3}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isArbaNaqosAdded()Z

    move-result v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/saints/NewSaints;->setArbaNaqosAdded(Z)V

    .line 54
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 58
    :cond_2
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/saints/NewSaintPrefs;

    invoke-direct {p1, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 59
    new-instance p0, Lcom/app/orsozoxi/saints/NewSaintPrefs;

    invoke-direct {p0}, Lcom/app/orsozoxi/saints/NewSaintPrefs;-><init>()V

    .line 60
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/saints/NewSaintPrefs;->setSaintsList(Ljava/util/ArrayList;)V

    .line 61
    invoke-virtual {p1, p0}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    return-void
.end method
