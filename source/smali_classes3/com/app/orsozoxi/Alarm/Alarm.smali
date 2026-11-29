.class public Lcom/app/orsozoxi/Alarm/Alarm;
.super Ljava/lang/Object;
.source "Alarm.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Alarm/Alarm$Day;,
        Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x78bacbeca2fde84dL


# instance fields
.field private alarmActive:Ljava/lang/Boolean;

.field private alarmName:Ljava/lang/String;

.field private alarmTime:Ljava/util/Calendar;

.field private alarmTonePath:Ljava/lang/String;

.field private days:[Lcom/app/orsozoxi/Alarm/Alarm$Day;

.field private difficulty:Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

.field private id:I

.field private vibrate:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 77
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmActive:Ljava/lang/Boolean;

    .line 78
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    iput-object v2, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmTime:Ljava/util/Calendar;

    const/4 v2, 0x7

    .line 79
    new-array v2, v2, [Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const/4 v3, 0x0

    sget-object v4, Lcom/app/orsozoxi/Alarm/Alarm$Day;->MONDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v4, v2, v3

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->TUESDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v3, v2, v0

    const/4 v0, 0x2

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->WEDNESDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v3, v2, v0

    const/4 v0, 0x3

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->THURSDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v3, v2, v0

    sget-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Day;->FRIDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const/4 v3, 0x4

    aput-object v0, v2, v3

    const/4 v0, 0x5

    sget-object v4, Lcom/app/orsozoxi/Alarm/Alarm$Day;->SATURDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v4, v2, v0

    const/4 v0, 0x6

    sget-object v4, Lcom/app/orsozoxi/Alarm/Alarm$Day;->SUNDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v4, v2, v0

    iput-object v2, p0, Lcom/app/orsozoxi/Alarm/Alarm;->days:[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    .line 80
    invoke-static {v3}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmTonePath:Ljava/lang/String;

    .line 81
    iput-object v1, p0, Lcom/app/orsozoxi/Alarm/Alarm;->vibrate:Ljava/lang/Boolean;

    .line 82
    const-string v0, "Alarm Clock"

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmName:Ljava/lang/String;

    .line 83
    sget-object v0, Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;->EASY:Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->difficulty:Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    return-void
.end method

.method private getDayName(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 326
    const-string v0, "Sunday"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const p1, 0x7f12044f

    .line 327
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 328
    :cond_0
    const-string v0, "Monday"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const p1, 0x7f1202a0

    .line 329
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 330
    :cond_1
    const-string v0, "Tuesday"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const p1, 0x7f1204b4

    .line 331
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 332
    :cond_2
    const-string v0, "Wednesday"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const p1, 0x7f1204c3

    .line 333
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 334
    :cond_3
    const-string v0, "Thursday"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const p1, 0x7f12048c

    .line 335
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 336
    :cond_4
    const-string v0, "Friday"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const p1, 0x7f1201c3

    .line 337
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 338
    :cond_5
    const-string v0, "Saturday"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    const p1, 0x7f12039a

    .line 339
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_6
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public addDay(Lcom/app/orsozoxi/Alarm/Alarm$Day;)V
    .locals 6

    .line 186
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getDays()[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v5, v0, v3

    .line 187
    invoke-virtual {v5, p1}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v4, 0x1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    if-nez v4, :cond_3

    .line 190
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 191
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getDays()[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    move-result-object v1

    array-length v3, v1

    :goto_1
    if-ge v2, v3, :cond_2

    aget-object v4, v1, v2

    .line 192
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 193
    :cond_2
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 194
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Lcom/app/orsozoxi/Alarm/Alarm$Day;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/app/orsozoxi/Alarm/Alarm$Day;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/Alarm;->setDays([Lcom/app/orsozoxi/Alarm/Alarm$Day;)V

    :cond_3
    return-void
.end method

.method public getAlarmActive()Ljava/lang/Boolean;
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmActive:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getAlarmName()Ljava/lang/String;
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmName:Ljava/lang/String;

    return-object v0
.end method

.method public getAlarmTime()Ljava/util/Calendar;
    .locals 6

    .line 123
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmTime:Ljava/util/Calendar;

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->before(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x5

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 124
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmTime:Ljava/util/Calendar;

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->add(II)V

    .line 125
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getDays()[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->values()[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    move-result-object v3

    iget-object v4, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmTime:Ljava/util/Calendar;

    const/4 v5, 0x7

    invoke-virtual {v4, v5}, Ljava/util/Calendar;->get(I)I

    move-result v4

    sub-int/2addr v4, v2

    aget-object v3, v3, v4

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 126
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmTime:Ljava/util/Calendar;

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->add(II)V

    goto :goto_0

    .line 128
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmTime:Ljava/util/Calendar;

    return-object v0
.end method

.method public getAlarmTimeString()Ljava/lang/String;
    .locals 5

    .line 137
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmTime:Ljava/util/Calendar;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const-string v2, "0"

    const/16 v3, 0x9

    if-gt v0, v3, :cond_0

    move-object v0, v2

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 139
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmTime:Ljava/util/Calendar;

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 140
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 142
    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmTime:Ljava/util/Calendar;

    const/16 v4, 0xc

    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v1

    if-gt v1, v3, :cond_1

    .line 143
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 144
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmTime:Ljava/util/Calendar;

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAlarmTonePath()Ljava/lang/String;
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmTonePath:Ljava/lang/String;

    return-object v0
.end method

.method public getDays()[Lcom/app/orsozoxi/Alarm/Alarm$Day;
    .locals 1

    .line 177
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->days:[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    return-object v0
.end method

.method public getDifficulty()Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;
    .locals 1

    .line 252
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->difficulty:Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    return-object v0
.end method

.method public getId()I
    .locals 1

    .line 260
    iget v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->id:I

    return v0
.end method

.method public getRepeatDaysString(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    .line 268
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 269
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getDays()[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    move-result-object v1

    array-length v1, v1

    invoke-static {}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->values()[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    move-result-object v2

    array-length v2, v2

    if-ne v1, v2, :cond_0

    const v1, 0x7f120192

    .line 270
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    .line 272
    :cond_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getDays()[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/Alarm/Alarm$1;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/Alarm/Alarm$1;-><init>(Lcom/app/orsozoxi/Alarm/Alarm;)V

    invoke-static {v1, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 279
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getDays()[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 280
    invoke-virtual {v4}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->ordinal()I

    move-result v5

    packed-switch v5, :pswitch_data_0

    goto :goto_1

    .line 300
    :pswitch_0
    invoke-virtual {v4}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getDayName(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 297
    :pswitch_1
    invoke-virtual {v4}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getDayName(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 294
    :pswitch_2
    invoke-virtual {v4}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getDayName(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 291
    :pswitch_3
    invoke-virtual {v4}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getDayName(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 288
    :pswitch_4
    invoke-virtual {v4}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getDayName(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 285
    :pswitch_5
    invoke-virtual {v4}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getDayName(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 282
    :pswitch_6
    invoke-virtual {v4}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, p1}, Lcom/app/orsozoxi/Alarm/Alarm;->getDayName(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    const/16 v4, 0x2c

    .line 306
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 318
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 321
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getTimeUntilNextAlarmMessage(Landroid/content/Context;)Ljava/lang/String;
    .locals 22

    move-object/from16 v0, p1

    .line 416
    invoke-virtual/range {p0 .. p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTime()Ljava/util/Calendar;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x5265c00

    .line 417
    div-long v3, v1, v3

    const-wide/32 v5, 0x36ee80

    .line 418
    div-long v5, v1, v5

    const-wide/16 v7, 0x18

    mul-long/2addr v7, v3

    sub-long/2addr v5, v7

    const-wide/32 v7, 0xea60

    .line 419
    div-long v7, v1, v7

    const-wide/16 v9, 0x5a0

    mul-long/2addr v9, v3

    sub-long/2addr v7, v9

    const-wide/16 v9, 0x3c

    mul-long v11, v5, v9

    sub-long/2addr v7, v11

    const-wide/16 v11, 0x3e8

    .line 420
    div-long/2addr v1, v11

    const-wide/32 v11, 0x15180

    mul-long/2addr v11, v3

    sub-long/2addr v1, v11

    const-wide/16 v11, 0xe10

    mul-long/2addr v11, v5

    sub-long/2addr v1, v11

    mul-long/2addr v9, v7

    sub-long/2addr v1, v9

    const v9, 0x7f120038

    .line 421
    invoke-virtual {v0, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-wide/16 v10, 0x0

    cmp-long v12, v3, v10

    const v14, 0x7f1201e6

    move-wide/from16 v16, v10

    .line 422
    const-string v10, " %d "

    const/16 v18, 0x2

    const-string v15, " "

    const/16 v19, 0x3

    const-string v11, ", %d "

    const/16 v20, 0x0

    const/16 v21, 0x1

    const-string v13, "%d "

    if-lez v12, :cond_0

    .line 423
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const v13, 0x7f120105

    .line 424
    invoke-virtual {v0, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 425
    invoke-virtual {v0, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v11, 0x7f12029d

    .line 426
    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v11, 0x7f120041

    .line 427
    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v10, 0x7f1203ac

    invoke-virtual {v0, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 428
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 429
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v20

    aput-object v4, v2, v21

    aput-object v5, v2, v18

    aput-object v1, v2, v19

    .line 423
    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    cmp-long v3, v5, v16

    if-lez v3, :cond_1

    .line 432
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v11, 0x7f12029d

    .line 433
    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v11, 0x7f120041

    .line 434
    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v10, 0x7f1203ac

    invoke-virtual {v0, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 435
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    move/from16 v2, v19

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v4, v2, v20

    aput-object v5, v2, v21

    aput-object v1, v2, v18

    .line 432
    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    cmp-long v3, v7, v16

    if-lez v3, :cond_2

    .line 438
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const v11, 0x7f12029d

    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v11, 0x7f120041

    .line 439
    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v10, 0x7f1203ac

    invoke-virtual {v0, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 440
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    move/from16 v2, v18

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v4, v2, v20

    aput-object v1, v2, v21

    .line 438
    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 442
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const v10, 0x7f1203ac

    invoke-virtual {v0, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    move/from16 v2, v21

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v20

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getVibrate()Ljava/lang/Boolean;
    .locals 1

    .line 225
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Alarm;->vibrate:Ljava/lang/Boolean;

    return-object v0
.end method

.method public removeDay(Lcom/app/orsozoxi/Alarm/Alarm$Day;)V
    .locals 6

    .line 200
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 201
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getDays()[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 202
    invoke-virtual {v4, p1}, Lcom/app/orsozoxi/Alarm/Alarm$Day;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 203
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 204
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Lcom/app/orsozoxi/Alarm/Alarm$Day;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/app/orsozoxi/Alarm/Alarm$Day;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/Alarm;->setDays([Lcom/app/orsozoxi/Alarm/Alarm$Day;)V

    return-void
.end method

.method public schedule(Landroid/content/Context;)V
    .locals 7

    .line 346
    const-string v0, "alarm"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AlarmManager;

    .line 351
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    const/high16 v4, 0x14000000

    const/4 v5, 0x1

    .line 388
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const/4 v6, 0x0

    if-lt v2, v3, :cond_1

    .line 352
    invoke-static {v1}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/AlarmManager;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 354
    invoke-virtual {p0, v5}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmActive(Ljava/lang/Boolean;)V

    .line 356
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/app/orsozoxi/Alarm/Alert/AlarmAlertBroadcastReciever;

    invoke-direct {v2, p1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 358
    new-instance v3, Lcom/google/gson/Gson;

    invoke-direct {v3}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v3, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 364
    invoke-static {p1, v6, v2, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 372
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTime()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v1, v6, v2, v3, p1}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    return-void

    .line 381
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "package:com.app.orsozoxi"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.REQUEST_SCHEDULE_EXACT_ALARM"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v1, 0x10000000

    .line 382
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 383
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 388
    :cond_1
    invoke-virtual {p0, v5}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmActive(Ljava/lang/Boolean;)V

    .line 390
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/app/orsozoxi/Alarm/Alert/AlarmAlertBroadcastReciever;

    invoke-direct {v2, p1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 392
    new-instance v3, Lcom/google/gson/Gson;

    invoke-direct {v3}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v3, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 398
    invoke-static {p1, v6, v2, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 406
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTime()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v1, v6, v2, v3, p1}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    return-void
.end method

.method public setAlarmActive(Ljava/lang/Boolean;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmActive:Ljava/lang/Boolean;

    return-void
.end method

.method public setAlarmName(Ljava/lang/String;)V
    .locals 0

    .line 248
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmName:Ljava/lang/String;

    return-void
.end method

.method public setAlarmTime(Ljava/lang/String;)V
    .locals 4

    .line 163
    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 165
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x0

    .line 166
    aget-object v2, p1, v1

    .line 167
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/16 v3, 0xb

    .line 166
    invoke-virtual {v0, v3, v2}, Ljava/util/Calendar;->set(II)V

    const/4 v2, 0x1

    .line 168
    aget-object p1, p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    const/16 v2, 0xc

    invoke-virtual {v0, v2, p1}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xd

    .line 169
    invoke-virtual {v0, p1, v1}, Ljava/util/Calendar;->set(II)V

    .line 170
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmTime(Ljava/util/Calendar;)V

    return-void
.end method

.method public setAlarmTime(Ljava/util/Calendar;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmTime:Ljava/util/Calendar;

    return-void
.end method

.method public setAlarmTonePath(Ljava/lang/String;)V
    .locals 0

    .line 218
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Alarm;->alarmTonePath:Ljava/lang/String;

    return-void
.end method

.method public setDays([Lcom/app/orsozoxi/Alarm/Alarm$Day;)V
    .locals 0

    .line 181
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Alarm;->days:[Lcom/app/orsozoxi/Alarm/Alarm$Day;

    return-void
.end method

.method public setDifficulty(Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;)V
    .locals 0

    .line 256
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Alarm;->difficulty:Lcom/app/orsozoxi/Alarm/Alarm$Difficulty;

    return-void
.end method

.method public setId(I)V
    .locals 0

    .line 264
    iput p1, p0, Lcom/app/orsozoxi/Alarm/Alarm;->id:I

    return-void
.end method

.method public setVibrate(Ljava/lang/Boolean;)V
    .locals 0

    .line 233
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Alarm;->vibrate:Ljava/lang/Boolean;

    return-void
.end method
