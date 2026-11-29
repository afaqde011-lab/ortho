.class public Lcom/app/orsozoxi/SagdaActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "SagdaActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/SagdaActivity$SwipeDetector;
    }
.end annotation


# static fields
.field private static final SWIPE_MAX_OFF_PATH:I = 0xfa

.field private static final SWIPE_MIN_DISTANCE:I = 0xfa

.field private static final SWIPE_THRESHOLD_VELOCITY:I = 0x1f4

.field private static araCopAva:Z = true

.field private static arabicAva:Z = true

.field private static copAva:Z = true


# instance fields
.field adapterglav:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private arabicBox:Landroid/widget/CheckBox;

.field private arabicColumn:I

.field private arabicCopticBox:Landroid/widget/CheckBox;

.field private arabicCopticColumn:I

.field private arabicCopticSaryColumn:I

.field private arabicSaryColumn:I

.field private coptiColumn:I

.field private coptiSaryColumn:I

.field private copticBox:Landroid/widget/CheckBox;

.field private englishColumn:I

.field private faceltr:Landroid/graphics/Typeface;

.field private foundArabic:Z

.field private foundArabicCoptic:Z

.field private foundCoptic:Z

.field private foundEnglish:Z

.field private gestureDetector2:Landroid/view/GestureDetector;

.field private idAndFontColumn:I

.field private isSanaksar:Z

.field private items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

.field itemsNum:[I

.field private katamarasExcelSpecialData:Z

.field private kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

.field private kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

.field private listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

.field private loadingDialog:Landroid/app/ProgressDialog;

.field private specialData:Z

.field spinner:Landroid/widget/Spinner;

.field private subTitleColumn:I

.field private subTitleSaryColumn:I

.field private titleColumn:I

.field private type:Ljava/lang/String;

.field private typePath:Ljava/lang/String;

.field xmlString:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 61
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 64
    iput-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->itemsNum:[I

    const/4 v0, 0x0

    .line 66
    iput v0, p0, Lcom/app/orsozoxi/SagdaActivity;->idAndFontColumn:I

    const/4 v1, 0x1

    .line 67
    iput v1, p0, Lcom/app/orsozoxi/SagdaActivity;->titleColumn:I

    const/4 v1, 0x2

    .line 68
    iput v1, p0, Lcom/app/orsozoxi/SagdaActivity;->subTitleColumn:I

    const/4 v1, 0x3

    .line 69
    iput v1, p0, Lcom/app/orsozoxi/SagdaActivity;->arabicColumn:I

    const/4 v1, 0x4

    .line 70
    iput v1, p0, Lcom/app/orsozoxi/SagdaActivity;->arabicCopticColumn:I

    const/4 v1, 0x5

    .line 71
    iput v1, p0, Lcom/app/orsozoxi/SagdaActivity;->coptiColumn:I

    const/4 v1, 0x6

    .line 72
    iput v1, p0, Lcom/app/orsozoxi/SagdaActivity;->subTitleSaryColumn:I

    const/4 v1, 0x7

    .line 73
    iput v1, p0, Lcom/app/orsozoxi/SagdaActivity;->arabicSaryColumn:I

    const/16 v1, 0x8

    .line 74
    iput v1, p0, Lcom/app/orsozoxi/SagdaActivity;->arabicCopticSaryColumn:I

    const/16 v1, 0x9

    .line 75
    iput v1, p0, Lcom/app/orsozoxi/SagdaActivity;->coptiSaryColumn:I

    const/16 v1, 0xb

    .line 76
    iput v1, p0, Lcom/app/orsozoxi/SagdaActivity;->englishColumn:I

    .line 79
    const-string v1, ""

    iput-object v1, p0, Lcom/app/orsozoxi/SagdaActivity;->type:Ljava/lang/String;

    .line 81
    iput-object v1, p0, Lcom/app/orsozoxi/SagdaActivity;->typePath:Ljava/lang/String;

    .line 272
    iput-boolean v0, p0, Lcom/app/orsozoxi/SagdaActivity;->specialData:Z

    .line 273
    iput-boolean v0, p0, Lcom/app/orsozoxi/SagdaActivity;->katamarasExcelSpecialData:Z

    .line 274
    iput-boolean v0, p0, Lcom/app/orsozoxi/SagdaActivity;->isSanaksar:Z

    .line 286
    iput-object v1, p0, Lcom/app/orsozoxi/SagdaActivity;->xmlString:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/SagdaActivity;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Lcom/app/orsozoxi/SagdaActivity;->testAsynch()V

    return-void
.end method

.method static synthetic access$1000()Z
    .locals 1

    .line 61
    sget-boolean v0, Lcom/app/orsozoxi/SagdaActivity;->copAva:Z

    return v0
.end method

.method static synthetic access$1002(Z)Z
    .locals 0

    .line 61
    sput-boolean p0, Lcom/app/orsozoxi/SagdaActivity;->copAva:Z

    return p0
.end method

.method static synthetic access$1100()Z
    .locals 1

    .line 61
    sget-boolean v0, Lcom/app/orsozoxi/SagdaActivity;->araCopAva:Z

    return v0
.end method

.method static synthetic access$1102(Z)Z
    .locals 0

    .line 61
    sput-boolean p0, Lcom/app/orsozoxi/SagdaActivity;->araCopAva:Z

    return p0
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/SagdaActivity;)Z
    .locals 0

    .line 61
    iget-boolean p0, p0, Lcom/app/orsozoxi/SagdaActivity;->foundArabicCoptic:Z

    return p0
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/SagdaActivity;)Z
    .locals 0

    .line 61
    iget-boolean p0, p0, Lcom/app/orsozoxi/SagdaActivity;->foundCoptic:Z

    return p0
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/SagdaActivity;)Z
    .locals 0

    .line 61
    iget-boolean p0, p0, Lcom/app/orsozoxi/SagdaActivity;->foundEnglish:Z

    return p0
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/SagdaActivity;)Landroid/widget/CheckBox;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/app/orsozoxi/SagdaActivity;->copticBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$600(Lcom/app/orsozoxi/SagdaActivity;)Landroid/widget/CheckBox;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/app/orsozoxi/SagdaActivity;->arabicCopticBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$700()Z
    .locals 1

    .line 61
    sget-boolean v0, Lcom/app/orsozoxi/SagdaActivity;->arabicAva:Z

    return v0
.end method

.method static synthetic access$702(Z)Z
    .locals 0

    .line 61
    sput-boolean p0, Lcom/app/orsozoxi/SagdaActivity;->arabicAva:Z

    return p0
.end method

.method static synthetic access$800(Lcom/app/orsozoxi/SagdaActivity;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Lcom/app/orsozoxi/SagdaActivity;->update()V

    return-void
.end method

.method static synthetic access$900(Lcom/app/orsozoxi/SagdaActivity;)Landroid/widget/CheckBox;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/app/orsozoxi/SagdaActivity;->arabicBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method private init()V
    .locals 2

    const v0, 0x7f12035f

    .line 292
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SagdaActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->showLoadingDialog(Landroid/app/Activity;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->loadingDialog:Landroid/app/ProgressDialog;

    .line 293
    new-instance v0, Lcom/app/orsozoxi/SagdaActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/SagdaActivity$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/SagdaActivity;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 303
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 304
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/SagdaActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/SagdaActivity$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/SagdaActivity;)V

    .line 305
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private listAssetFiles(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    .line 738
    :try_start_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/SagdaActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 739
    array-length v1, p1

    if-lez v1, :cond_2

    .line 741
    array-length v1, p1

    move v2, v0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, p1, v2

    .line 742
    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v4, :cond_0

    const/4 v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v3

    :catch_0
    :cond_2
    return v0
.end method

.method private readExcelFile(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 7

    const-string p1, "sagda/"

    .line 599
    :try_start_0
    new-instance p4, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {p4}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object p4, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 600
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    .line 601
    new-instance v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 603
    invoke-virtual {p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 606
    new-instance p2, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {p2, p1}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 609
    new-instance p1, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {p1, p2}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 p2, 0x0

    .line 612
    invoke-virtual {p1, p2}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object p1

    .line 614
    iput-boolean p2, p0, Lcom/app/orsozoxi/SagdaActivity;->foundCoptic:Z

    iput-boolean p2, p0, Lcom/app/orsozoxi/SagdaActivity;->foundArabicCoptic:Z

    iput-boolean p2, p0, Lcom/app/orsozoxi/SagdaActivity;->foundArabic:Z

    .line 616
    invoke-virtual {p1}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object p1

    .line 617
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_d

    .line 619
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 620
    invoke-virtual {p3}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object p3

    move v1, p2

    .line 621
    :cond_1
    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 622
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 626
    const-string v3, "orsozoxi"

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    .line 627
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v4

    .line 626
    invoke-static {p0, v3, v4}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 629
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/SagdaActivity;->idAndFontColumn:I

    const/4 v6, 0x1

    if-ne v4, v5, :cond_2

    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getRowIndex()I

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_2

    .line 630
    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setNumber(Ljava/lang/String;)V

    goto :goto_1

    .line 632
    :cond_2
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/SagdaActivity;->idAndFontColumn:I

    if-ne v4, v5, :cond_5

    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getRowIndex()I

    move-result v4

    if-ne v4, v6, :cond_5

    .line 634
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 635
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, ""

    if-nez v3, :cond_4

    :try_start_1
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_2

    .line 640
    :cond_3
    iget-object v3, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3, v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    goto :goto_1

    .line 637
    :cond_4
    :goto_2
    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    goto :goto_1

    .line 642
    :cond_5
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/SagdaActivity;->titleColumn:I

    if-ne v4, v5, :cond_6

    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getRowIndex()I

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_6

    .line 643
    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setTitle(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 645
    :cond_6
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/SagdaActivity;->subTitleColumn:I

    if-ne v4, v5, :cond_7

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_7

    .line 646
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 647
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 648
    invoke-virtual {p4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 649
    new-instance v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    goto/16 :goto_1

    .line 651
    :cond_7
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/SagdaActivity;->subTitleColumn:I

    if-ne v4, v5, :cond_8

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_8

    .line 652
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 653
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 654
    invoke-virtual {p4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 655
    new-instance v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    goto/16 :goto_1

    .line 657
    :cond_8
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/SagdaActivity;->subTitleSaryColumn:I

    if-ne v4, v5, :cond_9

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_9

    .line 658
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 659
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 660
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 661
    invoke-virtual {p4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 662
    new-instance v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    goto/16 :goto_1

    .line 664
    :cond_9
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/SagdaActivity;->arabicColumn:I

    if-ne v4, v5, :cond_a

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_a

    .line 666
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicFound(Z)V

    .line 667
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 668
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 669
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicText(Ljava/lang/String;)V

    :goto_3
    move v1, v6

    goto/16 :goto_1

    .line 671
    :cond_a
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/SagdaActivity;->arabicCopticColumn:I

    if-ne v4, v5, :cond_b

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_b

    .line 673
    const-string v1, "orso"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "path:-"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 674
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticFound(Z)V

    .line 675
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 676
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 677
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticText(Ljava/lang/String;)V

    goto :goto_3

    .line 679
    :cond_b
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v2

    iget v4, p0, Lcom/app/orsozoxi/SagdaActivity;->coptiColumn:I

    if-ne v2, v4, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v6, :cond_1

    .line 681
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticFound(Z)V

    .line 682
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 683
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 684
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticText(Ljava/lang/String;)V

    goto :goto_3

    :cond_c
    if-eqz v1, :cond_0

    .line 719
    invoke-virtual {p4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 720
    new-instance p3, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {p3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    move-object v0, p3

    goto/16 :goto_0

    .line 726
    :cond_d
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {p1, p4}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 728
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private readExcelFileType(Landroid/content/Context;)V
    .locals 10

    .line 552
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->typePath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 554
    new-instance v0, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v0, p1}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 557
    new-instance p1, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {p1, v0}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 v0, 0x0

    .line 560
    invoke-virtual {p1, v0}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object p1

    .line 562
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/SagdaActivity;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    .line 563
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 564
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;-><init>()V

    .line 566
    invoke-virtual {p1}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object p1

    .line 567
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 568
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;-><init>()V

    .line 569
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 570
    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, v0

    .line 572
    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 573
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 574
    const-string/jumbo v6, "tag"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Columnndex"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "Cell Value: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 575
    invoke-virtual {v5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 574
    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 577
    const-string v6, "orsozoxi"

    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    .line 578
    invoke-virtual {v5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v7

    .line 577
    invoke-static {p0, v6, v7}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 580
    invoke-virtual {v5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v7

    iget v8, p0, Lcom/app/orsozoxi/SagdaActivity;->idAndFontColumn:I

    const/4 v9, 0x1

    if-ne v7, v8, :cond_2

    invoke-virtual {v6}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-le v7, v9, :cond_2

    .line 581
    invoke-virtual {v6}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setId(Ljava/lang/String;)V

    :goto_2
    move v4, v9

    goto :goto_1

    .line 582
    :cond_2
    invoke-virtual {v5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v7, p0, Lcom/app/orsozoxi/SagdaActivity;->titleColumn:I

    if-ne v5, v7, :cond_1

    invoke-virtual {v6}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-le v5, v9, :cond_1

    .line 583
    invoke-virtual {v6}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setTitle(Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    if-eqz v4, :cond_0

    .line 587
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 589
    :cond_4
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->setKholagyIndexs(Ljava/util/ArrayList;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 591
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private testAsynch()V
    .locals 2

    .line 330
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->xmlString:Ljava/lang/String;

    const v0, 0x7f12035f

    .line 331
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SagdaActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->showLoadingDialog(Landroid/app/Activity;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->loadingDialog:Landroid/app/ProgressDialog;

    .line 332
    new-instance v0, Lcom/app/orsozoxi/SagdaActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/SagdaActivity$$ExternalSyntheticLambda2;-><init>(Lcom/app/orsozoxi/SagdaActivity;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 336
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 337
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/SagdaActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/SagdaActivity$$ExternalSyntheticLambda3;-><init>(Lcom/app/orsozoxi/SagdaActivity;)V

    .line 338
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private update()V
    .locals 13

    .line 469
    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->arabicCopticBox:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 471
    sput-boolean v1, Lcom/app/orsozoxi/SagdaActivity;->araCopAva:Z

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 504
    :goto_0
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 506
    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 508
    :goto_1
    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 510
    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isSary()Z

    move-result v2

    if-nez v2, :cond_1

    .line 511
    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 515
    :cond_2
    iget-object v1, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3

    goto :goto_2

    .line 520
    :cond_3
    new-instance v2, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v1, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 521
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v4

    sget-boolean v6, Lcom/app/orsozoxi/SagdaActivity;->arabicAva:Z

    sget-boolean v7, Lcom/app/orsozoxi/SagdaActivity;->copAva:Z

    sget-boolean v8, Lcom/app/orsozoxi/SagdaActivity;->araCopAva:Z

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v3, p0

    invoke-direct/range {v2 .. v12}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v2, v3, Lcom/app/orsozoxi/SagdaActivity;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    goto :goto_3

    :cond_4
    :goto_2
    move-object v3, p0

    .line 516
    new-instance v2, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    sget-boolean v6, Lcom/app/orsozoxi/SagdaActivity;->arabicAva:Z

    sget-boolean v7, Lcom/app/orsozoxi/SagdaActivity;->copAva:Z

    sget-boolean v8, Lcom/app/orsozoxi/SagdaActivity;->araCopAva:Z

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v4, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v2 .. v12}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v2, v3, Lcom/app/orsozoxi/SagdaActivity;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 523
    :goto_3
    iget-object v1, v3, Lcom/app/orsozoxi/SagdaActivity;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    iget-object v2, v3, Lcom/app/orsozoxi/SagdaActivity;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    if-eqz v0, :cond_5

    .line 526
    sput-boolean v0, Lcom/app/orsozoxi/SagdaActivity;->araCopAva:Z

    :cond_5
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 762
    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->gestureDetector2:Landroid/view/GestureDetector;

    if-eqz v0, :cond_0

    .line 763
    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 768
    :cond_0
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$init$0$com-app-orsozoxi-SagdaActivity()Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 300
    invoke-virtual {p0}, Lcom/app/orsozoxi/SagdaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/app/orsozoxi/SagdaActivity;->readExcelFileType(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 301
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$init$1$com-app-orsozoxi-SagdaActivity(Ljava/lang/Boolean;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 307
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {p1}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    .line 308
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SagdaActivity;->setSpinner(Lcom/app/orsozoxi/KholgayBeans/kholagyItem;)V

    .line 310
    invoke-static {}, Lcom/app/orsozoxi/app;->getKholagyConvert()Lcom/app/orsozoxi/KholgayBeans/KholagyConvert;

    move-result-object p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    move v0, p1

    .line 312
    :goto_0
    iget-object v1, p0, Lcom/app/orsozoxi/SagdaActivity;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 314
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v2, p1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".xls"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/app/orsozoxi/app;->getKholagyConvert()Lcom/app/orsozoxi/KholgayBeans/KholagyConvert;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyConvert;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 316
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p1, 0x0

    .line 320
    invoke-static {p1}, Lcom/app/orsozoxi/app;->setKholagyConvert(Lcom/app/orsozoxi/KholgayBeans/KholagyConvert;)V

    :cond_2
    return-void
.end method

.method synthetic lambda$testAsynch$2$com-app-orsozoxi-SagdaActivity()Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 333
    invoke-virtual {p0}, Lcom/app/orsozoxi/SagdaActivity;->readData()V

    const/4 v0, 0x0

    .line 334
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$testAsynch$3$com-app-orsozoxi-SagdaActivity(Ljava/lang/Boolean;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    const v0, 0x7f0904df

    .line 340
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SagdaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const/4 v2, 0x0

    .line 341
    invoke-virtual {v0, v2, v2}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    .line 342
    iget-boolean v0, p0, Lcom/app/orsozoxi/SagdaActivity;->katamarasExcelSpecialData:Z

    if-eqz v0, :cond_1

    .line 344
    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    if-nez v0, :cond_0

    .line 346
    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 348
    :cond_0
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 349
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 350
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    iget-boolean v8, p0, Lcom/app/orsozoxi/SagdaActivity;->specialData:Z

    iget-boolean v9, p0, Lcom/app/orsozoxi/SagdaActivity;->isSanaksar:Z

    iget-boolean v10, p0, Lcom/app/orsozoxi/SagdaActivity;->katamarasExcelSpecialData:Z

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 351
    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 352
    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    return-void

    .line 354
    :cond_1
    iget-boolean v0, p0, Lcom/app/orsozoxi/SagdaActivity;->specialData:Z

    const-string v3, ""

    const/4 v4, 0x1

    if-eqz v0, :cond_3

    .line 356
    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 358
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 359
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 360
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    iget-boolean v8, p0, Lcom/app/orsozoxi/SagdaActivity;->specialData:Z

    iget-boolean v9, p0, Lcom/app/orsozoxi/SagdaActivity;->isSanaksar:Z

    iget-boolean v10, p0, Lcom/app/orsozoxi/SagdaActivity;->katamarasExcelSpecialData:Z

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 361
    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_0

    .line 365
    :cond_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 366
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 367
    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 368
    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 369
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 370
    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 371
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 372
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 373
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    iget-boolean v8, p0, Lcom/app/orsozoxi/SagdaActivity;->specialData:Z

    iget-boolean v9, p0, Lcom/app/orsozoxi/SagdaActivity;->isSanaksar:Z

    iget-boolean v10, p0, Lcom/app/orsozoxi/SagdaActivity;->katamarasExcelSpecialData:Z

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 374
    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 376
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    return-void

    .line 380
    :cond_3
    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    .line 391
    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_6

    .line 412
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 413
    :goto_1
    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_5

    .line 415
    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isSary()Z

    move-result v0

    if-nez v0, :cond_4

    .line 416
    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 418
    :cond_5
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 419
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    sget-boolean v4, Lcom/app/orsozoxi/SagdaActivity;->arabicAva:Z

    sget-boolean v5, Lcom/app/orsozoxi/SagdaActivity;->copAva:Z

    sget-boolean v6, Lcom/app/orsozoxi/SagdaActivity;->araCopAva:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 422
    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_3

    .line 426
    :cond_6
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 427
    new-instance v5, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 428
    invoke-virtual {v5, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 429
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 430
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 431
    iget-object v3, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3, v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 433
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 434
    :goto_2
    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_8

    .line 436
    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isSary()Z

    move-result v0

    if-nez v0, :cond_7

    .line 437
    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 439
    :cond_8
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 440
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    sget-boolean v4, Lcom/app/orsozoxi/SagdaActivity;->arabicAva:Z

    sget-boolean v5, Lcom/app/orsozoxi/SagdaActivity;->copAva:Z

    sget-boolean v6, Lcom/app/orsozoxi/SagdaActivity;->araCopAva:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 460
    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 462
    :goto_3
    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 91
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 92
    invoke-virtual {p0}, Lcom/app/orsozoxi/SagdaActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f0c0051

    .line 94
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SagdaActivity;->setContentView(I)V

    .line 96
    invoke-virtual {p0}, Lcom/app/orsozoxi/SagdaActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string/jumbo v0, "type"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->type:Ljava/lang/String;

    const p1, 0x7f09049c

    .line 98
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SagdaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    const v0, 0x7f120398

    .line 99
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SagdaActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    .line 101
    new-instance p1, Landroid/view/GestureDetector;

    new-instance v0, Lcom/app/orsozoxi/SagdaActivity$SwipeDetector;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/SagdaActivity$SwipeDetector;-><init>(Lcom/app/orsozoxi/SagdaActivity;Lcom/app/orsozoxi/SagdaActivity$1;)V

    invoke-direct {p1, v0}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->gestureDetector2:Landroid/view/GestureDetector;

    const p1, 0x7f0904df

    .line 103
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SagdaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const v0, 0x7f0903d5

    .line 104
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SagdaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;

    .line 105
    invoke-static {v0, p1}, Lcom/hieupt/android/standalonescrollbar/ViewExtensionsKt;->attachTo(Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;)V

    const p1, 0x7f0900d4

    .line 107
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SagdaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 108
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v2, 0x7f0c00bd

    .line 109
    invoke-virtual {v0, v2}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v2, 0x0

    .line 110
    invoke-virtual {p1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 111
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v3, 0x7f090245

    .line 112
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/SagdaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ExpandableListView;

    .line 113
    new-instance v4, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v5, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v6, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v4, p0, p0, v5, v6}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 115
    invoke-virtual {v3, v4}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 116
    new-instance v3, Lcom/app/orsozoxi/SagdaActivity$1;

    invoke-direct {v3, p0, v0}, Lcom/app/orsozoxi/SagdaActivity$1;-><init>(Lcom/app/orsozoxi/SagdaActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    const-string/jumbo p1, "tasbeha"

    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->type:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 127
    const-string p1, "sagda/tasbeha.xls"

    iput-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->typePath:Ljava/lang/String;

    goto :goto_0

    .line 129
    :cond_0
    const-string p1, "first"

    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->type:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 130
    const-string p1, "sagda/first.xls"

    iput-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->typePath:Ljava/lang/String;

    goto :goto_0

    .line 132
    :cond_1
    const-string p1, "second"

    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->type:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 133
    const-string p1, "sagda/second.xls"

    iput-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->typePath:Ljava/lang/String;

    goto :goto_0

    .line 135
    :cond_2
    const-string/jumbo p1, "third"

    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->type:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 136
    const-string p1, "sagda/third.xls"

    iput-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->typePath:Ljava/lang/String;

    goto :goto_0

    .line 138
    :cond_3
    const-string/jumbo p1, "third_masr"

    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->type:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 139
    const-string p1, "sagda/third_masr.xls"

    iput-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->typePath:Ljava/lang/String;

    .line 143
    :cond_4
    :goto_0
    invoke-static {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyAllow;->setAllowSary(Z)V

    const p1, 0x7f090421

    .line 144
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SagdaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->spinner:Landroid/widget/Spinner;

    const p1, 0x7f09023a

    .line 145
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SagdaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Views/NonScrollListView;

    iput-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    .line 146
    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/Views/NonScrollListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 147
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {p1, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setClickable(Z)V

    .line 148
    new-instance p1, Landroid/view/GestureDetector;

    new-instance v0, Lcom/app/orsozoxi/SagdaActivity$SwipeDetector;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/SagdaActivity$SwipeDetector;-><init>(Lcom/app/orsozoxi/SagdaActivity;Lcom/app/orsozoxi/SagdaActivity$1;)V

    invoke-direct {p1, v0}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->gestureDetector2:Landroid/view/GestureDetector;

    .line 150
    invoke-direct {p0}, Lcom/app/orsozoxi/SagdaActivity;->init()V

    .line 151
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->spinner:Landroid/widget/Spinner;

    new-instance v0, Lcom/app/orsozoxi/SagdaActivity$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/SagdaActivity$2;-><init>(Lcom/app/orsozoxi/SagdaActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    const p1, 0x7f09039c

    .line 167
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SagdaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->arabicBox:Landroid/widget/CheckBox;

    const p1, 0x7f09039e

    .line 168
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SagdaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->copticBox:Landroid/widget/CheckBox;

    const p1, 0x7f09039a

    .line 170
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SagdaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->arabicCopticBox:Landroid/widget/CheckBox;

    .line 172
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->arabicBox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/SagdaActivity$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/SagdaActivity$3;-><init>(Lcom/app/orsozoxi/SagdaActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 203
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->copticBox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/SagdaActivity$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/SagdaActivity$4;-><init>(Lcom/app/orsozoxi/SagdaActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 225
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->arabicCopticBox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/SagdaActivity$5;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/SagdaActivity$5;-><init>(Lcom/app/orsozoxi/SagdaActivity;)V

    .line 226
    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method public readData()V
    .locals 5

    const/4 v0, 0x0

    .line 277
    iput-boolean v0, p0, Lcom/app/orsozoxi/SagdaActivity;->isSanaksar:Z

    .line 279
    iget-object v1, p0, Lcom/app/orsozoxi/SagdaActivity;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    .line 280
    iput-boolean v0, p0, Lcom/app/orsozoxi/SagdaActivity;->specialData:Z

    .line 281
    iput-boolean v0, p0, Lcom/app/orsozoxi/SagdaActivity;->katamarasExcelSpecialData:Z

    .line 282
    iget-object v2, p0, Lcom/app/orsozoxi/SagdaActivity;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/SagdaActivity;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 283
    invoke-virtual {p0}, Lcom/app/orsozoxi/SagdaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".xls"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/app/orsozoxi/SagdaActivity;->readExcelFile(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method public setSpinner(Lcom/app/orsozoxi/KholgayBeans/kholagyItem;)V
    .locals 3

    .line 531
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 532
    :goto_0
    invoke-virtual {p1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 533
    invoke-virtual {p1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 535
    :cond_0
    new-instance p1, Landroid/widget/ArrayAdapter;

    const v1, 0x7f0c0174

    invoke-direct {p1, p0, v1, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->adapterglav:Landroid/widget/ArrayAdapter;

    const v0, 0x7f0c0173

    .line 538
    invoke-virtual {p1, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 540
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity;->spinner:Landroid/widget/Spinner;

    iget-object v0, p0, Lcom/app/orsozoxi/SagdaActivity;->adapterglav:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method
