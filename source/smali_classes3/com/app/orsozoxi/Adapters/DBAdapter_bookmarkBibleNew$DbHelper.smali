.class public Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew$DbHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "DBAdapter_bookmarkBibleNew.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DbHelper"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;Landroid/content/Context;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 33
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew$DbHelper;->this$0:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    const/4 p1, 0x0

    const/4 v0, 0x1

    .line 34
    const-string v1, "dbexloginnew"

    invoke-direct {p0, p2, v1, p1, v0}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 41
    const-string v0, "create table loginbooknew(id integer primary key autoincrement ,message text);"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 2

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "upgrading database from"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "to"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo p3, "which destroy all data"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "Login DB"

    invoke-static {v0, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p3, 0x1

    if-ne p2, p3, :cond_0

    .line 50
    const-string p2, "DROP TABLE IF EXIST loginbooknew "

    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 53
    :cond_0
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew$DbHelper;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method
