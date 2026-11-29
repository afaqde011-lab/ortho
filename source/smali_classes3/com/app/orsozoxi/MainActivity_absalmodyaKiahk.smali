.class public Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;
.super Lcom/app/orsozoxi/BaseActivity;
.source "MainActivity_absalmodyaKiahk.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$SwipeDetector;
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
.field private adapterglav:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private araTitleColumn:I

.field private arabicBox:Landroid/widget/CheckBox;

.field private arabicColumn:I

.field private arabicCopticBox:Landroid/widget/CheckBox;

.field private arabicCopticColumn:I

.field private content:Landroid/view/View;

.field private copTitleColumn:I

.field private coptiColumn:I

.field private copticBox:Landroid/widget/CheckBox;

.field private faceltr:Landroid/graphics/Typeface;

.field foundArabicCoptic:Z

.field foundCoptic:Z

.field private gestureDetector:Landroid/view/GestureDetector;

.field private gestureDetector2:Landroid/view/GestureDetector;

.field isGoneNow:Z

.field itemsNum:[I

.field private listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

.field private loadingDialog:Landroid/app/ProgressDialog;

.field private menuDateView:Lcom/app/orsozoxi/Views/MenuDateView;

.field private psalomdyAdapter:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;

.field private selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

.field spinner:Landroid/widget/Spinner;

.field private titleColumn:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 60
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 63
    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    const/4 v0, 0x0

    .line 295
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->isGoneNow:Z

    .line 330
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->foundCoptic:Z

    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->foundArabicCoptic:Z

    const/4 v0, 0x4

    .line 336
    iput v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicColumn:I

    const/4 v0, 0x5

    .line 337
    iput v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicCopticColumn:I

    const/4 v0, 0x6

    .line 338
    iput v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->coptiColumn:I

    const/4 v0, 0x1

    .line 339
    iput v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->titleColumn:I

    const/4 v0, 0x2

    .line 340
    iput v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->araTitleColumn:I

    const/4 v0, 0x3

    .line 341
    iput v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->copTitleColumn:I

    return-void
.end method

.method private TestAsynch()V
    .locals 2

    const v0, 0x7f12035f

    .line 441
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 440
    invoke-static {p0, v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->showLoadingDialog(Landroid/app/Activity;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->loadingDialog:Landroid/app/ProgressDialog;

    .line 442
    new-instance v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 446
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 447
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)V

    .line 448
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)V
    .locals 0

    .line 60
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->TestAsynch()V

    return-void
.end method

.method static synthetic access$1000()Z
    .locals 1

    .line 60
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->araCopAva:Z

    return v0
.end method

.method static synthetic access$1002(Z)Z
    .locals 0

    .line 60
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->araCopAva:Z

    return p0
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)Lcom/app/orsozoxi/Views/NonScrollListView;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    return-object p0
.end method

.method static synthetic access$202(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;Lcom/app/orsozoxi/Views/NonScrollListView;)Lcom/app/orsozoxi/Views/NonScrollListView;
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    return-object p1
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)Landroid/widget/CheckBox;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$302(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;Landroid/widget/CheckBox;)Landroid/widget/CheckBox;
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicBox:Landroid/widget/CheckBox;

    return-object p1
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)Landroid/widget/CheckBox;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->copticBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$402(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;Landroid/widget/CheckBox;)Landroid/widget/CheckBox;
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->copticBox:Landroid/widget/CheckBox;

    return-object p1
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)Landroid/widget/CheckBox;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicCopticBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$502(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;Landroid/widget/CheckBox;)Landroid/widget/CheckBox;
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicCopticBox:Landroid/widget/CheckBox;

    return-object p1
.end method

.method static synthetic access$600()Z
    .locals 1

    .line 60
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicAva:Z

    return v0
.end method

.method static synthetic access$602(Z)Z
    .locals 0

    .line 60
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicAva:Z

    return p0
.end method

.method static synthetic access$700(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    return-object p0
.end method

.method static synthetic access$800(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)V
    .locals 0

    .line 60
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->update()V

    return-void
.end method

.method static synthetic access$900()Z
    .locals 1

    .line 60
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->copAva:Z

    return v0
.end method

.method static synthetic access$902(Z)Z
    .locals 0

    .line 60
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->copAva:Z

    return p0
.end method

.method private readExcelFile(Landroid/content/Context;Ljava/lang/String;)V
    .locals 11

    const-string v0, "absalmody/"

    const/4 v1, 0x0

    .line 345
    :try_start_0
    iput-boolean v1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->foundCoptic:Z

    iput-boolean v1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->foundArabicCoptic:Z

    .line 346
    new-instance v2, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    invoke-direct {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;-><init>()V

    iput-object v2, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    .line 347
    new-instance v2, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;-><init>()V

    .line 348
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 355
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 357
    new-instance p2, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {p2, p1}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 360
    new-instance p1, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {p1, p2}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    .line 363
    invoke-virtual {p1, v1}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object p1

    .line 367
    invoke-virtual {p1}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object p1

    .line 368
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_d

    .line 369
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 370
    invoke-virtual {p2}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object p2

    .line 371
    :cond_1
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    .line 372
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 376
    const-string v5, "orsozoxi"

    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    .line 377
    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v6

    .line 376
    invoke-static {p0, v5, v6}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 379
    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    iget v7, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->titleColumn:I

    if-ne v6, v7, :cond_2

    .line 380
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->setTitle(Ljava/lang/String;)V

    goto :goto_1

    .line 381
    :cond_2
    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    iget v7, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->araTitleColumn:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v8, ""

    const-string v9, "aratit"

    const-string/jumbo v10, "tit"

    if-ne v6, v7, :cond_3

    .line 382
    :try_start_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v10, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 384
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->setArabicTitle(Ljava/lang/String;)V

    goto :goto_1

    .line 385
    :cond_3
    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    iget v7, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->copTitleColumn:I

    if-ne v6, v7, :cond_4

    .line 386
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v10, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 387
    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 388
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->setCopticTitle(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 389
    :cond_4
    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    iget v7, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->copTitleColumn:I

    if-ne v6, v7, :cond_5

    .line 390
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->setCopticTitle(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 391
    :cond_5
    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    iget v7, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicColumn:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v8, "#"

    if-ne v6, v7, :cond_7

    .line 392
    :try_start_2
    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 393
    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->setColored(Z)V

    goto :goto_2

    .line 395
    :cond_6
    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->setColored(Z)V

    .line 396
    :goto_2
    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->setArabicText(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 397
    :cond_7
    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    iget v7, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->coptiColumn:I

    const/4 v9, 0x2

    if-ne v6, v7, :cond_a

    .line 398
    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->setCopticText(Ljava/lang/String;)V

    if-eqz v5, :cond_8

    .line 399
    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v9, :cond_8

    .line 400
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->foundCoptic:Z

    .line 401
    :cond_8
    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 402
    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->setColored(Z)V

    goto/16 :goto_1

    .line 404
    :cond_9
    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->setColored(Z)V

    goto/16 :goto_1

    .line 406
    :cond_a
    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v6, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicCopticColumn:I

    if-ne v4, v6, :cond_1

    .line 407
    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->setArabicCopticText(Ljava/lang/String;)V

    if-eqz v5, :cond_1

    .line 408
    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v9, :cond_1

    .line 409
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->foundArabicCoptic:Z

    goto/16 :goto_1

    .line 412
    :cond_b
    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->getArabicText()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_c

    .line 413
    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->getArabicCopticText()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_c

    .line 414
    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->getCopticText()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 415
    :cond_c
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 416
    new-instance p2, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;

    invoke-direct {p2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;-><init>()V

    move-object v2, p2

    goto/16 :goto_0

    .line 420
    :cond_d
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->setArabic(Z)V

    .line 421
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    iget-boolean p2, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->foundArabicCoptic:Z

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->setArabicCoptic(Z)V

    .line 422
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    iget-boolean p2, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->foundCoptic:Z

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->setCoptic(Z)V

    .line 423
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    invoke-virtual {p1, v3}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->setContent(Ljava/util/ArrayList;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 429
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private update()V
    .locals 8

    .line 280
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicCopticBox:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 282
    sput-boolean v1, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->araCopAva:Z

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 284
    :goto_0
    new-instance v2, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    .line 286
    invoke-virtual {v3}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->getContent()Ljava/util/ArrayList;

    move-result-object v4

    sget-boolean v5, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicAva:Z

    sget-boolean v6, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->copAva:Z

    sget-boolean v7, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->araCopAva:Z

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;ZZZ)V

    iput-object v2, v3, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->psalomdyAdapter:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;

    .line 287
    iget-object v4, v3, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v4, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const v2, 0x7f0904df

    .line 289
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    .line 290
    invoke-virtual {v2, v1, v1}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->smoothScrollTo(II)V

    if-eqz v0, :cond_1

    .line 292
    sput-boolean v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->araCopAva:Z

    :cond_1
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 627
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->gestureDetector2:Landroid/view/GestureDetector;

    if-eqz v0, :cond_0

    .line 628
    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 633
    :cond_0
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$TestAsynch$0$com-app-orsozoxi-MainActivity_absalmodyaKiahk()Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 443
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->readData()V

    const/4 v0, 0x0

    .line 444
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$TestAsynch$1$com-app-orsozoxi-MainActivity_absalmodyaKiahk(Ljava/lang/Boolean;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 450
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {p1}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    .line 452
    iget-boolean p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->foundCoptic:Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 453
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->copticBox:Landroid/widget/CheckBox;

    invoke-virtual {p1, v1}, Landroid/widget/CheckBox;->setEnabled(Z)V

    goto :goto_0

    .line 455
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->copticBox:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 457
    :goto_0
    iget-boolean p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->foundArabicCoptic:Z

    if-nez p1, :cond_1

    .line 458
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicCopticBox:Landroid/widget/CheckBox;

    invoke-virtual {p1, v1}, Landroid/widget/CheckBox;->setEnabled(Z)V

    goto :goto_1

    .line 460
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicCopticBox:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 462
    :goto_1
    iget-boolean p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->foundArabicCoptic:Z

    if-nez p1, :cond_3

    iget-boolean p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->foundCoptic:Z

    if-nez p1, :cond_3

    .line 464
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicBox:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-nez p1, :cond_2

    .line 465
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicBox:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 466
    :cond_2
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicBox:Landroid/widget/CheckBox;

    invoke-virtual {p1, v1}, Landroid/widget/CheckBox;->setEnabled(Z)V

    goto :goto_2

    .line 469
    :cond_3
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicBox:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setEnabled(Z)V

    :goto_2
    const p1, 0x7f0904b2

    .line 472
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v2, 0x7f0904b6

    .line 473
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 475
    new-instance v3, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v3}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 476
    invoke-virtual {v3, p0}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 477
    invoke-virtual {v3, p0}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 479
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "ABRAAM_0.TTF"

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v3

    iput-object v3, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->faceltr:Landroid/graphics/Typeface;

    .line 480
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    invoke-virtual {v3}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->getArabicTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 481
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->faceltr:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 482
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->faceltr:Landroid/graphics/Typeface;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 483
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->getCopticTitle()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    .line 484
    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->getCopticTitle()Ljava/lang/String;

    move-result-object p1

    const-string v3, ""

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_4
    const/16 p1, 0x8

    .line 485
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 486
    :cond_5
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->getCopticTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 488
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->isCoptic()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 490
    sget-boolean p1, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->copAva:Z

    if-nez p1, :cond_6

    goto :goto_3

    :cond_6
    move v6, v0

    goto :goto_4

    :cond_7
    :goto_3
    move v6, v1

    .line 496
    :goto_4
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->isArabic()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 498
    sget-boolean p1, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicAva:Z

    if-nez p1, :cond_8

    goto :goto_5

    :cond_8
    move v5, v0

    goto :goto_6

    :cond_9
    :goto_5
    move v5, v1

    .line 504
    :goto_6
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->isArabicCoptic()Z

    move-result p1

    if-eqz p1, :cond_b

    .line 506
    sget-boolean p1, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->araCopAva:Z

    if-nez p1, :cond_a

    goto :goto_7

    :cond_a
    move v7, v0

    goto :goto_8

    :cond_b
    :goto_7
    move v7, v1

    .line 512
    :goto_8
    new-instance v2, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->selectedPsalmody:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;

    .line 514
    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->getContent()Ljava/util/ArrayList;

    move-result-object v4

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;ZZZ)V

    iput-object v2, v3, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->psalomdyAdapter:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;

    .line 516
    iget-object p1, v3, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {p1, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const p1, 0x7f0904df

    .line 518
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    .line 519
    invoke-virtual {p1, v1, v1}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->smoothScrollTo(II)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 79
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 81
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f0c003d

    .line 83
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->setContentView(I)V

    const p1, 0x7f09049c

    .line 88
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    const v0, 0x7f120455

    .line 89
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    .line 90
    new-instance p1, Landroid/view/GestureDetector;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$SwipeDetector;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$SwipeDetector;-><init>(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$1;)V

    invoke-direct {p1, v0}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->gestureDetector2:Landroid/view/GestureDetector;

    const p1, 0x7f0900d4

    .line 92
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 93
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 94
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 95
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 96
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v1, 0x7f090245

    .line 97
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 98
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 100
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 101
    new-instance v1, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$1;-><init>(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0904df

    .line 109
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const v0, 0x7f0903d5

    .line 110
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;

    .line 111
    invoke-static {v0, p1}, Lcom/hieupt/android/standalonescrollbar/ViewExtensionsKt;->attachTo(Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;)V

    .line 114
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;-><init>(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)V

    const-wide/16 v1, 0x12c

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected onPause()V
    .locals 1

    const/4 v0, 0x1

    .line 703
    sput-boolean v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->arabicAva:Z

    .line 704
    sput-boolean v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->copAva:Z

    .line 705
    sput-boolean v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->araCopAva:Z

    .line 706
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onPause()V

    return-void
.end method

.method public readData()V
    .locals 3

    .line 332
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    aget v0, v0, v1

    .line 333
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ".xls"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->readExcelFile(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public setSpinner([I)V
    .locals 6

    .line 298
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 299
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_2

    move v3, v1

    .line 300
    :goto_1
    sget-object v4, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->allNumbers:[I

    array-length v4, v4

    if-ge v3, v4, :cond_1

    .line 301
    aget v4, p1, v2

    sget-object v5, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->allNumbers:[I

    aget v5, v5, v3

    if-ne v4, v5, :cond_0

    .line 302
    sget-object v4, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->allNames:[Ljava/lang/String;

    aget-object v4, v4, v3

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 306
    :cond_2
    new-instance p1, Landroid/widget/ArrayAdapter;

    const v1, 0x7f0c0174

    invoke-direct {p1, p0, v1, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->adapterglav:Landroid/widget/ArrayAdapter;

    const v0, 0x7f0c0173

    .line 309
    invoke-virtual {p1, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 311
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->spinner:Landroid/widget/Spinner;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->adapterglav:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method

.method public setSpinnerAll([I)V
    .locals 6

    .line 314
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 315
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_2

    move v3, v1

    .line 316
    :goto_1
    sget-object v4, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->allNumbersAll:[I

    array-length v4, v4

    if-ge v3, v4, :cond_1

    .line 317
    aget v4, p1, v2

    sget-object v5, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->allNumbersAll:[I

    aget v5, v5, v3

    if-ne v4, v5, :cond_0

    .line 318
    sget-object v4, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->allNamesAll:[Ljava/lang/String;

    aget-object v4, v4, v3

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 322
    :cond_2
    new-instance p1, Landroid/widget/ArrayAdapter;

    const v1, 0x7f0c0174

    invoke-direct {p1, p0, v1, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->adapterglav:Landroid/widget/ArrayAdapter;

    const v0, 0x7f0c0173

    .line 325
    invoke-virtual {p1, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 327
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->spinner:Landroid/widget/Spinner;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->adapterglav:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method
