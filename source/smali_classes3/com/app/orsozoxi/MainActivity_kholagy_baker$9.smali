.class Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;
.super Ljava/lang/Object;
.source "MainActivity_kholagy_baker.java"

# interfaces
.implements Landroid/app/DatePickerDialog$OnDateSetListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/MainActivity_kholagy_baker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1381
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onDateSet$0$com-app-orsozoxi-MainActivity_kholagy_baker$9(Lcom/ibm/icu/util/CopticCalendar;Ljava/util/Calendar;)Ljava/lang/Boolean;
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 1453
    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    new-instance v4, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v4}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    invoke-static {v3, v4}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$2102(Lcom/app/orsozoxi/MainActivity_kholagy_baker;Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;)Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 1455
    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$2200(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Lcom/app/orsozoxi/katamarsReaders;

    move-result-object v3

    invoke-virtual {v3}, Lcom/app/orsozoxi/katamarsReaders;->resetFortTestinfBakerOnly()V

    .line 1456
    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$2200(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Lcom/app/orsozoxi/katamarsReaders;

    move-result-object v4

    const/4 v3, 0x5

    invoke-virtual {v1, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    const/4 v12, 0x2

    invoke-virtual {v1, v12}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v6

    const/4 v13, 0x1

    invoke-virtual {v1, v13}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v7

    .line 1457
    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v8

    invoke-virtual {v2, v12}, Ljava/util/Calendar;->get(I)I

    move-result v9

    invoke-virtual {v2, v13}, Ljava/util/Calendar;->get(I)I

    move-result v10

    iget-object v11, v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    const/4 v14, 0x7

    invoke-virtual {v2, v14}, Ljava/util/Calendar;->get(I)I

    move-result v15

    invoke-static {v11, v15}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$2300(Lcom/app/orsozoxi/MainActivity_kholagy_baker;I)Ljava/lang/String;

    move-result-object v11

    .line 1456
    invoke-virtual/range {v4 .. v11}, Lcom/app/orsozoxi/katamarsReaders;->calculateEvents(IIIIIILjava/lang/String;)Ljava/lang/String;

    .line 1459
    iget-object v4, v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {v4}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$2400(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Lcom/app/orsozoxi/BakeAshyarReaders;

    move-result-object v15

    invoke-virtual {v1, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v16

    invoke-virtual {v1, v12}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v17

    invoke-virtual {v1, v13}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v18

    .line 1460
    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v19

    invoke-virtual {v2, v12}, Ljava/util/Calendar;->get(I)I

    move-result v20

    invoke-virtual {v2, v13}, Ljava/util/Calendar;->get(I)I

    move-result v21

    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-virtual {v2, v14}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-static {v3, v2}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$2300(Lcom/app/orsozoxi/MainActivity_kholagy_baker;I)Ljava/lang/String;

    move-result-object v22

    .line 1459
    invoke-virtual/range {v15 .. v22}, Lcom/app/orsozoxi/BakeAshyarReaders;->calculateEvents(IIIIIILjava/lang/String;)Ljava/lang/String;

    .line 1463
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {v2, v13}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$2500(Lcom/app/orsozoxi/MainActivity_kholagy_baker;Z)V

    .line 1465
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Eiiiiiiiiiiid="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {v4}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$2400(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Lcom/app/orsozoxi/BakeAshyarReaders;

    move-result-object v4

    iget-object v4, v4, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "orso"

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1469
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-virtual {v2}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$2600(Lcom/app/orsozoxi/MainActivity_kholagy_baker;Landroid/content/Context;)V

    .line 1472
    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {v2, v1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$2702(Lcom/app/orsozoxi/MainActivity_kholagy_baker;Lcom/ibm/icu/util/CopticCalendar;)Lcom/ibm/icu/util/CopticCalendar;

    .line 1474
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {v2}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$2400(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Lcom/app/orsozoxi/BakeAshyarReaders;

    move-result-object v2

    iget-object v2, v2, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1478
    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-virtual {v1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$2600(Lcom/app/orsozoxi/MainActivity_kholagy_baker;Landroid/content/Context;)V

    .line 1481
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "monthh"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$1800(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 1484
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1
.end method

.method synthetic lambda$onDateSet$1$com-app-orsozoxi-MainActivity_kholagy_baker$9(Ljava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1490
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$2000(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Landroid/app/ProgressDialog;

    move-result-object p1

    invoke-static {p1}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    .line 1491
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$100(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->setSpinner(Lcom/app/orsozoxi/KholgayBeans/kholagyItem;)V

    return-void
.end method

.method public onDateSet(Landroid/widget/DatePicker;III)V
    .locals 8

    .line 1387
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {p1, p2}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$1702(Lcom/app/orsozoxi/MainActivity_kholagy_baker;I)I

    .line 1389
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {p1, p3}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$1802(Lcom/app/orsozoxi/MainActivity_kholagy_baker;I)I

    .line 1390
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {p1, p4}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$1902(Lcom/app/orsozoxi/MainActivity_kholagy_baker;I)I

    .line 1392
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    const/16 p2, 0xb

    .line 1393
    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    move-result p3

    invoke-virtual {p1, p2, p3}, Ljava/util/Calendar;->set(II)V

    .line 1394
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p3

    .line 1396
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {p4}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$1900(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)I

    move-result p4

    const/4 v0, 0x5

    invoke-virtual {p3, v0, p4}, Ljava/util/Calendar;->set(II)V

    .line 1397
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {p4}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$1800(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)I

    move-result p4

    const/4 v1, 0x2

    invoke-virtual {p3, v1, p4}, Ljava/util/Calendar;->set(II)V

    .line 1398
    iget-object p4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {p4}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$1700(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)I

    move-result p4

    const/4 v1, 0x1

    invoke-virtual {p3, v1, p4}, Ljava/util/Calendar;->set(II)V

    .line 1399
    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    move-result p4

    invoke-virtual {p3, p2, p4}, Ljava/util/Calendar;->set(II)V

    const/16 p4, 0xc

    .line 1400
    invoke-virtual {p1, p4}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {p3, p4, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v2, 0xd

    .line 1401
    invoke-virtual {p1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {p3, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 1403
    invoke-virtual {p3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/32 v5, 0x5265c00

    .line 1405
    div-long/2addr v3, v5

    .line 1407
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 1409
    new-instance v4, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v4}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    .line 1411
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "dayssdayy"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {v7}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$1900(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1413
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "dayssthatDay"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1414
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "daysstoday"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1416
    new-instance v5, Ljava/text/SimpleDateFormat;

    const-string v6, "MMM dd , yyyy hh:mm:ss a"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const/4 v6, 0x6

    .line 1419
    :try_start_0
    invoke-virtual {p3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/ibm/icu/util/CopticCalendar;->setTime(Ljava/util/Date;)V
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1421
    :catch_0
    invoke-virtual {v4, v6}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    add-int/2addr v5, v3

    invoke-virtual {v4, v6, v5}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 1422
    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v4, p2, v3}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 1423
    invoke-virtual {p1, p4}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {v4, p4, p2}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 1424
    invoke-virtual {p1, v2}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {v4, v2, p1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 1427
    :goto_0
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "dayssthatDayCoptic"

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object p4

    invoke-virtual {p4}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1428
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "dayssthatDayCopticDay"

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1431
    invoke-virtual {v4}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1433
    invoke-virtual {v4}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1434
    invoke-virtual {v4, v6}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p1

    sub-int/2addr p1, v1

    invoke-virtual {v4, v6, p1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    goto :goto_1

    .line 1436
    :cond_0
    invoke-virtual {v4, v6}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p1

    add-int/2addr p1, v1

    invoke-virtual {v4, v6, p1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 1438
    :goto_1
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "dayssthatDayCopticUpdated"

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object p4

    invoke-virtual {p4}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1439
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "dayssthatDayCopticDayUpdated"

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1448
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    const p2, 0x7f12035f

    .line 1449
    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 1448
    invoke-static {p1, p2}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->showLoadingDialog(Landroid/app/Activity;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$2002(Lcom/app/orsozoxi/MainActivity_kholagy_baker;Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;

    .line 1451
    new-instance p1, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, v4, p3}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;Lcom/ibm/icu/util/CopticCalendar;Ljava/util/Calendar;)V

    invoke-static {p1}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object p1

    .line 1486
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 1487
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;)V

    .line 1488
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method
