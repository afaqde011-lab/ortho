.class public Lcom/app/orsozoxi/SanksarReaders;
.super Ljava/lang/Object;
.source "SanksarReaders.java"


# instance fields
.field private activity:Landroid/app/Activity;

.field copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

.field private isEaster:Z

.field private isKamasen:Z

.field private isSood:Z

.field private legendList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;"
        }
    .end annotation
.end field

.field private sanksarDayTitle:Ljava/lang/String;

.field public sayer:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public sayerTitle:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Z)V
    .locals 7

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput-boolean v0, p0, Lcom/app/orsozoxi/SanksarReaders;->isEaster:Z

    iput-boolean v0, p0, Lcom/app/orsozoxi/SanksarReaders;->isSood:Z

    iput-boolean v0, p0, Lcom/app/orsozoxi/SanksarReaders;->isKamasen:Z

    .line 31
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/SanksarReaders;->sayer:Ljava/util/ArrayList;

    .line 32
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/SanksarReaders;->sayerTitle:Ljava/util/ArrayList;

    .line 33
    iput-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    .line 36
    new-instance p1, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {p1}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    .line 38
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    const/16 v1, 0x11

    const/16 v2, 0xb

    if-eqz p2, :cond_0

    .line 39
    invoke-virtual {p1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    if-lt v3, v1, :cond_0

    .line 43
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "now"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "orso"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v3, 0x1

    .line 44
    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/SanksarReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v4

    const/4 v5, 0x6

    if-eqz p2, :cond_1

    .line 46
    invoke-virtual {p1, v2}, Ljava/util/Calendar;->get(I)I

    move-result p2

    if-lt p2, v1, :cond_1

    .line 47
    iget-object p2, p0, Lcom/app/orsozoxi/SanksarReaders;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {p2, v5}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    add-int/2addr v1, v3

    invoke-virtual {p2, v5, v1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 48
    invoke-virtual {v4, v5}, Ljava/util/Calendar;->get(I)I

    move-result p2

    add-int/2addr p2, v3

    invoke-virtual {v4, v5, p2}, Ljava/util/Calendar;->set(II)V

    .line 52
    :cond_1
    invoke-virtual {v4, v3}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/4 v2, 0x5

    const/4 v6, 0x2

    if-ne p2, v1, :cond_2

    .line 53
    invoke-virtual {v4, v2}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {p1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    if-ne p2, v1, :cond_2

    .line 54
    invoke-virtual {v4, v6}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {p1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v1

    if-ne p2, v1, :cond_2

    .line 56
    iput-boolean v3, p0, Lcom/app/orsozoxi/SanksarReaders;->isEaster:Z

    .line 57
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SanksarReaders;->copticToString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/app/orsozoxi/SanksarReaders;->sanksarDayTitle:Ljava/lang/String;

    .line 59
    :cond_2
    invoke-virtual {v4, v5}, Ljava/util/Calendar;->get(I)I

    move-result p2

    add-int/lit8 p2, p2, 0x27

    invoke-virtual {v4, v5, p2}, Ljava/util/Calendar;->set(II)V

    .line 60
    invoke-virtual {v4, v3}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-ne p2, v0, :cond_3

    .line 61
    invoke-virtual {v4, v2}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {p1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-ne p2, v0, :cond_3

    .line 62
    invoke-virtual {v4, v6}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {p1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-ne p2, v0, :cond_3

    .line 64
    iput-boolean v3, p0, Lcom/app/orsozoxi/SanksarReaders;->isSood:Z

    .line 65
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/SanksarReaders;->copticToString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/app/orsozoxi/SanksarReaders;->sanksarDayTitle:Ljava/lang/String;

    .line 67
    :cond_3
    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/SanksarReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object p2

    .line 68
    invoke-virtual {p2, v5}, Ljava/util/Calendar;->get(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x31

    invoke-virtual {p2, v5, v0}, Ljava/util/Calendar;->set(II)V

    .line 69
    invoke-virtual {p2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v1

    if-ne v0, v1, :cond_4

    .line 70
    invoke-virtual {p2, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {p1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    if-ne v0, v1, :cond_4

    .line 71
    invoke-virtual {p2, v6}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {p1, v6}, Ljava/util/Calendar;->get(I)I

    move-result p1

    if-ne p2, p1, :cond_4

    .line 73
    iput-boolean v3, p0, Lcom/app/orsozoxi/SanksarReaders;->isKamasen:Z

    .line 74
    invoke-virtual {p0, v6}, Lcom/app/orsozoxi/SanksarReaders;->copticToString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->sanksarDayTitle:Ljava/lang/String;

    .line 76
    :cond_4
    iget-boolean p1, p0, Lcom/app/orsozoxi/SanksarReaders;->isEaster:Z

    if-nez p1, :cond_5

    iget-boolean p1, p0, Lcom/app/orsozoxi/SanksarReaders;->isKamasen:Z

    if-nez p1, :cond_5

    iget-boolean p1, p0, Lcom/app/orsozoxi/SanksarReaders;->isSood:Z

    if-nez p1, :cond_5

    const/4 p1, -0x1

    .line 78
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SanksarReaders;->copticToString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->sanksarDayTitle:Ljava/lang/String;

    .line 81
    :cond_5
    invoke-virtual {p0}, Lcom/app/orsozoxi/SanksarReaders;->loadData()V

    return-void
.end method


# virtual methods
.method public ReadData(IIII)V
    .locals 8

    .line 196
    const-string p3, "\n"

    .line 0
    const-string v0, "sanksar2/"

    const-string v1, "0"

    .line 196
    :try_start_0
    iget-object v2, p0, Lcom/app/orsozoxi/SanksarReaders;->sayer:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 197
    iget-object v2, p0, Lcom/app/orsozoxi/SanksarReaders;->sayerTitle:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, -0x1

    .line 202
    const-string v3, "orsozoxi"

    const/4 v4, 0x1

    if-ne p4, v2, :cond_1

    const/16 p4, 0xa

    .line 205
    const-string v2, ")"

    const-string v5, " ("

    if-ge p2, p4, :cond_0

    .line 207
    :try_start_1
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 210
    :cond_0
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 212
    :goto_0
    new-instance p4, Ljava/lang/String;

    iget-object v1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "/"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".orso"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v3, p1}, Lcom/app/orsozoxi/app;->decodeFile2(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    if-nez p4, :cond_2

    .line 218
    new-instance p4, Ljava/lang/String;

    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    const-string p2, "sanksar2/special/1.orso"

    invoke-static {p1, v3, p2}, Lcom/app/orsozoxi/app;->decodeFile2(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    if-ne p4, v4, :cond_3

    .line 224
    new-instance p4, Ljava/lang/String;

    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    const-string p2, "sanksar2/special/40.orso"

    invoke-static {p1, v3, p2}, Lcom/app/orsozoxi/app;->decodeFile2(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const/4 p1, 0x2

    if-ne p4, p1, :cond_4

    .line 231
    new-instance p4, Ljava/lang/String;

    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    const-string p2, "sanksar2/special/50.orso"

    invoke-static {p1, v3, p2}, Lcom/app/orsozoxi/app;->decodeFile2(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    const/4 p4, 0x0

    .line 242
    :goto_1
    invoke-virtual {p4, p3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/4 p2, 0x0

    .line 247
    const-string p4, ""

    move v0, p2

    move v2, v0

    move v3, v2

    move-object v1, p4

    :goto_2
    :try_start_2
    array-length v5, p1

    if-ge v0, v5, :cond_c

    .line 248
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, p1, v0

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "=size"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, p1, v0

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    if-nez v0, :cond_5

    .line 251
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, p1, v0

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_4

    .line 253
    :cond_5
    aget-object v5, p1, v0

    if-eqz v5, :cond_9

    invoke-virtual {v5, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    aget-object v5, p1, v0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x3

    if-lt v5, v6, :cond_9

    aget-object v5, p1, v0

    const-string v6, "\r"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_3

    :cond_6
    if-nez v2, :cond_7

    .line 264
    iget-object v5, p0, Lcom/app/orsozoxi/SanksarReaders;->sayerTitle:Ljava/util/ArrayList;

    aget-object v6, p1, v0

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 266
    :cond_7
    array-length v5, p1

    sub-int/2addr v5, v4

    if-ne v0, v5, :cond_8

    .line 268
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, p1, v0

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 269
    iget-object v5, p0, Lcom/app/orsozoxi/SanksarReaders;->sayer:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v1, p4

    goto :goto_4

    :cond_8
    if-lez v3, :cond_b

    .line 275
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, p1, v0

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_9
    :goto_3
    if-eqz v3, :cond_a

    .line 258
    iget-object v2, p0, Lcom/app/orsozoxi/SanksarReaders;->sayer:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v1, p4

    :cond_a
    add-int/lit8 v3, v3, 0x1

    move v2, v4

    :cond_b
    :goto_4
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2

    .line 280
    :cond_c
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->sayerTitle:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    .line 281
    :goto_5
    iget-object p3, p0, Lcom/app/orsozoxi/SanksarReaders;->sayerTitle:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-ge p2, p3, :cond_d

    .line 283
    iget-object p3, p0, Lcom/app/orsozoxi/SanksarReaders;->sayerTitle:Ljava/util/ArrayList;

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    aput-object p3, p1, p2
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    add-int/lit8 p2, p2, 0x1

    goto :goto_5

    :catch_0
    move-exception p1

    .line 290
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_6

    :catch_1
    move-exception p1

    .line 287
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_d
    :goto_6
    return-void
.end method

.method public copticMonth(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 124
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    const v0, 0x7f120064

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 126
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    const v0, 0x7f120069

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 128
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    const v0, 0x7f12006a

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 130
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    const v0, 0x7f12006b

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    .line 132
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    const v0, 0x7f12006c

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    .line 134
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    const v0, 0x7f12006d

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5
    const/4 v0, 0x7

    if-ne p1, v0, :cond_6

    .line 136
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    const v0, 0x7f12006e

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_6
    const/16 v0, 0x8

    if-ne p1, v0, :cond_7

    .line 138
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    const v0, 0x7f12006f

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/16 v0, 0x9

    if-ne p1, v0, :cond_8

    .line 140
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    const v0, 0x7f120070

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_8
    const/16 v0, 0xa

    if-ne p1, v0, :cond_9

    .line 142
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    const v0, 0x7f120065

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9
    const/16 v0, 0xb

    if-ne p1, v0, :cond_a

    .line 144
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    const v0, 0x7f120066

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_a
    const/16 v0, 0xc

    if-ne p1, v0, :cond_b

    .line 146
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    const v0, 0x7f120067

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b
    const/16 v0, 0xd

    if-ne p1, v0, :cond_c

    .line 148
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarReaders;->activity:Landroid/app/Activity;

    const v0, 0x7f120068

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 150
    :cond_c
    const-string p1, ""

    return-object p1
.end method

.method public copticToString(I)Ljava/lang/String;
    .locals 8

    .line 87
    iget-object v0, p0, Lcom/app/orsozoxi/SanksarReaders;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    const/4 v1, 0x5

    .line 88
    invoke-virtual {v0, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v0

    .line 87
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 89
    iget-object v2, p0, Lcom/app/orsozoxi/SanksarReaders;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 90
    iget-object v4, p0, Lcom/app/orsozoxi/SanksarReaders;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    add-int/2addr v4, v3

    const/4 v6, -0x1

    if-ne p1, v6, :cond_4

    const/4 v6, 0x4

    .line 95
    invoke-virtual {v2, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 96
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    rem-int/2addr v5, v6

    if-nez v5, :cond_3

    if-ne v4, v6, :cond_3

    .line 98
    iget-object v5, p0, Lcom/app/orsozoxi/SanksarReaders;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    const/16 v6, 0x1b

    const/16 v7, 0x1c

    if-ne v5, v6, :cond_0

    .line 100
    iget-object v1, p0, Lcom/app/orsozoxi/SanksarReaders;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v1, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    invoke-virtual {p0, v7, v4, v1, p1}, Lcom/app/orsozoxi/SanksarReaders;->ReadData(IIII)V

    goto :goto_1

    .line 102
    :cond_0
    iget-object v5, p0, Lcom/app/orsozoxi/SanksarReaders;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    const/16 v6, 0x1d

    if-eq v5, v6, :cond_2

    iget-object v5, p0, Lcom/app/orsozoxi/SanksarReaders;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    if-ne v5, v7, :cond_1

    goto :goto_0

    .line 107
    :cond_1
    iget-object v5, p0, Lcom/app/orsozoxi/SanksarReaders;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    iget-object v5, p0, Lcom/app/orsozoxi/SanksarReaders;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v3

    invoke-virtual {p0, v1, v4, v3, p1}, Lcom/app/orsozoxi/SanksarReaders;->ReadData(IIII)V

    goto :goto_1

    .line 104
    :cond_2
    :goto_0
    iget-object v1, p0, Lcom/app/orsozoxi/SanksarReaders;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v1, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    invoke-virtual {p0, v6, v4, v1, p1}, Lcom/app/orsozoxi/SanksarReaders;->ReadData(IIII)V

    goto :goto_1

    .line 111
    :cond_3
    iget-object v5, p0, Lcom/app/orsozoxi/SanksarReaders;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    iget-object v5, p0, Lcom/app/orsozoxi/SanksarReaders;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v3

    invoke-virtual {p0, v1, v4, v3, p1}, Lcom/app/orsozoxi/SanksarReaders;->ReadData(IIII)V

    goto :goto_1

    .line 114
    :cond_4
    iget-object v5, p0, Lcom/app/orsozoxi/SanksarReaders;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    iget-object v5, p0, Lcom/app/orsozoxi/SanksarReaders;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v3

    invoke-virtual {p0, v1, v4, v3, p1}, Lcom/app/orsozoxi/SanksarReaders;->ReadData(IIII)V

    .line 116
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/SanksarReaders;->copticMonth(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, "sanksar"

    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/SanksarReaders;->copticMonth(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getOrthodoxEaster(I)Ljava/util/Calendar;
    .locals 6

    .line 295
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 297
    rem-int/lit8 v1, p1, 0x4

    .line 298
    rem-int/lit8 v2, p1, 0x7

    .line 299
    rem-int/lit8 v3, p1, 0x13

    mul-int/lit8 v3, v3, 0x13

    add-int/lit8 v3, v3, 0xf

    .line 300
    rem-int/lit8 v3, v3, 0x1e

    const/4 v4, 0x2

    mul-int/2addr v1, v4

    const/4 v5, 0x4

    mul-int/2addr v2, v5

    add-int/2addr v1, v2

    mul-int/lit8 v2, v3, 0x6

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x6

    .line 301
    rem-int/lit8 v1, v1, 0x7

    add-int/2addr v1, v3

    add-int/lit8 v2, v1, 0xd

    const/16 v3, 0x27

    if-le v2, v3, :cond_0

    add-int/lit8 v1, v1, -0x1a

    .line 306
    invoke-virtual {v0, p1, v5, v1}, Ljava/util/Calendar;->set(III)V

    return-object v0

    :cond_0
    const/16 v3, 0x9

    if-le v2, v3, :cond_1

    add-int/2addr v1, v5

    const/4 v2, 0x3

    .line 309
    invoke-virtual {v0, p1, v2, v1}, Ljava/util/Calendar;->set(III)V

    return-object v0

    :cond_1
    add-int/lit8 v1, v1, 0x23

    .line 312
    invoke-virtual {v0, p1, v4, v1}, Ljava/util/Calendar;->set(III)V

    return-object v0
.end method

.method public getmonthInt(Ljava/lang/String;)I
    .locals 2

    .line 155
    const-string v0, "Jan"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 158
    :cond_0
    const-string v0, "Feb"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 161
    :cond_1
    const-string v0, "Mar"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p1, 0x2

    return p1

    .line 164
    :cond_2
    const-string v0, "Apr"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 p1, 0x3

    return p1

    .line 167
    :cond_3
    const-string v0, "May"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p1, 0x4

    return p1

    .line 170
    :cond_4
    const-string v0, "Jun"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 p1, 0x5

    return p1

    .line 173
    :cond_5
    const-string v0, "Jul"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 p1, 0x6

    return p1

    .line 176
    :cond_6
    const-string v0, "Aug"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 p1, 0x7

    return p1

    .line 179
    :cond_7
    const-string v0, "Sep"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 p1, 0x8

    return p1

    .line 182
    :cond_8
    const-string v0, "Oct"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const/16 p1, 0x9

    return p1

    .line 185
    :cond_9
    const-string v0, "Nov"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/16 p1, 0xa

    return p1

    .line 188
    :cond_a
    const-string v0, "Dec"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    const/16 p1, 0xb

    return p1

    :cond_b
    return v1
.end method

.method protected loadData()V
    .locals 1

    const/4 v0, 0x0

    .line 26
    iput-boolean v0, p0, Lcom/app/orsozoxi/SanksarReaders;->isEaster:Z

    iput-boolean v0, p0, Lcom/app/orsozoxi/SanksarReaders;->isKamasen:Z

    iput-boolean v0, p0, Lcom/app/orsozoxi/SanksarReaders;->isSood:Z

    return-void
.end method
