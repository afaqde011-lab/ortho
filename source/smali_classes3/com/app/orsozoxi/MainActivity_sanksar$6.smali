.class Lcom/app/orsozoxi/MainActivity_sanksar$6;
.super Ljava/lang/Object;
.source "MainActivity_sanksar.java"

# interfaces
.implements Landroid/app/DatePickerDialog$OnDateSetListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/MainActivity_sanksar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_sanksar;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_sanksar;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 529
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDateSet(Landroid/widget/DatePicker;III)V
    .locals 10

    .line 533
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iput p2, p1, Lcom/app/orsozoxi/MainActivity_sanksar;->yearr:I

    .line 535
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iput p3, p1, Lcom/app/orsozoxi/MainActivity_sanksar;->monthh:I

    .line 536
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iput p4, p1, Lcom/app/orsozoxi/MainActivity_sanksar;->dayy:I

    .line 537
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget p3, p3, Lcom/app/orsozoxi/MainActivity_sanksar;->dayy:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget p4, p4, Lcom/app/orsozoxi/MainActivity_sanksar;->monthh:I

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget p4, p4, Lcom/app/orsozoxi/MainActivity_sanksar;->yearr:I

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 540
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    const/16 p2, 0xb

    .line 541
    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    move-result p4

    invoke-virtual {p1, p2, p4}, Ljava/util/Calendar;->set(II)V

    .line 542
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p4

    .line 544
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget v0, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->dayy:I

    const/4 v1, 0x5

    invoke-virtual {p4, v1, v0}, Ljava/util/Calendar;->set(II)V

    .line 545
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget v0, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->monthh:I

    const/4 v2, 0x2

    invoke-virtual {p4, v2, v0}, Ljava/util/Calendar;->set(II)V

    .line 546
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget v0, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->yearr:I

    const/4 v3, 0x1

    invoke-virtual {p4, v3, v0}, Ljava/util/Calendar;->set(II)V

    .line 547
    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {p4, p2, v0}, Ljava/util/Calendar;->set(II)V

    const/16 v0, 0xc

    .line 548
    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {p4, v0, v4}, Ljava/util/Calendar;->set(II)V

    const/16 v4, 0xd

    .line 549
    invoke-virtual {p1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {p4, v4, v5}, Ljava/util/Calendar;->set(II)V

    .line 550
    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "thatday"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "orso"

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v8, "today"

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 552
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Date;->toGMTString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 553
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Date;->toGMTString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 554
    invoke-virtual {p4}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v5

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v7

    sub-long/2addr v5, v7

    const-wide/32 v7, 0x5265c00

    .line 556
    div-long/2addr v5, v7

    .line 558
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ""

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 560
    new-instance v6, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v6}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    .line 562
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "dayss"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v7, 0x6

    .line 564
    invoke-virtual {v6, v7}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v8

    add-int/2addr v8, v5

    invoke-virtual {v6, v7, v8}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 566
    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v6, p2, v5}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 567
    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {v6, v0, p2}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 568
    invoke-virtual {p1, v4}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {v6, v4, p1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 569
    invoke-virtual {v6, v2}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p1

    .line 575
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "dayssthatDayCoptic"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 576
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "dayssthatDayCopticDay"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 579
    invoke-virtual {v6}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 581
    invoke-virtual {v6}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object p2

    invoke-virtual {p4}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 582
    invoke-virtual {v6, v7}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p2

    sub-int/2addr p2, v3

    invoke-virtual {v6, v7, p2}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    goto :goto_0

    .line 584
    :cond_0
    invoke-virtual {v6, v7}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p2

    add-int/2addr p2, v3

    invoke-virtual {v6, v7, p2}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 586
    :goto_0
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "dayssthatDayCopticUpdated"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 587
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "dayssthatDayCopticDayUpdated"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_1
    add-int/2addr p1, v3

    .line 591
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 595
    invoke-virtual {v6, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p2

    .line 594
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    .line 596
    invoke-virtual {v6, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 597
    invoke-virtual {v6, v2}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    add-int/2addr v4, v3

    .line 599
    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v9, v4}, Lcom/app/orsozoxi/MainActivity_sanksar;->copticMonth(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v5, Lcom/app/orsozoxi/MainActivity_sanksar;->sanksarDayTitle:Ljava/lang/String;

    .line 603
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget p3, p2, Lcom/app/orsozoxi/MainActivity_sanksar;->yearr:I

    invoke-virtual {p2, p3}, Lcom/app/orsozoxi/MainActivity_sanksar;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object p2

    .line 605
    sget-object p3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "orth="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 606
    sget-object p3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "nowcal="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 607
    invoke-virtual {p2, v3}, Ljava/util/Calendar;->get(I)I

    move-result p3

    invoke-virtual {p4, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    if-ne p3, v4, :cond_2

    .line 608
    invoke-virtual {p2, v1}, Ljava/util/Calendar;->get(I)I

    move-result p3

    invoke-virtual {p4, v1}, Ljava/util/Calendar;->get(I)I

    move-result v4

    if-ne p3, v4, :cond_2

    .line 609
    invoke-virtual {p2, v2}, Ljava/util/Calendar;->get(I)I

    move-result p3

    invoke-virtual {p4, v2}, Ljava/util/Calendar;->get(I)I

    move-result v4

    if-ne p3, v4, :cond_2

    .line 611
    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {p3, v3}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$802(Lcom/app/orsozoxi/MainActivity_sanksar;Z)Z

    .line 612
    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v6, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    invoke-virtual {v6, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    const/4 v8, 0x0

    invoke-virtual {p3, v4, p1, v5, v8}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    .line 615
    :cond_2
    invoke-virtual {p2, v7}, Ljava/util/Calendar;->get(I)I

    move-result p3

    add-int/lit8 p3, p3, 0x27

    invoke-virtual {p2, v7, p3}, Ljava/util/Calendar;->set(II)V

    .line 617
    invoke-virtual {p2, v3}, Ljava/util/Calendar;->get(I)I

    move-result p3

    invoke-virtual {p4, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    if-ne p3, v4, :cond_3

    .line 618
    invoke-virtual {p2, v1}, Ljava/util/Calendar;->get(I)I

    move-result p3

    invoke-virtual {p4, v1}, Ljava/util/Calendar;->get(I)I

    move-result v4

    if-ne p3, v4, :cond_3

    .line 619
    invoke-virtual {p2, v2}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {p4, v2}, Ljava/util/Calendar;->get(I)I

    move-result p3

    if-ne p2, p3, :cond_3

    .line 621
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {p2, v3}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$902(Lcom/app/orsozoxi/MainActivity_sanksar;Z)Z

    .line 622
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v6, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p3

    invoke-virtual {v6, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    invoke-virtual {p2, p3, p1, v4, v3}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    .line 624
    :cond_3
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget p3, p2, Lcom/app/orsozoxi/MainActivity_sanksar;->yearr:I

    invoke-virtual {p2, p3}, Lcom/app/orsozoxi/MainActivity_sanksar;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object p2

    .line 625
    invoke-virtual {p2, v7}, Ljava/util/Calendar;->get(I)I

    move-result p3

    add-int/lit8 p3, p3, 0x31

    invoke-virtual {p2, v7, p3}, Ljava/util/Calendar;->set(II)V

    .line 626
    invoke-virtual {p2, v3}, Ljava/util/Calendar;->get(I)I

    move-result p3

    invoke-virtual {p4, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    if-ne p3, v4, :cond_4

    .line 627
    invoke-virtual {p2, v1}, Ljava/util/Calendar;->get(I)I

    move-result p3

    invoke-virtual {p4, v1}, Ljava/util/Calendar;->get(I)I

    move-result v4

    if-ne p3, v4, :cond_4

    .line 628
    invoke-virtual {p2, v2}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {p4, v2}, Ljava/util/Calendar;->get(I)I

    move-result p3

    if-ne p2, p3, :cond_4

    .line 630
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {p2, v3}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$1002(Lcom/app/orsozoxi/MainActivity_sanksar;Z)Z

    .line 631
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v6, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p3

    invoke-virtual {v6, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p4

    invoke-virtual {p2, p3, p1, p4, v2}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    .line 633
    :cond_4
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$800(Lcom/app/orsozoxi/MainActivity_sanksar;)Z

    move-result p2

    if-nez p2, :cond_9

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$1000(Lcom/app/orsozoxi/MainActivity_sanksar;)Z

    move-result p2

    if-nez p2, :cond_9

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$900(Lcom/app/orsozoxi/MainActivity_sanksar;)Z

    move-result p2

    if-nez p2, :cond_9

    const/4 p2, 0x4

    .line 636
    invoke-virtual {v0, v2, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    .line 637
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    rem-int/2addr p3, p2

    const/4 p4, -0x1

    if-nez p3, :cond_8

    if-ne p1, p2, :cond_8

    .line 639
    invoke-virtual {v6, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p2

    const/16 p3, 0x1b

    const/16 v0, 0x1c

    if-ne p2, p3, :cond_5

    .line 641
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v6, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p3

    invoke-virtual {p2, v0, p1, p3, p4}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    goto :goto_2

    .line 643
    :cond_5
    invoke-virtual {v6, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p2

    const/16 p3, 0x1d

    if-eq p2, p3, :cond_7

    invoke-virtual {v6, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p2

    if-ne p2, v0, :cond_6

    goto :goto_1

    .line 648
    :cond_6
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v6, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p3

    invoke-virtual {v6, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v0

    invoke-virtual {p2, p3, p1, v0, p4}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    goto :goto_2

    .line 645
    :cond_7
    :goto_1
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v6, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v0

    invoke-virtual {p2, p3, p1, v0, p4}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    goto :goto_2

    .line 652
    :cond_8
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v6, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p3

    invoke-virtual {v6, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v0

    invoke-virtual {p2, p3, p1, v0, p4}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    .line 656
    :cond_9
    :goto_2
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$6;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->loadData()V

    return-void
.end method
