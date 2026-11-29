.class public Lcom/app/orsozoxi/Alarm/Database/Database;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "Database.java"


# static fields
.field public static final ALARM_TABLE:Ljava/lang/String; = "alarm"

.field public static final COLUMN_ALARM_ACTIVE:Ljava/lang/String; = "alarm_active"

.field public static final COLUMN_ALARM_DAYS:Ljava/lang/String; = "alarm_days"

.field public static final COLUMN_ALARM_DIFFICULTY:Ljava/lang/String; = "alarm_difficulty"

.field public static final COLUMN_ALARM_ID:Ljava/lang/String; = "_id"

.field public static final COLUMN_ALARM_NAME:Ljava/lang/String; = "alarm_name"

.field public static final COLUMN_ALARM_TIME:Ljava/lang/String; = "alarm_time"

.field public static final COLUMN_ALARM_TONE:Ljava/lang/String; = "alarm_tone"

.field public static final COLUMN_ALARM_VIBRATE:Ljava/lang/String; = "alarm_vibrate"

.field static final DATABASE_NAME:Ljava/lang/String; = "DB"

.field static final DATABASE_VERSION:I = 0x1

.field private static con:Landroid/content/Context;

.field static database:Landroid/database/sqlite/SQLiteDatabase;

.field static instance:Lcom/app/orsozoxi/Alarm/Database/Database;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 208
    const-string v2, "DB"

    invoke-direct {p0, p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method

.method public static create(Lcom/app/orsozoxi/Alarm/Alarm;)J
    .locals 4

    .line 82
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 83
    const-string v1, "alarm_active"

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmActive()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 84
    const-string v1, "alarm_time"

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTimeString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 89
    new-instance v2, Ljava/io/ObjectOutputStream;

    invoke-direct {v2, v1}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 90
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getDays()[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 91
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 93
    const-string v2, "alarm_days"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 98
    :catch_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getDifficulty()Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "alarm_difficulty"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 99
    const-string v1, "alarm_tone"

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTonePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    const-string v1, "alarm_vibrate"

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getVibrate()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 101
    const-string v1, "alarm_name"

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Database/Database;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    const-string v1, "alarm"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static deactivate()V
    .locals 1

    .line 74
    sget-object v0, Lcom/app/orsozoxi/Alarm/Database/Database;->database:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 75
    sget-object v0, Lcom/app/orsozoxi/Alarm/Database/Database;->database:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_0
    const/4 v0, 0x0

    .line 77
    sput-object v0, Lcom/app/orsozoxi/Alarm/Database/Database;->database:Landroid/database/sqlite/SQLiteDatabase;

    .line 78
    sput-object v0, Lcom/app/orsozoxi/Alarm/Database/Database;->instance:Lcom/app/orsozoxi/Alarm/Database/Database;

    return-void
.end method

.method public static deleteAll()I
    .locals 4

    .line 138
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Database/Database;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const-string v1, "1"

    const/4 v2, 0x0

    const-string v3, "alarm"

    invoke-virtual {v0, v3, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static deleteEntry(I)I
    .locals 3

    .line 134
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Database/Database;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "_id="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    const-string v2, "alarm"

    invoke-virtual {v0, v2, p0, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static deleteEntry(Lcom/app/orsozoxi/Alarm/Alarm;)I
    .locals 0

    .line 130
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getId()I

    move-result p0

    invoke-static {p0}, Lcom/app/orsozoxi/Alarm/Database/Database;->deleteEntry(I)I

    move-result p0

    return p0
.end method

.method public static getAlarm(I)Lcom/app/orsozoxi/Alarm/Alarm;
    .locals 16

    .line 143
    const-string v6, "alarm_vibrate"

    const-string v7, "alarm_name"

    const-string v0, "_id"

    const-string v1, "alarm_active"

    const-string v2, "alarm_time"

    const-string v3, "alarm_days"

    const-string v4, "alarm_difficulty"

    const-string v5, "alarm_tone"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v10

    .line 153
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Database/Database;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v8

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "_id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-string v9, "alarm"

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-virtual/range {v8 .. v15}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 157
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 159
    new-instance v2, Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-direct {v2}, Lcom/app/orsozoxi/Alarm/Alarm;-><init>()V

    const/4 v3, 0x1

    .line 160
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Alarm/Alarm;->setId(I)V

    const/4 v0, 0x2

    .line 161
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v4, 0x0

    if-ne v0, v3, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v4

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmActive(Ljava/lang/Boolean;)V

    const/4 v0, 0x3

    .line 162
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmTime(Ljava/lang/String;)V

    const/4 v0, 0x4

    .line 163
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v0

    .line 165
    new-instance v5, Ljava/io/ByteArrayInputStream;

    invoke-direct {v5, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 167
    :try_start_0
    new-instance v0, Ljava/io/ObjectInputStream;

    invoke-direct {v0, v5}, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V

    .line 169
    invoke-virtual {v0}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    .line 170
    instance-of v5, v0, [Lcom/app/orsozoxi/Alarm/Alarm$Day;

    if-eqz v5, :cond_1

    .line 171
    check-cast v0, [Lcom/app/orsozoxi/Alarm/Alarm$Day;

    .line 172
    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Alarm/Alarm;->setDays([Lcom/app/orsozoxi/Alarm/Alarm$Day;)V
    :try_end_0
    .catch Ljava/io/StreamCorruptedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 179
    invoke-virtual {v0}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    goto :goto_1

    :catch_1
    move-exception v0

    .line 177
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    :catch_2
    move-exception v0

    .line 175
    invoke-virtual {v0}, Ljava/io/StreamCorruptedException;->printStackTrace()V

    .line 182
    :cond_1
    :goto_1
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->values()[Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    move-result-object v0

    const/4 v5, 0x5

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    aget-object v0, v0, v5

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Alarm/Alarm;->setDifficulty(Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;)V

    const/4 v0, 0x6

    .line 183
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmTonePath(Ljava/lang/String;)V

    const/4 v0, 0x7

    .line 184
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-ne v0, v3, :cond_2

    goto :goto_2

    :cond_2
    move v3, v4

    :goto_2
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Alarm/Alarm;->setVibrate(Ljava/lang/Boolean;)V

    const/16 v0, 0x8

    .line 185
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmName(Ljava/lang/String;)V

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    .line 187
    :goto_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return-object v2
.end method

.method public static getAll()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Alarm/Alarm;",
            ">;"
        }
    .end annotation

    .line 232
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 233
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Database/Database;->getCursor()Landroid/database/Cursor;

    move-result-object v1

    .line 234
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 246
    :cond_0
    new-instance v2, Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-direct {v2}, Lcom/app/orsozoxi/Alarm/Alarm;-><init>()V

    const/4 v3, 0x0

    .line 247
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/Alarm/Alarm;->setId(I)V

    const/4 v4, 0x1

    .line 248
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    if-ne v5, v4, :cond_1

    move v5, v4

    goto :goto_0

    :cond_1
    move v5, v3

    :goto_0
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmActive(Ljava/lang/Boolean;)V

    const/4 v5, 0x2

    .line 249
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmTime(Ljava/lang/String;)V

    const/4 v5, 0x3

    .line 250
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v5

    .line 252
    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-direct {v6, v5}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 255
    :try_start_0
    new-instance v5, Ljava/io/ObjectInputStream;

    invoke-direct {v5, v6}, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V

    .line 258
    invoke-virtual {v5}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v5

    .line 259
    instance-of v6, v5, [Lcom/app/orsozoxi/Alarm/Alarm$Day;

    if-eqz v6, :cond_2

    .line 260
    check-cast v5, [Lcom/app/orsozoxi/Alarm/Alarm$Day;

    .line 261
    invoke-virtual {v2, v5}, Lcom/app/orsozoxi/Alarm/Alarm;->setDays([Lcom/app/orsozoxi/Alarm/Alarm$Day;)V
    :try_end_0
    .catch Ljava/io/StreamCorruptedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v5

    .line 268
    invoke-virtual {v5}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    goto :goto_1

    :catch_1
    move-exception v5

    .line 266
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    :catch_2
    move-exception v5

    .line 264
    invoke-virtual {v5}, Ljava/io/StreamCorruptedException;->printStackTrace()V

    .line 271
    :cond_2
    :goto_1
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->values()[Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    move-result-object v5

    const/4 v6, 0x4

    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    aget-object v5, v5, v6

    invoke-virtual {v2, v5}, Lcom/app/orsozoxi/Alarm/Alarm;->setDifficulty(Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;)V

    const/4 v5, 0x5

    .line 272
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmTonePath(Ljava/lang/String;)V

    const/4 v5, 0x6

    .line 273
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    if-ne v5, v4, :cond_3

    move v3, v4

    :cond_3
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/Alarm/Alarm;->setVibrate(Ljava/lang/Boolean;)V

    const/4 v3, 0x7

    .line 274
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmName(Ljava/lang/String;)V

    .line 276
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 278
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 280
    :cond_4
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return-object v0
.end method

.method public static getCursor()Landroid/database/Cursor;
    .locals 16

    .line 193
    const-string v6, "alarm_vibrate"

    const-string v7, "alarm_name"

    const-string v0, "_id"

    const-string v1, "alarm_active"

    const-string v2, "alarm_time"

    const-string v3, "alarm_days"

    const-string v4, "alarm_difficulty"

    const-string v5, "alarm_tone"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v10

    .line 203
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Database/Database;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v8

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-string v9, "alarm"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-virtual/range {v8 .. v15}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public static getDatabase()Landroid/database/sqlite/SQLiteDatabase;
    .locals 2

    .line 63
    sget-object v0, Lcom/app/orsozoxi/Alarm/Database/Database;->database:Landroid/database/sqlite/SQLiteDatabase;

    if-nez v0, :cond_1

    .line 64
    sget-object v0, Lcom/app/orsozoxi/Alarm/Database/Database;->instance:Lcom/app/orsozoxi/Alarm/Database/Database;

    if-nez v0, :cond_0

    .line 65
    new-instance v0, Lcom/app/orsozoxi/Alarm/Database/Database;

    sget-object v1, Lcom/app/orsozoxi/Alarm/Database/Database;->con:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Alarm/Database/Database;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Database/Database;->instance:Lcom/app/orsozoxi/Alarm/Database/Database;

    .line 68
    :cond_0
    sget-object v0, Lcom/app/orsozoxi/Alarm/Database/Database;->instance:Lcom/app/orsozoxi/Alarm/Database/Database;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Database/Database;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    sput-object v0, Lcom/app/orsozoxi/Alarm/Database/Database;->database:Landroid/database/sqlite/SQLiteDatabase;

    .line 70
    :cond_1
    sget-object v0, Lcom/app/orsozoxi/Alarm/Database/Database;->database:Landroid/database/sqlite/SQLiteDatabase;

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 1

    .line 56
    sget-object v0, Lcom/app/orsozoxi/Alarm/Database/Database;->instance:Lcom/app/orsozoxi/Alarm/Database/Database;

    if-nez v0, :cond_0

    .line 57
    new-instance v0, Lcom/app/orsozoxi/Alarm/Database/Database;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Alarm/Database/Database;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Database/Database;->instance:Lcom/app/orsozoxi/Alarm/Database/Database;

    .line 59
    :cond_0
    sput-object p0, Lcom/app/orsozoxi/Alarm/Database/Database;->con:Landroid/content/Context;

    return-void
.end method

.method public static update(Lcom/app/orsozoxi/Alarm/Alarm;)I
    .locals 4

    .line 106
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 107
    const-string v1, "alarm_active"

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmActive()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 108
    const-string v1, "alarm_time"

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTimeString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 113
    new-instance v2, Ljava/io/ObjectOutputStream;

    invoke-direct {v2, v1}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 114
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getDays()[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 115
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 117
    const-string v2, "alarm_days"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 122
    :catch_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getDifficulty()Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "alarm_difficulty"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 123
    const-string v1, "alarm_tone"

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTonePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    const-string v1, "alarm_vibrate"

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getVibrate()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 125
    const-string v1, "alarm_name"

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Database/Database;->getDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "_id="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getId()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    const-string v3, "alarm"

    invoke-virtual {v1, v3, v0, p0, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 214
    const-string v0, "CREATE TABLE IF NOT EXISTS alarm ( _id INTEGER primary key autoincrement, alarm_active INTEGER NOT NULL, alarm_time TEXT NOT NULL, alarm_days BLOB NOT NULL, alarm_difficulty INTEGER NOT NULL, alarm_tone TEXT NOT NULL, alarm_vibrate INTEGER NOT NULL, alarm_name TEXT NOT NULL)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    .line 227
    const-string p2, "DROP TABLE IF EXISTS alarm"

    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 228
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/Database/Database;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method
