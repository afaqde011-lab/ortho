.class public Lcom/app/orsozoxi/Alarm/Services/FlyBitch;
.super Landroid/app/Service;
.source "FlyBitch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Alarm/Services/FlyBitch$BubblesServiceBinder;
    }
.end annotation


# instance fields
.field private alarm:Lcom/app/orsozoxi/Alarm/Alarm;

.field private binder:Lcom/app/orsozoxi/Alarm/Services/FlyBitch$BubblesServiceBinder;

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

    .line 58
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 60
    new-instance v0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$BubblesServiceBinder;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$BubblesServiceBinder;-><init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->binder:Lcom/app/orsozoxi/Alarm/Services/FlyBitch$BubblesServiceBinder;

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->bubbles:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/media/MediaPlayer;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->mediaPlayer:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;II)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->buildLayoutParamsForBubble(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/view/WindowManager;
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/content/Context;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Landroid/os/Vibrator;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->vibrator:Landroid/os/Vibrator;

    return-object p0
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)Ljava/util/List;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->bubbles:Ljava/util/List;

    return-object p0
.end method

.method private addNewBubble(I)V
    .locals 5

    .line 249
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->readExcelFileAndReturnRandom()Ljava/lang/String;

    move-result-object v0

    .line 251
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c006f

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    const v2, 0x7f0903d3

    .line 252
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ScrollView;

    const v3, 0x7f0900d0

    .line 254
    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->findViewById(I)Landroid/view/View;

    move-result-object v3

    new-instance v4, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$2;

    invoke-direct {v4, p0, v0, v2}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$2;-><init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;Ljava/lang/String;Landroid/widget/ScrollView;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 273
    new-instance v3, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;

    invoke-direct {v3, p0, v2, v1, v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$3;-><init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;Landroid/widget/ScrollView;Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 328
    new-instance v0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$4;-><init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)V

    invoke-virtual {v1, v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->setOnBubbleRemoveListener(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout$OnBubbleRemoveListener;)V

    const/16 v0, 0x3c

    const/16 v2, 0x14

    .line 332
    invoke-virtual {p0, v1, v0, v2, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->addBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;III)V

    const v0, 0x7f0904b8

    .line 334
    invoke-virtual {v1, v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 335
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p1, 0x8

    .line 336
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private addViewToWindow(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;)V
    .locals 2

    .line 451
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$6;

    invoke-direct {v1, p0, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$6;-><init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private buildLayoutParamsForBubble(II)Landroid/view/WindowManager$LayoutParams;
    .locals 6

    .line 462
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x8

    const/4 v5, -0x2

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/16 v3, 0x7d2

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const v1, 0x800033

    .line 468
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 469
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 470
    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    return-object v0
.end method

.method private buildLayoutParamsForTrash()Landroid/view/WindowManager$LayoutParams;
    .locals 6

    .line 477
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x8

    const/4 v5, -0x2

    const/4 v1, -0x1

    const/4 v2, -0x1

    const/16 v3, 0x7d2

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/4 v1, 0x0

    .line 483
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 484
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    return-object v0
.end method

.method public static canDrawOverlays(Landroid/content/Context;)Z
    .locals 10

    .line 88
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-lt v0, v1, :cond_0

    .line 89
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 91
    :cond_0
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const/4 v2, 0x0

    .line 93
    :try_start_0
    const-string/jumbo v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    if-nez v0, :cond_2

    return v2

    .line 95
    :cond_2
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 96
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

    .line 97
    invoke-direct/range {v4 .. v9}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 99
    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    invoke-interface {v0, v3, v4}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    invoke-interface {v0, v3}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 104
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return v2
.end method

.method private configureBubblesService()V
    .locals 1

    const v0, 0x7f0c0070

    .line 245
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->addTrash(I)V

    return-void
.end method

.method private getWindowManager()Landroid/view/WindowManager;
    .locals 1

    .line 413
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->windowManager:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    .line 414
    const-string/jumbo v0, "window"

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->windowManager:Landroid/view/WindowManager;

    .line 417
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->windowManager:Landroid/view/WindowManager;

    return-object v0
.end method

.method private initializeLayoutCoordinator()V
    .locals 2

    .line 445
    new-instance v0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;-><init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)V

    .line 446
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;->setWindowManager(Landroid/view/WindowManager;)Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    .line 447
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;->setTrashView(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;)Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;->build()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->layoutCoordinator:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    return-void
.end method

.method public static isExternalStorageAvailable()Z
    .locals 2

    .line 507
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    .line 508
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

    .line 499
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    .line 500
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

    .line 516
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->isExternalStorageAvailable()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->isExternalStorageReadOnly()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 521
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 527
    :try_start_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "random.xls"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 530
    new-instance v3, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v3, v2}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 533
    new-instance v2, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {v2, v3}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 v3, 0x0

    .line 536
    invoke-virtual {v2, v3}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object v2

    .line 539
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object v2

    .line 541
    new-instance v4, Lcom/app/orsozoxi/Others/FileExcel;

    invoke-direct {v4}, Lcom/app/orsozoxi/Others/FileExcel;-><init>()V

    .line 543
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 544
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 545
    new-instance v5, Lcom/app/orsozoxi/Others/FileExcel;

    invoke-direct {v5}, Lcom/app/orsozoxi/Others/FileExcel;-><init>()V

    .line 546
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/Others/FileExcel;->setRow(I)V

    .line 548
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 549
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 550
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object v7

    .line 551
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 552
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 557
    invoke-virtual {v8}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 558
    invoke-virtual {v8}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 562
    :cond_1
    invoke-virtual {v5, v6}, Lcom/app/orsozoxi/Others/FileExcel;->setCellPos(Ljava/util/ArrayList;)V

    .line 563
    invoke-virtual {v5, v4}, Lcom/app/orsozoxi/Others/FileExcel;->setCell(Ljava/util/ArrayList;)V

    .line 564
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 570
    :cond_2
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 571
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

    .line 575
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_2
    return-object v1
.end method

.method private recycleBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V
    .locals 2

    .line 373
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;

    invoke-direct {v1, p0, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$5;-><init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private sendNotification(Ljava/lang/String;I)V
    .locals 2

    .line 223
    const-string p1, "notification"

    .line 224
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    .line 226
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lcom/app/orsozoxi/Alarm/AlarmActivity;

    invoke-direct {p2, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v0, 0x0

    invoke-static {p0, v0, p2, v0}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p2

    .line 229
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;

    invoke-direct {v0, p0}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "promo"

    .line 230
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setCategory(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u0623\u0631\u062b\u0648\u0630\u0643\u0633\u0649+\u0627\u0644\u0642\u0637\u0645\u0627\u0631\u0633"

    .line 231
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u0627\u0644\u0631\u0633\u0627\u0644\u0629 \u0627\u0644\u064a\u0648\u0645\u064a\u0629"

    .line 232
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const/high16 v1, 0x7f0f0000

    .line 233
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 234
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 235
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setVisibility(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 237
    invoke-virtual {v0, p2}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p2

    .line 238
    invoke-virtual {p2, v1}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p2

    const/4 v0, -0x1

    .line 239
    invoke-virtual {p2, v0}, Landroidx/core/app/NotificationCompat$Builder;->setDefaults(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p2

    .line 241
    invoke-virtual {p1, v1, p2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

.method private startAlarm()V
    .locals 3

    .line 194
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    if-eqz v0, :cond_0

    .line 196
    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Alarm;->getVibrate()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 197
    const-string/jumbo v0, "vibrator"

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->vibrator:Landroid/os/Vibrator;

    const-wide/16 v1, 0xbb8

    .line 200
    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate(J)V

    .line 203
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTonePath()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTonePath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 204
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->mediaPlayer:Landroid/media/MediaPlayer;

    const/high16 v1, 0x3f800000    # 1.0f

    .line 207
    :try_start_0
    invoke-virtual {v0, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 208
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    .line 209
    invoke-virtual {v1}, Lcom/app/orsozoxi/Alarm/Alarm;->getAlarmTonePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 208
    invoke-virtual {v0, p0, v1}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 210
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 211
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 212
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    .line 213
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 216
    :catch_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    :cond_1
    return-void
.end method


# virtual methods
.method public addBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;III)V
    .locals 0

    .line 421
    invoke-direct {p0, p2, p3}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->buildLayoutParamsForBubble(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    .line 423
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->setWindowManager(Landroid/view/WindowManager;)V

    .line 424
    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->setViewParams(Landroid/view/WindowManager$LayoutParams;)V

    .line 425
    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->layoutCoordinator:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->setLayoutCoordinator(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;)V

    .line 426
    invoke-virtual {p1, p4}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->setId(I)V

    .line 427
    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->bubbles:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 428
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->addViewToWindow(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;)V

    return-void
.end method

.method addTrash(I)V
    .locals 3

    if-eqz p1, :cond_0

    .line 433
    new-instance v0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    .line 434
    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->windowManager:Landroid/view/WindowManager;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->setWindowManager(Landroid/view/WindowManager;)V

    .line 435
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->buildLayoutParamsForTrash()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->setViewParams(Landroid/view/WindowManager$LayoutParams;)V

    .line 436
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->setVisibility(I)V

    .line 437
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 439
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->bubblesTrash:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->addViewToWindow(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;)V

    .line 440
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->initializeLayoutCoordinator()V

    :cond_0
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 74
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->binder:Lcom/app/orsozoxi/Alarm/Services/FlyBitch$BubblesServiceBinder;

    return-object p1
.end method

.method public onCreate()V
    .locals 1

    .line 114
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 116
    invoke-static {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 117
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->getWindowManager()Landroid/view/WindowManager;

    .line 118
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->configureBubblesService()V

    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 341
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 343
    :try_start_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->vibrator:Landroid/os/Vibrator;

    if-eqz v0, :cond_0

    .line 344
    invoke-virtual {v0}, Landroid/os/Vibrator;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 348
    :catch_0
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 351
    :try_start_1
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 356
    :catch_1
    :try_start_2
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 363
    :catch_2
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->bubbles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    .line 364
    invoke-direct {p0, v1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->recycleBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V

    goto :goto_0

    .line 366
    :cond_2
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->bubbles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 369
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->stopService(Landroid/content/Intent;)Z

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    .line 131
    iput-object p0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->context:Landroid/content/Context;

    .line 132
    invoke-static {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_1

    .line 134
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 136
    const-string v0, ""

    invoke-direct {p0, v0, p3}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->sendNotification(Ljava/lang/String;I)V

    .line 137
    invoke-direct {p0, p3}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->addNewBubble(I)V

    .line 138
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 139
    const-string v1, "alarm"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Alarm/Alarm;

    iput-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->alarm:Lcom/app/orsozoxi/Alarm/Alarm;

    .line 141
    const-string v0, "phone"

    .line 142
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 144
    new-instance v1, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch$1;-><init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitch;)V

    const/16 v2, 0x20

    .line 175
    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 178
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->startAlarm()V

    goto :goto_0

    .line 183
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->stopService(Landroid/content/Intent;)Z

    .line 187
    :cond_1
    :goto_0
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->bubbles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;

    .line 80
    invoke-direct {p0, v1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->recycleBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V

    goto :goto_0

    .line 82
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->bubbles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 83
    invoke-super {p0, p1}, Landroid/app/Service;->onUnbind(Landroid/content/Intent;)Z

    move-result p1

    return p1
.end method

.method public removeBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V
    .locals 0

    .line 489
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->recycleBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V

    return-void
.end method
