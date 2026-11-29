.class public Lcom/app/orsozoxi/PsalmodySanawyReaders;
.super Ljava/lang/Object;
.source "PsalmodySanawyReaders.java"


# instance fields
.field private activity:Landroid/app/Activity;

.field public after5:Z

.field books:[Ljava/lang/String;

.field d:Ljava/util/Dictionary;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Dictionary<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public eidName:Ljava/lang/String;

.field legendList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;"
        }
    .end annotation
.end field

.field levels:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field levelsMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private realDayName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Z)V
    .locals 16

    move-object/from16 v0, p0

    .line 37
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 33
    const-string v8, ""

    iput-object v8, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    const/4 v1, 0x0

    .line 34
    iput-boolean v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->after5:Z

    .line 35
    iput-object v8, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->realDayName:Ljava/lang/String;

    .line 39
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->legendList:Ljava/util/List;

    move-object/from16 v1, p1

    .line 40
    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->activity:Landroid/app/Activity;

    .line 42
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->levelsMap:Ljava/util/HashMap;

    .line 43
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->levels:Ljava/util/ArrayList;

    .line 45
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v9

    const/16 v10, 0xb

    .line 46
    invoke-virtual {v9, v10}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v9, v10, v1}, Ljava/util/Calendar;->set(II)V

    .line 47
    new-instance v1, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v1}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    const/4 v11, 0x5

    .line 51
    invoke-virtual {v1, v11}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v2

    const/4 v12, 0x2

    move v3, v2

    invoke-virtual {v1, v12}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v2

    const/4 v13, 0x1

    invoke-virtual {v1, v13}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    .line 52
    invoke-virtual {v9, v11}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v9, v12}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v9, v13}, Ljava/util/Calendar;->get(I)I

    move-result v6

    const/4 v14, 0x7

    invoke-virtual {v9, v14}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-direct {v0, v7}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v7

    move v15, v3

    move v3, v1

    move v1, v15

    .line 51
    invoke-virtual/range {v0 .. v7}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->calculateEvents(IIIIIILjava/lang/String;)Ljava/lang/String;

    .line 54
    invoke-virtual {v9, v14}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->realDayName:Ljava/lang/String;

    if-eqz p2, :cond_0

    .line 55
    invoke-virtual {v9, v10}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/16 v2, 0x11

    if-lt v1, v2, :cond_0

    .line 57
    iput-boolean v13, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->after5:Z

    .line 60
    iput-object v8, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 62
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->legendList:Ljava/util/List;

    .line 63
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->levelsMap:Ljava/util/HashMap;

    .line 64
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->levels:Ljava/util/ArrayList;

    .line 66
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 67
    invoke-virtual {v9, v10}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, v10, v2}, Ljava/util/Calendar;->set(II)V

    .line 68
    new-instance v2, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v2}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    const/4 v3, 0x6

    .line 71
    invoke-virtual {v1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    add-int/2addr v4, v13

    .line 70
    invoke-virtual {v1, v3, v4}, Ljava/util/Calendar;->set(II)V

    .line 74
    invoke-virtual {v2, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    add-int/2addr v4, v13

    .line 73
    invoke-virtual {v2, v3, v4}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 76
    invoke-virtual {v2, v11}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v3

    invoke-virtual {v2, v12}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    invoke-virtual {v2, v13}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v2

    .line 77
    invoke-virtual {v1, v11}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v1, v12}, Ljava/util/Calendar;->get(I)I

    move-result v6

    invoke-virtual {v1, v13}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual {v1, v14}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v1

    move v15, v7

    move-object v7, v1

    move v1, v3

    move v3, v2

    move v2, v4

    move v4, v5

    move v5, v6

    move v6, v15

    .line 76
    invoke-virtual/range {v0 .. v7}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->calculateEvents(IIIIIILjava/lang/String;)Ljava/lang/String;

    :cond_0
    return-void
.end method

.method private dayOfWeek(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 87
    const-string p1, "Sun"

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 91
    const-string p1, "Mon"

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 95
    const-string p1, "Tue"

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 99
    const-string p1, "Wed"

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    .line 103
    const-string p1, "Thu"

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    .line 107
    const-string p1, "Fri"

    return-object p1

    .line 111
    :cond_5
    const-string p1, "Sat"

    return-object p1
.end method

.method private eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1620
    const-string v0, "Sat"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1622
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "sat"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1624
    :cond_0
    const-string v0, "Sun"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1626
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "sun"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1628
    :cond_1
    const-string v0, "Mon"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1630
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "mon"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1632
    :cond_2
    const-string v0, "Tue"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1634
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "tue"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1636
    :cond_3
    const-string v0, "Wed"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1638
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "wed"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1640
    :cond_4
    const-string v0, "Thu"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1642
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "thu"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1644
    :cond_5
    const-string v0, "Fri"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 1646
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "fri"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_6
    return-object p1
.end method

.method private isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I
    .locals 2

    .line 1585
    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p1

    sub-long/2addr v0, p1

    const-wide/32 p1, 0x5265c00

    .line 1587
    div-long/2addr v0, p1

    .line 1589
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    if-lez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method private loadingA7ad(II)V
    .locals 0

    return-void
.end method

.method private loadingAyam(II)V
    .locals 0

    return-void
.end method

.method private namekiahEidName(ILjava/lang/String;)V
    .locals 0

    return-void
.end method


# virtual methods
.method public calculateEvents(IIIIIILjava/lang/String;)Ljava/lang/String;
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move-object/from16 v6, p7

    .line 146
    const-string v7, "Sun"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 148
    const-string v8, "sanwy_sun_1"

    iput-object v8, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_0

    .line 151
    :cond_0
    const-string v8, "sanwy_"

    invoke-direct {v0, v8, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 156
    :goto_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v8

    const/4 v9, 0x1

    .line 157
    invoke-virtual {v8, v9, v5}, Ljava/util/Calendar;->set(II)V

    const/4 v10, 0x2

    .line 158
    invoke-virtual {v8, v10, v4}, Ljava/util/Calendar;->set(II)V

    const/4 v11, 0x5

    .line 159
    invoke-virtual {v8, v11, v3}, Ljava/util/Calendar;->set(II)V

    .line 161
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "cal "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v13

    invoke-virtual {v13}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "cal"

    invoke-static {v13, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "cal gmt "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v13

    invoke-virtual {v13}, Ljava/util/Date;->toGMTString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "cal"

    invoke-static {v13, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v12

    .line 167
    invoke-virtual {v12, v11}, Ljava/util/Calendar;->get(I)I

    move-result v13

    .line 168
    invoke-virtual {v12, v10}, Ljava/util/Calendar;->get(I)I

    move-result v14

    .line 169
    invoke-virtual {v12, v9}, Ljava/util/Calendar;->get(I)I

    move-result v12

    if-ne v5, v12, :cond_1

    if-ne v4, v14, :cond_1

    if-ne v3, v13, :cond_1

    .line 174
    const-string v1, "kyama_sun"

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 177
    const-string v1, "read eid kyama"

    return-object v1

    .line 182
    :cond_1
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v3

    const/4 v4, 0x6

    .line 184
    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v12

    add-int/lit8 v12, v12, -0x45

    .line 183
    invoke-virtual {v3, v4, v12}, Ljava/util/Calendar;->set(II)V

    .line 188
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, ""

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v14

    invoke-virtual {v14}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v14, "cal"

    invoke-static {v14, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v12

    .line 193
    invoke-virtual {v12, v4}, Ljava/util/Calendar;->get(I)I

    move-result v14

    add-int/lit8 v14, v14, -0x42

    .line 192
    invoke-virtual {v12, v4, v14}, Ljava/util/Calendar;->set(II)V

    .line 197
    invoke-direct {v0, v8, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v14

    const/4 v15, -0x1

    if-eqz v14, :cond_2

    .line 198
    invoke-virtual {v8, v3}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v14

    if-ne v14, v9, :cond_3

    .line 200
    :cond_2
    invoke-virtual {v8, v12}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v14

    if-eq v14, v15, :cond_bd

    .line 202
    :cond_3
    invoke-virtual {v8, v12}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v12

    if-nez v12, :cond_4

    goto/16 :goto_1d

    .line 239
    :cond_4
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v3

    .line 241
    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v12

    add-int/lit8 v12, v12, -0x39

    .line 240
    invoke-virtual {v3, v4, v12}, Ljava/util/Calendar;->set(II)V

    .line 245
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v12

    .line 247
    invoke-virtual {v12, v4}, Ljava/util/Calendar;->get(I)I

    move-result v14

    add-int/lit8 v14, v14, -0x9

    .line 246
    invoke-virtual {v12, v4, v14}, Ljava/util/Calendar;->set(II)V

    .line 255
    invoke-static/range {p3 .. p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    const/4 v11, 0x4

    invoke-virtual {v14, v10, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    .line 256
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    rem-int/2addr v14, v11

    const/16 v11, 0x1c

    const/16 v10, 0x1d

    const/4 v9, 0x3

    if-nez v14, :cond_6

    if-ne v2, v9, :cond_5

    if-gt v1, v11, :cond_8

    :cond_5
    if-le v2, v9, :cond_9

    goto :goto_1

    :cond_6
    if-ne v2, v9, :cond_7

    if-gt v1, v10, :cond_8

    :cond_7
    if-le v2, v9, :cond_9

    :cond_8
    :goto_1
    const/4 v14, 0x1

    goto :goto_2

    :cond_9
    const/4 v14, 0x0

    .line 271
    :goto_2
    invoke-virtual {v8, v3}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v4

    if-ne v4, v15, :cond_a

    .line 272
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v4

    if-ne v4, v15, :cond_a

    const/4 v4, 0x1

    goto :goto_3

    :cond_a
    const/4 v4, 0x0

    const/4 v14, 0x0

    :goto_3
    if-ne v1, v10, :cond_b

    const/4 v11, 0x6

    if-ne v2, v11, :cond_b

    .line 292
    const-string v11, "eid_beshara_"

    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 295
    :cond_b
    iget-object v11, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    const-string v9, "sanwy_sun"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_d

    if-eqz v14, :cond_c

    if-eqz v4, :cond_c

    .line 300
    const-string v9, "sanwy_sun_1"

    iput-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_4

    .line 303
    :cond_c
    const-string v9, "sanwy_sun_2"

    iput-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    :cond_d
    :goto_4
    if-ne v1, v10, :cond_f

    .line 306
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_f

    if-eqz v14, :cond_e

    if-eqz v4, :cond_e

    .line 311
    const-string v9, "29_sun_1"

    iput-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_5

    .line 314
    :cond_e
    const-string v9, "29_sun_2"

    iput-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_5

    :cond_f
    if-ne v1, v10, :cond_10

    .line 316
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_10

    .line 318
    const-string v9, "29_"

    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 323
    :cond_10
    :goto_5
    invoke-direct {v0, v8, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v9

    if-eqz v9, :cond_11

    .line 324
    invoke-virtual {v8, v3}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v9

    const/4 v11, 0x1

    if-ne v9, v11, :cond_21

    goto :goto_6

    :cond_11
    const/4 v11, 0x1

    .line 325
    :goto_6
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v9

    if-ne v9, v15, :cond_21

    const/4 v9, 0x6

    .line 327
    invoke-virtual {v8, v9}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v3, v9}, Ljava/util/Calendar;->get(I)I

    move-result v3

    sub-int/2addr v4, v3

    add-int/2addr v4, v11

    const/16 v3, 0x31

    if-ge v4, v3, :cond_12

    if-ne v1, v10, :cond_12

    if-ne v2, v9, :cond_12

    .line 330
    invoke-virtual {v8, v12}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v3

    if-ne v3, v15, :cond_12

    .line 334
    const-string v1, "eid_beshara_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 336
    const-string v1, "read eid el beshara from katamars el ayam"

    return-object v1

    :cond_12
    const/16 v3, 0x31

    if-ge v4, v3, :cond_13

    const/16 v3, 0xa

    if-ne v1, v3, :cond_13

    const/4 v9, 0x6

    if-ne v2, v9, :cond_13

    .line 341
    const-string v1, "elSaleb_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 343
    const-string v1, "read eid el saleb"

    return-object v1

    :cond_13
    const/4 v11, 0x1

    if-ne v4, v11, :cond_14

    goto/16 :goto_7

    :cond_14
    const/4 v3, 0x2

    if-ne v4, v3, :cond_15

    const/4 v3, 0x5

    if-ne v2, v3, :cond_20

    const/16 v2, 0x8

    if-ne v1, v2, :cond_20

    .line 359
    const-string v1, "jesus_hakal_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 362
    const-string v1, "read d7\'ol jesus el hykal from ayam katamars"

    return-object v1

    :cond_15
    const/4 v1, 0x3

    if-ne v4, v1, :cond_16

    .line 372
    const-string/jumbo v1, "soom_mon_refaa"

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_7

    :cond_16
    const/16 v1, 0x9

    if-ne v4, v1, :cond_17

    .line 377
    const-string/jumbo v1, "soom_kber_week1_sun"

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_7

    :cond_17
    const/16 v1, 0x10

    if-ne v4, v1, :cond_18

    .line 383
    const-string/jumbo v1, "soom_kber_week2_sun"

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_7

    :cond_18
    const/16 v1, 0x17

    if-ne v4, v1, :cond_19

    .line 389
    const-string/jumbo v1, "soom_kber_week3_sun"

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_7

    :cond_19
    const/16 v1, 0x1e

    if-ne v4, v1, :cond_1a

    .line 395
    const-string/jumbo v1, "soom_kber_week4_sun"

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_7

    :cond_1a
    const/16 v1, 0x25

    if-ne v4, v1, :cond_1b

    .line 401
    const-string/jumbo v1, "soom_kber_week5_sun"

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_7

    :cond_1b
    const/16 v1, 0x2c

    if-ne v4, v1, :cond_1c

    .line 407
    const-string/jumbo v1, "soom_kber_week6_sun"

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_7

    :cond_1c
    const/16 v1, 0x31

    if-ne v4, v1, :cond_1d

    .line 415
    const-string v1, "Soom_Friday_khetam"

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_7

    :cond_1d
    const/16 v1, 0x32

    if-ne v4, v1, :cond_1e

    .line 419
    const-string v1, "Sabt_azzr"

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_7

    :cond_1e
    const/16 v1, 0x33

    if-ne v4, v1, :cond_1f

    .line 427
    const-string v1, "a7d_shaaneen"

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_7

    .line 476
    :cond_1f
    const-string/jumbo v1, "soom_kber_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 480
    :cond_20
    :goto_7
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "read soom kyama we are in day="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 486
    :cond_21
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v3

    const/4 v9, 0x6

    .line 488
    invoke-virtual {v3, v9}, Ljava/util/Calendar;->get(I)I

    move-result v11

    const/4 v12, 0x1

    add-int/2addr v11, v12

    invoke-virtual {v3, v9, v11}, Ljava/util/Calendar;->set(II)V

    .line 496
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v11

    .line 498
    invoke-virtual {v11, v9}, Ljava/util/Calendar;->get(I)I

    move-result v16

    add-int/lit8 v10, v16, 0x31

    .line 497
    invoke-virtual {v11, v9, v10}, Ljava/util/Calendar;->set(II)V

    .line 502
    invoke-direct {v0, v8, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v9

    const/16 v10, 0x18

    if-eqz v9, :cond_22

    .line 503
    invoke-virtual {v8, v3}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v9

    if-ne v9, v12, :cond_23

    .line 505
    :cond_22
    invoke-virtual {v8, v11}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v9

    if-eq v9, v15, :cond_24

    .line 506
    :cond_23
    invoke-direct {v0, v8, v11}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v9

    if-nez v9, :cond_30

    :cond_24
    const/4 v9, 0x6

    .line 513
    invoke-virtual {v8, v9}, Ljava/util/Calendar;->get(I)I

    move-result v11

    invoke-virtual {v3, v9}, Ljava/util/Calendar;->get(I)I

    move-result v12

    sub-int/2addr v11, v12

    const/4 v9, 0x2

    add-int/2addr v11, v9

    if-ne v11, v9, :cond_25

    .line 520
    const-string/jumbo v9, "sham_nessim"

    iput-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_8

    :cond_25
    const/16 v9, 0x8

    if-ne v11, v9, :cond_26

    .line 524
    const-string/jumbo v9, "sun_toma"

    iput-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_8

    :cond_26
    const/16 v9, 0xf

    if-ne v11, v9, :cond_27

    .line 528
    const-string v9, "kyama_sun_2"

    iput-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_8

    :cond_27
    const/16 v9, 0x16

    if-ne v11, v9, :cond_28

    .line 532
    const-string v9, "kyama_sun_3"

    iput-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_8

    :cond_28
    const/16 v9, 0x1d

    if-ne v11, v9, :cond_29

    .line 536
    const-string v9, "kyama_sun_4"

    iput-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_8

    :cond_29
    const/16 v9, 0x24

    if-ne v11, v9, :cond_2a

    .line 540
    const-string v9, "kyama_sun_5"

    iput-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_8

    :cond_2a
    const/16 v9, 0x2b

    if-ne v11, v9, :cond_2b

    .line 544
    const-string v9, "kyama_sun_6"

    iput-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_8

    :cond_2b
    const/16 v9, 0x28

    if-ne v11, v9, :cond_2c

    .line 548
    const-string/jumbo v9, "soud"

    iput-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_8

    :cond_2c
    const/16 v9, 0x32

    if-ne v11, v9, :cond_2d

    .line 553
    const-string v9, "helol"

    iput-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_8

    :cond_2d
    const/16 v9, 0x28

    if-le v11, v9, :cond_2e

    .line 561
    const-string/jumbo v9, "soud_"

    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_8

    .line 564
    :cond_2e
    const-string v9, "kyama_"

    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    :goto_8
    const/16 v9, 0x33

    if-eq v11, v9, :cond_30

    if-ne v1, v10, :cond_2f

    const/16 v9, 0x8

    if-ne v2, v9, :cond_2f

    .line 589
    const-string v1, "masr_50_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 592
    :cond_2f
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "read from katmars el kamaseen we are in day="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_30
    if-ne v1, v10, :cond_31

    const/16 v9, 0x8

    if-ne v2, v9, :cond_31

    .line 599
    iget-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v11, "soud"

    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_31

    iget-object v9, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    const-string v11, "helol"

    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_31

    .line 611
    const-string v1, "jesus_inside_egypt_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    return-object v13

    .line 620
    :cond_31
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v5

    const/4 v9, 0x6

    .line 622
    invoke-virtual {v5, v9}, Ljava/util/Calendar;->get(I)I

    move-result v11

    add-int/lit8 v11, v11, 0x63

    .line 621
    invoke-virtual {v5, v9, v11}, Ljava/util/Calendar;->set(II)V

    .line 625
    invoke-direct {v0, v8, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v9

    if-eqz v9, :cond_32

    .line 626
    invoke-virtual {v8, v3}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v3

    const/4 v11, 0x1

    if-ne v3, v11, :cond_33

    .line 628
    :cond_32
    invoke-virtual {v8, v5}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v3

    if-eq v3, v15, :cond_34

    .line 629
    :cond_33
    invoke-direct {v0, v8, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v3

    if-nez v3, :cond_37

    :cond_34
    const/16 v3, 0xa

    if-lt v2, v3, :cond_36

    const/4 v5, 0x5

    if-ge v1, v5, :cond_35

    if-ne v2, v3, :cond_35

    goto :goto_9

    :cond_35
    if-ne v2, v3, :cond_37

    if-ne v1, v5, :cond_37

    .line 657
    const-string v3, "rosol_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_a

    .line 648
    :cond_36
    :goto_9
    const-string v3, "rosol_soom_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 669
    :cond_37
    :goto_a
    invoke-static/range {p3 .. p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    const/4 v9, 0x2

    invoke-virtual {v3, v9, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 670
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    rem-int/2addr v3, v5

    const/16 v5, 0x1b

    const-string v8, "Fri"

    const-string v9, "read barmon melad 28 kiahk"

    const-string v11, "barmoon_melad_"

    if-nez v3, :cond_41

    const/4 v3, 0x3

    if-ne v2, v3, :cond_41

    if-ne v1, v5, :cond_38

    .line 679
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 681
    const-string v1, "read barmoon 28 kiahk instead of 27kiahk"

    return-object v1

    :cond_38
    const/16 v3, 0x1c

    if-eq v1, v3, :cond_40

    const/16 v3, 0x1d

    if-ne v1, v3, :cond_39

    goto :goto_b

    :cond_39
    if-ne v1, v5, :cond_3a

    .line 694
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 699
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    return-object v9

    :cond_3a
    const/16 v3, 0x1a

    if-ne v1, v3, :cond_3b

    .line 706
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3b

    .line 711
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    return-object v9

    :cond_3b
    if-ne v1, v5, :cond_3c

    .line 715
    const-string v3, "Sat"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 719
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    return-object v9

    :cond_3c
    const/16 v3, 0x19

    if-ne v1, v3, :cond_3d

    .line 727
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3d

    .line 733
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    return-object v9

    :cond_3d
    const/16 v3, 0x1a

    if-ne v1, v3, :cond_3e

    .line 736
    const-string v3, "Sat"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3e

    .line 740
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    return-object v9

    :cond_3e
    if-ne v1, v5, :cond_3f

    .line 744
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3f

    .line 749
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    return-object v9

    :cond_3f
    move v3, v5

    goto :goto_c

    .line 686
    :cond_40
    :goto_b
    const-string v1, "eid_melad_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 689
    const-string v1, "read 29 kiahk"

    return-object v1

    :cond_41
    const/16 v3, 0x1c

    :goto_c
    const/4 v12, 0x3

    if-ne v2, v12, :cond_42

    const/16 v15, 0x1c

    if-ne v1, v15, :cond_42

    .line 756
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_42

    .line 761
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    return-object v9

    :cond_42
    if-ne v2, v12, :cond_43

    if-ne v1, v5, :cond_43

    .line 768
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_43

    .line 774
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    return-object v9

    :cond_43
    if-ne v2, v12, :cond_44

    const/16 v15, 0x1c

    if-ne v1, v15, :cond_44

    .line 776
    const-string v15, "Sat"

    invoke-virtual {v6, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_44

    .line 781
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    return-object v9

    :cond_44
    if-ne v2, v12, :cond_46

    const/16 v12, 0x1d

    if-ne v1, v12, :cond_45

    .line 785
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_45

    .line 790
    const-string v1, "eid_melad_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 792
    const-string v1, "read melad 29 kiahk"

    return-object v1

    :cond_45
    const/4 v12, 0x3

    :cond_46
    if-ne v2, v12, :cond_47

    const/16 v15, 0x1a

    if-ne v1, v15, :cond_47

    .line 797
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_47

    .line 803
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    return-object v9

    :cond_47
    if-ne v2, v12, :cond_48

    if-ne v1, v5, :cond_48

    .line 805
    const-string v5, "Sat"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_48

    .line 809
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    return-object v9

    :cond_48
    if-ne v2, v12, :cond_49

    const/16 v15, 0x1c

    if-ne v1, v15, :cond_49

    .line 812
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_49

    .line 817
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    return-object v9

    :cond_49
    const/4 v9, 0x7

    const/4 v11, 0x2

    const/4 v12, 0x3

    if-eq v2, v11, :cond_4b

    if-ne v2, v12, :cond_4a

    goto :goto_e

    :cond_4a
    :goto_d
    const/4 v5, 0x4

    goto/16 :goto_13

    .line 827
    :cond_4b
    :goto_e
    new-instance v15, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v15}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    const/4 v5, 0x1

    const/4 v10, 0x5

    .line 828
    invoke-virtual {v15, v10, v5}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 829
    invoke-virtual {v15, v11, v12}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    move/from16 v10, p3

    .line 830
    invoke-virtual {v15, v5, v10}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 834
    invoke-virtual {v15, v9}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v10

    invoke-direct {v0, v10}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v10

    if-ne v10, v7, :cond_4f

    if-ne v2, v12, :cond_4f

    const/16 v10, 0x8

    if-lt v1, v5, :cond_4c

    if-ge v1, v10, :cond_4c

    .line 838
    invoke-direct {v0, v5, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto :goto_d

    :cond_4c
    if-lt v1, v10, :cond_4d

    const/16 v5, 0xf

    if-ge v1, v5, :cond_4d

    const/4 v11, 0x2

    .line 843
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto :goto_d

    :cond_4d
    const/16 v5, 0xf

    if-lt v1, v5, :cond_4e

    const/16 v5, 0x16

    if-ge v1, v5, :cond_4e

    const/4 v12, 0x3

    .line 848
    invoke-direct {v0, v12, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto :goto_d

    :cond_4e
    const/16 v5, 0x16

    if-lt v1, v5, :cond_4a

    if-ge v1, v3, :cond_4a

    const/4 v5, 0x4

    .line 853
    invoke-direct {v0, v5, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto/16 :goto_13

    .line 856
    :cond_4f
    invoke-virtual {v15, v9}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    invoke-direct {v0, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v5

    const-string v10, "Mon"

    if-ne v5, v10, :cond_55

    const/4 v11, 0x2

    if-ne v2, v11, :cond_50

    const/16 v5, 0x1e

    if-ne v1, v5, :cond_50

    const/4 v11, 0x1

    .line 864
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto :goto_f

    :cond_50
    const/4 v11, 0x1

    :goto_f
    const/4 v12, 0x3

    if-ne v2, v12, :cond_54

    if-lt v1, v11, :cond_51

    if-ge v1, v9, :cond_51

    .line 873
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto :goto_10

    :cond_51
    if-lt v1, v9, :cond_52

    const/16 v5, 0xe

    if-ge v1, v5, :cond_52

    const/4 v11, 0x2

    .line 878
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto :goto_10

    :cond_52
    const/16 v5, 0xe

    if-lt v1, v5, :cond_53

    const/16 v5, 0x15

    if-ge v1, v5, :cond_53

    const/4 v12, 0x3

    .line 883
    invoke-direct {v0, v12, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto :goto_10

    :cond_53
    const/16 v5, 0x15

    if-lt v1, v5, :cond_54

    if-ge v1, v3, :cond_54

    const/4 v5, 0x4

    .line 888
    invoke-direct {v0, v5, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    :cond_54
    :goto_10
    const/4 v3, 0x1

    const/4 v5, 0x4

    goto/16 :goto_14

    .line 893
    :cond_55
    invoke-virtual {v15, v9}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    invoke-direct {v0, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v5

    const-string v10, "Tue"

    if-ne v5, v10, :cond_5d

    const/4 v11, 0x2

    if-ne v2, v11, :cond_57

    const/16 v5, 0x1e

    if-ne v1, v5, :cond_56

    const/4 v11, 0x1

    .line 901
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto :goto_11

    :cond_56
    const/4 v11, 0x1

    const/16 v12, 0x1d

    if-ne v1, v12, :cond_58

    .line 907
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto :goto_11

    :cond_57
    const/4 v11, 0x1

    :cond_58
    :goto_11
    const/4 v12, 0x3

    if-ne v2, v12, :cond_5c

    const/4 v5, 0x6

    if-lt v1, v11, :cond_59

    if-ge v1, v5, :cond_59

    .line 915
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto :goto_12

    :cond_59
    if-lt v1, v5, :cond_5a

    const/16 v5, 0xd

    if-ge v1, v5, :cond_5a

    const/4 v11, 0x2

    .line 920
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto :goto_12

    :cond_5a
    const/16 v5, 0xd

    if-lt v1, v5, :cond_5b

    const/16 v5, 0x14

    if-ge v1, v5, :cond_5b

    const/4 v12, 0x3

    .line 925
    invoke-direct {v0, v12, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto :goto_12

    :cond_5b
    const/16 v5, 0x14

    if-lt v1, v5, :cond_5c

    if-ge v1, v3, :cond_5c

    const/4 v5, 0x4

    .line 930
    invoke-direct {v0, v5, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    :cond_5c
    :goto_12
    const/4 v3, 0x0

    const/4 v5, 0x4

    const/4 v10, 0x1

    goto/16 :goto_15

    .line 935
    :cond_5d
    invoke-virtual {v15, v9}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    invoke-direct {v0, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v5

    const-string v10, "Wed"

    if-ne v5, v10, :cond_61

    const/4 v12, 0x3

    if-ne v2, v12, :cond_61

    const/4 v11, 0x1

    if-lt v1, v11, :cond_5e

    const/16 v5, 0xc

    if-ge v1, v5, :cond_5e

    .line 940
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto/16 :goto_d

    :cond_5e
    const/16 v5, 0xc

    if-lt v1, v5, :cond_5f

    const/16 v5, 0x13

    if-ge v1, v5, :cond_5f

    const/4 v11, 0x2

    .line 945
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto/16 :goto_d

    :cond_5f
    const/16 v5, 0x13

    if-lt v1, v5, :cond_60

    const/16 v5, 0x1a

    if-ge v1, v5, :cond_60

    const/4 v12, 0x3

    .line 950
    invoke-direct {v0, v12, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto/16 :goto_d

    :cond_60
    const/16 v5, 0x1a

    if-lt v1, v5, :cond_4a

    if-ge v1, v3, :cond_4a

    const/4 v5, 0x4

    .line 955
    invoke-direct {v0, v5, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto/16 :goto_13

    .line 958
    :cond_61
    invoke-virtual {v15, v9}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    invoke-direct {v0, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v5

    const-string v10, "Thu"

    if-ne v5, v10, :cond_65

    const/4 v12, 0x3

    if-ne v2, v12, :cond_65

    const/4 v11, 0x1

    const/16 v5, 0xb

    if-lt v1, v11, :cond_62

    if-ge v1, v5, :cond_62

    .line 963
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto/16 :goto_d

    :cond_62
    if-lt v1, v5, :cond_63

    const/16 v5, 0x12

    if-ge v1, v5, :cond_63

    const/4 v11, 0x2

    .line 968
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto/16 :goto_d

    :cond_63
    const/16 v5, 0x12

    if-lt v1, v5, :cond_64

    const/16 v5, 0x19

    if-ge v1, v5, :cond_64

    const/4 v12, 0x3

    .line 973
    invoke-direct {v0, v12, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto/16 :goto_d

    :cond_64
    const/16 v5, 0x19

    if-lt v1, v5, :cond_4a

    if-ge v1, v3, :cond_4a

    const/4 v5, 0x4

    .line 978
    invoke-direct {v0, v5, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto/16 :goto_13

    .line 981
    :cond_65
    invoke-virtual {v15, v9}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    invoke-direct {v0, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v5

    if-ne v5, v8, :cond_6a

    const/4 v12, 0x3

    if-ne v2, v12, :cond_6a

    const/4 v11, 0x1

    const/16 v5, 0xa

    if-lt v1, v11, :cond_66

    if-ge v1, v5, :cond_66

    .line 986
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto/16 :goto_d

    :cond_66
    if-lt v1, v5, :cond_67

    const/16 v5, 0x11

    if-ge v1, v5, :cond_67

    const/4 v11, 0x2

    .line 991
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto/16 :goto_d

    :cond_67
    const/16 v5, 0x11

    if-lt v1, v5, :cond_68

    const/16 v5, 0x18

    if-ge v1, v5, :cond_69

    const/4 v12, 0x3

    .line 996
    invoke-direct {v0, v12, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto/16 :goto_d

    :cond_68
    const/16 v5, 0x18

    :cond_69
    if-lt v1, v5, :cond_4a

    if-ge v1, v3, :cond_4a

    const/4 v5, 0x4

    .line 1001
    invoke-direct {v0, v5, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto :goto_13

    .line 1004
    :cond_6a
    invoke-virtual {v15, v9}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    invoke-direct {v0, v5}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v5

    const-string v10, "Sat"

    if-ne v5, v10, :cond_4a

    const/4 v12, 0x3

    if-ne v2, v12, :cond_4a

    const/4 v11, 0x1

    if-lt v1, v11, :cond_6b

    const/16 v5, 0x9

    if-ge v1, v5, :cond_6b

    .line 1009
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto/16 :goto_d

    :cond_6b
    const/16 v5, 0x9

    if-lt v1, v5, :cond_6c

    const/16 v5, 0x10

    if-ge v1, v5, :cond_6d

    const/4 v11, 0x2

    .line 1014
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto/16 :goto_d

    :cond_6c
    const/16 v5, 0x10

    :cond_6d
    if-lt v1, v5, :cond_6e

    const/16 v5, 0x17

    if-ge v1, v5, :cond_6e

    const/4 v12, 0x3

    .line 1019
    invoke-direct {v0, v12, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    goto/16 :goto_d

    :cond_6e
    const/16 v5, 0x17

    if-lt v1, v5, :cond_4a

    if-ge v1, v3, :cond_4a

    const/4 v5, 0x4

    .line 1025
    invoke-direct {v0, v5, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->namekiahEidName(ILjava/lang/String;)V

    :goto_13
    const/4 v3, 0x0

    :goto_14
    const/4 v10, 0x0

    :goto_15
    if-ne v2, v5, :cond_70

    const/16 v5, 0xa

    if-ne v1, v5, :cond_6f

    .line 1034
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6f

    .line 1038
    const-string v1, "barmoon_gotas_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 1041
    const-string v1, "read barmon eid 7\'otas 10 tobak"

    return-object v1

    :cond_6f
    const/4 v5, 0x4

    :cond_70
    if-ne v2, v5, :cond_72

    const/16 v5, 0x9

    if-ne v1, v5, :cond_71

    .line 1045
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_71

    .line 1050
    const-string v1, "barmoon_gotas_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 1051
    const-string v1, "read barmon eid 7\'otas 10 toba"

    return-object v1

    :cond_71
    const/4 v5, 0x4

    :cond_72
    if-ne v2, v5, :cond_74

    const/16 v5, 0xa

    if-ne v1, v5, :cond_73

    .line 1052
    const-string v5, "Sat"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_73

    .line 1057
    const-string v1, "barmoon_gotas_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 1058
    const-string v1, "read barmon eid 7\'otas 10 toba"

    return-object v1

    :cond_73
    const/4 v5, 0x4

    :cond_74
    if-ne v2, v5, :cond_76

    const/16 v5, 0x8

    if-ne v1, v5, :cond_75

    .line 1062
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_75

    .line 1067
    const-string v1, "barmoon_gotas_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 1068
    const-string v1, "read barmon eid 7\'otas 10 toba"

    return-object v1

    :cond_75
    const/4 v5, 0x4

    :cond_76
    if-ne v2, v5, :cond_78

    const/16 v5, 0x9

    if-ne v1, v5, :cond_77

    .line 1069
    const-string v5, "Sat"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_77

    .line 1074
    const-string v1, "barmoon_gotas_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 1075
    const-string v1, "read barmon eid 7\'otas 10 toba"

    return-object v1

    :cond_77
    const/4 v5, 0x4

    :cond_78
    if-ne v2, v5, :cond_79

    const/16 v5, 0xa

    if-ne v1, v5, :cond_79

    .line 1076
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_79

    .line 1082
    const-string v1, "barmoon_gotas_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 1083
    const-string v1, "read barmon eid 7\'otas 10 toba"

    return-object v1

    :cond_79
    const/16 v5, 0x10

    if-nez v2, :cond_7a

    if-gt v1, v5, :cond_7a

    .line 1089
    const-string v1, "nayrooz_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    return-object v13

    :cond_7a
    if-nez v2, :cond_7b

    if-le v1, v5, :cond_7b

    const/16 v5, 0x14

    if-ge v1, v5, :cond_7b

    .line 1097
    const-string v1, "elSaleb_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    return-object v13

    .line 1103
    :cond_7b
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a5

    const/4 v11, 0x6

    const/4 v5, 0x4

    if-ne v1, v11, :cond_7c

    if-ne v2, v5, :cond_7c

    .line 1113
    const-string v1, "eid_7etan_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 1114
    const-string v1, "read 7\'tan"

    return-object v1

    :cond_7c
    const/16 v8, 0xb

    if-ne v1, v8, :cond_7d

    if-ne v2, v5, :cond_7d

    .line 1121
    const-string v1, "eid_gotas_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 1124
    const-string v1, "read 3id gohats"

    return-object v1

    :cond_7d
    const/16 v8, 0xd

    if-ne v1, v8, :cond_7e

    if-ne v2, v5, :cond_7e

    .line 1130
    const-string v1, "ors_kana_elgalel_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    return-object v13

    :cond_7e
    const/16 v5, 0xd

    if-ne v1, v5, :cond_80

    const/16 v8, 0xb

    if-ne v2, v8, :cond_80

    .line 1137
    const-string/jumbo v5, "tagali_"

    invoke-direct {v0, v5, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    :cond_7f
    const/16 v12, 0x1d

    goto :goto_16

    :cond_80
    const/16 v5, 0x8

    if-ne v1, v5, :cond_81

    const/4 v8, 0x5

    if-ne v2, v8, :cond_81

    .line 1143
    const-string v1, "jesus_hakal_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 1144
    invoke-direct {v0, v5, v8}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingAyam(II)V

    .line 1145
    const-string v1, "read 3id"

    return-object v1

    :cond_81
    const/16 v5, 0xa

    const/4 v11, 0x6

    if-ne v1, v5, :cond_82

    if-ne v2, v11, :cond_82

    .line 1150
    const-string v1, "elSaleb_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 1151
    const-string v1, "read 3id "

    return-object v1

    :cond_82
    const/16 v12, 0x1d

    if-ne v1, v12, :cond_83

    if-ne v2, v11, :cond_83

    const/16 v15, 0x1c

    .line 1156
    invoke-direct {v0, v15, v11}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingAyam(II)V

    .line 1158
    const-string v1, "eid_beshara_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 1159
    const-string v1, "read 3id "

    return-object v1

    :cond_83
    const/16 v5, 0x18

    if-ne v1, v5, :cond_84

    const/16 v8, 0x8

    if-ne v2, v8, :cond_84

    .line 1165
    const-string v1, "jesus_inside_egypt_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 1166
    invoke-direct {v0, v5, v8}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingAyam(II)V

    .line 1167
    const-string v1, "read 3id "

    return-object v1

    :cond_84
    const/16 v5, 0x11

    if-ne v1, v5, :cond_7f

    if-nez v2, :cond_7f

    .line 1172
    const-string v1, "elSaleb_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 1173
    const-string v1, "read 3id "

    return-object v1

    :goto_16
    if-ne v1, v12, :cond_85

    const/4 v11, 0x6

    if-ne v2, v11, :cond_85

    .line 1186
    const-string v5, "eid_beshara_"

    invoke-direct {v0, v5, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 1189
    :cond_85
    iget-object v5, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    const-string v8, "sanwy_sun"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_87

    if-eqz v14, :cond_86

    if-eqz v4, :cond_86

    .line 1194
    const-string v5, "sanwy_sun_1"

    iput-object v5, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_17

    .line 1197
    :cond_86
    const-string v5, "sanwy_sun_2"

    iput-object v5, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    :cond_87
    :goto_17
    const/16 v12, 0x1d

    if-ne v1, v12, :cond_8a

    .line 1200
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_89

    if-eqz v14, :cond_88

    if-eqz v4, :cond_88

    .line 1205
    const-string v4, "29_sun_1"

    iput-object v4, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_18

    .line 1208
    :cond_88
    const-string v4, "29_sun_2"

    iput-object v4, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_18

    :cond_89
    const/16 v12, 0x1d

    :cond_8a
    if-ne v1, v12, :cond_8b

    .line 1210
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8b

    .line 1212
    const-string v4, "29_"

    invoke-direct {v0, v4, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    :cond_8b
    :goto_18
    if-eqz v3, :cond_96

    const/16 v3, 0x1e

    const/4 v11, 0x2

    if-ne v1, v3, :cond_8c

    const/4 v3, 0x3

    if-ne v2, v11, :cond_8d

    const/4 v12, 0x1

    .line 1252
    invoke-direct {v0, v12, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_8c
    const/4 v3, 0x3

    :cond_8d
    if-ne v1, v9, :cond_8e

    if-ne v2, v3, :cond_8e

    .line 1256
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_8e
    const/16 v4, 0xe

    if-ne v1, v4, :cond_8f

    if-ne v2, v3, :cond_8f

    .line 1260
    invoke-direct {v0, v3, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_8f
    const/16 v4, 0x15

    if-ne v1, v4, :cond_90

    if-ne v2, v3, :cond_90

    const/4 v5, 0x4

    .line 1264
    invoke-direct {v0, v5, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_90
    if-nez v2, :cond_92

    const/4 v11, 0x1

    if-ne v1, v11, :cond_91

    .line 1268
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_91

    const/4 v3, 0x0

    .line 1270
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingAyam(II)V

    return-object v13

    :cond_91
    const/4 v3, 0x0

    goto :goto_19

    :cond_92
    const/4 v3, 0x0

    const/4 v11, 0x1

    :goto_19
    if-nez v2, :cond_93

    const/16 v9, 0x8

    if-ne v1, v9, :cond_93

    .line 1273
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_93

    .line 1275
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_93
    if-nez v2, :cond_94

    const/16 v4, 0xf

    if-ne v1, v4, :cond_94

    .line 1278
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_94

    const/4 v11, 0x2

    .line 1280
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_94
    if-nez v2, :cond_95

    const/16 v4, 0x16

    if-ne v1, v4, :cond_95

    .line 1283
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_95

    const/4 v12, 0x3

    .line 1285
    invoke-direct {v0, v12, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_95
    if-nez v2, :cond_a5

    const/16 v12, 0x1d

    if-ne v1, v12, :cond_a6

    .line 1288
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a6

    .line 1290
    const-string v1, "sanwy_sun_2"

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    const/4 v5, 0x4

    .line 1291
    invoke-direct {v0, v5, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_96
    const/16 v12, 0x1d

    if-eqz v10, :cond_a0

    const/4 v11, 0x2

    const/4 v3, 0x3

    if-ne v1, v12, :cond_97

    if-ne v2, v11, :cond_97

    const/4 v12, 0x1

    .line 1307
    invoke-direct {v0, v12, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_97
    const/4 v9, 0x6

    if-ne v1, v9, :cond_98

    if-ne v2, v3, :cond_98

    .line 1311
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_98
    const/16 v4, 0xd

    if-ne v1, v4, :cond_99

    if-ne v2, v3, :cond_99

    .line 1315
    invoke-direct {v0, v3, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_99
    const/16 v4, 0x14

    if-ne v1, v4, :cond_9a

    if-ne v2, v3, :cond_9a

    const/4 v5, 0x4

    .line 1319
    invoke-direct {v0, v5, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_9a
    if-nez v2, :cond_9c

    const/4 v11, 0x1

    if-ne v1, v11, :cond_9b

    .line 1323
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9b

    const/4 v3, 0x0

    .line 1325
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingAyam(II)V

    return-object v13

    :cond_9b
    const/4 v3, 0x0

    goto :goto_1a

    :cond_9c
    const/4 v3, 0x0

    const/4 v11, 0x1

    :goto_1a
    if-nez v2, :cond_9d

    const/16 v9, 0x8

    if-ne v1, v9, :cond_9d

    .line 1328
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9d

    .line 1330
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_9d
    if-nez v2, :cond_9e

    const/16 v4, 0xf

    if-ne v1, v4, :cond_9e

    .line 1333
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9e

    const/4 v11, 0x2

    .line 1335
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_9e
    if-nez v2, :cond_9f

    const/16 v4, 0x16

    if-ne v1, v4, :cond_9f

    .line 1338
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9f

    const/4 v12, 0x3

    .line 1340
    invoke-direct {v0, v12, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_9f
    if-nez v2, :cond_a5

    const/16 v12, 0x1d

    if-ne v1, v12, :cond_a6

    .line 1343
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a5

    .line 1345
    const-string v1, "sanwy_sun_2"

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    const/4 v5, 0x4

    .line 1346
    invoke-direct {v0, v5, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_a0
    const/4 v3, 0x0

    const/4 v11, 0x1

    if-nez v2, :cond_a1

    if-ne v1, v11, :cond_a1

    .line 1362
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a1

    .line 1364
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingAyam(II)V

    return-object v13

    :cond_a1
    if-nez v2, :cond_a2

    const/16 v9, 0x8

    if-ne v1, v9, :cond_a2

    .line 1367
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a2

    .line 1369
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_a2
    if-nez v2, :cond_a3

    const/16 v4, 0xf

    if-ne v1, v4, :cond_a3

    .line 1372
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a3

    const/4 v11, 0x2

    .line 1374
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_a3
    if-nez v2, :cond_a4

    const/16 v4, 0x16

    if-ne v1, v4, :cond_a4

    .line 1377
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a4

    const/4 v12, 0x3

    .line 1379
    invoke-direct {v0, v12, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_a4
    if-nez v2, :cond_a5

    const/16 v12, 0x1d

    if-ne v1, v12, :cond_a6

    .line 1382
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a6

    .line 1384
    const-string v1, "sanwy_sun_2"

    iput-object v1, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    const/4 v5, 0x4

    .line 1385
    invoke-direct {v0, v5, v3}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingA7ad(II)V

    return-object v13

    :cond_a5
    const/16 v12, 0x1d

    :cond_a6
    if-ne v1, v12, :cond_a7

    const/4 v12, 0x3

    if-ne v2, v12, :cond_a8

    .line 1400
    const-string v3, "eid_melad_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 1402
    invoke-direct/range {p0 .. p2}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingAyam(II)V

    .line 1403
    const-string v1, "read from katamars ayam"

    return-object v1

    :cond_a7
    const/4 v12, 0x3

    :cond_a8
    const/16 v15, 0x1c

    if-ne v1, v15, :cond_aa

    if-ne v2, v12, :cond_aa

    :cond_a9
    :goto_1b
    const/16 v12, 0x1d

    goto/16 :goto_1c

    :cond_aa
    const/16 v3, 0x1e

    if-ne v1, v3, :cond_ab

    if-ne v2, v12, :cond_ab

    .line 1413
    const-string v3, "eid_melad_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_1b

    :cond_ab
    const/4 v9, 0x6

    const/4 v5, 0x4

    if-ge v1, v9, :cond_ac

    if-ne v2, v5, :cond_ac

    .line 1418
    const-string v3, "eid_melad_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_1b

    :cond_ac
    if-ne v1, v9, :cond_ad

    if-ne v2, v5, :cond_ad

    .line 1423
    const-string v3, "eid_7etan_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_1b

    :cond_ad
    const/16 v8, 0xb

    if-ne v1, v8, :cond_ae

    if-ne v2, v5, :cond_ae

    .line 1428
    const-string v3, "eid_gotas_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_1b

    :cond_ae
    const/16 v3, 0xc

    if-ne v1, v3, :cond_af

    if-ne v2, v5, :cond_af

    .line 1435
    const-string v3, "eid_gotas_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_1b

    :cond_af
    const/16 v3, 0xa

    if-ne v1, v3, :cond_b0

    if-ne v2, v5, :cond_b0

    .line 1442
    const-string v3, "barmoon_gotas_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_1b

    :cond_b0
    const/16 v3, 0xd

    if-ne v1, v3, :cond_b1

    if-ne v2, v5, :cond_b1

    .line 1448
    const-string v3, "ors_kana_elgalel_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto :goto_1b

    :cond_b1
    const/16 v3, 0x15

    if-ne v1, v3, :cond_b2

    if-ne v2, v5, :cond_b2

    goto :goto_1b

    :cond_b2
    const/16 v9, 0x8

    if-ne v1, v9, :cond_b3

    const/4 v8, 0x5

    if-ne v2, v8, :cond_b3

    .line 1459
    const-string v3, "jesus_hakal_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto/16 :goto_1b

    :cond_b3
    const/16 v5, 0xa

    const/4 v9, 0x6

    if-ne v1, v5, :cond_b4

    if-ne v2, v9, :cond_b4

    .line 1463
    const-string v3, "elSaleb_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto/16 :goto_1b

    :cond_b4
    const/16 v12, 0x1d

    if-ne v1, v12, :cond_b5

    if-ne v2, v9, :cond_b5

    .line 1473
    const-string v3, "eid_beshara_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto/16 :goto_1b

    :cond_b5
    const/16 v5, 0x18

    if-ne v1, v5, :cond_b6

    const/16 v9, 0x8

    if-ne v2, v9, :cond_b6

    goto/16 :goto_1b

    :cond_b6
    const/4 v11, 0x1

    const/16 v8, 0xb

    if-ne v1, v11, :cond_b7

    if-ne v2, v8, :cond_b7

    goto/16 :goto_1b

    :cond_b7
    const/16 v3, 0xd

    if-ne v1, v3, :cond_b8

    if-ne v2, v8, :cond_b8

    .line 1486
    const-string/jumbo v3, "tagali_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto/16 :goto_1b

    :cond_b8
    const/16 v5, 0x10

    if-ne v1, v5, :cond_b9

    if-ne v2, v8, :cond_b9

    goto/16 :goto_1b

    :cond_b9
    const/4 v11, 0x1

    if-ne v1, v11, :cond_ba

    if-nez v2, :cond_ba

    goto/16 :goto_1b

    :cond_ba
    const/16 v3, 0x11

    if-ne v1, v3, :cond_bb

    if-nez v2, :cond_bb

    .line 1498
    const-string v3, "elSaleb_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    goto/16 :goto_1b

    :cond_bb
    const/16 v5, 0x10

    const/4 v11, 0x2

    if-ne v1, v5, :cond_a9

    if-ne v2, v11, :cond_a9

    goto/16 :goto_1b

    :goto_1c
    if-ne v1, v12, :cond_bc

    .line 1536
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_bc

    .line 1538
    const-string v3, "29_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 1570
    :cond_bc
    invoke-direct/range {p0 .. p2}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->loadingAyam(II)V

    .line 1571
    const-string v1, "read from katamars ayam"

    return-object v1

    :cond_bd
    :goto_1d
    const/4 v10, 0x5

    if-ne v2, v10, :cond_be

    const/16 v9, 0x8

    if-ne v1, v9, :cond_be

    .line 208
    const-string v1, "read d7\'ol jesus el hykal from ayam katamars"

    return-object v1

    :cond_be
    const/4 v9, 0x6

    .line 212
    invoke-virtual {v8, v9}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v3, v9}, Ljava/util/Calendar;->get(I)I

    move-result v2

    sub-int/2addr v1, v2

    const/16 v16, 0x1

    add-int/lit8 v1, v1, 0x1

    .line 232
    const-string/jumbo v2, "soom_Younah_"

    invoke-direct {v0, v2, v6}, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    .line 233
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "read yunan we are in day="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public getOrthodoxEaster(I)Ljava/util/Calendar;
    .locals 6

    .line 116
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 118
    rem-int/lit8 v1, p1, 0x4

    .line 119
    rem-int/lit8 v2, p1, 0x7

    .line 120
    rem-int/lit8 v3, p1, 0x13

    mul-int/lit8 v3, v3, 0x13

    add-int/lit8 v3, v3, 0xf

    .line 121
    rem-int/lit8 v3, v3, 0x1e

    const/4 v4, 0x2

    mul-int/2addr v1, v4

    const/4 v5, 0x4

    mul-int/2addr v2, v5

    add-int/2addr v1, v2

    mul-int/lit8 v2, v3, 0x6

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x6

    .line 122
    rem-int/lit8 v1, v1, 0x7

    add-int/2addr v1, v3

    add-int/lit8 v2, v1, 0xd

    const/16 v3, 0x27

    if-le v2, v3, :cond_0

    add-int/lit8 v1, v1, -0x1a

    .line 127
    invoke-virtual {v0, p1, v5, v1}, Ljava/util/Calendar;->set(III)V

    return-object v0

    :cond_0
    const/16 v3, 0x9

    if-le v2, v3, :cond_1

    add-int/2addr v1, v5

    const/4 v2, 0x3

    .line 130
    invoke-virtual {v0, p1, v2, v1}, Ljava/util/Calendar;->set(III)V

    return-object v0

    :cond_1
    add-int/lit8 v1, v1, 0x23

    .line 133
    invoke-virtual {v0, p1, v4, v1}, Ljava/util/Calendar;->set(III)V

    return-object v0
.end method
