.class public Lcom/app/orsozoxi/Adapters/DBAdapter;
.super Ljava/lang/Object;
.source "DBAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;
    }
.end annotation


# static fields
.field public static final PROJECTION_ALL:[Ljava/lang/String;

.field private static final create:Ljava/lang/String; = "create table logingcm(id integer primary key autoincrement ,message Text,imagelink Text);"

.field public static final databasename:Ljava/lang/String; = "dbexgcm"

.field private static final dbversion:I = 0x1

.field public static final id:Ljava/lang/String; = "id"

.field public static final imagelink:Ljava/lang/String; = "imagelink"

.field public static final message:Ljava/lang/String; = "message"

.field public static final tablename:Ljava/lang/String; = "logingcm"


# instance fields
.field private final context:Landroid/content/Context;

.field private db:Landroid/database/sqlite/SQLiteDatabase;

.field private helper:Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 20
    const-string v0, "id"

    const-string v1, "message"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/app/orsozoxi/Adapters/DBAdapter;->PROJECTION_ALL:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->context:Landroid/content/Context;

    .line 29
    new-instance v0, Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;-><init>(Lcom/app/orsozoxi/Adapters/DBAdapter;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;->close()V

    return-void
.end method

.method public deleteall()V
    .locals 3

    .line 79
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 80
    const-string v1, "logingcm"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method public deleteone(I)V
    .locals 3

    .line 101
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 102
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "id="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    const-string v2, "logingcm"

    invoke-virtual {v0, v2, p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 103
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    return-void
.end method

.method public deleteone(Ljava/lang/String;)V
    .locals 3

    .line 107
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "message="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    const-string v2, "logingcm"

    invoke-virtual {v0, v2, p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 109
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    return-void
.end method

.method public fetchAll()Landroid/database/Cursor;
    .locals 3

    .line 113
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 114
    const-string v1, "SELECT * FROM logingcm"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public fetchOne(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 85
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 86
    const-string v1, "SELECT * FROM logingcm"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 88
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_0
    const/4 v1, 0x1

    .line 90
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 91
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p1, 0x0

    .line 93
    invoke-interface {v0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 95
    :cond_1
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 97
    :cond_2
    const-string p1, ""

    return-object p1
.end method

.method public insert(Ljava/lang/String;Ljava/lang/String;)J
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter$DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 72
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 73
    const-string v1, "message"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    const-string p1, "imagelink"

    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/DBAdapter;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string p2, "logingcm"

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1

    return-wide p1
.end method

.method public open()Lcom/app/orsozoxi/Adapters/DBAdapter;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/database/SQLException;
        }
    .end annotation

    return-object p0
.end method
