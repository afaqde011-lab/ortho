.class Lcom/app/orsozoxi/Katamaras$8;
.super Ljava/lang/Object;
.source "Katamaras.java"

# interfaces
.implements Landroid/app/DatePickerDialog$OnDateSetListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Katamaras;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Katamaras;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Katamaras;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3334
    iput-object p1, p0, Lcom/app/orsozoxi/Katamaras$8;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDateSet(Landroid/widget/DatePicker;III)V
    .locals 19

    move-object/from16 v0, p0

    .line 3339
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras$8;->this$0:Lcom/app/orsozoxi/Katamaras;

    move/from16 v2, p2

    invoke-static {v1, v2}, Lcom/app/orsozoxi/Katamaras;->access$202(Lcom/app/orsozoxi/Katamaras;I)I

    .line 3341
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras$8;->this$0:Lcom/app/orsozoxi/Katamaras;

    move/from16 v2, p3

    invoke-static {v1, v2}, Lcom/app/orsozoxi/Katamaras;->access$302(Lcom/app/orsozoxi/Katamaras;I)I

    .line 3342
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras$8;->this$0:Lcom/app/orsozoxi/Katamaras;

    move/from16 v2, p4

    invoke-static {v1, v2}, Lcom/app/orsozoxi/Katamaras;->access$402(Lcom/app/orsozoxi/Katamaras;I)I

    .line 3344
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    const/16 v2, 0xb

    .line 3345
    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 3346
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    .line 3348
    iget-object v4, v0, Lcom/app/orsozoxi/Katamaras$8;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-static {v4}, Lcom/app/orsozoxi/Katamaras;->access$400(Lcom/app/orsozoxi/Katamaras;)I

    move-result v4

    const/4 v5, 0x5

    invoke-virtual {v3, v5, v4}, Ljava/util/Calendar;->set(II)V

    .line 3349
    iget-object v4, v0, Lcom/app/orsozoxi/Katamaras$8;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-static {v4}, Lcom/app/orsozoxi/Katamaras;->access$300(Lcom/app/orsozoxi/Katamaras;)I

    move-result v4

    const/4 v6, 0x2

    invoke-virtual {v3, v6, v4}, Ljava/util/Calendar;->set(II)V

    .line 3350
    iget-object v4, v0, Lcom/app/orsozoxi/Katamaras$8;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-static {v4}, Lcom/app/orsozoxi/Katamaras;->access$200(Lcom/app/orsozoxi/Katamaras;)I

    move-result v4

    const/4 v7, 0x1

    invoke-virtual {v3, v7, v4}, Ljava/util/Calendar;->set(II)V

    .line 3351
    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v3, v2, v4}, Ljava/util/Calendar;->set(II)V

    const/16 v4, 0xc

    .line 3352
    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v8

    invoke-virtual {v3, v4, v8}, Ljava/util/Calendar;->set(II)V

    const/16 v8, 0xd

    .line 3353
    invoke-virtual {v1, v8}, Ljava/util/Calendar;->get(I)I

    move-result v9

    invoke-virtual {v3, v8, v9}, Ljava/util/Calendar;->set(II)V

    .line 3355
    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v9

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v11

    sub-long/2addr v9, v11

    const-wide/32 v11, 0x5265c00

    .line 3357
    div-long/2addr v9, v11

    .line 3359
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ""

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 3361
    new-instance v10, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v10}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    .line 3363
    sget-object v11, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "dayssdayy"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v13, v0, Lcom/app/orsozoxi/Katamaras$8;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-static {v13}, Lcom/app/orsozoxi/Katamaras;->access$400(Lcom/app/orsozoxi/Katamaras;)I

    move-result v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3365
    sget-object v11, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "dayssthatDay"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v13

    invoke-virtual {v13}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3366
    sget-object v11, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "daysstoday"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v13

    invoke-virtual {v13}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3368
    new-instance v11, Ljava/text/SimpleDateFormat;

    const-string v12, "MMM dd , yyyy hh:mm:ss a"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v13

    invoke-direct {v11, v12, v13}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const/4 v12, 0x6

    .line 3371
    :try_start_0
    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v13

    invoke-virtual {v13}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/ibm/icu/util/CopticCalendar;->setTime(Ljava/util/Date;)V
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 3373
    :catch_0
    invoke-virtual {v10, v12}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v11

    add-int/2addr v11, v9

    invoke-virtual {v10, v12, v11}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 3374
    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v9

    invoke-virtual {v10, v2, v9}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 3375
    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v10, v4, v2}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 3376
    invoke-virtual {v1, v8}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v10, v8, v1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 3379
    :goto_0
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "dayssthatDayCoptic"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3380
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "dayssthatDayCopticDay"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v5}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3383
    invoke-virtual {v10}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 3385
    invoke-virtual {v10}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3386
    invoke-virtual {v10, v12}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    sub-int/2addr v1, v7

    invoke-virtual {v10, v12, v1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    goto :goto_1

    .line 3388
    :cond_0
    invoke-virtual {v10, v12}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    add-int/2addr v1, v7

    invoke-virtual {v10, v12, v1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 3390
    :goto_1
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "dayssthatDayCopticUpdated"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3391
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "dayssthatDayCopticDayUpdated"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v5}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3401
    :cond_1
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras$8;->this$0:Lcom/app/orsozoxi/Katamaras;

    iget-object v1, v1, Lcom/app/orsozoxi/Katamaras;->legendList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 3402
    iget-object v11, v0, Lcom/app/orsozoxi/Katamaras$8;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-virtual {v10, v5}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v12

    invoke-virtual {v10, v6}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v13

    invoke-virtual {v10, v7}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v14

    .line 3403
    invoke-virtual {v3, v5}, Ljava/util/Calendar;->get(I)I

    move-result v15

    invoke-virtual {v3, v6}, Ljava/util/Calendar;->get(I)I

    move-result v16

    invoke-virtual {v3, v7}, Ljava/util/Calendar;->get(I)I

    move-result v17

    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras$8;->this$0:Lcom/app/orsozoxi/Katamaras;

    const/4 v2, 0x7

    invoke-virtual {v3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-static {v1, v2}, Lcom/app/orsozoxi/Katamaras;->access$500(Lcom/app/orsozoxi/Katamaras;I)Ljava/lang/String;

    move-result-object v18

    .line 3402
    invoke-virtual/range {v11 .. v18}, Lcom/app/orsozoxi/Katamaras;->calculateEvents(IIIIIILjava/lang/String;)Ljava/lang/String;

    .line 3407
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "monthh"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras$8;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-static {v3}, Lcom/app/orsozoxi/Katamaras;->access$300(Lcom/app/orsozoxi/Katamaras;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3408
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras$8;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-static {v1}, Lcom/app/orsozoxi/Katamaras;->access$600(Lcom/app/orsozoxi/Katamaras;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setSelection(I)V

    return-void
.end method
