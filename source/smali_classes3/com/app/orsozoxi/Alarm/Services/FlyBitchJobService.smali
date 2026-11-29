.class public Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;
.super Landroidx/core/app/JobIntentService;
.source "FlyBitchJobService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$BubblesServiceBinder;
    }
.end annotation


# static fields
.field static final JOB_ID:I = 0x3ed

.field private static alarm:Lcom/app/orsozoxi/Alarm/Alarm;


# instance fields
.field private binder:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$BubblesServiceBinder;

.field private bubbles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;",
            ">;"
        }
    .end annotation
.end field

.field private bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

.field private context:Landroid/content/Context;

.field private layoutCoordinator:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

.field private mediaPlayer:Landroid/media/MediaPlayer;

.field private vibrator:Landroid/os/Vibrator;

.field private windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 72
    invoke-direct {p0}, Landroidx/core/app/JobIntentService;-><init>()V

    .line 74
    new-instance v0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$BubblesServiceBinder;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$BubblesServiceBinder;-><init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->binder:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$BubblesServiceBinder;

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->bubbles:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;II)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 72
    invoke-direct {p0, p1, p2}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->buildLayoutParamsForBubble(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)Landroid/view/WindowManager;
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)Landroid/content/Context;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)Landroid/os/Vibrator;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->vibrator:Landroid/os/Vibrator;

    return-object p0
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)Landroid/media/MediaPlayer;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->mediaPlayer:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)Ljava/util/List;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->bubbles:Ljava/util/List;

    return-object p0
.end method

.method private addNewBubble(ILjava/lang/String;)V
    .locals 4

    .line 277
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c006f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    const v1, 0x7f0903d3

    .line 278
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ScrollView;

    const v2, 0x7f0900d0

    .line 280
    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    new-instance v3, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$1;

    invoke-direct {v3, p0, p2, v1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$1;-><init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;Ljava/lang/String;Landroid/widget/ScrollView;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 299
    new-instance v2, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$2;

    invoke-direct {v2, p0, v1, v0, p2}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$2;-><init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;Landroid/widget/ScrollView;Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 354
    new-instance p2, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$3;

    invoke-direct {p2, p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$3;-><init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)V

    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->setOnBubbleRemoveListener(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout$OnBubbleRemoveListener;)V

    const/16 p2, 0x3c

    const/16 v1, 0x14

    .line 358
    invoke-virtual {p0, v0, p2, v1, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->addBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;III)V

    const p2, 0x7f0904b8

    .line 360
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 361
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p1, 0x8

    .line 362
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private addViewToWindow(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;)V
    .locals 2

    .line 477
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$5;

    invoke-direct {v1, p0, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$5;-><init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private buildLayoutParamsForBubble(II)Landroid/view/WindowManager$LayoutParams;
    .locals 7

    .line 489
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    const/16 v0, 0x7f6

    goto :goto_0

    :cond_0
    const/16 v0, 0x7d2

    :goto_0
    move v4, v0

    .line 496
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/16 v5, 0x8

    const/4 v6, -0x2

    const/4 v2, -0x2

    const/4 v3, -0x2

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const v0, 0x800033

    .line 502
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 503
    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 504
    iput p2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    return-object v1
.end method

.method private buildLayoutParamsForTrash()Landroid/view/WindowManager$LayoutParams;
    .locals 7

    .line 513
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    const/16 v0, 0x7f6

    goto :goto_0

    :cond_0
    const/16 v0, 0x7d2

    :goto_0
    move v4, v0

    .line 519
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/16 v5, 0x8

    const/4 v6, -0x2

    const/4 v2, -0x1

    const/4 v3, -0x1

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/4 v0, 0x0

    .line 525
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 526
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    return-object v1
.end method

.method public static canDrawOverlays(Landroid/content/Context;)Z
    .locals 10

    .line 106
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-lt v0, v1, :cond_0

    .line 107
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 109
    :cond_0
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const/4 v2, 0x0

    .line 111
    :try_start_0
    const-string/jumbo v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    if-nez v0, :cond_2

    return v2

    .line 113
    :cond_2
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 114
    new-instance v4, Landroid/view/WindowManager$LayoutParams;

    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1a

    if-lt p0, v5, :cond_3

    const/16 p0, 0x7f6

    goto :goto_0

    :cond_3
    const/16 p0, 0x7d3

    :goto_0
    move v7, p0

    const/16 v8, 0x18

    const/4 v9, -0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 115
    invoke-direct/range {v4 .. v9}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 117
    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    invoke-interface {v0, v3, v4}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    invoke-interface {v0, v3}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 122
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return v2
.end method

.method private configureBubblesService()V
    .locals 1

    const v0, 0x7f0c0070

    .line 271
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->addTrash(I)V

    return-void
.end method

.method public static enqueueWork(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 99
    new-instance v0, Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-direct {v0}, Lcom/app/orsozoxi/Alarm/Alarm;-><init>()V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    .line 100
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "alarm"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Alarm/Alarm;

    sput-object v0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    .line 101
    const-class v0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

    const/16 v1, 0x3ed

    invoke-static {p0, v0, v1, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->enqueueWork(Landroid/content/Context;Ljava/lang/Class;ILandroid/content/Intent;)V

    return-void
.end method

.method private getWindowManager()Landroid/view/WindowManager;
    .locals 1

    .line 439
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->windowManager:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    .line 440
    const-string/jumbo v0, "window"

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->windowManager:Landroid/view/WindowManager;

    .line 443
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->windowManager:Landroid/view/WindowManager;

    return-object v0
.end method

.method private initializeLayoutCoordinator()V
    .locals 2

    .line 471
    new-instance v0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;-><init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;)V

    .line 472
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;->setWindowManager(Landroid/view/WindowManager;)Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    .line 473
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;->setTrashView(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;)Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;->build()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->layoutCoordinator:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    return-void
.end method

.method public static isExternalStorageAvailable()Z
    .locals 2

    .line 543
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    .line 544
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

    .line 535
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    .line 536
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

.method private readExcelFileAndReturnRandom()Ljava/lang/String;
    .locals 10

    .line 552
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->isExternalStorageAvailable()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->isExternalStorageReadOnly()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 557
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 563
    :try_start_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "random.xls"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 566
    new-instance v3, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v3, v2}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 569
    new-instance v2, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {v2, v3}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 v3, 0x0

    .line 572
    invoke-virtual {v2, v3}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object v2

    .line 575
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object v2

    .line 577
    new-instance v4, Lcom/app/orsozoxi/Others/FileExcel;

    invoke-direct {v4}, Lcom/app/orsozoxi/Others/FileExcel;-><init>()V

    .line 579
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 580
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 581
    new-instance v5, Lcom/app/orsozoxi/Others/FileExcel;

    invoke-direct {v5}, Lcom/app/orsozoxi/Others/FileExcel;-><init>()V

    .line 582
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/Others/FileExcel;->setRow(I)V

    .line 584
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 585
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 586
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object v7

    .line 587
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 588
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 593
    invoke-virtual {v8}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 594
    invoke-virtual {v8}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 598
    :cond_1
    invoke-virtual {v5, v6}, Lcom/app/orsozoxi/Others/FileExcel;->setCellPos(Ljava/util/ArrayList;)V

    .line 599
    invoke-virtual {v5, v4}, Lcom/app/orsozoxi/Others/FileExcel;->setCell(Ljava/util/ArrayList;)V

    .line 600
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 606
    :cond_2
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 607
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

    .line 611
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_2
    return-object v1
.end method

.method private recycleBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V
    .locals 2

    .line 399
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;

    invoke-direct {v1, p0, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$4;-><init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private sendNotification(Ljava/lang/String;I)V
    .locals 5

    .line 223
    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->context:Landroid/content/Context;

    const-string v0, "notification"

    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/NotificationManager;

    .line 226
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const/4 v2, 0x1

    const-string v3, "orso_id_01"

    if-lt v0, v1, :cond_0

    .line 227
    const-string v0, "My Notifications"

    const/4 v1, 0x3

    invoke-static {v3, v0, v1}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/String;Ljava/lang/CharSequence;I)Landroid/app/NotificationChannel;

    move-result-object v0

    .line 230
    const-string v1, "Channel"

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Ljava/lang/String;)V

    .line 231
    invoke-static {v0, v2}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Z)V

    const/high16 v1, -0x10000

    .line 232
    invoke-static {v0, v1}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;I)V

    .line 234
    invoke-static {v0, v2}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/app/NotificationChannel;Z)V

    .line 235
    invoke-static {p2, v0}, Lcom/app/orsozoxi/Alarm/Alarm$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationManager;Landroid/app/NotificationChannel;)V

    .line 237
    :cond_0
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->context:Landroid/content/Context;

    invoke-direct {v0, v1, v3}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 243
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lcom/app/orsozoxi/Alarm/AlarmActivity;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v3, 0x14000000

    const/4 v4, 0x0

    invoke-static {p0, v4, v1, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 252
    const-string v3, "promo"

    invoke-virtual {v0, v3}, Landroidx/core/app/NotificationCompat$Builder;->setCategory(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    const-string/jumbo v4, "\u0627\u0644\u0631\u0633\u0627\u0644\u0629 \u0627\u0644\u064a\u0648\u0645\u064a\u0629"

    .line 253
    invoke-virtual {v3, v4}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    .line 254
    invoke-virtual {v3, p1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    const/high16 v3, 0x7f0f0000

    .line 255
    invoke-virtual {p1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 256
    invoke-virtual {p1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 257
    invoke-virtual {p1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setVisibility(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 259
    invoke-virtual {p1, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 260
    invoke-virtual {p1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    const/4 v1, -0x1

    .line 261
    invoke-virtual {p1, v1}, Landroidx/core/app/NotificationCompat$Builder;->setDefaults(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    .line 264
    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 267
    invoke-virtual {p2, v2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

.method private startAlarm()V
    .locals 3

    .line 189
    sget-object v0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    if-eqz v0, :cond_0

    .line 191
    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Alarm;->getVibrate()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 192
    const-string/jumbo v0, "vibrator"

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->vibrator:Landroid/os/Vibrator;

    const-wide/16 v1, 0x3e8

    .line 195
    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate(J)V

    .line 198
    :cond_0
    sget-object v0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTonePath()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTonePath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 199
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->mediaPlayer:Landroid/media/MediaPlayer;

    const/high16 v1, 0x3f800000    # 1.0f

    .line 202
    :try_start_0
    invoke-virtual {v0, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 203
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->mediaPlayer:Landroid/media/MediaPlayer;

    sget-object v1, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    .line 204
    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTonePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 203
    invoke-virtual {v0, p0, v1}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 205
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 206
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 207
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    .line 208
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 211
    :catch_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    :cond_1
    return-void
.end method


# virtual methods
.method public addBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;III)V
    .locals 0

    .line 447
    invoke-direct {p0, p2, p3}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->buildLayoutParamsForBubble(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    .line 449
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->setWindowManager(Landroid/view/WindowManager;)V

    .line 450
    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->setViewParams(Landroid/view/WindowManager$LayoutParams;)V

    .line 451
    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->layoutCoordinator:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->setLayoutCoordinator(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;)V

    .line 452
    invoke-virtual {p1, p4}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->setId(I)V

    .line 453
    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->bubbles:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 454
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->addViewToWindow(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;)V

    return-void
.end method

.method addTrash(I)V
    .locals 3

    if-eqz p1, :cond_0

    .line 459
    new-instance v0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    .line 460
    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->windowManager:Landroid/view/WindowManager;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->setWindowManager(Landroid/view/WindowManager;)V

    .line 461
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->buildLayoutParamsForTrash()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->setViewParams(Landroid/view/WindowManager$LayoutParams;)V

    .line 462
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->setVisibility(I)V

    .line 463
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 465
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->addViewToWindow(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;)V

    .line 466
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->initializeLayoutCoordinator()V

    :cond_0
    return-void
.end method

.method public onCreate()V
    .locals 1

    .line 167
    invoke-super {p0}, Landroidx/core/app/JobIntentService;->onCreate()V

    .line 169
    invoke-static {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 174
    :cond_0
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->getWindowManager()Landroid/view/WindowManager;

    .line 175
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->configureBubblesService()V

    return-void
.end method

.method public onDestroy()V
    .locals 0

    .line 367
    invoke-super {p0}, Landroidx/core/app/JobIntentService;->onDestroy()V

    return-void
.end method

.method protected onHandleWork(Landroid/content/Intent;)V
    .locals 1

    .line 131
    iput-object p0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->context:Landroid/content/Context;

    .line 136
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->readExcelFileAndReturnRandom()Ljava/lang/String;

    move-result-object p1

    .line 138
    invoke-static {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 143
    :cond_0
    sget-object v0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    if-eqz v0, :cond_1

    .line 144
    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Alarm;->getId()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->sendNotification(Ljava/lang/String;I)V

    .line 145
    sget-object v0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Alarm;->getId()I

    move-result v0

    invoke-direct {p0, v0, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->addNewBubble(ILjava/lang/String;)V

    .line 148
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->startAlarm()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    .line 184
    invoke-super {p0, p1, p2, p3}, Landroidx/core/app/JobIntentService;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1
.end method

.method public removeBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V
    .locals 0

    .line 531
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->recycleBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V

    return-void
.end method
