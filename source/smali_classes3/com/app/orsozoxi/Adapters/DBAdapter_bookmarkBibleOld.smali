.class public Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;
.super Ljava/lang/Object;
.source "DBAdapter_bookmarkBibleOld.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;
    }
.end annotation


# static fields
.field public static final PROJECTION_ALL:[Ljava/lang/String;

.field private static final create:Ljava/lang/String; = "create table loginbookold(id integer primary key autoincrement ,message text);"

.field public static final databasename:Ljava/lang/String; = "dbexloginold"

.field private static final dbversion:I = 0x1

.field public static final id:Ljava/lang/String; = "id"

.field public static final message:Ljava/lang/String; = "message"

.field public static final tablename:Ljava/lang/String; = "loginbookold"


# instance fields
.field private final context:Landroid/content/Context;

.field private db:Landroid/database/sqlite/SQLiteDatabase;

.field private helper:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 19
    const-string v0, "id"

    const-string v1, "message"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->PROJECTION_ALL:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->context:Landroid/content/Context;

    .line 28
    new-instance v0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;-><init>(Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;->close()V

    return-void
.end method

.method public deleteall()V
    .locals 3

    .line 77
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 78
    const-string v1, "loginbookold"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method public deleteone(Ljava/lang/String;)V
    .locals 3

    .line 107
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "id="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    const-string v2, "loginbookold"

    invoke-virtual {v0, v2, p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 109
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    return-void
.end method

.method public fetchAll()Landroid/database/Cursor;
    .locals 3

    .line 113
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 114
    const-string v1, "SELECT * FROM loginbookold"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public fetchcount()I
    .locals 3

    .line 95
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 96
    const-string v1, "SELECT * FROM loginbookold"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 98
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 101
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    :cond_1
    return v2
.end method

.method public fetchfirst()Ljava/lang/String;
    .locals 3

    .line 83
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 84
    const-string v1, "SELECT * FROM loginbookold"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 86
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 88
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 91
    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public insert(Ljava/lang/String;)J
    .locals 3

    .line 70
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld$DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 71
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 72
    const-string v1, "message"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "loginbookold"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method public open()Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/database/SQLException;
        }
    .end annotation

    return-object p0
.end method
