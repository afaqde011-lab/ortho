.class public Lcom/app/orsozoxi/Adapters/DBAdapter_sim;
.super Ljava/lang/Object;
.source "DBAdapter_sim.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Adapters/DBAdapter_sim$DbHelper;
    }
.end annotation


# static fields
.field public static final PROJECTION_ALL:[Ljava/lang/String;

.field private static final create:Ljava/lang/String; = "create table login2(id integer primary key autoincrement ,message Text);"

.field public static final databasename:Ljava/lang/String; = "dbex2"

.field private static final dbversion:I = 0x1

.field public static final id:Ljava/lang/String; = "id"

.field public static final message:Ljava/lang/String; = "message"

.field public static final tablename:Ljava/lang/String; = "login2"


# instance fields
.field private final context:Landroid/content/Context;

.field private db:Landroid/database/sqlite/SQLiteDatabase;

.field private helper:Lcom/app/orsozoxi/Adapters/DBAdapter_sim$DbHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 19
    const-string v0, "id"

    const-string v1, "message"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/app/orsozoxi/Adapters/DBAdapter_sim;->PROJECTION_ALL:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_sim;->context:Landroid/content/Context;

    .line 28
    new-instance v0, Lcom/app/orsozoxi/Adapters/DBAdapter_sim$DbHelper;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_sim$DbHelper;-><init>(Lcom/app/orsozoxi/Adapters/DBAdapter_sim;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_sim;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter_sim$DbHelper;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_sim;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter_sim$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_sim$DbHelper;->close()V

    return-void
.end method

.method public deleteall()V
    .locals 3

    .line 77
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_sim;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter_sim$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_sim$DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_sim;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 78
    const-string v1, "login2"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method public fetchAll()Landroid/database/Cursor;
    .locals 3

    .line 83
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_sim;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter_sim$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_sim$DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_sim;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 84
    const-string v1, "SELECT * FROM LOGIN2"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public insert(Ljava/lang/String;)J
    .locals 3

    .line 70
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_sim;->helper:Lcom/app/orsozoxi/Adapters/DBAdapter_sim$DbHelper;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_sim$DbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_sim;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 71
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 72
    const-string v1, "message"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_sim;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "login2"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method public open()Lcom/app/orsozoxi/Adapters/DBAdapter_sim;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/database/SQLException;
        }
    .end annotation

    return-object p0
.end method
