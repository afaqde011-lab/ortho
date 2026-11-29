.class public Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;
.super Lnet/zetetic/database/sqlcipher/SQLiteOpenHelper;
.source "UseDatabaseHandler.java"


# static fields
.field private static final DATABASE_NAME:Ljava/lang/String; = "Bible_new2024"

.field private static final DATABASE_VERSION:I = 0x2

.field private static final KEY_BOOK_CHAPTER_AYAH:Ljava/lang/String; = "ayah_name"

.field private static final KEY_BOOK_CHAPTER_AYAH_INDEX:Ljava/lang/String; = "ayah_index"

.field private static final KEY_BOOK_CHAPTER_AYAH_NORMALIZED:Ljava/lang/String; = "ayah_name_normalized"

.field private static final KEY_BOOK_CHAPTER_INDEX:Ljava/lang/String; = "chapter_index"

.field private static final KEY_BOOK_CHAPTER_NAME:Ljava/lang/String; = "chapter_name"

.field private static final KEY_BOOK_INDEX:Ljava/lang/String; = "book_index"

.field private static final KEY_BOOK_NAME:Ljava/lang/String; = "book_name"

.field private static final KEY_ID:Ljava/lang/String; = "id"

.field private static final TABLE_CONTACTS:Ljava/lang/String; = "bible"

.field private static db:Lnet/zetetic/database/sqlcipher/SQLiteDatabase;

.field private static instance:Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;


# instance fields
.field private final ctx:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 12

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/database_v2_/Bible_new2024"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v5, p2

    invoke-direct/range {v2 .. v11}, Lnet/zetetic/database/sqlcipher/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lnet/zetetic/database/sqlcipher/SQLiteDatabase$CursorFactory;IILnet/zetetic/database/DatabaseErrorHandler;Lnet/zetetic/database/sqlcipher/SQLiteDatabaseHook;Z)V

    .line 59
    iput-object v3, v2, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->ctx:Landroid/content/Context;

    return-void
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;
    .locals 2

    const-class v0, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;

    monitor-enter v0

    .line 75
    :try_start_0
    sget-object v1, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->instance:Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;

    if-nez v1, :cond_0

    .line 76
    new-instance v1, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;

    invoke-direct {v1, p0, p1}, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object v1, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->instance:Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;

    .line 78
    :cond_0
    sget-object p0, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->instance:Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private getSearchPattern(Ljava/lang/String;)[Ljava/lang/String;
    .locals 6

    .line 121
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 122
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 123
    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 125
    array-length v2, p1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-le v2, v4, :cond_0

    move v2, v3

    .line 127
    :goto_0
    array-length v4, p1

    add-int/lit8 v4, v4, -0x1

    if-ge v2, v4, :cond_1

    .line 129
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v5, p1, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    aget-object v5, p1, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 132
    :cond_0
    array-length v1, p1

    if-ne v1, v4, :cond_1

    move v1, v3

    .line 134
    :goto_1
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 136
    aget-object v2, p1, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 140
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array v1, p1, [Ljava/lang/String;

    :goto_2
    if-ge v3, p1, :cond_2

    .line 144
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "%"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    .line 145
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "key="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v4, v1, v3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "result"

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    return-object v1
.end method


# virtual methods
.method public CopyDataBaseFromAsset(Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 335
    iget-object v0, p0, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "mybible/Bible_new2024"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 337
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "Bible_new2024"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 346
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/database_v2_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 349
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    const-string v3, "sample"

    if-nez v2, :cond_1

    .line 350
    invoke-virtual {v1}, Ljava/io/File;->mkdir()Z

    .line 352
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 353
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2

    .line 355
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    const/16 p1, 0x400

    .line 357
    new-array p1, p1, [B

    .line 361
    :goto_0
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v4, 0x0

    .line 362
    invoke-virtual {v1, p1, v4, v2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 364
    :cond_0
    const-string p1, "Bible_new2024 Completed"

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 366
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 369
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    .line 374
    :cond_1
    const-string p1, "Bible_new2024 Already exist"

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 377
    :cond_2
    :goto_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public close()V
    .locals 1

    .line 100
    sget-object v0, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->db:Lnet/zetetic/database/sqlcipher/SQLiteDatabase;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lnet/zetetic/database/sqlcipher/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 101
    sget-object v0, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->db:Lnet/zetetic/database/sqlcipher/SQLiteDatabase;

    invoke-virtual {v0}, Lnet/zetetic/database/sqlcipher/SQLiteDatabase;->close()V

    :cond_0
    return-void
.end method

.method public getChapter(II)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;",
            ">;"
        }
    .end annotation

    .line 304
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 309
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/String;

    move-result-object p1

    .line 310
    sget-object p2, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->db:Lnet/zetetic/database/sqlcipher/SQLiteDatabase;

    const-string v1, "SELECT  * FROM bible WHERE book_index =? AND chapter_index =?"

    invoke-virtual {p2, v1, p1}, Lnet/zetetic/database/sqlcipher/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 314
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 316
    :cond_0
    new-instance p2, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;

    invoke-direct {p2}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;-><init>()V

    const/4 v1, 0x1

    .line 317
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setBookIndex(I)V

    const/4 v1, 0x2

    .line 318
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setBookName(Ljava/lang/String;)V

    const/4 v1, 0x3

    .line 319
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setChapterIndex(I)V

    const/4 v1, 0x4

    .line 320
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setChapterName(Ljava/lang/String;)V

    const/4 v1, 0x5

    .line 321
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setAyahIndex(I)V

    const/4 v1, 0x6

    .line 322
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setAyah(Ljava/lang/String;)V

    .line 324
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 325
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-nez p2, :cond_0

    .line 328
    :cond_1
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-object v0
.end method

.method public getSearchResult(Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;",
            ">;"
        }
    .end annotation

    .line 151
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 152
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 155
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->getSearchPattern(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 158
    array-length v2, p1

    const/4 v3, 0x2

    const-string v4, "SELECT  * FROM bible WHERE ayah_name_normalized LIKE ?"

    const/4 v5, 0x1

    if-le v2, v5, :cond_1

    .line 160
    array-length v0, v0

    if-ne v0, v3, :cond_0

    .line 162
    const-string v4, "SELECT  * FROM bible WHERE ayah_name_normalized LIKE ? OR (ayah_name_normalized LIKE ? AND ayah_name_normalized LIKE ? )"

    goto :goto_1

    :cond_0
    move v0, v5

    .line 166
    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_1

    .line 168
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " AND ayah_name_normalized LIKE ?"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 174
    :cond_1
    :goto_1
    sget-object v0, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->db:Lnet/zetetic/database/sqlcipher/SQLiteDatabase;

    invoke-virtual {v0, v4, p1}, Lnet/zetetic/database/sqlcipher/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 178
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 180
    :cond_2
    new-instance v0, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;

    invoke-direct {v0}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;-><init>()V

    .line 181
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setBookIndex(I)V

    .line 182
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setBookName(Ljava/lang/String;)V

    const/4 v2, 0x3

    .line 183
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setChapterIndex(I)V

    const/4 v2, 0x4

    .line 184
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setChapterName(Ljava/lang/String;)V

    const/4 v2, 0x5

    .line 185
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setAyahIndex(I)V

    const/4 v2, 0x6

    .line 186
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setAyah(Ljava/lang/String;)V

    const/4 v2, 0x7

    .line 187
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setAyahNormalized(Ljava/lang/String;)V

    .line 189
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 190
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-nez v0, :cond_2

    .line 192
    :cond_3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-object v1
.end method

.method public getSearchResult(Ljava/lang/String;I)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;",
            ">;"
        }
    .end annotation

    .line 199
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 200
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 203
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->getSearchPattern(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 204
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SELECT  * FROM bible WHERE book_index = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " AND ( ayah_name_normalized LIKE ?"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 206
    array-length v2, p1

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-le v2, v4, :cond_1

    .line 208
    array-length v0, v0

    if-ne v0, v3, :cond_0

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " OR (ayah_name_normalized LIKE ? AND ayah_name_normalized LIKE ? )"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_0
    move v0, v4

    .line 214
    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_1

    .line 216
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " AND ayah_name_normalized LIKE ?"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 221
    :cond_1
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " )"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 223
    sget-object v0, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->db:Lnet/zetetic/database/sqlcipher/SQLiteDatabase;

    invoke-virtual {v0, p2, p1}, Lnet/zetetic/database/sqlcipher/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 227
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 229
    :cond_2
    new-instance p2, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;

    invoke-direct {p2}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;-><init>()V

    .line 230
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setBookIndex(I)V

    .line 231
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setBookName(Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 232
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setChapterIndex(I)V

    const/4 v0, 0x4

    .line 233
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setChapterName(Ljava/lang/String;)V

    const/4 v0, 0x5

    .line 234
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setAyahIndex(I)V

    const/4 v0, 0x6

    .line 235
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setAyah(Ljava/lang/String;)V

    const/4 v0, 0x7

    .line 236
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setAyahNormalized(Ljava/lang/String;)V

    .line 238
    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 239
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-nez p2, :cond_2

    .line 241
    :cond_3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-object v1
.end method

.method public getSearchResult(Ljava/lang/String;Z)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;",
            ">;"
        }
    .end annotation

    .line 248
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 249
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 252
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->getSearchPattern(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_0

    .line 256
    const-string p2, "SELECT  * FROM bible WHERE book_index < 46 AND ( ayah_name_normalized LIKE ?"

    goto :goto_0

    .line 258
    :cond_0
    const-string p2, "SELECT  * FROM bible WHERE book_index > 45 AND ( ayah_name_normalized LIKE ?"

    .line 260
    :goto_0
    array-length v2, p1

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-le v2, v4, :cond_2

    .line 262
    array-length v0, v0

    if-ne v0, v3, :cond_1

    .line 264
    const-string v0, " OR (ayah_name_normalized LIKE ? AND ayah_name_normalized LIKE ? )"

    invoke-virtual {p2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    :cond_1
    move v0, v4

    .line 268
    :goto_1
    array-length v2, p1

    if-ge v0, v2, :cond_2

    .line 270
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " AND ayah_name_normalized LIKE ? "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 274
    :cond_2
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " )"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 276
    const-string v0, "Orso"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    sget-object v0, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->db:Lnet/zetetic/database/sqlcipher/SQLiteDatabase;

    invoke-virtual {v0, p2, p1}, Lnet/zetetic/database/sqlcipher/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 282
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 284
    :cond_3
    new-instance p2, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;

    invoke-direct {p2}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;-><init>()V

    .line 285
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setBookIndex(I)V

    .line 286
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setBookName(Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 287
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setChapterIndex(I)V

    const/4 v0, 0x4

    .line 288
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setChapterName(Ljava/lang/String;)V

    const/4 v0, 0x5

    .line 289
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setAyahIndex(I)V

    const/4 v0, 0x6

    .line 290
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setAyah(Ljava/lang/String;)V

    const/4 v0, 0x7

    .line 291
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->setAyahNormalized(Ljava/lang/String;)V

    .line 293
    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 294
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-nez p2, :cond_3

    .line 297
    :cond_4
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-object v1
.end method

.method public onCreate(Lnet/zetetic/database/sqlcipher/SQLiteDatabase;)V
    .locals 0

    return-void
.end method

.method public onUpgrade(Lnet/zetetic/database/sqlcipher/SQLiteDatabase;II)V
    .locals 0

    .line 113
    const-string p2, "DROP TABLE IF EXISTS bible"

    invoke-virtual {p1, p2}, Lnet/zetetic/database/sqlcipher/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 116
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->onCreate(Lnet/zetetic/database/sqlcipher/SQLiteDatabase;)V

    return-void
.end method

.method public open(Ljava/lang/String;)V
    .locals 2

    .line 87
    :try_start_0
    sget-object v0, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->instance:Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;

    if-nez v0, :cond_0

    .line 88
    new-instance v0, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;

    iget-object v1, p0, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object v0, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->instance:Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;

    .line 92
    :cond_0
    sget-object p1, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->instance:Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;

    invoke-virtual {p1}, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->getWritableDatabase()Lnet/zetetic/database/sqlcipher/SQLiteDatabase;

    move-result-object p1

    sput-object p1, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->db:Lnet/zetetic/database/sqlcipher/SQLiteDatabase;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
