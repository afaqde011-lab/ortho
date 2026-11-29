.class public Lcom/app/orsozoxi/MainActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "MainActivity.java"

# interfaces
.implements Lcom/app/orsozoxi/Views/CircleLayout$OnItemSelectedListener;
.implements Lcom/app/orsozoxi/Views/CircleLayout$OnItemClickListener;
.implements Lcom/app/orsozoxi/Views/CircleLayout$OnRotationFinishedListener;
.implements Lcom/app/orsozoxi/Views/CircleLayout$OnCenterClickListener;
.implements Landroid/view/View$OnClickListener;


# instance fields
.field isShowCanta:Z

.field mCallbackManager:Lcom/facebook/CallbackManager;

.field private mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

.field msg:Ljava/lang/String;

.field private final requestPermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private selectedTextView:Landroid/widget/TextView;

.field private snowFlakesLayout:Lcom/app/orsozoxi/Views/SnowFlakesLayout;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 80
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 87
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity;->isShowCanta:Z

    .line 90
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;-><init>()V

    new-instance v1, Lcom/app/orsozoxi/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/app/orsozoxi/MainActivity$$ExternalSyntheticLambda0;-><init>()V

    .line 91
    invoke-virtual {p0, v0, v1}, Lcom/app/orsozoxi/MainActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity;->requestPermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 927
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity;->msg:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/MainActivity;)Lcom/github/clans/fab/FloatingActionMenu;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/MainActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity;->manageDailyMessage()V

    return-void
.end method

.method private askNotificationPermission()V
    .locals 3

    .line 200
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_2

    .line 201
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 204
    :cond_0
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 209
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f120328

    .line 211
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f120327

    .line 213
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12032c

    .line 214
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/MainActivity$4;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivity$4;-><init>(Lcom/app/orsozoxi/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f120080

    .line 228
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/MainActivity$5;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivity$5;-><init>(Lcom/app/orsozoxi/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 234
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 237
    :cond_1
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity;->requestPermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {v1, v0}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private checkFirstTimeRandom()V
    .locals 24

    move-object/from16 v0, p0

    .line 644
    new-instance v1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/Beans/RandomDaily;

    invoke-direct {v1, v0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 646
    invoke-virtual {v1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Beans/RandomDaily;

    .line 648
    const-string v2, " is null!"

    const-string v3, "Ringtone at position "

    const-string v4, "MainActivity"

    const/4 v9, 0x7

    const v10, 0x7f120393

    const v11, 0x7f120422

    const/16 v12, 0xc

    const/4 v13, 0x4

    const-string v14, ""

    const/16 v15, 0xb

    const/16 v16, 0x6

    const/4 v5, 0x0

    const/16 v17, 0x1

    const/16 v18, 0x5

    .line 684
    invoke-static/range {v17 .. v17}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    if-nez v1, :cond_4

    .line 649
    new-instance v1, Landroid/media/RingtoneManager;

    invoke-direct {v1, v0}, Landroid/media/RingtoneManager;-><init>(Landroid/app/Activity;)V

    .line 651
    invoke-virtual {v1, v13}, Landroid/media/RingtoneManager;->setType(I)V

    .line 653
    invoke-virtual {v1}, Landroid/media/RingtoneManager;->getCursor()Landroid/database/Cursor;

    move-result-object v19

    .line 655
    invoke-interface/range {v19 .. v19}, Landroid/database/Cursor;->getCount()I

    move-result v20

    const/16 v21, 0x3

    add-int/lit8 v7, v20, 0x1

    new-array v7, v7, [Ljava/lang/String;

    .line 656
    invoke-virtual {v0, v11}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v7, v5

    .line 657
    invoke-interface/range {v19 .. v19}, Landroid/database/Cursor;->getCount()I

    move-result v11

    add-int/lit8 v11, v11, 0x1

    new-array v11, v11, [Ljava/lang/String;

    .line 658
    aput-object v14, v11, v5

    .line 660
    invoke-interface/range {v19 .. v19}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v20

    if-eqz v20, :cond_3

    const/16 v20, 0x2

    .line 662
    :goto_0
    invoke-interface/range {v19 .. v19}, Landroid/database/Cursor;->getPosition()I

    move-result v8

    move/from16 v22, v13

    .line 663
    invoke-virtual {v1, v8}, Landroid/media/RingtoneManager;->getRingtone(I)Landroid/media/Ringtone;

    move-result-object v13

    if-eqz v13, :cond_0

    add-int/lit8 v23, v8, 0x1

    .line 666
    invoke-virtual {v13, v0}, Landroid/media/Ringtone;->getTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v7, v23

    goto :goto_1

    :cond_0
    add-int/lit8 v13, v8, 0x1

    .line 669
    aput-object v14, v7, v13

    .line 670
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v4, v13}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 673
    :goto_1
    invoke-virtual {v1, v8}, Landroid/media/RingtoneManager;->getRingtoneUri(I)Landroid/net/Uri;

    move-result-object v13

    add-int/lit8 v8, v8, 0x1

    if-eqz v13, :cond_1

    .line 674
    invoke-virtual {v13}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_2

    :cond_1
    move-object v13, v14

    :goto_2
    aput-object v13, v11, v8

    .line 675
    invoke-interface/range {v19 .. v19}, Landroid/database/Cursor;->moveToNext()Z

    move-result v8

    if-nez v8, :cond_2

    goto :goto_3

    :cond_2
    move/from16 v13, v22

    goto :goto_0

    :cond_3
    move/from16 v22, v13

    const/16 v20, 0x2

    .line 678
    :goto_3
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 679
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 680
    invoke-virtual {v1, v15, v15}, Ljava/util/Calendar;->set(II)V

    .line 681
    invoke-virtual {v1, v12, v5}, Ljava/util/Calendar;->set(II)V

    .line 683
    new-instance v2, Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-direct {v2}, Lcom/app/orsozoxi/Alarm/Alarm;-><init>()V

    .line 684
    invoke-virtual {v2, v6}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmActive(Ljava/lang/Boolean;)V

    .line 685
    invoke-virtual {v0, v10}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmName(Ljava/lang/String;)V

    .line 686
    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmTime(Ljava/util/Calendar;)V

    .line 687
    aget-object v1, v11, v5

    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmTonePath(Ljava/lang/String;)V

    .line 688
    invoke-virtual {v2, v6}, Lcom/app/orsozoxi/Alarm/Alarm;->setVibrate(Ljava/lang/Boolean;)V

    .line 689
    new-array v1, v9, [Lcom/app/orsozoxi/Alarm/Alarm$Day;

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->MONDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v3, v1, v5

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->TUESDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v3, v1, v17

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->WEDNESDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v3, v1, v20

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->THURSDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v3, v1, v21

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->FRIDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v3, v1, v22

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->SATURDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v3, v1, v18

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->SUNDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v3, v1, v16

    .line 690
    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Alarm/Alarm;->setDays([Lcom/app/orsozoxi/Alarm/Alarm$Day;)V

    .line 692
    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/app/orsozoxi/Alarm/Database/Database;->init(Landroid/content/Context;)V

    .line 693
    invoke-static {v2}, Lcom/app/orsozoxi/Alarm/Database/Database;->create(Lcom/app/orsozoxi/Alarm/Alarm;)J

    .line 694
    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivity;->callMathAlarmScheduleService()V

    .line 695
    new-instance v1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/Beans/RandomDaily;

    invoke-direct {v1, v0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 697
    new-instance v2, Lcom/app/orsozoxi/Beans/RandomDaily;

    invoke-direct {v2}, Lcom/app/orsozoxi/Beans/RandomDaily;-><init>()V

    .line 698
    invoke-virtual {v2, v15}, Lcom/app/orsozoxi/Beans/RandomDaily;->setHours(I)V

    .line 699
    invoke-virtual {v2, v5}, Lcom/app/orsozoxi/Beans/RandomDaily;->setMinutes(I)V

    .line 701
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    return-void

    :cond_4
    move/from16 v22, v13

    const/16 v20, 0x2

    const/16 v21, 0x3

    .line 703
    invoke-virtual {v1}, Lcom/app/orsozoxi/Beans/RandomDaily;->getHours()I

    move-result v1

    if-ne v1, v15, :cond_9

    .line 704
    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/app/orsozoxi/Alarm/Database/Database;->init(Landroid/content/Context;)V

    .line 705
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Database/Database;->deleteAll()I

    .line 707
    new-instance v1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v7, Lcom/app/orsozoxi/Beans/RandomDaily;

    invoke-direct {v1, v0, v7}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 709
    new-instance v7, Lcom/app/orsozoxi/Beans/RandomDaily;

    invoke-direct {v7}, Lcom/app/orsozoxi/Beans/RandomDaily;-><init>()V

    .line 710
    invoke-virtual {v7, v12}, Lcom/app/orsozoxi/Beans/RandomDaily;->setHours(I)V

    .line 711
    invoke-virtual {v7, v5}, Lcom/app/orsozoxi/Beans/RandomDaily;->setMinutes(I)V

    .line 712
    invoke-virtual {v1, v7}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    .line 714
    new-instance v1, Landroid/media/RingtoneManager;

    invoke-direct {v1, v0}, Landroid/media/RingtoneManager;-><init>(Landroid/app/Activity;)V

    move/from16 v7, v22

    .line 716
    invoke-virtual {v1, v7}, Landroid/media/RingtoneManager;->setType(I)V

    .line 718
    invoke-virtual {v1}, Landroid/media/RingtoneManager;->getCursor()Landroid/database/Cursor;

    move-result-object v7

    .line 720
    invoke-interface {v7}, Landroid/database/Cursor;->getCount()I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    new-array v8, v8, [Ljava/lang/String;

    .line 721
    invoke-virtual {v0, v11}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v5

    .line 722
    invoke-interface {v7}, Landroid/database/Cursor;->getCount()I

    move-result v11

    add-int/lit8 v11, v11, 0x1

    new-array v11, v11, [Ljava/lang/String;

    .line 723
    aput-object v14, v11, v5

    .line 725
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v13

    if-eqz v13, :cond_8

    .line 727
    :goto_4
    invoke-interface {v7}, Landroid/database/Cursor;->getPosition()I

    move-result v13

    .line 728
    invoke-virtual {v1, v13}, Landroid/media/RingtoneManager;->getRingtone(I)Landroid/media/Ringtone;

    move-result-object v9

    if-eqz v9, :cond_5

    add-int/lit8 v23, v13, 0x1

    .line 731
    invoke-virtual {v9, v0}, Landroid/media/Ringtone;->getTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v23

    goto :goto_5

    :cond_5
    add-int/lit8 v9, v13, 0x1

    .line 734
    aput-object v14, v8, v9

    .line 735
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 738
    :goto_5
    invoke-virtual {v1, v13}, Landroid/media/RingtoneManager;->getRingtoneUri(I)Landroid/net/Uri;

    move-result-object v9

    add-int/lit8 v13, v13, 0x1

    if-eqz v9, :cond_6

    .line 739
    invoke-virtual {v9}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_6

    :cond_6
    move-object v9, v14

    :goto_6
    aput-object v9, v11, v13

    .line 740
    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z

    move-result v9

    if-nez v9, :cond_7

    goto :goto_7

    :cond_7
    const/4 v9, 0x7

    goto :goto_4

    .line 743
    :cond_8
    :goto_7
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 744
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 745
    invoke-virtual {v1, v15, v15}, Ljava/util/Calendar;->set(II)V

    .line 746
    invoke-virtual {v1, v12, v5}, Ljava/util/Calendar;->set(II)V

    .line 748
    new-instance v2, Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-direct {v2}, Lcom/app/orsozoxi/Alarm/Alarm;-><init>()V

    .line 749
    invoke-virtual {v2, v6}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmActive(Ljava/lang/Boolean;)V

    .line 750
    invoke-virtual {v0, v10}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmName(Ljava/lang/String;)V

    .line 751
    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmTime(Ljava/util/Calendar;)V

    .line 752
    aget-object v1, v11, v5

    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Alarm/Alarm;->setAlarmTonePath(Ljava/lang/String;)V

    .line 753
    invoke-virtual {v2, v6}, Lcom/app/orsozoxi/Alarm/Alarm;->setVibrate(Ljava/lang/Boolean;)V

    const/4 v1, 0x7

    .line 754
    new-array v1, v1, [Lcom/app/orsozoxi/Alarm/Alarm$Day;

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->MONDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v3, v1, v5

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->TUESDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v3, v1, v17

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->WEDNESDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v3, v1, v20

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->THURSDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v3, v1, v21

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->FRIDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    const/16 v22, 0x4

    aput-object v3, v1, v22

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->SATURDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v3, v1, v18

    sget-object v3, Lcom/app/orsozoxi/Alarm/Alarm$Day;->SUNDAY:Lcom/app/orsozoxi/Alarm/Alarm$Day;

    aput-object v3, v1, v16

    .line 755
    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Alarm/Alarm;->setDays([Lcom/app/orsozoxi/Alarm/Alarm$Day;)V

    .line 757
    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/app/orsozoxi/Alarm/Database/Database;->init(Landroid/content/Context;)V

    .line 758
    invoke-static {v2}, Lcom/app/orsozoxi/Alarm/Database/Database;->create(Lcom/app/orsozoxi/Alarm/Alarm;)J

    .line 759
    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivity;->callMathAlarmScheduleService()V

    :cond_9
    return-void
.end method

.method private copyDataBases()V
    .locals 3

    .line 357
    const-string/jumbo v0, "sqlcipher"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 358
    invoke-static {p0}, Lcom/app/orsozoxi/app;->getSqKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->getInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;

    move-result-object v0

    .line 360
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/database_v2_/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->CopyDataBaseFromAsset(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 362
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    return-void
.end method

.method private copyDatabasesTask()V
    .locals 3

    .line 298
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    const v1, 0x7f12035f

    .line 299
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 300
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    const/4 v1, 0x0

    .line 301
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 302
    new-instance v1, Lcom/app/orsozoxi/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/MainActivity;)V

    invoke-static {v1}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v1

    .line 307
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v1

    .line 308
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/app/orsozoxi/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/app/orsozoxi/MainActivity;Landroid/app/ProgressDialog;)V

    .line 309
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private dayOfWeek(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 866
    const-string p1, "Sun"

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 868
    const-string p1, "Mon"

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 870
    const-string p1, "Tue"

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 872
    const-string p1, "Wed"

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    .line 874
    const-string p1, "Thu"

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    .line 876
    const-string p1, "Fri"

    return-object p1

    .line 878
    :cond_5
    const-string p1, "Sat"

    return-object p1
.end method

.method private dayOfWeekArabic(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 883
    const-string v0, "Sun"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const p1, 0x7f12044f

    .line 884
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 885
    :cond_0
    const-string v0, "Mon"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const p1, 0x7f1202a0

    .line 886
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 887
    :cond_1
    const-string v0, "Tue"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const p1, 0x7f1204b4

    .line 888
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 889
    :cond_2
    const-string v0, "Wed"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const p1, 0x7f1204c3

    .line 890
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 891
    :cond_3
    const-string v0, "Thu"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const p1, 0x7f12048c

    .line 892
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 893
    :cond_4
    const-string v0, "Fri"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const p1, 0x7f1201c3

    .line 894
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5
    const p1, 0x7f12039a

    .line 896
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getKeyHash()V
    .locals 6

    .line 424
    :try_start_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "com.app.orsozoxi"

    const/16 v2, 0x40

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 427
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 428
    const-string v5, "SHA"

    invoke-static {v5}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v5

    .line 429
    invoke-virtual {v4}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/security/MessageDigest;->update([B)V

    .line 430
    const-string v4, "KeyHash:"

    invoke-virtual {v5}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v5

    invoke-static {v5, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    :cond_0
    return-void
.end method

.method private initChristmas()V
    .locals 5

    .line 244
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x2

    .line 246
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/4 v2, 0x5

    .line 247
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const/16 v2, 0xb

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v2, :cond_0

    const/16 v2, 0x19

    if-lt v0, v2, :cond_0

    .line 250
    iput-boolean v4, p0, Lcom/app/orsozoxi/MainActivity;->isShowCanta:Z

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    const/4 v1, 0x6

    if-ge v0, v1, :cond_1

    .line 252
    iput-boolean v4, p0, Lcom/app/orsozoxi/MainActivity;->isShowCanta:Z

    goto :goto_0

    .line 254
    :cond_1
    iput-boolean v3, p0, Lcom/app/orsozoxi/MainActivity;->isShowCanta:Z

    .line 256
    :goto_0
    iget-boolean v0, p0, Lcom/app/orsozoxi/MainActivity;->isShowCanta:Z

    if-eqz v0, :cond_2

    const v0, 0x7f090209

    .line 258
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090212

    .line 259
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090409

    .line 261
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity;->snowFlakesLayout:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    .line 262
    invoke-virtual {v0}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->init()V

    .line 263
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity;->snowFlakesLayout:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    const v1, 0x2dc6c0

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->setWholeAnimateTiming(I)V

    .line 264
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity;->snowFlakesLayout:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    const/16 v1, 0x2710

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->setAnimateDuration(I)V

    .line 265
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity;->snowFlakesLayout:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    const/16 v1, 0x1f4

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->setGenerateSnowTiming(I)V

    .line 266
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity;->snowFlakesLayout:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    const/16 v1, 0x28

    invoke-virtual {v0, v1, v4}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->setRandomSnowSizeRange(II)V

    .line 267
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity;->snowFlakesLayout:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    const v1, 0x7f08032e

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->setImageResourceID(I)V

    .line 268
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity;->snowFlakesLayout:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    invoke-virtual {v0, v4}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->setEnableRandomCurving(Z)V

    .line 269
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity;->snowFlakesLayout:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    invoke-virtual {v0, v4}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->setEnableAlphaFade(Z)V

    .line 270
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity;->snowFlakesLayout:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->startSnowing()V

    .line 272
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity;->snowFlakesLayout:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    invoke-virtual {v0, v3}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method private initFloating()V
    .locals 2

    const v0, 0x7f0902a6

    .line 455
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/clans/fab/FloatingActionMenu;

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x0

    .line 456
    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setIconAnimated(Z)V

    .line 457
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setClosedOnTouchOutside(Z)V

    .line 458
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    new-instance v1, Lcom/app/orsozoxi/MainActivity$7;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity$7;-><init>(Lcom/app/orsozoxi/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setOnMenuButtonClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09019b

    .line 466
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a6

    .line 467
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a0

    .line 468
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initView()V
    .locals 2

    const v0, 0x7f090250

    .line 441
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Views/CircleLayout;

    .line 442
    invoke-virtual {v0, p0}, Lcom/app/orsozoxi/Views/CircleLayout;->setOnItemSelectedListener(Lcom/app/orsozoxi/Views/CircleLayout$OnItemSelectedListener;)V

    .line 443
    invoke-virtual {v0, p0}, Lcom/app/orsozoxi/Views/CircleLayout;->setOnItemClickListener(Lcom/app/orsozoxi/Views/CircleLayout$OnItemClickListener;)V

    .line 444
    invoke-virtual {v0, p0}, Lcom/app/orsozoxi/Views/CircleLayout;->setOnRotationFinishedListener(Lcom/app/orsozoxi/Views/CircleLayout$OnRotationFinishedListener;)V

    .line 445
    invoke-virtual {v0, p0}, Lcom/app/orsozoxi/Views/CircleLayout;->setOnCenterClickListener(Lcom/app/orsozoxi/Views/CircleLayout$OnCenterClickListener;)V

    const v1, 0x7f090256

    .line 447
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity;->selectedTextView:Landroid/widget/TextView;

    .line 449
    invoke-virtual {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->getSelectedItem()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Views/CircleImageView;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Views/CircleImageView;->getName()Ljava/lang/String;

    move-result-object v0

    .line 448
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static isExternalStorageAvailable()Z
    .locals 2

    .line 1033
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    .line 1034
    const-string v1, "mounted"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isExternalStorageReadOnly()Z
    .locals 2

    .line 1025
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    .line 1026
    const-string v1, "mounted_ro"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic lambda$new$0(Ljava/lang/Boolean;)V
    .locals 0

    .line 92
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    return-void
.end method

.method private manageDailyMessage()V
    .locals 6

    .line 931
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/Beans/DailyMsg;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 932
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Beans/DailyMsg;

    if-nez v1, :cond_0

    .line 935
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity;->readExcelFileAndReturnRandom()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity;->msg:Ljava/lang/String;

    .line 937
    invoke-direct {p0, v1, v0}, Lcom/app/orsozoxi/MainActivity;->setLastMsg(Ljava/lang/String;Lcom/app/orsozoxi/Others/SavePrefs;)V

    goto :goto_0

    .line 942
    :cond_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 944
    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    .line 946
    :try_start_0
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "MM/dd/yyyy hh:mm:ss aa"

    invoke-direct {v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 947
    invoke-virtual {v1}, Lcom/app/orsozoxi/Beans/DailyMsg;->getDateStr()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v3

    .line 949
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    .line 950
    invoke-virtual {v4, v3}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 v3, 0x6

    .line 952
    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v4, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    if-ne v5, v3, :cond_1

    const/4 v3, 0x1

    .line 953
    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v4, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    if-ne v2, v3, :cond_1

    .line 957
    invoke-virtual {v1}, Lcom/app/orsozoxi/Beans/DailyMsg;->getMessage()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity;->msg:Ljava/lang/String;

    goto :goto_0

    .line 961
    :cond_1
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity;->readExcelFileAndReturnRandom()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity;->msg:Ljava/lang/String;

    .line 963
    invoke-direct {p0, v1, v0}, Lcom/app/orsozoxi/MainActivity;->setLastMsg(Ljava/lang/String;Lcom/app/orsozoxi/Others/SavePrefs;)V
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 968
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity;->readExcelFileAndReturnRandom()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/app/orsozoxi/MainActivity;->msg:Ljava/lang/String;

    .line 970
    invoke-direct {p0, v2, v0}, Lcom/app/orsozoxi/MainActivity;->setLastMsg(Ljava/lang/String;Lcom/app/orsozoxi/Others/SavePrefs;)V

    .line 972
    invoke-virtual {v1}, Ljava/text/ParseException;->printStackTrace()V

    .line 976
    :goto_0
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity;->msg:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 978
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity;->readExcelFileAndReturnRandom()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity;->msg:Ljava/lang/String;

    .line 980
    invoke-direct {p0, v1, v0}, Lcom/app/orsozoxi/MainActivity;->setLastMsg(Ljava/lang/String;Lcom/app/orsozoxi/Others/SavePrefs;)V

    .line 983
    :cond_2
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f080287

    .line 984
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f120393

    .line 985
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity;->msg:Ljava/lang/String;

    .line 986
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f1201ad

    .line 987
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/MainActivity$16;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivity$16;-><init>(Lcom/app/orsozoxi/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f12011c

    .line 1003
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/MainActivity$15;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivity$15;-><init>(Lcom/app/orsozoxi/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1012
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private postStartUseOrsozoxi()V
    .locals 3

    .line 371
    invoke-static {}, Lcom/facebook/CallbackManager$Factory;->create()Lcom/facebook/CallbackManager;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity;->mCallbackManager:Lcom/facebook/CallbackManager;

    .line 372
    new-instance v0, Lcom/facebook/share/widget/ShareDialog;

    invoke-direct {v0, p0}, Lcom/facebook/share/widget/ShareDialog;-><init>(Landroid/app/Activity;)V

    .line 374
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity;->mCallbackManager:Lcom/facebook/CallbackManager;

    new-instance v2, Lcom/app/orsozoxi/MainActivity$6;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivity$6;-><init>(Lcom/app/orsozoxi/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/facebook/share/widget/ShareDialog;->registerCallback(Lcom/facebook/CallbackManager;Lcom/facebook/FacebookCallback;)V

    .line 392
    new-instance v1, Lcom/facebook/share/model/ShareLinkContent$Builder;

    invoke-direct {v1}, Lcom/facebook/share/model/ShareLinkContent$Builder;-><init>()V

    const-string v2, "https://fb.me/895190050590896"

    .line 393
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/facebook/share/model/ShareLinkContent$Builder;->setContentUrl(Landroid/net/Uri;)Lcom/facebook/share/model/ShareContent$Builder;

    move-result-object v1

    check-cast v1, Lcom/facebook/share/model/ShareLinkContent$Builder;

    const v2, 0x7f120043

    .line 394
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/facebook/share/model/ShareLinkContent$Builder;->setContentTitle(Ljava/lang/String;)Lcom/facebook/share/model/ShareLinkContent$Builder;

    move-result-object v1

    const-string v2, "https://www.orsozoxi.net/wp-content/uploads/2015/06/Icon-40@3x.png"

    .line 395
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/facebook/share/model/ShareLinkContent$Builder;->setImageUrl(Landroid/net/Uri;)Lcom/facebook/share/model/ShareLinkContent$Builder;

    move-result-object v1

    const-string v2, "Now, I \'m using Orsozoxi + Katamaras App"

    .line 396
    invoke-virtual {v1, v2}, Lcom/facebook/share/model/ShareLinkContent$Builder;->setContentDescription(Ljava/lang/String;)Lcom/facebook/share/model/ShareLinkContent$Builder;

    move-result-object v1

    .line 397
    invoke-virtual {v1}, Lcom/facebook/share/model/ShareLinkContent$Builder;->build()Lcom/facebook/share/model/ShareLinkContent;

    move-result-object v1

    .line 399
    invoke-virtual {v0, v1}, Lcom/facebook/share/widget/ShareDialog;->show(Ljava/lang/Object;)V

    return-void
.end method

.method private readExcelFileAndReturnRandom()Ljava/lang/String;
    .locals 10

    .line 1042
    invoke-static {}, Lcom/app/orsozoxi/MainActivity;->isExternalStorageAvailable()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/app/orsozoxi/MainActivity;->isExternalStorageReadOnly()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 1047
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1053
    :try_start_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "random.xls"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 1056
    new-instance v3, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v3, v2}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 1059
    new-instance v2, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {v2, v3}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 v3, 0x0

    .line 1062
    invoke-virtual {v2, v3}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object v2

    .line 1065
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object v2

    .line 1067
    new-instance v4, Lcom/app/orsozoxi/Others/FileExcel;

    invoke-direct {v4}, Lcom/app/orsozoxi/Others/FileExcel;-><init>()V

    .line 1069
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1070
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1071
    new-instance v5, Lcom/app/orsozoxi/Others/FileExcel;

    invoke-direct {v5}, Lcom/app/orsozoxi/Others/FileExcel;-><init>()V

    .line 1072
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/Others/FileExcel;->setRow(I)V

    .line 1074
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1075
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 1076
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object v7

    .line 1077
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 1078
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 1083
    invoke-virtual {v8}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1084
    invoke-virtual {v8}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1088
    :cond_1
    invoke-virtual {v5, v6}, Lcom/app/orsozoxi/Others/FileExcel;->setCellPos(Ljava/util/ArrayList;)V

    .line 1089
    invoke-virtual {v5, v4}, Lcom/app/orsozoxi/Others/FileExcel;->setCell(Ljava/util/ArrayList;)V

    .line 1090
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1096
    :cond_2
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 1097
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 1101
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_2
    return-object v1
.end method

.method private setLastMsg(Ljava/lang/String;Lcom/app/orsozoxi/Others/SavePrefs;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/app/orsozoxi/Others/SavePrefs<",
            "Lcom/app/orsozoxi/Beans/DailyMsg;",
            ">;)V"
        }
    .end annotation

    .line 1016
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1017
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "MM/dd/yyyy hh:mm:ss aa"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 1018
    new-instance v2, Lcom/app/orsozoxi/Beans/DailyMsg;

    invoke-direct {v2}, Lcom/app/orsozoxi/Beans/DailyMsg;-><init>()V

    .line 1019
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Beans/DailyMsg;->setDateStr(Ljava/lang/String;)V

    .line 1020
    invoke-virtual {v2, p1}, Lcom/app/orsozoxi/Beans/DailyMsg;->setMessage(Ljava/lang/String;)V

    .line 1021
    invoke-virtual {p2, v2}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected callMathAlarmScheduleService()V
    .locals 2

    .line 768
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/app/orsozoxi/Alarm/Services/AlarmServiceBroadcastReciever;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x0

    .line 769
    invoke-virtual {p0, v0, v1}, Lcom/app/orsozoxi/MainActivity;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method

.method public closeAlert()V
    .locals 3

    .line 905
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f080287

    .line 906
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f120202

    .line 907
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f120203

    .line 908
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity$14;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity$14;-><init>(Lcom/app/orsozoxi/MainActivity;)V

    const v2, 0x7f12032c

    .line 909
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f120080

    const/4 v2, 0x0

    .line 918
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public getmonth(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 837
    const-string p1, "jan"

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 839
    const-string p1, "feb"

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 841
    const-string p1, "Mar"

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 843
    const-string p1, "Apr"

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    .line 845
    const-string p1, "May"

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    .line 847
    const-string p1, "Jun"

    return-object p1

    :cond_5
    const/4 v0, 0x7

    if-ne p1, v0, :cond_6

    .line 849
    const-string p1, "Jul"

    return-object p1

    :cond_6
    const/16 v0, 0x8

    if-ne p1, v0, :cond_7

    .line 851
    const-string p1, "Aug"

    return-object p1

    :cond_7
    const/16 v0, 0x9

    if-ne p1, v0, :cond_8

    .line 853
    const-string p1, "Sep"

    return-object p1

    :cond_8
    const/16 v0, 0xa

    if-ne p1, v0, :cond_9

    .line 855
    const-string p1, "Oct"

    return-object p1

    :cond_9
    const/16 v0, 0xb

    if-ne p1, v0, :cond_a

    .line 857
    const-string p1, "Nov"

    return-object p1

    :cond_a
    const/16 v0, 0xc

    if-ne p1, v0, :cond_b

    .line 859
    const-string p1, "Dec"

    return-object p1

    .line 861
    :cond_b
    const-string p1, ""

    return-object p1
.end method

.method public getmonthArabic(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const p1, 0x7f12025f

    .line 775
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    const p1, 0x7f120263

    .line 777
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    const p1, 0x7f120264

    .line 779
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    const p1, 0x7f120265

    .line 781
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    const p1, 0x7f120266

    .line 783
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    const p1, 0x7f120267

    .line 785
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5
    const/4 v0, 0x7

    if-ne p1, v0, :cond_6

    const p1, 0x7f120268

    .line 787
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_6
    const/16 v0, 0x8

    if-ne p1, v0, :cond_7

    const p1, 0x7f120269

    .line 789
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/16 v0, 0x9

    if-ne p1, v0, :cond_8

    const p1, 0x7f12026a

    .line 791
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_8
    const/16 v0, 0xa

    if-ne p1, v0, :cond_9

    const p1, 0x7f120260

    .line 793
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9
    const/16 v0, 0xb

    if-ne p1, v0, :cond_a

    const p1, 0x7f120261

    .line 795
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_a
    const/16 v0, 0xc

    if-ne p1, v0, :cond_b

    const p1, 0x7f120262

    .line 797
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 799
    :cond_b
    const-string p1, ""

    return-object p1
.end method

.method public getmonthCoptic(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const p1, 0x7f120064

    .line 805
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    const p1, 0x7f120069

    .line 807
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    const p1, 0x7f12006a

    .line 809
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    const p1, 0x7f12006b

    .line 811
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    const p1, 0x7f12006c

    .line 813
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    const p1, 0x7f12006d

    .line 815
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5
    const/4 v0, 0x7

    if-ne p1, v0, :cond_6

    const p1, 0x7f12006e

    .line 817
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_6
    const/16 v0, 0x8

    if-ne p1, v0, :cond_7

    const p1, 0x7f12006f

    .line 819
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/16 v0, 0x9

    if-ne p1, v0, :cond_8

    const p1, 0x7f120070

    .line 821
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_8
    const/16 v0, 0xa

    if-ne p1, v0, :cond_9

    const p1, 0x7f120065

    .line 823
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9
    const/16 v0, 0xb

    if-ne p1, v0, :cond_a

    const p1, 0x7f120066

    .line 825
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_a
    const/16 v0, 0xc

    if-ne p1, v0, :cond_b

    const p1, 0x7f120067

    .line 827
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b
    const/16 v0, 0xd

    if-ne p1, v0, :cond_c

    const p1, 0x7f120068

    .line 829
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 831
    :cond_c
    const-string p1, ""

    return-object p1
.end method

.method synthetic lambda$copyDatabasesTask$1$com-app-orsozoxi-MainActivity()Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 304
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity;->copyDataBases()V

    const/4 v0, 0x0

    .line 305
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$copyDatabasesTask$2$com-app-orsozoxi-MainActivity(Landroid/app/ProgressDialog;Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    if-eqz p1, :cond_0

    .line 311
    invoke-virtual {p1}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 312
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity;->isFinishing()Z

    move-result p2

    if-nez p2, :cond_0

    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity;->isDestroyed()Z

    move-result p2

    if-nez p2, :cond_0

    .line 314
    :try_start_0
    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 316
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 404
    invoke-super {p0, p1, p2, p3}, Lcom/app/orsozoxi/BaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x4d2

    if-ne p1, v0, :cond_1

    .line 407
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 409
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity;->checkFirstTimeRandom()V

    .line 410
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity;->askNotificationPermission()V

    return-void

    .line 413
    :cond_0
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity;->askNotificationPermission()V

    return-void

    :cond_1
    if-eqz p2, :cond_2

    if-eqz p3, :cond_2

    .line 416
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity;->mCallbackManager:Lcom/facebook/CallbackManager;

    invoke-interface {v0, p1, p2, p3}, Lcom/facebook/CallbackManager;->onActivityResult(IILandroid/content/Intent;)Z

    :cond_2
    return-void
.end method

.method public onCenterClick()V
    .locals 0

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 474
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09019b

    const/4 v1, 0x0

    if-eq p1, v0, :cond_2

    const v0, 0x7f0901a0

    if-eq p1, v0, :cond_1

    const v0, 0x7f0901a6

    if-eq p1, v0, :cond_0

    return-void

    .line 482
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 484
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const v0, 0x7f120043

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nhttps://play.google.com/store/apps/details?id=com.app.orsozoxi"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->shareText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 487
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 488
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/app/orsozoxi/MainActivity$8;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity$8;-><init>(Lcom/app/orsozoxi/MainActivity;)V

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 477
    :cond_2
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 478
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/app/orsozoxi/MainActivity_About;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 479
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 9

    .line 101
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c003a

    .line 102
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->setContentView(I)V

    const p1, 0x7f0904be

    .line 105
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f120043

    .line 106
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 108
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/MainActivity$1;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/MainActivity$1;-><init>(Lcom/app/orsozoxi/MainActivity;Z)V

    invoke-virtual {p1, p0, v0}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    const p1, 0x7f0900d4

    .line 123
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 124
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v2, 0x7f0c00bd

    .line 125
    invoke-virtual {v0, v2}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v2, 0x0

    .line 126
    invoke-virtual {p1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 127
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v3, 0x7f090245

    .line 128
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ExpandableListView;

    .line 129
    new-instance v4, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v5, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v6, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v4, p0, p0, v5, v6}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 131
    invoke-virtual {v3, v4}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 132
    new-instance v3, Lcom/app/orsozoxi/MainActivity$2;

    invoke-direct {v3, p0, v0}, Lcom/app/orsozoxi/MainActivity$2;-><init>(Lcom/app/orsozoxi/MainActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090206

    .line 141
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 142
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/MainActivity$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity$3;-><init>(Lcom/app/orsozoxi/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0904c1

    .line 149
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f0904b5

    .line 150
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 152
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    const/16 v3, 0xb

    .line 153
    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V

    .line 154
    new-instance v3, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v3}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    .line 156
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x7

    invoke-virtual {v2, v5}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-direct {p0, v5}, Lcom/app/orsozoxi/MainActivity;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/app/orsozoxi/MainActivity;->dayOfWeekArabic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x5

    invoke-virtual {v2, v6}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    invoke-virtual {v2, v7}, Ljava/util/Calendar;->get(I)I

    move-result v8

    add-int/2addr v8, v1

    invoke-virtual {p0, v8}, Lcom/app/orsozoxi/MainActivity;->getmonthArabic(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/MainActivity;->getmonthCoptic(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity;->initView()V

    .line 162
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 163
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 164
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "package:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/16 v0, 0x4d2

    .line 165
    invoke-virtual {p0, p1, v0}, Lcom/app/orsozoxi/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 168
    :cond_0
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity;->checkFirstTimeRandom()V

    .line 169
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity;->askNotificationPermission()V

    .line 182
    :goto_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/facebook/FacebookSdk;->sdkInitialize(Landroid/content/Context;)V

    .line 184
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity;->initFloating()V

    .line 185
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity;->initChristmas()V

    .line 187
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->isPlay_Store()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 188
    new-instance p1, Lcom/app/orsozoxi/Others/RateThisApp$Config;

    const/4 v0, 0x3

    invoke-direct {p1, v0, v6}, Lcom/app/orsozoxi/Others/RateThisApp$Config;-><init>(II)V

    invoke-static {p1}, Lcom/app/orsozoxi/Others/RateThisApp;->init(Lcom/app/orsozoxi/Others/RateThisApp$Config;)V

    .line 193
    :cond_1
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity;->copyDatabasesTask()V

    return-void
.end method

.method public onItemClick(Landroid/view/View;Ljava/lang/String;)V
    .locals 2

    .line 519
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-wide/16 v0, 0x1f4

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    return-void

    .line 582
    :pswitch_1
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance p2, Lcom/app/orsozoxi/MainActivity$13;

    invoke-direct {p2, p0}, Lcom/app/orsozoxi/MainActivity$13;-><init>(Lcom/app/orsozoxi/MainActivity;)V

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 564
    :pswitch_2
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/app/orsozoxi/TabMessagesActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 565
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 569
    :pswitch_3
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance p2, Lcom/app/orsozoxi/MainActivity$12;

    invoke-direct {p2, p0}, Lcom/app/orsozoxi/MainActivity$12;-><init>(Lcom/app/orsozoxi/MainActivity;)V

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 538
    :pswitch_4
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance p2, Lcom/app/orsozoxi/MainActivity$10;

    invoke-direct {p2, p0}, Lcom/app/orsozoxi/MainActivity$10;-><init>(Lcom/app/orsozoxi/MainActivity;)V

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 551
    :pswitch_5
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance p2, Lcom/app/orsozoxi/MainActivity$11;

    invoke-direct {p2, p0}, Lcom/app/orsozoxi/MainActivity$11;-><init>(Lcom/app/orsozoxi/MainActivity;)V

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 522
    :pswitch_6
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance p2, Lcom/app/orsozoxi/MainActivity$9;

    invoke-direct {p2, p0}, Lcom/app/orsozoxi/MainActivity$9;-><init>(Lcom/app/orsozoxi/MainActivity;)V

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f09024f
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onItemSelected(Landroid/view/View;Ljava/lang/String;)V
    .locals 1

    .line 598
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity;->selectedTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, 0x7f09024f

    .line 600
    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/View;->setSelected(Z)V

    const p2, 0x7f090251

    .line 601
    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/view/View;->setSelected(Z)V

    const p2, 0x7f090252

    .line 602
    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/view/View;->setSelected(Z)V

    const p2, 0x7f090253

    .line 603
    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/view/View;->setSelected(Z)V

    const p2, 0x7f090255

    .line 604
    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/view/View;->setSelected(Z)V

    const p2, 0x7f090254

    .line 605
    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/view/View;->setSelected(Z)V

    .line 606
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    return-void
.end method

.method public onPause()V
    .locals 0

    .line 923
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 634
    invoke-static {p0}, Lcom/app/orsozoxi/AppLeftSlider;->setCurrentActivity(Landroid/app/Activity;)V

    .line 635
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity;->snowFlakesLayout:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/app/orsozoxi/MainActivity;->isShowCanta:Z

    if-eqz v1, :cond_0

    .line 636
    invoke-virtual {v0}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->startSnowing()V

    .line 638
    :cond_0
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onResume()V

    return-void
.end method

.method public onRotationFinished(Landroid/view/View;Ljava/lang/String;)V
    .locals 4

    .line 508
    new-instance p2, Landroid/view/animation/RotateAnimation;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    .line 509
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    const/4 v2, 0x0

    const/high16 v3, 0x43b40000    # 360.0f

    invoke-direct {p2, v2, v3, v0, v1}, Landroid/view/animation/RotateAnimation;-><init>(FFFF)V

    const-wide/16 v0, 0xfa

    .line 510
    invoke-virtual {p2, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 511
    invoke-virtual {p1, p2}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    const p1, 0x7f09000d

    .line 512
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f080090

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    return-void
.end method

.method protected onStart()V
    .locals 1

    .line 286
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onStart()V

    .line 287
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->isPlay_Store()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 289
    invoke-static {p0}, Lcom/app/orsozoxi/Others/RateThisApp;->onStart(Landroid/content/Context;)V

    .line 291
    invoke-static {p0}, Lcom/app/orsozoxi/Others/RateThisApp;->showRateDialogIfNeeded(Landroid/content/Context;)Z

    :cond_0
    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 278
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onStop()V

    .line 280
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity;->snowFlakesLayout:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/app/orsozoxi/MainActivity;->isShowCanta:Z

    if-eqz v1, :cond_0

    .line 281
    invoke-virtual {v0}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->stopSnowing()V

    :cond_0
    return-void
.end method
