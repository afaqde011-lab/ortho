.class public Lcom/app/orsozoxi/BakeAshyarReaders;
.super Ljava/lang/Object;
.source "BakeAshyarReaders.java"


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

    .line 27
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-string v8, ""

    iput-object v8, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    const/4 v1, 0x0

    .line 24
    iput-boolean v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->after5:Z

    .line 25
    iput-object v8, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->realDayName:Ljava/lang/String;

    .line 29
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->legendList:Ljava/util/List;

    move-object/from16 v1, p1

    .line 30
    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->activity:Landroid/app/Activity;

    .line 32
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->levelsMap:Ljava/util/HashMap;

    .line 33
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->levels:Ljava/util/ArrayList;

    .line 35
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v9

    const/16 v10, 0xb

    .line 36
    invoke-virtual {v9, v10}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v9, v10, v1}, Ljava/util/Calendar;->set(II)V

    .line 37
    new-instance v1, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v1}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    const/4 v11, 0x5

    .line 41
    invoke-virtual {v1, v11}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v2

    const/4 v12, 0x2

    move v3, v2

    invoke-virtual {v1, v12}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v2

    const/4 v13, 0x1

    invoke-virtual {v1, v13}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    .line 42
    invoke-virtual {v9, v11}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v9, v12}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v9, v13}, Ljava/util/Calendar;->get(I)I

    move-result v6

    const/4 v14, 0x7

    invoke-virtual {v9, v14}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-direct {v0, v7}, Lcom/app/orsozoxi/BakeAshyarReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v7

    move v15, v3

    move v3, v1

    move v1, v15

    .line 41
    invoke-virtual/range {v0 .. v7}, Lcom/app/orsozoxi/BakeAshyarReaders;->calculateEvents(IIIIIILjava/lang/String;)Ljava/lang/String;

    .line 44
    invoke-virtual {v9, v14}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/BakeAshyarReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->realDayName:Ljava/lang/String;

    if-eqz p2, :cond_0

    .line 45
    invoke-virtual {v9, v10}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/16 v2, 0x11

    if-lt v1, v2, :cond_0

    .line 47
    iput-boolean v13, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->after5:Z

    .line 50
    iput-object v8, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 52
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->legendList:Ljava/util/List;

    .line 53
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->levelsMap:Ljava/util/HashMap;

    .line 54
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->levels:Ljava/util/ArrayList;

    .line 56
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 57
    invoke-virtual {v9, v10}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, v10, v2}, Ljava/util/Calendar;->set(II)V

    .line 58
    new-instance v2, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v2}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    const/4 v3, 0x6

    .line 61
    invoke-virtual {v1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    add-int/2addr v4, v13

    .line 60
    invoke-virtual {v1, v3, v4}, Ljava/util/Calendar;->set(II)V

    .line 64
    invoke-virtual {v2, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    add-int/2addr v4, v13

    .line 63
    invoke-virtual {v2, v3, v4}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 66
    invoke-virtual {v2, v11}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v3

    invoke-virtual {v2, v12}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    invoke-virtual {v2, v13}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v2

    .line 67
    invoke-virtual {v1, v11}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v1, v12}, Ljava/util/Calendar;->get(I)I

    move-result v6

    invoke-virtual {v1, v13}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual {v1, v14}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/BakeAshyarReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v1

    move v15, v7

    move-object v7, v1

    move v1, v3

    move v3, v2

    move v2, v4

    move v4, v5

    move v5, v6

    move v6, v15

    .line 66
    invoke-virtual/range {v0 .. v7}, Lcom/app/orsozoxi/BakeAshyarReaders;->calculateEvents(IIIIIILjava/lang/String;)Ljava/lang/String;

    :cond_0
    return-void
.end method

.method private dayOfWeek(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 77
    const-string p1, "Sun"

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 81
    const-string p1, "Mon"

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 85
    const-string p1, "Tue"

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 89
    const-string p1, "Wed"

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    .line 93
    const-string p1, "Thu"

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    .line 97
    const-string p1, "Fri"

    return-object p1

    .line 101
    :cond_5
    const-string p1, "Sat"

    return-object p1
.end method

.method private eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1707
    const-string v0, "Sat"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1709
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "sat"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1711
    :cond_0
    const-string v0, "Sun"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1713
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "sun"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1715
    :cond_1
    const-string v0, "Mon"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1717
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "mon"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1719
    :cond_2
    const-string v0, "Tue"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1721
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "tue"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1723
    :cond_3
    const-string v0, "Wed"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1725
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "wed"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1727
    :cond_4
    const-string v0, "Thu"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1729
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "thu"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1731
    :cond_5
    const-string v0, "Fri"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 1733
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

    .line 1654
    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p1

    sub-long/2addr v0, p1

    const-wide/32 p1, 0x5265c00

    .line 1656
    div-long/2addr v0, p1

    .line 1658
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
    .locals 2

    .line 1675
    const-string v0, "Sat"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "kiak_"

    if-eqz v0, :cond_0

    .line 1677
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "_sat"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-void

    .line 1679
    :cond_0
    const-string v0, "Sun"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1681
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "_sun"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-void

    .line 1683
    :cond_1
    const-string v0, "Mon"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1685
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "_mon"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-void

    .line 1687
    :cond_2
    const-string v0, "Tue"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1689
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "_tue"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-void

    .line 1691
    :cond_3
    const-string v0, "Wed"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1693
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "_wed"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-void

    .line 1695
    :cond_4
    const-string v0, "Thu"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1697
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "_thus"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-void

    .line 1699
    :cond_5
    const-string v0, "Fri"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 1701
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "_fri"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    :cond_6
    return-void
.end method


# virtual methods
.method public calculateEvents(IIIIIILjava/lang/String;)Ljava/lang/String;
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move-object/from16 v6, p7

    .line 136
    const-string v7, "Sun"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 138
    const-string v8, "sanwy_sun_1"

    iput-object v8, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_0

    .line 141
    :cond_0
    const-string v8, "sanwy_"

    invoke-direct {v0, v8, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 146
    :goto_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v8

    const/4 v9, 0x1

    .line 147
    invoke-virtual {v8, v9, v5}, Ljava/util/Calendar;->set(II)V

    const/4 v10, 0x2

    .line 148
    invoke-virtual {v8, v10, v4}, Ljava/util/Calendar;->set(II)V

    const/4 v11, 0x5

    .line 149
    invoke-virtual {v8, v11, v3}, Ljava/util/Calendar;->set(II)V

    .line 151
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

    .line 152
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

    .line 154
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/BakeAshyarReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v12

    .line 157
    invoke-virtual {v12, v11}, Ljava/util/Calendar;->get(I)I

    move-result v13

    .line 158
    invoke-virtual {v12, v10}, Ljava/util/Calendar;->get(I)I

    move-result v14

    .line 159
    invoke-virtual {v12, v9}, Ljava/util/Calendar;->get(I)I

    move-result v12

    if-ne v5, v12, :cond_1

    if-ne v4, v14, :cond_1

    if-ne v3, v13, :cond_1

    .line 164
    const-string v1, "kyama_sun"

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 167
    const-string v1, "read eid kyama"

    return-object v1

    .line 172
    :cond_1
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/BakeAshyarReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v3

    const/4 v4, 0x6

    .line 174
    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v12

    add-int/lit8 v12, v12, -0x45

    .line 173
    invoke-virtual {v3, v4, v12}, Ljava/util/Calendar;->set(II)V

    .line 178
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

    .line 181
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/BakeAshyarReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v12

    .line 183
    invoke-virtual {v12, v4}, Ljava/util/Calendar;->get(I)I

    move-result v14

    add-int/lit8 v14, v14, -0x42

    .line 182
    invoke-virtual {v12, v4, v14}, Ljava/util/Calendar;->set(II)V

    .line 187
    invoke-direct {v0, v8, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v14

    const/4 v15, -0x1

    if-eqz v14, :cond_2

    .line 188
    invoke-virtual {v8, v3}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v14

    if-ne v14, v9, :cond_3

    .line 190
    :cond_2
    invoke-virtual {v8, v12}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v14

    if-eq v14, v15, :cond_c0

    .line 192
    :cond_3
    invoke-virtual {v8, v12}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v12

    if-nez v12, :cond_4

    goto/16 :goto_1c

    .line 229
    :cond_4
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/BakeAshyarReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v3

    .line 231
    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v12

    add-int/lit8 v12, v12, -0x39

    .line 230
    invoke-virtual {v3, v4, v12}, Ljava/util/Calendar;->set(II)V

    .line 235
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/BakeAshyarReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v12

    .line 237
    invoke-virtual {v12, v4}, Ljava/util/Calendar;->get(I)I

    move-result v14

    add-int/lit8 v14, v14, -0x9

    .line 236
    invoke-virtual {v12, v4, v14}, Ljava/util/Calendar;->set(II)V

    .line 245
    invoke-static/range {p3 .. p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    const/4 v11, 0x4

    invoke-virtual {v14, v10, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    .line 246
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    rem-int/2addr v14, v11

    const/16 v10, 0x1c

    const/16 v9, 0x1d

    const/4 v11, 0x3

    if-nez v14, :cond_6

    if-ne v2, v11, :cond_5

    if-gt v1, v10, :cond_8

    :cond_5
    if-le v2, v11, :cond_9

    goto :goto_1

    :cond_6
    if-ne v2, v11, :cond_7

    if-gt v1, v9, :cond_8

    :cond_7
    if-le v2, v11, :cond_9

    :cond_8
    :goto_1
    const/4 v14, 0x1

    goto :goto_2

    :cond_9
    const/4 v14, 0x0

    .line 261
    :goto_2
    invoke-virtual {v8, v3}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v4

    if-ne v4, v15, :cond_a

    .line 262
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/BakeAshyarReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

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
    if-ne v1, v9, :cond_b

    const/4 v10, 0x6

    if-ne v2, v10, :cond_b

    .line 282
    const-string v10, "eid_beshara_"

    invoke-direct {v0, v10, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 285
    :cond_b
    iget-object v10, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    const-string v11, "sanwy_sun"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_d

    if-eqz v14, :cond_c

    if-eqz v4, :cond_c

    .line 290
    const-string v10, "sanwy_sun_1"

    iput-object v10, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_4

    .line 293
    :cond_c
    const-string v10, "sanwy_sun_2"

    iput-object v10, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    :cond_d
    :goto_4
    const/4 v10, 0x4

    if-eq v2, v10, :cond_10

    const/4 v10, 0x5

    if-eq v2, v10, :cond_10

    if-ne v1, v9, :cond_f

    .line 298
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_f

    if-eqz v14, :cond_e

    if-eqz v4, :cond_e

    .line 301
    const-string v10, "29_sun_1"

    iput-object v10, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_5

    .line 303
    :cond_e
    const-string v10, "29_sun_2"

    iput-object v10, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_5

    :cond_f
    if-ne v1, v9, :cond_10

    .line 304
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_10

    .line 305
    const-string v10, "29_"

    invoke-direct {v0, v10, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 311
    :cond_10
    :goto_5
    invoke-direct {v0, v8, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v10

    if-eqz v10, :cond_11

    .line 312
    invoke-virtual {v8, v3}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v10

    const/4 v11, 0x1

    if-ne v10, v11, :cond_1f

    goto :goto_6

    :cond_11
    const/4 v11, 0x1

    .line 313
    :goto_6
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/BakeAshyarReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v10

    if-ne v10, v15, :cond_1f

    const/4 v10, 0x6

    .line 315
    invoke-virtual {v8, v10}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v3, v10}, Ljava/util/Calendar;->get(I)I

    move-result v3

    sub-int/2addr v4, v3

    add-int/2addr v4, v11

    const/16 v3, 0x31

    if-ge v4, v3, :cond_12

    if-ne v1, v9, :cond_12

    if-ne v2, v10, :cond_12

    .line 318
    invoke-virtual {v8, v12}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v3

    if-ne v3, v15, :cond_12

    .line 322
    const-string v1, "eid_beshara_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 324
    const-string v1, "read eid el beshara from katamars el ayam"

    return-object v1

    :cond_12
    const/16 v3, 0x31

    if-ge v4, v3, :cond_13

    const/16 v3, 0xa

    if-ne v1, v3, :cond_13

    const/4 v10, 0x6

    if-ne v2, v10, :cond_13

    .line 329
    const-string v1, "elSaleb_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 331
    const-string v1, "read eid el saleb"

    return-object v1

    :cond_13
    const/4 v11, 0x1

    if-ne v4, v11, :cond_14

    goto/16 :goto_8

    :cond_14
    const/4 v3, 0x2

    if-ne v4, v3, :cond_15

    const/4 v10, 0x5

    if-ne v2, v10, :cond_1e

    const/16 v2, 0x8

    if-ne v1, v2, :cond_1e

    .line 347
    const-string v1, "jesus_hakal_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 350
    const-string v1, "read d7\'ol jesus el hykal from ayam katamars"

    return-object v1

    :cond_15
    const/4 v1, 0x3

    if-ne v4, v1, :cond_16

    .line 360
    const-string/jumbo v1, "soom_mon_refaa"

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_8

    :cond_16
    const/16 v1, 0x9

    if-eq v4, v1, :cond_1d

    const/16 v1, 0x10

    if-eq v4, v1, :cond_1d

    const/16 v1, 0x17

    if-eq v4, v1, :cond_1d

    const/16 v1, 0x1e

    if-eq v4, v1, :cond_1d

    const/16 v1, 0x25

    if-eq v4, v1, :cond_1d

    const/16 v1, 0x2c

    if-ne v4, v1, :cond_17

    goto :goto_7

    :cond_17
    const/16 v1, 0x31

    if-ne v4, v1, :cond_18

    .line 403
    const-string v1, "Soom_Friday_khetam"

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_8

    :cond_18
    const/16 v1, 0x32

    if-ne v4, v1, :cond_19

    .line 407
    const-string v1, "Sabt_azzr"

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_8

    :cond_19
    const/16 v1, 0x33

    if-ne v4, v1, :cond_1a

    .line 415
    const-string v1, "a7d_shaaneen"

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_8

    :cond_1a
    const/16 v1, 0x37

    if-ne v4, v1, :cond_1b

    .line 449
    const-string/jumbo v1, "thurs ahd"

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_8

    :cond_1b
    const/16 v1, 0x39

    if-ne v4, v1, :cond_1c

    .line 458
    const-string v1, "sat nour"

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 459
    const-string v2, "Orso"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8

    .line 465
    :cond_1c
    const-string/jumbo v1, "soom_kber_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_8

    .line 365
    :cond_1d
    :goto_7
    const-string/jumbo v1, "soom_kber_week1_sun"

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 469
    :cond_1e
    :goto_8
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "read soom kyama we are in day="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 475
    :cond_1f
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/BakeAshyarReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v3

    const/4 v10, 0x6

    .line 477
    invoke-virtual {v3, v10}, Ljava/util/Calendar;->get(I)I

    move-result v11

    const/16 v16, 0x1

    add-int/lit8 v11, v11, 0x1

    invoke-virtual {v3, v10, v11}, Ljava/util/Calendar;->set(II)V

    .line 485
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/BakeAshyarReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v11

    .line 487
    invoke-virtual {v11, v10}, Ljava/util/Calendar;->get(I)I

    move-result v12

    add-int/lit8 v12, v12, 0x31

    .line 486
    invoke-virtual {v11, v10, v12}, Ljava/util/Calendar;->set(II)V

    .line 491
    invoke-direct {v0, v8, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v10

    const-string v12, "Sat"

    if-eqz v10, :cond_20

    .line 492
    invoke-virtual {v8, v3}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v10

    const/4 v9, 0x1

    if-ne v10, v9, :cond_21

    .line 494
    :cond_20
    invoke-virtual {v8, v11}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v9

    if-eq v9, v15, :cond_22

    .line 495
    :cond_21
    invoke-direct {v0, v8, v11}, Lcom/app/orsozoxi/BakeAshyarReaders;->isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v9

    if-nez v9, :cond_2f

    :cond_22
    const/4 v10, 0x6

    .line 502
    invoke-virtual {v8, v10}, Ljava/util/Calendar;->get(I)I

    move-result v9

    invoke-virtual {v3, v10}, Ljava/util/Calendar;->get(I)I

    move-result v11

    sub-int/2addr v9, v11

    const/4 v10, 0x2

    add-int/2addr v9, v10

    if-ne v9, v10, :cond_23

    .line 509
    const-string/jumbo v10, "sham_nessim"

    iput-object v10, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_a

    :cond_23
    const/16 v10, 0x8

    if-ne v9, v10, :cond_24

    .line 513
    const-string/jumbo v10, "sun_toma"

    iput-object v10, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_a

    :cond_24
    const/16 v10, 0xf

    if-ne v9, v10, :cond_25

    .line 517
    const-string v10, "kyama_sun_2"

    iput-object v10, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_a

    :cond_25
    const/4 v10, 0x7

    if-eq v9, v10, :cond_2a

    const/16 v10, 0xe

    if-eq v9, v10, :cond_2a

    const/16 v10, 0x15

    if-eq v9, v10, :cond_2a

    const/16 v10, 0x1c

    if-eq v9, v10, :cond_2a

    const/16 v10, 0x23

    if-ne v9, v10, :cond_26

    goto :goto_9

    :cond_26
    const/16 v10, 0x28

    if-ne v9, v10, :cond_27

    .line 541
    const-string/jumbo v10, "soud"

    iput-object v10, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_a

    :cond_27
    const/16 v10, 0x32

    if-ne v9, v10, :cond_28

    .line 546
    const-string v10, "helol"

    iput-object v10, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_a

    :cond_28
    const/16 v10, 0x28

    if-le v9, v10, :cond_29

    .line 554
    const-string/jumbo v10, "soud_"

    invoke-direct {v0, v10, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_a

    .line 557
    :cond_29
    const-string v10, "kyama_mon"

    iput-object v10, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_a

    .line 521
    :cond_2a
    :goto_9
    const-string v10, "sats_50"

    iput-object v10, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    :goto_a
    const/16 v10, 0x33

    if-eq v9, v10, :cond_2f

    const/16 v3, 0x18

    if-ne v1, v3, :cond_2e

    const/16 v10, 0x8

    if-ne v2, v10, :cond_2e

    const/16 v1, 0x27

    if-le v9, v1, :cond_2c

    .line 585
    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 587
    const-string v1, "masr_50_sat_after 39"

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_b

    .line 591
    :cond_2b
    const-string v1, "masr_50_days_after 39"

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_b

    .line 596
    :cond_2c
    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 598
    const-string v1, "masr_50_sat"

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_b

    .line 602
    :cond_2d
    const-string v1, "masr_50_days"

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 608
    :cond_2e
    :goto_b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "read from katmars el kamaseen we are in day="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_2f
    const/16 v9, 0x18

    if-ne v1, v9, :cond_30

    const/16 v10, 0x8

    if-ne v2, v10, :cond_30

    .line 615
    iget-object v9, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v10, "soud"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_30

    iget-object v9, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    const-string v10, "helol"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_30

    .line 627
    const-string v1, "jesus_inside_egypt_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-object v13

    .line 636
    :cond_30
    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/BakeAshyarReaders;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v5

    const/4 v10, 0x6

    .line 638
    invoke-virtual {v5, v10}, Ljava/util/Calendar;->get(I)I

    move-result v9

    add-int/lit8 v9, v9, 0x63

    .line 637
    invoke-virtual {v5, v10, v9}, Ljava/util/Calendar;->set(II)V

    .line 641
    invoke-direct {v0, v8, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v9

    if-eqz v9, :cond_31

    .line 642
    invoke-virtual {v8, v3}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v3

    const/4 v11, 0x1

    if-ne v3, v11, :cond_32

    .line 644
    :cond_31
    invoke-virtual {v8, v5}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v3

    if-eq v3, v15, :cond_33

    .line 645
    :cond_32
    invoke-direct {v0, v8, v5}, Lcom/app/orsozoxi/BakeAshyarReaders;->isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v3

    if-nez v3, :cond_36

    :cond_33
    const/16 v3, 0xa

    if-lt v2, v3, :cond_35

    const/4 v10, 0x5

    if-ge v1, v10, :cond_34

    if-ne v2, v3, :cond_34

    goto :goto_c

    :cond_34
    if-ne v2, v3, :cond_36

    if-ne v1, v10, :cond_36

    .line 673
    const-string v3, "rosol_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_d

    .line 664
    :cond_35
    :goto_c
    const-string v3, "rosol_soom_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 685
    :cond_36
    :goto_d
    invoke-static/range {p3 .. p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    const/4 v10, 0x2

    invoke-virtual {v3, v10, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 686
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    rem-int/2addr v3, v5

    const-string v5, "Fri"

    const-string v8, "read barmon melad 28 kiahk"

    const-string v9, "barmoon_melad_"

    if-nez v3, :cond_40

    const/4 v3, 0x3

    if-ne v2, v3, :cond_40

    const/16 v3, 0x1b

    if-ne v1, v3, :cond_37

    .line 695
    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 697
    const-string v1, "read barmoon 28 kiahk instead of 27kiahk"

    return-object v1

    :cond_37
    const/16 v10, 0x1c

    if-eq v1, v10, :cond_3f

    const/16 v3, 0x1d

    if-ne v1, v3, :cond_38

    goto :goto_e

    :cond_38
    const/16 v3, 0x1b

    if-ne v1, v3, :cond_39

    .line 710
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_39

    .line 715
    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-object v8

    :cond_39
    const/16 v3, 0x1a

    if-ne v1, v3, :cond_3a

    .line 722
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 727
    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-object v8

    :cond_3a
    const/16 v3, 0x1b

    if-ne v1, v3, :cond_3b

    .line 731
    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3b

    .line 735
    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-object v8

    :cond_3b
    const/16 v3, 0x19

    if-ne v1, v3, :cond_3c

    .line 743
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 749
    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-object v8

    :cond_3c
    const/16 v3, 0x1a

    if-ne v1, v3, :cond_3d

    .line 752
    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3d

    .line 756
    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-object v8

    :cond_3d
    const/16 v3, 0x1b

    if-ne v1, v3, :cond_3e

    .line 760
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3e

    .line 765
    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-object v8

    :cond_3e
    const/16 v3, 0x1b

    goto :goto_f

    .line 702
    :cond_3f
    :goto_e
    const-string v1, "eid_melad_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 705
    const-string v1, "read 29 kiahk"

    return-object v1

    :cond_40
    const/16 v3, 0x1c

    :goto_f
    const/4 v10, 0x3

    if-ne v2, v10, :cond_41

    const/16 v10, 0x1c

    if-ne v1, v10, :cond_41

    .line 772
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_41

    .line 777
    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-object v8

    :cond_41
    const/16 v10, 0x1e

    if-ne v1, v10, :cond_42

    const/4 v10, 0x3

    if-ne v2, v10, :cond_43

    .line 784
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_43

    .line 787
    const-string v1, "eid_melad_after_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 788
    const-string v1, "read 30 kiahk"

    return-object v1

    :cond_42
    const/4 v10, 0x3

    :cond_43
    if-ne v2, v10, :cond_44

    const/16 v11, 0x1b

    if-ne v1, v11, :cond_44

    .line 792
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_44

    .line 798
    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-object v8

    :cond_44
    if-ne v2, v10, :cond_45

    const/16 v11, 0x1c

    if-ne v1, v11, :cond_45

    .line 800
    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_45

    .line 805
    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-object v8

    :cond_45
    if-ne v2, v10, :cond_47

    const/16 v10, 0x1d

    if-ne v1, v10, :cond_46

    .line 809
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_46

    .line 814
    const-string v1, "eid_melad_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 816
    const-string v1, "read melad 29 kiahk"

    return-object v1

    :cond_46
    const/4 v10, 0x3

    :cond_47
    if-ne v2, v10, :cond_48

    const/16 v11, 0x1a

    if-ne v1, v11, :cond_48

    .line 821
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_48

    .line 827
    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-object v8

    :cond_48
    if-ne v2, v10, :cond_49

    const/16 v11, 0x1b

    if-ne v1, v11, :cond_49

    .line 829
    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_49

    .line 833
    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-object v8

    :cond_49
    if-ne v2, v10, :cond_4a

    const/16 v10, 0x1c

    if-ne v1, v10, :cond_4a

    .line 836
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4a

    .line 841
    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-object v8

    :cond_4a
    const/4 v10, 0x2

    const/4 v11, 0x3

    if-eq v2, v10, :cond_4d

    if-ne v2, v11, :cond_4b

    goto :goto_10

    :cond_4b
    move/from16 v17, v4

    :cond_4c
    const/4 v3, 0x4

    goto/16 :goto_11

    .line 851
    :cond_4d
    :goto_10
    new-instance v15, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v15}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    move/from16 v17, v4

    const/4 v4, 0x1

    const/4 v8, 0x5

    .line 852
    invoke-virtual {v15, v8, v4}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 853
    invoke-virtual {v15, v10, v11}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    move/from16 v8, p3

    .line 854
    invoke-virtual {v15, v4, v8}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    const/4 v10, 0x7

    .line 858
    invoke-virtual {v15, v10}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v8

    invoke-direct {v0, v8}, Lcom/app/orsozoxi/BakeAshyarReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v8

    const-string v10, "Kiahk month"

    if-ne v8, v7, :cond_51

    if-ne v2, v11, :cond_51

    const/16 v8, 0x8

    if-lt v1, v4, :cond_4e

    if-ge v1, v8, :cond_4e

    .line 862
    invoke-direct {v0, v4, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_4e
    if-lt v1, v8, :cond_4f

    const/16 v4, 0xf

    if-ge v1, v4, :cond_4f

    const/4 v4, 0x2

    .line 868
    invoke-direct {v0, v4, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_4f
    const/16 v4, 0xf

    if-lt v1, v4, :cond_50

    const/16 v4, 0x16

    if-ge v1, v4, :cond_50

    const/4 v11, 0x3

    .line 874
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_50
    const/16 v4, 0x16

    if-lt v1, v4, :cond_4c

    if-ge v1, v3, :cond_4c

    const/4 v3, 0x4

    .line 880
    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_51
    const/4 v4, 0x7

    .line 884
    invoke-virtual {v15, v4}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v8

    invoke-direct {v0, v8}, Lcom/app/orsozoxi/BakeAshyarReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v4

    const-string v8, "Mon"

    if-ne v4, v8, :cond_57

    const/4 v4, 0x2

    if-ne v2, v4, :cond_52

    const/16 v4, 0x1e

    if-ne v1, v4, :cond_52

    const/4 v11, 0x1

    .line 892
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_52
    const/4 v11, 0x1

    const/4 v4, 0x3

    if-ne v2, v4, :cond_56

    const/4 v4, 0x7

    if-lt v1, v11, :cond_53

    if-ge v1, v4, :cond_53

    .line 901
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_53
    if-lt v1, v4, :cond_54

    const/16 v4, 0xe

    if-ge v1, v4, :cond_54

    const/4 v4, 0x2

    .line 907
    invoke-direct {v0, v4, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_54
    const/16 v4, 0xe

    if-lt v1, v4, :cond_55

    const/16 v4, 0x15

    if-ge v1, v4, :cond_55

    const/4 v11, 0x3

    .line 913
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_55
    const/16 v4, 0x15

    if-lt v1, v4, :cond_56

    if-ge v1, v3, :cond_56

    const/4 v3, 0x4

    .line 919
    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_56
    const/4 v3, 0x4

    const/4 v4, 0x1

    goto/16 :goto_12

    :cond_57
    const/4 v4, 0x7

    .line 925
    invoke-virtual {v15, v4}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v8

    invoke-direct {v0, v8}, Lcom/app/orsozoxi/BakeAshyarReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v4

    const-string v8, "Tue"

    if-ne v4, v8, :cond_5f

    const/4 v4, 0x2

    if-ne v2, v4, :cond_59

    const/16 v4, 0x1e

    if-ne v1, v4, :cond_58

    const/4 v11, 0x1

    .line 933
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_58
    const/16 v4, 0x1d

    const/4 v11, 0x1

    if-ne v1, v4, :cond_5a

    .line 940
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_59
    const/4 v11, 0x1

    :cond_5a
    const/4 v4, 0x3

    if-ne v2, v4, :cond_5e

    const/4 v4, 0x6

    if-lt v1, v11, :cond_5b

    if-ge v1, v4, :cond_5b

    .line 949
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_5b
    if-lt v1, v4, :cond_5c

    const/16 v4, 0xd

    if-ge v1, v4, :cond_5c

    const/4 v4, 0x2

    .line 955
    invoke-direct {v0, v4, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_5c
    const/16 v4, 0xd

    if-lt v1, v4, :cond_5d

    const/16 v4, 0x14

    if-ge v1, v4, :cond_5d

    const/4 v11, 0x3

    .line 961
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_5d
    const/16 v4, 0x14

    if-lt v1, v4, :cond_5e

    if-ge v1, v3, :cond_5e

    const/4 v3, 0x4

    .line 967
    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_5e
    const/4 v3, 0x4

    const/4 v4, 0x0

    const/4 v8, 0x1

    goto/16 :goto_13

    :cond_5f
    const/4 v4, 0x7

    .line 973
    invoke-virtual {v15, v4}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v8

    invoke-direct {v0, v8}, Lcom/app/orsozoxi/BakeAshyarReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v4

    const-string v8, "Wed"

    if-ne v4, v8, :cond_63

    const/4 v11, 0x3

    if-ne v2, v11, :cond_63

    const/4 v11, 0x1

    if-lt v1, v11, :cond_60

    const/16 v4, 0xc

    if-ge v1, v4, :cond_60

    .line 978
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_60
    const/16 v4, 0xc

    if-lt v1, v4, :cond_61

    const/16 v4, 0x13

    if-ge v1, v4, :cond_61

    const/4 v4, 0x2

    .line 984
    invoke-direct {v0, v4, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_61
    const/16 v4, 0x13

    if-lt v1, v4, :cond_62

    const/16 v4, 0x1a

    if-ge v1, v4, :cond_62

    const/4 v11, 0x3

    .line 990
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_62
    const/16 v4, 0x1a

    if-lt v1, v4, :cond_4c

    if-ge v1, v3, :cond_4c

    const/4 v3, 0x4

    .line 996
    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_63
    const/4 v4, 0x7

    .line 1000
    invoke-virtual {v15, v4}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v8

    invoke-direct {v0, v8}, Lcom/app/orsozoxi/BakeAshyarReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v4

    const-string v8, "Thu"

    if-ne v4, v8, :cond_67

    const/4 v11, 0x3

    if-ne v2, v11, :cond_67

    const/4 v11, 0x1

    const/16 v4, 0xb

    if-lt v1, v11, :cond_64

    if-ge v1, v4, :cond_64

    .line 1005
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_64
    if-lt v1, v4, :cond_65

    const/16 v4, 0x12

    if-ge v1, v4, :cond_65

    const/4 v4, 0x2

    .line 1011
    invoke-direct {v0, v4, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_65
    const/16 v4, 0x12

    if-lt v1, v4, :cond_66

    const/16 v4, 0x19

    if-ge v1, v4, :cond_66

    const/4 v11, 0x3

    .line 1017
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_66
    const/16 v4, 0x19

    if-lt v1, v4, :cond_4c

    if-ge v1, v3, :cond_4c

    const/4 v3, 0x4

    .line 1023
    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_67
    const/4 v4, 0x7

    .line 1027
    invoke-virtual {v15, v4}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v8

    invoke-direct {v0, v8}, Lcom/app/orsozoxi/BakeAshyarReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v4

    if-ne v4, v5, :cond_6b

    const/4 v11, 0x3

    if-ne v2, v11, :cond_6b

    const/4 v11, 0x1

    const/16 v4, 0xa

    if-lt v1, v11, :cond_68

    if-ge v1, v4, :cond_68

    .line 1032
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_68
    if-lt v1, v4, :cond_69

    const/16 v4, 0x11

    if-ge v1, v4, :cond_69

    const/4 v4, 0x2

    .line 1038
    invoke-direct {v0, v4, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_69
    const/16 v4, 0x11

    if-lt v1, v4, :cond_6a

    const/16 v4, 0x18

    if-ge v1, v4, :cond_6a

    const/4 v11, 0x3

    .line 1044
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_6a
    const/16 v4, 0x18

    if-lt v1, v4, :cond_4c

    if-ge v1, v3, :cond_4c

    const/4 v3, 0x4

    .line 1050
    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_6b
    const/4 v4, 0x7

    .line 1054
    invoke-virtual {v15, v4}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v8

    invoke-direct {v0, v8}, Lcom/app/orsozoxi/BakeAshyarReaders;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v4

    if-ne v4, v12, :cond_4c

    const/4 v11, 0x3

    if-ne v2, v11, :cond_4c

    const/4 v11, 0x1

    if-lt v1, v11, :cond_6c

    const/16 v4, 0x9

    if-ge v1, v4, :cond_6c

    .line 1059
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_6c
    const/16 v4, 0x9

    if-lt v1, v4, :cond_6d

    const/16 v4, 0x10

    if-ge v1, v4, :cond_6e

    const/4 v8, 0x2

    .line 1065
    invoke-direct {v0, v8, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_6d
    const/16 v4, 0x10

    :cond_6e
    if-lt v1, v4, :cond_6f

    const/16 v4, 0x17

    if-ge v1, v4, :cond_6f

    const/4 v11, 0x3

    .line 1071
    invoke-direct {v0, v11, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :cond_6f
    const/16 v4, 0x17

    if-lt v1, v4, :cond_4c

    if-ge v1, v3, :cond_4c

    const/4 v3, 0x4

    .line 1078
    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->namekiahEidName(ILjava/lang/String;)V

    return-object v10

    :goto_11
    const/4 v4, 0x0

    :goto_12
    const/4 v8, 0x0

    :goto_13
    if-ne v2, v3, :cond_71

    const/16 v3, 0xa

    if-ne v1, v3, :cond_70

    .line 1088
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_70

    .line 1092
    const-string v1, "barmoon_gotas_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1095
    const-string v1, "read barmon eid 7\'otas 10 tobak"

    return-object v1

    :cond_70
    const/4 v3, 0x4

    :cond_71
    if-ne v2, v3, :cond_73

    const/16 v3, 0x9

    if-ne v1, v3, :cond_72

    .line 1099
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_72

    .line 1104
    const-string v1, "barmoon_gotas_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1105
    const-string v1, "read barmon eid 7\'otas 10 toba"

    return-object v1

    :cond_72
    const/4 v3, 0x4

    :cond_73
    if-ne v2, v3, :cond_75

    const/16 v3, 0xa

    if-ne v1, v3, :cond_74

    .line 1106
    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_74

    .line 1111
    const-string v1, "barmoon_gotas_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1112
    const-string v1, "read barmon eid 7\'otas 10 toba"

    return-object v1

    :cond_74
    const/4 v3, 0x4

    :cond_75
    if-ne v2, v3, :cond_77

    const/16 v10, 0x8

    if-ne v1, v10, :cond_76

    .line 1116
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_76

    .line 1121
    const-string v1, "barmoon_gotas_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1122
    const-string v1, "read barmon eid 7\'otas 10 toba"

    return-object v1

    :cond_76
    const/4 v3, 0x4

    :cond_77
    if-ne v2, v3, :cond_79

    const/16 v3, 0x9

    if-ne v1, v3, :cond_78

    .line 1123
    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_78

    .line 1128
    const-string v1, "barmoon_gotas_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1129
    const-string v1, "read barmon eid 7\'otas 10 toba"

    return-object v1

    :cond_78
    const/4 v3, 0x4

    :cond_79
    if-ne v2, v3, :cond_7a

    const/16 v3, 0xa

    if-ne v1, v3, :cond_7a

    .line 1130
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7a

    .line 1136
    const-string v1, "barmoon_gotas_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1137
    const-string v1, "read barmon eid 7\'otas 10 toba"

    return-object v1

    :cond_7a
    const/16 v3, 0x10

    if-nez v2, :cond_7b

    if-gt v1, v3, :cond_7b

    .line 1143
    const-string v1, "nayrooz_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-object v13

    :cond_7b
    if-nez v2, :cond_7c

    if-le v1, v3, :cond_7c

    const/16 v3, 0x14

    if-ge v1, v3, :cond_7c

    .line 1151
    const-string v1, "elSaleb_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-object v13

    .line 1157
    :cond_7c
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a9

    const/4 v10, 0x6

    const/4 v3, 0x4

    if-ne v1, v10, :cond_7d

    if-ne v2, v3, :cond_7d

    .line 1167
    const-string v1, "eid_7etan_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1168
    const-string v1, "read 7\'tan"

    return-object v1

    :cond_7d
    const/16 v5, 0xb

    if-ne v1, v5, :cond_7e

    if-ne v2, v3, :cond_7e

    .line 1175
    const-string v1, "eid_gotas_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1178
    const-string v1, "read 3id gohats"

    return-object v1

    :cond_7e
    const/16 v5, 0xc

    if-ne v1, v5, :cond_7f

    if-ne v2, v3, :cond_7f

    .line 1184
    const-string v1, "eid_after_gotas_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1186
    const-string v1, "read 3id gohats second day"

    return-object v1

    :cond_7f
    const/16 v5, 0xd

    if-ne v1, v5, :cond_80

    if-ne v2, v3, :cond_80

    .line 1192
    const-string v1, "ors_kana_elgalel_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    return-object v13

    :cond_80
    const/16 v3, 0xd

    if-ne v1, v3, :cond_81

    const/16 v5, 0xb

    if-ne v2, v5, :cond_81

    .line 1199
    const-string/jumbo v3, "tagali_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    const/16 v3, 0x1d

    const/4 v10, 0x6

    goto/16 :goto_14

    :cond_81
    const/16 v10, 0x8

    if-ne v1, v10, :cond_82

    const/4 v3, 0x5

    if-ne v2, v3, :cond_82

    .line 1205
    const-string v1, "jesus_hakal_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1206
    invoke-direct {v0, v10, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingAyam(II)V

    .line 1207
    const-string v1, "read 3id"

    return-object v1

    :cond_82
    const/16 v3, 0xa

    const/4 v10, 0x6

    if-ne v1, v3, :cond_83

    if-ne v2, v10, :cond_83

    .line 1212
    const-string v1, "elSaleb_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1213
    const-string v1, "read 3id "

    return-object v1

    :cond_83
    const/16 v3, 0x1d

    if-ne v1, v3, :cond_84

    if-ne v2, v10, :cond_84

    const/16 v11, 0x1c

    .line 1218
    invoke-direct {v0, v11, v10}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingAyam(II)V

    .line 1220
    const-string v1, "eid_beshara_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1221
    const-string v1, "read 3id "

    return-object v1

    :cond_84
    const/16 v3, 0x18

    if-ne v1, v3, :cond_85

    const/16 v10, 0x8

    if-ne v2, v10, :cond_85

    .line 1227
    const-string v1, "jesus_inside_egypt_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    const/16 v1, 0x18

    .line 1228
    invoke-direct {v0, v1, v10}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingAyam(II)V

    .line 1229
    const-string v1, "read 3id "

    return-object v1

    :cond_85
    const/16 v3, 0x11

    if-ne v1, v3, :cond_86

    if-nez v2, :cond_86

    .line 1234
    const-string v1, "elSaleb_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1235
    const-string v1, "read 3id "

    return-object v1

    :cond_86
    const/16 v3, 0x1e

    if-ne v1, v3, :cond_87

    const/4 v11, 0x3

    if-ne v2, v11, :cond_87

    .line 1239
    const-string v1, "eid_melad_after_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1240
    const-string v1, "read 3id "

    return-object v1

    :cond_87
    const/4 v10, 0x6

    if-ge v1, v10, :cond_88

    const/4 v3, 0x4

    if-ne v2, v3, :cond_88

    .line 1244
    const-string v1, "eid_melad_after_"

    invoke-direct {v0, v1, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1245
    const-string v1, "read 3id "

    return-object v1

    :cond_88
    const/16 v3, 0x1d

    :goto_14
    if-ne v1, v3, :cond_89

    if-ne v2, v10, :cond_89

    .line 1258
    const-string v3, "eid_beshara_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1261
    :cond_89
    iget-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    const-string v5, "sanwy_sun"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8b

    if-eqz v14, :cond_8a

    if-eqz v17, :cond_8a

    .line 1266
    const-string v3, "sanwy_sun_1"

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_15

    .line 1269
    :cond_8a
    const-string v3, "sanwy_sun_2"

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    :cond_8b
    :goto_15
    const/4 v3, 0x4

    if-eq v2, v3, :cond_8f

    const/4 v10, 0x5

    if-eq v2, v10, :cond_8f

    const/16 v3, 0x1d

    if-ne v1, v3, :cond_8e

    .line 1274
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8d

    if-eqz v14, :cond_8c

    if-eqz v17, :cond_8c

    .line 1277
    const-string v3, "29_sun_1"

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_16

    .line 1279
    :cond_8c
    const-string v3, "29_sun_2"

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_16

    :cond_8d
    const/16 v3, 0x1d

    :cond_8e
    if-ne v1, v3, :cond_8f

    .line 1280
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8f

    .line 1281
    const-string v3, "29_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    :cond_8f
    :goto_16
    if-eqz v4, :cond_99

    const/16 v3, 0x1e

    const/4 v4, 0x2

    const/4 v10, 0x3

    if-ne v1, v3, :cond_90

    if-ne v2, v4, :cond_90

    const/4 v11, 0x1

    .line 1322
    invoke-direct {v0, v11, v10}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_90
    const/4 v3, 0x7

    if-ne v1, v3, :cond_91

    if-ne v2, v10, :cond_91

    .line 1326
    invoke-direct {v0, v4, v10}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_91
    const/16 v3, 0xe

    if-ne v1, v3, :cond_92

    if-ne v2, v10, :cond_92

    .line 1330
    invoke-direct {v0, v10, v10}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_92
    const/16 v3, 0x15

    if-ne v1, v3, :cond_93

    if-ne v2, v10, :cond_93

    const/4 v3, 0x4

    .line 1334
    invoke-direct {v0, v3, v10}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_93
    if-nez v2, :cond_95

    const/4 v11, 0x1

    if-ne v1, v11, :cond_94

    .line 1338
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_94

    const/4 v3, 0x0

    .line 1340
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingAyam(II)V

    return-object v13

    :cond_94
    const/4 v3, 0x0

    goto :goto_17

    :cond_95
    const/4 v3, 0x0

    const/4 v11, 0x1

    :goto_17
    if-nez v2, :cond_96

    const/16 v10, 0x8

    if-ne v1, v10, :cond_96

    .line 1343
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_96

    .line 1345
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_96
    if-nez v2, :cond_97

    const/16 v4, 0xf

    if-ne v1, v4, :cond_97

    .line 1348
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_97

    const/4 v4, 0x2

    .line 1350
    invoke-direct {v0, v4, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_97
    if-nez v2, :cond_98

    const/16 v4, 0x16

    if-ne v1, v4, :cond_98

    .line 1353
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_98

    const/4 v11, 0x3

    .line 1355
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_98
    if-nez v2, :cond_a9

    const/16 v10, 0x1d

    if-ne v1, v10, :cond_aa

    .line 1358
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_aa

    .line 1360
    const-string v1, "sanwy_sun_2"

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    const/4 v10, 0x4

    .line 1361
    invoke-direct {v0, v10, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_99
    const/16 v10, 0x1d

    if-eqz v8, :cond_a4

    const/4 v4, 0x2

    if-ne v1, v10, :cond_9a

    const/4 v10, 0x3

    if-ne v2, v4, :cond_9b

    const/4 v11, 0x1

    .line 1377
    invoke-direct {v0, v11, v10}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_9a
    const/4 v10, 0x3

    :cond_9b
    const/4 v3, 0x6

    if-ne v1, v3, :cond_9c

    if-ne v2, v10, :cond_9c

    .line 1381
    invoke-direct {v0, v4, v10}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_9c
    const/16 v3, 0xd

    if-ne v1, v3, :cond_9d

    if-ne v2, v10, :cond_9d

    .line 1385
    invoke-direct {v0, v10, v10}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_9d
    const/16 v3, 0x14

    if-ne v1, v3, :cond_9e

    if-ne v2, v10, :cond_9e

    const/4 v3, 0x4

    .line 1389
    invoke-direct {v0, v3, v10}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_9e
    if-nez v2, :cond_a0

    const/4 v11, 0x1

    if-ne v1, v11, :cond_9f

    .line 1393
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9f

    const/4 v3, 0x0

    .line 1395
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingAyam(II)V

    return-object v13

    :cond_9f
    const/4 v3, 0x0

    goto :goto_18

    :cond_a0
    const/4 v3, 0x0

    const/4 v11, 0x1

    :goto_18
    if-nez v2, :cond_a1

    const/16 v10, 0x8

    if-ne v1, v10, :cond_a1

    .line 1398
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a1

    .line 1400
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_a1
    if-nez v2, :cond_a2

    const/16 v4, 0xf

    if-ne v1, v4, :cond_a2

    .line 1403
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a2

    const/4 v4, 0x2

    .line 1405
    invoke-direct {v0, v4, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_a2
    if-nez v2, :cond_a3

    const/16 v4, 0x16

    if-ne v1, v4, :cond_a3

    .line 1408
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a3

    const/4 v11, 0x3

    .line 1410
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_a3
    if-nez v2, :cond_a9

    const/16 v10, 0x1d

    if-ne v1, v10, :cond_aa

    .line 1413
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a9

    .line 1415
    const-string v1, "sanwy_sun_2"

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    const/4 v10, 0x4

    .line 1416
    invoke-direct {v0, v10, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_a4
    const/4 v3, 0x0

    const/4 v11, 0x1

    if-nez v2, :cond_a5

    if-ne v1, v11, :cond_a5

    .line 1432
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a5

    .line 1434
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingAyam(II)V

    return-object v13

    :cond_a5
    if-nez v2, :cond_a6

    const/16 v10, 0x8

    if-ne v1, v10, :cond_a6

    .line 1437
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a6

    .line 1439
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_a6
    if-nez v2, :cond_a7

    const/16 v4, 0xf

    if-ne v1, v4, :cond_a7

    .line 1442
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a7

    const/4 v4, 0x2

    .line 1444
    invoke-direct {v0, v4, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_a7
    if-nez v2, :cond_a8

    const/16 v4, 0x16

    if-ne v1, v4, :cond_a8

    .line 1447
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a8

    const/4 v11, 0x3

    .line 1449
    invoke-direct {v0, v11, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_a8
    if-nez v2, :cond_a9

    const/16 v10, 0x1d

    if-ne v1, v10, :cond_aa

    .line 1452
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_aa

    .line 1454
    const-string v1, "sanwy_sun_2"

    iput-object v1, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    const/4 v10, 0x4

    .line 1455
    invoke-direct {v0, v10, v3}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingA7ad(II)V

    return-object v13

    :cond_a9
    const/16 v10, 0x1d

    :cond_aa
    const/4 v11, 0x3

    if-ne v1, v10, :cond_ab

    if-ne v2, v11, :cond_ab

    .line 1470
    const-string v3, "eid_melad_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1472
    invoke-direct/range {p0 .. p2}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingAyam(II)V

    .line 1473
    const-string v1, "read from katamars ayam"

    return-object v1

    :cond_ab
    const/16 v10, 0x1c

    if-ne v1, v10, :cond_ad

    if-ne v2, v11, :cond_ad

    .line 1479
    invoke-direct {v0, v9, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    :cond_ac
    :goto_19
    const/16 v3, 0x1d

    goto/16 :goto_1b

    :cond_ad
    const/16 v3, 0x1e

    if-ne v1, v3, :cond_ae

    if-ne v2, v11, :cond_ae

    .line 1483
    const-string v3, "eid_melad_after_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_19

    :cond_ae
    const/4 v10, 0x6

    const/4 v3, 0x4

    if-ge v1, v10, :cond_af

    if-ne v2, v3, :cond_af

    .line 1487
    const-string v4, "eid_melad_after_"

    invoke-direct {v0, v4, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_19

    :cond_af
    if-ne v1, v10, :cond_b0

    if-ne v2, v3, :cond_b0

    .line 1492
    const-string v4, "eid_7etan_"

    invoke-direct {v0, v4, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_19

    :cond_b0
    const/16 v5, 0xb

    if-ne v1, v5, :cond_b1

    if-ne v2, v3, :cond_b1

    .line 1497
    const-string v4, "eid_gotas_"

    invoke-direct {v0, v4, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_19

    :cond_b1
    const/16 v4, 0xc

    if-ne v1, v4, :cond_b2

    if-ne v2, v3, :cond_b2

    .line 1504
    const-string v4, "eid_after_gotas_"

    invoke-direct {v0, v4, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_19

    :cond_b2
    const/16 v4, 0xa

    if-ne v1, v4, :cond_b3

    if-ne v2, v3, :cond_b3

    .line 1511
    const-string v4, "barmoon_gotas_"

    invoke-direct {v0, v4, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_19

    :cond_b3
    const/16 v4, 0xd

    if-ne v1, v4, :cond_b4

    if-ne v2, v3, :cond_b4

    .line 1517
    const-string v4, "ors_kana_elgalel_"

    invoke-direct {v0, v4, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto :goto_19

    :cond_b4
    const/16 v4, 0x15

    if-ne v1, v4, :cond_b5

    if-ne v2, v3, :cond_b5

    :goto_1a
    goto :goto_19

    :cond_b5
    const/16 v10, 0x8

    if-ne v1, v10, :cond_b6

    const/4 v10, 0x5

    if-ne v2, v10, :cond_b6

    .line 1528
    const-string v3, "jesus_hakal_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto/16 :goto_19

    :cond_b6
    const/16 v3, 0xa

    const/4 v10, 0x6

    if-ne v1, v3, :cond_b7

    if-ne v2, v10, :cond_b7

    .line 1532
    const-string v3, "elSaleb_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto/16 :goto_19

    :cond_b7
    const/16 v3, 0x1d

    if-ne v1, v3, :cond_b8

    if-ne v2, v10, :cond_b8

    .line 1542
    const-string v3, "eid_beshara_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto/16 :goto_19

    :cond_b8
    const/16 v3, 0x18

    if-ne v1, v3, :cond_b9

    const/16 v10, 0x8

    if-ne v2, v10, :cond_b9

    goto :goto_1a

    :cond_b9
    const/4 v11, 0x1

    const/16 v5, 0xb

    if-ne v1, v11, :cond_ba

    if-ne v2, v5, :cond_ba

    goto :goto_1a

    :cond_ba
    const/16 v3, 0xd

    if-ne v1, v3, :cond_bb

    if-ne v2, v5, :cond_bb

    .line 1555
    const-string/jumbo v3, "tagali_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto/16 :goto_19

    :cond_bb
    const/16 v3, 0x10

    if-ne v1, v3, :cond_bc

    if-ne v2, v5, :cond_bc

    goto :goto_1a

    :cond_bc
    const/4 v11, 0x1

    if-ne v1, v11, :cond_bd

    if-nez v2, :cond_bd

    goto :goto_1a

    :cond_bd
    const/16 v3, 0x11

    if-ne v1, v3, :cond_be

    if-nez v2, :cond_be

    .line 1567
    const-string v3, "elSaleb_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    goto/16 :goto_19

    :cond_be
    const/16 v3, 0x10

    const/4 v4, 0x2

    if-ne v1, v3, :cond_ac

    if-ne v2, v4, :cond_ac

    goto :goto_1a

    :goto_1b
    if-ne v1, v3, :cond_bf

    .line 1605
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_bf

    const/4 v3, 0x4

    if-eq v2, v3, :cond_bf

    const/4 v10, 0x5

    if-eq v2, v10, :cond_bf

    .line 1607
    const-string v3, "29_"

    invoke-direct {v0, v3, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 1639
    :cond_bf
    invoke-direct/range {p0 .. p2}, Lcom/app/orsozoxi/BakeAshyarReaders;->loadingAyam(II)V

    .line 1640
    const-string v1, "read from katamars ayam"

    return-object v1

    :cond_c0
    :goto_1c
    const/4 v10, 0x5

    if-ne v2, v10, :cond_c1

    const/16 v10, 0x8

    if-ne v1, v10, :cond_c1

    .line 198
    const-string v1, "read d7\'ol jesus el hykal from ayam katamars"

    return-object v1

    :cond_c1
    const/4 v10, 0x6

    .line 202
    invoke-virtual {v8, v10}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v3, v10}, Ljava/util/Calendar;->get(I)I

    move-result v2

    sub-int/2addr v1, v2

    const/16 v16, 0x1

    add-int/lit8 v1, v1, 0x1

    .line 222
    const-string/jumbo v2, "soom_Younah_"

    invoke-direct {v0, v2, v6}, Lcom/app/orsozoxi/BakeAshyarReaders;->eitAppendDayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    .line 223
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

    .line 106
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 108
    rem-int/lit8 v1, p1, 0x4

    .line 109
    rem-int/lit8 v2, p1, 0x7

    .line 110
    rem-int/lit8 v3, p1, 0x13

    mul-int/lit8 v3, v3, 0x13

    add-int/lit8 v3, v3, 0xf

    .line 111
    rem-int/lit8 v3, v3, 0x1e

    const/4 v4, 0x2

    mul-int/2addr v1, v4

    const/4 v5, 0x4

    mul-int/2addr v2, v5

    add-int/2addr v1, v2

    mul-int/lit8 v2, v3, 0x6

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x6

    .line 112
    rem-int/lit8 v1, v1, 0x7

    add-int/2addr v1, v3

    add-int/lit8 v2, v1, 0xd

    const/16 v3, 0x27

    if-le v2, v3, :cond_0

    add-int/lit8 v1, v1, -0x1a

    .line 117
    invoke-virtual {v0, p1, v5, v1}, Ljava/util/Calendar;->set(III)V

    return-object v0

    :cond_0
    const/16 v3, 0x9

    if-le v2, v3, :cond_1

    add-int/2addr v1, v5

    const/4 v2, 0x3

    .line 120
    invoke-virtual {v0, p1, v2, v1}, Ljava/util/Calendar;->set(III)V

    return-object v0

    :cond_1
    add-int/lit8 v1, v1, 0x23

    .line 123
    invoke-virtual {v0, p1, v4, v1}, Ljava/util/Calendar;->set(III)V

    return-object v0
.end method
