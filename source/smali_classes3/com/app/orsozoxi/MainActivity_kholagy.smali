.class public Lcom/app/orsozoxi/MainActivity_kholagy;
.super Lcom/app/orsozoxi/BaseActivity;
.source "MainActivity_kholagy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/MainActivity_kholagy$SwipeDetector;
    }
.end annotation


# static fields
.field private static final SWIPE_MAX_OFF_PATH:I = 0xfa

.field private static final SWIPE_MIN_DISTANCE:I = 0xfa

.field private static final SWIPE_THRESHOLD_VELOCITY:I = 0x1f4

.field private static araCopAva:Z = true

.field private static arabicAva:Z = true

.field private static copAva:Z = true

.field private static english:Z = true

.field private static salwatSary:Z = false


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

.field private englishBox:Landroid/widget/CheckBox;

.field private englishColumn:I

.field private faceltr:Landroid/graphics/Typeface;

.field private foundArabic:Z

.field private foundArabicCoptic:Z

.field private foundCoptic:Z

.field private foundEnglish:Z

.field private gergoryBasilyConvertor:Landroid/widget/Button;

.field private gestureDetector2:Landroid/view/GestureDetector;

.field private idAndFontColumn:I

.field private isSanaksar:Z

.field private items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

.field itemsNum:[I

.field private kat:Lcom/app/orsozoxi/katamarsReaders;

.field private katamarasExcelSpecialData:Z

.field private kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

.field private kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

.field private listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

.field private loadingDialog:Landroid/app/ProgressDialog;

.field private salwatSarya:Landroid/widget/CheckBox;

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

    .line 64
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->itemsNum:[I

    const/4 v0, 0x0

    .line 69
    iput v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->idAndFontColumn:I

    const/4 v1, 0x1

    .line 70
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->titleColumn:I

    const/4 v1, 0x2

    .line 71
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->subTitleColumn:I

    const/4 v1, 0x3

    .line 72
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicColumn:I

    const/4 v1, 0x4

    .line 73
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicCopticColumn:I

    const/4 v1, 0x5

    .line 74
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->coptiColumn:I

    const/4 v1, 0x6

    .line 75
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->subTitleSaryColumn:I

    const/4 v1, 0x7

    .line 76
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicSaryColumn:I

    const/16 v1, 0x8

    .line 77
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicCopticSaryColumn:I

    const/16 v1, 0x9

    .line 78
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->coptiSaryColumn:I

    const/16 v1, 0xb

    .line 79
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->englishColumn:I

    .line 82
    const-string v1, ""

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    .line 84
    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 334
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    .line 335
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    .line 336
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->isSanaksar:Z

    .line 706
    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->xmlString:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/MainActivity_kholagy;)Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1000()Z
    .locals 1

    .line 64
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicAva:Z

    return v0
.end method

.method static synthetic access$1002(Z)Z
    .locals 0

    .line 64
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicAva:Z

    return p0
.end method

.method static synthetic access$1100(Lcom/app/orsozoxi/MainActivity_kholagy;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_kholagy;->update()V

    return-void
.end method

.method static synthetic access$1200(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$1300()Z
    .locals 1

    .line 64
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_kholagy;->copAva:Z

    return v0
.end method

.method static synthetic access$1302(Z)Z
    .locals 0

    .line 64
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_kholagy;->copAva:Z

    return p0
.end method

.method static synthetic access$1400()Z
    .locals 1

    .line 64
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_kholagy;->araCopAva:Z

    return v0
.end method

.method static synthetic access$1402(Z)Z
    .locals 0

    .line 64
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_kholagy;->araCopAva:Z

    return p0
.end method

.method static synthetic access$1500()Z
    .locals 1

    .line 64
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_kholagy;->english:Z

    return v0
.end method

.method static synthetic access$1502(Z)Z
    .locals 0

    .line 64
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_kholagy;->english:Z

    return p0
.end method

.method static synthetic access$1602(Z)Z
    .locals 0

    .line 64
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_kholagy;->salwatSary:Z

    return p0
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/MainActivity_kholagy;)Lcom/app/orsozoxi/KholgayBeans/kholagyItem;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    return-object p0
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/MainActivity_kholagy;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_kholagy;->testAsynch()V

    return-void
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/MainActivity_kholagy;)Z
    .locals 0

    .line 64
    iget-boolean p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->foundArabicCoptic:Z

    return p0
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/MainActivity_kholagy;)Z
    .locals 0

    .line 64
    iget-boolean p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->foundCoptic:Z

    return p0
.end method

.method static synthetic access$600(Lcom/app/orsozoxi/MainActivity_kholagy;)Z
    .locals 0

    .line 64
    iget-boolean p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->foundEnglish:Z

    return p0
.end method

.method static synthetic access$700(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->copticBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$800(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicCopticBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$900(Lcom/app/orsozoxi/MainActivity_kholagy;)Landroid/widget/CheckBox;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->englishBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method private init()V
    .locals 2

    const v0, 0x7f12035f

    .line 712
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->showLoadingDialog(Landroid/app/Activity;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->loadingDialog:Landroid/app/ProgressDialog;

    .line 713
    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 1806
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 1807
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_kholagy$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_kholagy$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy;)V

    .line 1808
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private listAssetFiles(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    .line 2303
    :try_start_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 2304
    array-length v1, p1

    if-lez v1, :cond_2

    .line 2306
    array-length v1, p1

    move v2, v0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, p1, v2

    .line 2307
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
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p3

    const-string v2, "kholagy/basely/"

    const-string v3, "path:-kholagy/basely/"

    const-string v4, "path:-kholagy/monasbat/"

    .line 2114
    :try_start_0
    new-instance v5, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v5}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object v5, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 2115
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 2116
    new-instance v6, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 2123
    iget-object v7, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    const-string v8, "all"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v8, "."

    const-string v9, ".."

    const/16 v12, 0xfa0

    const-string v13, "orso"

    const/16 v15, 0x2710

    const-string v10, "kholagy/normal/"

    const-string v14, "kholagy/gergory/"

    const-string v11, "kholagy/monasbat/"

    if-eqz v7, :cond_5

    .line 2125
    :try_start_1
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0x7d0

    if-lt v2, v3, :cond_1

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ge v2, v15, :cond_1

    .line 2127
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-lt v2, v12, :cond_0

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0x1388

    if-ge v2, v3, :cond_0

    .line 2128
    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    goto/16 :goto_1

    .line 2130
    :cond_0
    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    goto/16 :goto_1

    .line 2132
    :cond_1
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0x3e8

    if-lt v2, v3, :cond_2

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ge v2, v15, :cond_2

    .line 2134
    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    goto/16 :goto_1

    .line 2136
    :cond_2
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0x384

    if-lt v2, v3, :cond_3

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ge v2, v15, :cond_3

    .line 2139
    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    goto/16 :goto_1

    .line 2141
    :cond_3
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0x384

    if-lt v2, v3, :cond_4

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-lt v2, v15, :cond_b

    .line 2143
    :cond_4
    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    goto/16 :goto_1

    .line 2146
    :cond_5
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/16 v12, 0x384

    if-lt v7, v12, :cond_c

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-lt v7, v15, :cond_6

    goto/16 :goto_0

    .line 2151
    :cond_6
    iget-object v4, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    const-string v7, "basely"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 2153
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v13, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2154
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/16 v4, 0xfa0

    if-lt v3, v4, :cond_7

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/16 v4, 0x1388

    if-ge v3, v4, :cond_7

    .line 2155
    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    goto/16 :goto_1

    .line 2157
    :cond_7
    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    goto/16 :goto_1

    .line 2159
    :cond_8
    iget-object v2, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    const-string v3, "gergory"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 2161
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v4, 0xfa0

    if-lt v2, v4, :cond_9

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0x1388

    if-ge v2, v3, :cond_9

    .line 2162
    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    goto :goto_1

    .line 2164
    :cond_9
    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    goto :goto_1

    .line 2166
    :cond_a
    iget-object v2, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    const-string v3, "hamal"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 2168
    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    goto :goto_1

    :cond_b
    const/4 v0, 0x0

    goto :goto_1

    .line 2148
    :cond_c
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v13, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2149
    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 2171
    :goto_1
    new-instance v2, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v2, v0}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 2174
    new-instance v0, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {v0, v2}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 v2, 0x0

    .line 2177
    invoke-virtual {v0, v2}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object v0

    .line 2179
    iput-boolean v2, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->foundCoptic:Z

    iput-boolean v2, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->foundArabicCoptic:Z

    iput-boolean v2, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->foundArabic:Z

    .line 2181
    invoke-virtual {v0}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2182
    :cond_d
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1f

    .line 2184
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 2185
    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, v2

    .line 2186
    :cond_e
    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1e

    .line 2187
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 2191
    const-string v8, "orsozoxi"

    invoke-virtual {v8}, Ljava/lang/String;->getBytes()[B

    move-result-object v8

    .line 2192
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v9

    .line 2191
    invoke-static {v1, v8, v9}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 2194
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v9

    iget v10, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->idAndFontColumn:I

    const/4 v11, 0x1

    if-ne v9, v10, :cond_f

    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getRowIndex()I

    move-result v9

    if-nez v9, :cond_f

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v11, :cond_f

    .line 2195
    iget-object v7, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setNumber(Ljava/lang/String;)V

    const/4 v9, 0x0

    goto :goto_3

    .line 2197
    :cond_f
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v9

    iget v10, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->idAndFontColumn:I

    if-ne v9, v10, :cond_12

    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getRowIndex()I

    move-result v9

    if-ne v9, v11, :cond_12

    .line 2199
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x0

    .line 2200
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v10, ""

    if-nez v8, :cond_11

    :try_start_2
    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_10

    goto :goto_4

    .line 2205
    :cond_10
    iget-object v8, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v8, v7}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    goto :goto_3

    .line 2202
    :cond_11
    :goto_4
    iget-object v7, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v7, v10}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    goto :goto_3

    :cond_12
    const/4 v9, 0x0

    .line 2207
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v10

    iget v12, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->titleColumn:I

    if-ne v10, v12, :cond_13

    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getRowIndex()I

    move-result v10

    if-nez v10, :cond_13

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-le v10, v11, :cond_13

    .line 2208
    iget-object v7, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setTitle(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 2210
    :cond_13
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v10

    iget v12, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->subTitleColumn:I

    if-ne v10, v12, :cond_14

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-le v10, v11, :cond_14

    .line 2211
    invoke-virtual {v6, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 2212
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 2213
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2214
    new-instance v6, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    goto/16 :goto_3

    .line 2216
    :cond_14
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v10

    iget v12, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->subTitleColumn:I

    if-ne v10, v12, :cond_15

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-le v10, v11, :cond_15

    .line 2217
    invoke-virtual {v6, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 2218
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 2219
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2220
    new-instance v6, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    goto/16 :goto_3

    .line 2222
    :cond_15
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v10

    iget v12, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->subTitleSaryColumn:I

    if-ne v10, v12, :cond_16

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-le v10, v11, :cond_16

    .line 2223
    invoke-virtual {v6, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 2224
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 2225
    invoke-virtual {v6, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 2226
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2227
    new-instance v6, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    goto/16 :goto_3

    .line 2229
    :cond_16
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v10

    iget v12, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicColumn:I

    if-ne v10, v12, :cond_17

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-le v10, v11, :cond_17

    .line 2231
    invoke-virtual {v6, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicFound(Z)V

    .line 2232
    invoke-virtual {v6, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 2233
    invoke-virtual {v6, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 2234
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicText(Ljava/lang/String;)V

    :goto_5
    move v4, v11

    goto/16 :goto_3

    .line 2236
    :cond_17
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v10

    iget v12, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicCopticColumn:I

    if-ne v10, v12, :cond_18

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-le v10, v11, :cond_18

    .line 2238
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "path:-"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v13, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2239
    invoke-virtual {v6, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticFound(Z)V

    .line 2240
    invoke-virtual {v6, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 2241
    invoke-virtual {v6, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 2242
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticText(Ljava/lang/String;)V

    goto :goto_5

    .line 2244
    :cond_18
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v10

    iget v12, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->coptiColumn:I

    if-ne v10, v12, :cond_19

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-le v10, v11, :cond_19

    .line 2246
    invoke-virtual {v6, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticFound(Z)V

    .line 2247
    invoke-virtual {v6, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 2248
    invoke-virtual {v6, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 2249
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticText(Ljava/lang/String;)V

    goto :goto_5

    .line 2251
    :cond_19
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v10

    iget v12, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicSaryColumn:I

    if-ne v10, v12, :cond_1a

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-le v10, v11, :cond_1a

    .line 2253
    invoke-virtual {v6, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicFound(Z)V

    .line 2254
    invoke-virtual {v6, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 2255
    invoke-virtual {v6, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 2256
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicText(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 2258
    :cond_1a
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v10

    iget v12, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicCopticSaryColumn:I

    if-ne v10, v12, :cond_1b

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-le v10, v11, :cond_1b

    .line 2260
    invoke-virtual {v6, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticFound(Z)V

    .line 2261
    invoke-virtual {v6, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 2262
    invoke-virtual {v6, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 2263
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticText(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 2265
    :cond_1b
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v10

    iget v12, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->coptiSaryColumn:I

    if-ne v10, v12, :cond_1c

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-le v10, v11, :cond_1c

    .line 2267
    invoke-virtual {v6, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticFound(Z)V

    .line 2268
    invoke-virtual {v6, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 2269
    invoke-virtual {v6, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 2270
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticText(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 2272
    :cond_1c
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v7

    iget v10, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->englishColumn:I

    if-ne v7, v10, :cond_e

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-le v7, v11, :cond_e

    .line 2274
    invoke-virtual {v6, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setEnglishFound(Z)V

    .line 2275
    invoke-virtual {v6, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 2276
    invoke-virtual {v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isSary()Z

    move-result v4

    if-nez v4, :cond_1d

    .line 2277
    invoke-virtual {v6, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 2278
    :cond_1d
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setEnglishText(Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_1e
    const/4 v9, 0x0

    if-eqz v4, :cond_d

    .line 2284
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2285
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    move-object v6, v3

    goto/16 :goto_2

    .line 2291
    :cond_1f
    iget-object v0, v1, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0, v5}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 2293
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private readExcelFileType(Landroid/content/Context;)V
    .locals 8

    .line 2067
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 2069
    new-instance v0, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v0, p1}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 2072
    new-instance p1, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {p1, v0}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 v0, 0x0

    .line 2075
    invoke-virtual {p1, v0}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object p1

    .line 2077
    new-instance v0, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-direct {v0}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    .line 2078
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2079
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;-><init>()V

    .line 2081
    invoke-virtual {p1}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object p1

    .line 2082
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2083
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;-><init>()V

    .line 2084
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 2085
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object v2

    .line 2087
    :cond_0
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 2088
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 2089
    const-string/jumbo v4, "tag"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Columnndex"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "Cell Value: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2090
    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 2089
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2092
    const-string v4, "orsozoxi"

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    .line 2093
    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v5

    .line 2092
    invoke-static {p0, v4, v5}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2095
    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->idAndFontColumn:I

    const/4 v7, 0x1

    if-ne v5, v6, :cond_1

    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-le v5, v7, :cond_1

    .line 2096
    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setId(Ljava/lang/String;)V

    goto :goto_1

    .line 2097
    :cond_1
    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v3

    iget v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->titleColumn:I

    if-ne v3, v5, :cond_0

    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v7, :cond_0

    .line 2098
    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setTitle(Ljava/lang/String;)V

    goto :goto_1

    .line 2102
    :cond_2
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 2104
    :cond_3
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->setKholagyIndexs(Ljava/util/ArrayList;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 2106
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private testAsynch()V
    .locals 2

    .line 1854
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->xmlString:Ljava/lang/String;

    const v0, 0x7f12035f

    .line 1855
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->showLoadingDialog(Landroid/app/Activity;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->loadingDialog:Landroid/app/ProgressDialog;

    .line 1856
    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy$$ExternalSyntheticLambda2;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 1860
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 1861
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_kholagy$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_kholagy$$ExternalSyntheticLambda3;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy;)V

    .line 1862
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private update()V
    .locals 12

    .line 2004
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicCopticBox:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 2006
    sput-boolean v2, Lcom/app/orsozoxi/MainActivity_kholagy;->araCopAva:Z

    const/4 v0, 0x1

    move v11, v0

    goto :goto_0

    :cond_0
    move v11, v2

    .line 2008
    :goto_0
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_kholagy;->salwatSary:Z

    if-nez v0, :cond_5

    .line 2010
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 2012
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2014
    :goto_1
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_2

    .line 2016
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isSary()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2017
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 2021
    :cond_2
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_2

    .line 2026
    :cond_3
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 2027
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    sget-boolean v4, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicAva:Z

    sget-boolean v5, Lcom/app/orsozoxi/MainActivity_kholagy;->copAva:Z

    sget-boolean v6, Lcom/app/orsozoxi/MainActivity_kholagy;->araCopAva:Z

    sget-boolean v7, Lcom/app/orsozoxi/MainActivity_kholagy;->english:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    goto :goto_3

    .line 2022
    :cond_4
    :goto_2
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    sget-boolean v4, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicAva:Z

    sget-boolean v5, Lcom/app/orsozoxi/MainActivity_kholagy;->copAva:Z

    sget-boolean v6, Lcom/app/orsozoxi/MainActivity_kholagy;->araCopAva:Z

    sget-boolean v7, Lcom/app/orsozoxi/MainActivity_kholagy;->english:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v2, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 2029
    :goto_3
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_4

    .line 2031
    :cond_5
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 2033
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 2034
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 2035
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    sget-boolean v4, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicAva:Z

    sget-boolean v5, Lcom/app/orsozoxi/MainActivity_kholagy;->copAva:Z

    sget-boolean v6, Lcom/app/orsozoxi/MainActivity_kholagy;->araCopAva:Z

    sget-boolean v7, Lcom/app/orsozoxi/MainActivity_kholagy;->english:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 2036
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    :cond_6
    :goto_4
    if-eqz v11, :cond_7

    .line 2041
    sput-boolean v11, Lcom/app/orsozoxi/MainActivity_kholagy;->araCopAva:Z

    :cond_7
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 2327
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gestureDetector2:Landroid/view/GestureDetector;

    if-eqz v0, :cond_0

    .line 2328
    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 2333
    :cond_0
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public getmonthCoptic(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const p1, 0x7f120064

    .line 2401
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    const p1, 0x7f120069

    .line 2403
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    const p1, 0x7f12006a

    .line 2405
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    const p1, 0x7f12006b

    .line 2407
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    const p1, 0x7f12006c

    .line 2409
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    const p1, 0x7f12006d

    .line 2411
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5
    const/4 v0, 0x7

    if-ne p1, v0, :cond_6

    const p1, 0x7f12006e

    .line 2413
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_6
    const/16 v0, 0x8

    if-ne p1, v0, :cond_7

    const p1, 0x7f12006f

    .line 2415
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/16 v0, 0x9

    if-ne p1, v0, :cond_8

    const p1, 0x7f120070

    .line 2417
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_8
    const/16 v0, 0xa

    if-ne p1, v0, :cond_9

    const p1, 0x7f120065

    .line 2419
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9
    const/16 v0, 0xb

    if-ne p1, v0, :cond_a

    const p1, 0x7f120066

    .line 2421
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_a
    const/16 v0, 0xc

    if-ne p1, v0, :cond_b

    const p1, 0x7f120067

    .line 2423
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b
    const/16 v0, 0xd

    if-ne p1, v0, :cond_c

    const p1, 0x7f120068

    .line 2425
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2427
    :cond_c
    const-string p1, ""

    return-object p1
.end method

.method synthetic lambda$init$0$com-app-orsozoxi-MainActivity_kholagy()Ljava/io/Serializable;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 715
    new-instance v0, Lcom/app/orsozoxi/katamarsReaders;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/katamarsReaders;-><init>(Landroid/app/Activity;Z)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    .line 717
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Eiiiiiiiiiiid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v1, v1, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "orso"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 719
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 720
    const-string v0, ""

    return-object v0

    .line 722
    :cond_0
    const-string v1, "all"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 724
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "kholagy/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "eid_index_file_name"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 728
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v1, "nayrooz_sun"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, ".xls"

    const-string v2, "gergory"

    const-string v3, "basely"

    const-string v4, "hamal"

    if-eqz v0, :cond_5

    .line 731
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 732
    const-string v0, "kholagy/hamal_nayrouz_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_0

    .line 733
    :cond_2
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 734
    const-string v0, "kholagy/basely_nayrouz_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_0

    .line 735
    :cond_3
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 736
    const-string v0, "kholagy/gergory_nayrouz_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 738
    :cond_4
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 740
    :cond_5
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "nayrooz_sun_after"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 743
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 744
    const-string v0, "kholagy/hamal_nayrouz_sun_after"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_1

    .line 745
    :cond_6
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 746
    const-string v0, "kholagy/basely_nayrouz_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_1

    .line 747
    :cond_7
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 748
    const-string v0, "kholagy/gergory_nayrouz_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 750
    :cond_8
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 752
    :cond_9
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "nayrooz"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 755
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 756
    const-string v0, "kholagy/hamal_nayrouz"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_2

    .line 757
    :cond_a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 758
    const-string v0, "kholagy/basely_nayrouz"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_2

    .line 759
    :cond_b
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 760
    const-string v0, "kholagy/gergory_nayrouz"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 762
    :cond_c
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 764
    :cond_d
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "nayrooz_after"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 767
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 768
    const-string v0, "kholagy/hamal_nayrouz_after"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_3

    .line 769
    :cond_e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 770
    const-string v0, "kholagy/basely_nayrouz"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_3

    .line 771
    :cond_f
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 772
    const-string v0, "kholagy/gergory_nayrouz"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 774
    :cond_10
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 776
    :cond_11
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "29"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 779
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 780
    const-string v0, "kholagy/hamal_29"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_4

    .line 781
    :cond_12
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 782
    const-string v0, "kholagy/basely_29"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_4

    .line 783
    :cond_13
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 784
    const-string v0, "kholagy/gergory_29"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 786
    :cond_14
    :goto_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 788
    :cond_15
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "29_sun_1"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 791
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 792
    const-string v0, "kholagy/hamal_29_sun_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_5

    .line 793
    :cond_16
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 794
    const-string v0, "kholagy/basely_29_sun_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_5

    .line 795
    :cond_17
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 796
    const-string v0, "kholagy/gergory_29_sun_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 798
    :cond_18
    :goto_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 800
    :cond_19
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "29_sun_2"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 803
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 804
    const-string v0, "kholagy/hamal_29_sun_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_6

    .line 805
    :cond_1a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 806
    const-string v0, "kholagy/basely_29_sun_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_6

    .line 807
    :cond_1b
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 808
    const-string v0, "kholagy/gergory_29_sun_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 810
    :cond_1c
    :goto_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 812
    :cond_1d
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "elSaleb"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 815
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 816
    const-string v0, "kholagy/hamal_salib"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_7

    .line 817
    :cond_1e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 818
    const-string v0, "kholagy/basely_salib"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_7

    .line 819
    :cond_1f
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 820
    const-string v0, "kholagy/gergory_salib"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 822
    :cond_20
    :goto_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 824
    :cond_21
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "elSaleb_after"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 827
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 828
    const-string v0, "kholagy/hamal_salib_after"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_8

    .line 829
    :cond_22
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 830
    const-string v0, "kholagy/basely_salib"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_8

    .line 831
    :cond_23
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 832
    const-string v0, "kholagy/gergory_salib"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 834
    :cond_24
    :goto_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 836
    :cond_25
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "Kabir_Sun_refaa"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 839
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 840
    const-string v0, "kholagy/hamal_Kabir_Sun_refaa"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_9

    .line 841
    :cond_26
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 842
    const-string v0, "kholagy/basely_Kabir_Sun_refaa"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_9

    .line 843
    :cond_27
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 844
    const-string v0, "kholagy/gergory_Kabir_Sun_refaa"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 846
    :cond_28
    :goto_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 848
    :cond_29
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "Sabt_azzr"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 851
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 852
    const-string v0, "kholagy/hamal_sabt_laazer"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_a

    .line 853
    :cond_2a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 854
    const-string v0, "kholagy/basily_sabt_laazer"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_a

    .line 855
    :cond_2b
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 856
    const-string v0, "kholagy/gergory_sabt_laazer"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 858
    :cond_2c
    :goto_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 860
    :cond_2d
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "sabt_farah"

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v5, 0x11

    const/16 v6, 0xb

    if-eqz v0, :cond_36

    .line 862
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "Inside="

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v7, v7, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v7, "Orso"

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 863
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 864
    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-lt v0, v5, :cond_32

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "sabt_farah_Fri"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    goto :goto_c

    .line 878
    :cond_2e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "Inside2="

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v5, v5, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 880
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 881
    const-string v0, "kholagy/hamal_kyama"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_b

    .line 882
    :cond_2f
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 883
    const-string v0, "kholagy/basily_kyama"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_b

    .line 884
    :cond_30
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 885
    const-string v0, "kholagy/gergory_kyama"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 886
    :cond_31
    :goto_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 866
    :cond_32
    :goto_c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "Inside1="

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v5, v5, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 868
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 869
    const-string v0, "kholagy/hamal_sabt_el_farah"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_d

    .line 870
    :cond_33
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 871
    const-string v0, "kholagy/basely_sabt_el_farah"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_d

    .line 872
    :cond_34
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 873
    const-string v0, "kholagy/gergory_sabt_el_farah"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 874
    :cond_35
    :goto_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 890
    :cond_36
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "kyama"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 893
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 894
    const-string v0, "kholagy/hamal_kyama"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_e

    .line 895
    :cond_37
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 896
    const-string v0, "kholagy/basily_kyama"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_e

    .line 897
    :cond_38
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 898
    const-string v0, "kholagy/gergory_kyama"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 899
    :cond_39
    :goto_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 902
    :cond_3a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "masr_before_soud"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 905
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 906
    const-string v0, "kholagy/hamal_Masr_before_soud"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_f

    .line 907
    :cond_3b
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 908
    const-string v0, "kholagy/basily_Masr_before_soud"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_f

    .line 909
    :cond_3c
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 910
    const-string v0, "kholagy/gergory_Masr_before_soud"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 911
    :cond_3d
    :goto_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 914
    :cond_3e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "before_soud"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 917
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 918
    const-string v0, "kholagy/hamal_before_soud"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_10

    .line 919
    :cond_3f
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 920
    const-string v0, "kholagy/basily_before_soud"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_10

    .line 921
    :cond_40
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 922
    const-string v0, "kholagy/gergory_before_soud"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 923
    :cond_41
    :goto_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 926
    :cond_42
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v7, "soud"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 929
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 930
    const-string v0, "kholagy/hamal_soud"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_11

    .line 931
    :cond_43
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 932
    const-string v0, "kholagy/basily_soud"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_11

    .line 933
    :cond_44
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    .line 934
    const-string v0, "kholagy/gergory_soud"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 935
    :cond_45
    :goto_11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 938
    :cond_46
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "jesus_inside_egypt_sun"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 941
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    .line 942
    const-string v0, "kholagy/hamal_Masr_Sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_12

    .line 943
    :cond_47
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_48

    .line 944
    const-string v0, "kholagy/basely_Masr_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_12

    .line 945
    :cond_48
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 946
    const-string v0, "kholagy/gergory_Masr_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 947
    :cond_49
    :goto_12
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 950
    :cond_4a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "jesus_inside_egypt"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 953
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 954
    const-string v0, "kholagy/hamal_Masr_days"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_13

    .line 955
    :cond_4b
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 956
    const-string v0, "kholagy/basely_Masr"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_13

    .line 957
    :cond_4c
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 958
    const-string v0, "kholagy/gergory_Masr"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 959
    :cond_4d
    :goto_13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 962
    :cond_4e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "masr_before_helol"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    .line 965
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 966
    const-string v0, "kholagy/hamal_Masr_before_helol"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_14

    .line 967
    :cond_4f
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    .line 968
    const-string v0, "kholagy/basily_Masr_before_helol"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_14

    .line 969
    :cond_50
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51

    .line 970
    const-string v0, "kholagy/gergory_Masr_before_helol"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 971
    :cond_51
    :goto_14
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 974
    :cond_52
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "before_helol"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    .line 977
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 978
    const-string v0, "kholagy/hamal_before_helol"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_15

    .line 979
    :cond_53
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_54

    .line 980
    const-string v0, "kholagy/basily_before_helol"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_15

    .line 981
    :cond_54
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    .line 982
    const-string v0, "kholagy/gergory_before_helol"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 983
    :cond_55
    :goto_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 986
    :cond_56
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "helol"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 989
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_57

    .line 990
    const-string v0, "kholagy/hamal_helol"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_16

    .line 991
    :cond_57
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 992
    const-string v0, "kholagy/basily_helol"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_16

    .line 993
    :cond_58
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_59

    .line 994
    const-string v0, "kholagy/gergory_helol"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 995
    :cond_59
    :goto_16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 998
    :cond_5a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "eid_rosol_sun"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 1001
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 1002
    const-string v0, "kholagy/hamal_3id_rosol_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_17

    .line 1003
    :cond_5b
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 1004
    const-string v0, "kholagy/basily_3id_rosol_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_17

    .line 1005
    :cond_5c
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 1006
    const-string v0, "kholagy/gergory_3id_rosol_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1007
    :cond_5d
    :goto_17
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1010
    :cond_5e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "eid_rosol_days"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_62

    .line 1013
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5f

    .line 1014
    const-string v0, "kholagy/hamal_3id_rosol_days"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_18

    .line 1015
    :cond_5f
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_60

    .line 1016
    const-string v0, "kholagy/basily_3id_rosol_days"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_18

    .line 1017
    :cond_60
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    .line 1018
    const-string v0, "kholagy/gergory_3id_rosol_days"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1019
    :cond_61
    :goto_18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1022
    :cond_62
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "rosol_sat"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_66

    .line 1025
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_63

    .line 1026
    const-string v0, "kholagy/hamal_rosol_sat"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_19

    .line 1027
    :cond_63
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_64

    .line 1028
    const-string v0, "kholagy/basily_rosol_sat"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_19

    .line 1029
    :cond_64
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    .line 1030
    const-string v0, "kholagy/gergory_rosol_sat"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1031
    :cond_65
    :goto_19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1034
    :cond_66
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "rosol_sun"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    .line 1037
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_67

    .line 1038
    const-string v0, "kholagy/hamal_rosol_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_1a

    .line 1039
    :cond_67
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_68

    .line 1040
    const-string v0, "kholagy/basily_rosol_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_1a

    .line 1041
    :cond_68
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_69

    .line 1042
    const-string v0, "kholagy/gergory_rosol_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1043
    :cond_69
    :goto_1a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1046
    :cond_6a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "rosol_days"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6e

    .line 1049
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 1050
    const-string v0, "kholagy/hamal_rosol_days"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_1b

    .line 1051
    :cond_6b
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 1052
    const-string v0, "kholagy/basily_rosol_days"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_1b

    .line 1053
    :cond_6c
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6d

    .line 1054
    const-string v0, "kholagy/gergory_rosol_days"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1055
    :cond_6d
    :goto_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1058
    :cond_6e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "rosol_sat_sun"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_72

    .line 1061
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6f

    .line 1062
    const-string v0, "kholagy/hamal_rosol_sat_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_1c

    .line 1063
    :cond_6f
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_70

    .line 1064
    const-string v0, "kholagy/basily_rosol_sat_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_1c

    .line 1065
    :cond_70
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    .line 1066
    const-string v0, "kholagy/gergory_rosol_sat_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1067
    :cond_71
    :goto_1c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1070
    :cond_72
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "rosol_others"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 1073
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_73

    .line 1074
    const-string v0, "kholagy/hamal_rosol_others"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_1d

    .line 1075
    :cond_73
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_74

    .line 1076
    const-string v0, "kholagy/basily_rosol_others"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_1d

    .line 1077
    :cond_74
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_75

    .line 1078
    const-string v0, "kholagy/gergory_rosol_others"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1079
    :cond_75
    :goto_1d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1082
    :cond_76
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "rosol_soom"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 1085
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_77

    .line 1086
    const-string v0, "kholagy/hamal_rosol"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_1e

    .line 1087
    :cond_77
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_78

    .line 1088
    const-string v0, "kholagy/basily_rosol"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_1e

    .line 1089
    :cond_78
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_79

    .line 1090
    const-string v0, "kholagy/gergory_rosol"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1091
    :cond_79
    :goto_1e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1094
    :cond_7a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "sanwy_sun_1"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7e

    .line 1097
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 1098
    const-string v0, "kholagy/hamal_sanawy_sun_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_1f

    .line 1099
    :cond_7b
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7c

    .line 1100
    const-string v0, "kholagy/basily_sanawy_sun_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_1f

    .line 1101
    :cond_7c
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7d

    .line 1102
    const-string v0, "kholagy/gergory_sanawy_sun_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1103
    :cond_7d
    :goto_1f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1106
    :cond_7e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "sanwy_sun_2"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_82

    .line 1109
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7f

    .line 1110
    const-string v0, "kholagy/hamal_sanawy_sun_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_20

    .line 1111
    :cond_7f
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_80

    .line 1112
    const-string v0, "kholagy/basily_sanawy_sun_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_20

    .line 1113
    :cond_80
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_81

    .line 1114
    const-string v0, "kholagy/gergory_sanawy_sun_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1115
    :cond_81
    :goto_20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1118
    :cond_82
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "sanwy_sat"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_86

    .line 1121
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_83

    .line 1122
    const-string v0, "kholagy/hamal_sanawy_sat"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_21

    .line 1123
    :cond_83
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_84

    .line 1124
    const-string v0, "kholagy/basily_sanawy_sat"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_21

    .line 1125
    :cond_84
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_85

    .line 1126
    const-string v0, "kholagy/gergory_sanawy_sat"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1127
    :cond_85
    :goto_21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1130
    :cond_86
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "sanwy_sat_sun"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8a

    .line 1133
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_87

    .line 1134
    const-string v0, "kholagy/hamal_sanawy_sat_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_22

    .line 1135
    :cond_87
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    .line 1136
    const-string v0, "kholagy/basily_sanawy_sat_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_22

    .line 1137
    :cond_88
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_89

    .line 1138
    const-string v0, "kholagy/gergory_sanawy_sat_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1139
    :cond_89
    :goto_22
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1142
    :cond_8a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "sanwy_days2_fetar"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8e

    .line 1145
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8b

    .line 1146
    const-string v0, "kholagy/hamal_days2_Fatar"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_23

    .line 1147
    :cond_8b
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8c

    .line 1148
    const-string v0, "kholagy/basily_sanawy_others"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_23

    .line 1149
    :cond_8c
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8d

    .line 1150
    const-string v0, "kholagy/gergory_sanawy_others"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1151
    :cond_8d
    :goto_23
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1154
    :cond_8e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "sanwy_others"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_92

    .line 1157
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8f

    .line 1158
    const-string v0, "kholagy/hamal_sanawy_others"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_24

    .line 1159
    :cond_8f
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_90

    .line 1160
    const-string v0, "kholagy/basily_sanawy_others"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_24

    .line 1161
    :cond_90
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    .line 1162
    const-string v0, "kholagy/gergory_sanawy_others"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1163
    :cond_91
    :goto_24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1165
    :cond_92
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "hator_soom_melad_sat"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_96

    .line 1167
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_93

    .line 1168
    const-string v0, "kholagy/hamal_sanawy_sat"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_25

    .line 1169
    :cond_93
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_94

    .line 1170
    const-string v0, "kholagy/basily_hatour_sat"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_25

    .line 1171
    :cond_94
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_95

    .line 1172
    const-string v0, "kholagy/gergory_hatour_sat"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1173
    :cond_95
    :goto_25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1175
    :cond_96
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "hator_soom_melad_sun"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9a

    .line 1177
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_97

    .line 1178
    const-string v0, "kholagy/hamal_sanawy_sun_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_26

    .line 1179
    :cond_97
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_98

    .line 1180
    const-string v0, "kholagy/basily_hatour_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_26

    .line 1181
    :cond_98
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_99

    .line 1182
    const-string v0, "kholagy/gergory_hatour_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1183
    :cond_99
    :goto_26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1185
    :cond_9a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "hator_soom_melad_others"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9e

    .line 1187
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9b

    .line 1188
    const-string v0, "kholagy/hamal_sanawy_others"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_27

    .line 1189
    :cond_9b
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9c

    .line 1190
    const-string v0, "kholagy/basily_hatour_others"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_27

    .line 1191
    :cond_9c
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9d

    .line 1192
    const-string v0, "kholagy/gergory_hatour_others"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1193
    :cond_9d
    :goto_27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1195
    :cond_9e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "kiak_sat_1"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a2

    .line 1197
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9f

    .line 1198
    const-string v0, "kholagy/hamal_Kiak_Sat_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_28

    .line 1199
    :cond_9f
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a0

    .line 1200
    const-string v0, "kholagy/basely_Kiak_Ayam_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_28

    .line 1201
    :cond_a0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a1

    .line 1202
    const-string v0, "kholagy/gergory_Kiak_Ayam_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1203
    :cond_a1
    :goto_28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1205
    :cond_a2
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "kiak_sat_2"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a6

    .line 1207
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a3

    .line 1208
    const-string v0, "kholagy/hamal_Kiak_Sat_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_29

    .line 1209
    :cond_a3
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a4

    .line 1210
    const-string v0, "kholagy/basely_Kiak_Ayam_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_29

    .line 1211
    :cond_a4
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a5

    .line 1212
    const-string v0, "kholagy/gergory_Kiak_Ayam_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1213
    :cond_a5
    :goto_29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1215
    :cond_a6
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "kiak_sat_3"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_aa

    .line 1217
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a7

    .line 1218
    const-string v0, "kholagy/hamal_Kiak_Sat_3"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_2a

    .line 1219
    :cond_a7
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a8

    .line 1220
    const-string v0, "kholagy/basely_Kiak_Ayam_3"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_2a

    .line 1221
    :cond_a8
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a9

    .line 1222
    const-string v0, "kholagy/gergory_Kiak_Ayam_3"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1223
    :cond_a9
    :goto_2a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1225
    :cond_aa
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "kiak_sat_4"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ae

    .line 1227
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ab

    .line 1228
    const-string v0, "kholagy/hamal_Kiak_Sat_4"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_2b

    .line 1229
    :cond_ab
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ac

    .line 1230
    const-string v0, "kholagy/basely_Kiak_Ayam_4"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_2b

    .line 1231
    :cond_ac
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ad

    .line 1232
    const-string v0, "kholagy/gergory_Kiak_Ayam_4"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1233
    :cond_ad
    :goto_2b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1235
    :cond_ae
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "kiak_sun_1"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b2

    .line 1237
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_af

    .line 1238
    const-string v0, "kholagy/hamal_Kiak_Sun_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_2c

    .line 1239
    :cond_af
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b0

    .line 1240
    const-string v0, "kholagy/basely_Kiak_Sun_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_2c

    .line 1241
    :cond_b0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b1

    .line 1242
    const-string v0, "kholagy/gergory_Kiak_Sun_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1243
    :cond_b1
    :goto_2c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1245
    :cond_b2
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "kiak_sun_2"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b6

    .line 1247
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b3

    .line 1248
    const-string v0, "kholagy/hamal_Kiak_Sun_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_2d

    .line 1249
    :cond_b3
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b4

    .line 1250
    const-string v0, "kholagy/basely_Kiak_Sun_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_2d

    .line 1251
    :cond_b4
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b5

    .line 1252
    const-string v0, "kholagy/gergory_Kiak_Sun_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1253
    :cond_b5
    :goto_2d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1255
    :cond_b6
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "kiak_sun_3"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ba

    .line 1257
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b7

    .line 1258
    const-string v0, "kholagy/hamal_Kiak_Sun_3"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_2e

    .line 1259
    :cond_b7
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b8

    .line 1260
    const-string v0, "kholagy/basely_Kiak_Sun_3"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_2e

    .line 1261
    :cond_b8
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b9

    .line 1262
    const-string v0, "kholagy/gergory_Kiak_Sun_3"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1263
    :cond_b9
    :goto_2e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1265
    :cond_ba
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "kiak_sun_4"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_be

    .line 1267
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_bb

    .line 1268
    const-string v0, "kholagy/hamal_Kiak_Sun_4"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_2f

    .line 1269
    :cond_bb
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_bc

    .line 1270
    const-string v0, "kholagy/basely_Kiak_Sun_4"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_2f

    .line 1271
    :cond_bc
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_bd

    .line 1272
    const-string v0, "kholagy/gergory_Kiak_Sun_4"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1273
    :cond_bd
    :goto_2f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1275
    :cond_be
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "kiak_ayam_1"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c2

    .line 1277
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_bf

    .line 1278
    const-string v0, "kholagy/hamal_Kiak_Ayam_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_30

    .line 1279
    :cond_bf
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c0

    .line 1280
    const-string v0, "kholagy/basely_Kiak_Ayam_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_30

    .line 1281
    :cond_c0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c1

    .line 1282
    const-string v0, "kholagy/gergory_Kiak_Ayam_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1283
    :cond_c1
    :goto_30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1285
    :cond_c2
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "kiak_ayam_2"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c6

    .line 1287
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c3

    .line 1288
    const-string v0, "kholagy/hamal_Kiak_Ayam_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_31

    .line 1289
    :cond_c3
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c4

    .line 1290
    const-string v0, "kholagy/basely_Kiak_Ayam_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_31

    .line 1291
    :cond_c4
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c5

    .line 1292
    const-string v0, "kholagy/gergory_Kiak_Ayam_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1293
    :cond_c5
    :goto_31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1295
    :cond_c6
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "kiak_ayam_3"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ca

    .line 1297
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c7

    .line 1298
    const-string v0, "kholagy/hamal_Kiak_Ayam_3"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_32

    .line 1299
    :cond_c7
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c8

    .line 1300
    const-string v0, "kholagy/basely_Kiak_Ayam_3"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_32

    .line 1301
    :cond_c8
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    .line 1302
    const-string v0, "kholagy/gergory_Kiak_Ayam_3"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1303
    :cond_c9
    :goto_32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1305
    :cond_ca
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "kiak_ayam_4"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ce

    .line 1307
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cb

    .line 1308
    const-string v0, "kholagy/hamal_Kiak_Ayam_4"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_33

    .line 1309
    :cond_cb
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cc

    .line 1310
    const-string v0, "kholagy/basely_Kiak_Ayam_4"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_33

    .line 1311
    :cond_cc
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cd

    .line 1312
    const-string v0, "kholagy/gergory_Kiak_Ayam_4"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1313
    :cond_cd
    :goto_33
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1315
    :cond_ce
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "eid_melad"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v7, "kholagy/hamal_basic_milad"

    const-string v8, "kholagy/basely_basic_milad"

    const-string v9, "kholagy/gergory_basic_milad"

    if-eqz v0, :cond_d2

    .line 1317
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cf

    .line 1318
    iput-object v7, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_34

    .line 1319
    :cond_cf
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d0

    .line 1320
    iput-object v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_34

    .line 1321
    :cond_d0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d1

    .line 1322
    iput-object v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1323
    :cond_d1
    :goto_34
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1325
    :cond_d2
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v10, "eid_tagali"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d6

    .line 1327
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d3

    .line 1328
    const-string v0, "kholagy/hamal_tagali"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_35

    .line 1329
    :cond_d3
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d4

    .line 1330
    const-string v0, "kholagy/basely_tagali"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_35

    .line 1331
    :cond_d4
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d5

    .line 1332
    const-string v0, "kholagy/gergory_tagali"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1333
    :cond_d5
    :goto_35
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1335
    :cond_d6
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v10, "soom_stmary_sun"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_da

    .line 1337
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d7

    .line 1338
    const-string v0, "kholagy/st_mary_hamal_sanawy_sun_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_36

    .line 1339
    :cond_d7
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d8

    .line 1340
    const-string v0, "kholagy/st_mary_basily_sanawy_sun_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_36

    .line 1341
    :cond_d8
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d9

    .line 1342
    const-string v0, "kholagy/st_mary_gergory_sanawy_sun_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1343
    :cond_d9
    :goto_36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1345
    :cond_da
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v10, "soom_stmary_sat"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_de

    .line 1347
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_db

    .line 1348
    const-string v0, "kholagy/st_mary_hamal_sanawy_sat"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_37

    .line 1349
    :cond_db
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_dc

    .line 1350
    const-string v0, "kholagy/st_mary_basily_sanawy_sat"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_37

    .line 1351
    :cond_dc
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_dd

    .line 1352
    const-string v0, "kholagy/st_mary_gergory_sanawy_sat"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1353
    :cond_dd
    :goto_37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1355
    :cond_de
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v10, "soom_stmary"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e2

    .line 1357
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_df

    .line 1358
    const-string v0, "kholagy/st_mary_hamal_others"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_38

    .line 1359
    :cond_df
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e0

    .line 1360
    const-string v0, "kholagy/st_mary_basily_sanawy_others"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_38

    .line 1361
    :cond_e0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e1

    .line 1362
    const-string v0, "kholagy/st_mary_gergory_sanawy_others"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1363
    :cond_e1
    :goto_38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1365
    :cond_e2
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v10, "eid_melad_after"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e6

    .line 1367
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e3

    .line 1368
    const-string v0, "kholagy/hamal_basic_milad_after"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_39

    .line 1369
    :cond_e3
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e4

    .line 1370
    iput-object v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_39

    .line 1371
    :cond_e4
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e5

    .line 1372
    iput-object v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1373
    :cond_e5
    :goto_39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1375
    :cond_e6
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v10, "barmoon_melad"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v10, "kholagy/gergory_basic_baramon_milad"

    const-string v11, "kholagy/basely_basic_baramon_milad"

    if-eqz v0, :cond_ea

    .line 1377
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e7

    .line 1378
    const-string v0, "kholagy/hamal_baramon_milad_ayam"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_3a

    .line 1379
    :cond_e7
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e8

    .line 1380
    iput-object v11, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_3a

    .line 1381
    :cond_e8
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e9

    .line 1382
    iput-object v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1383
    :cond_e9
    :goto_3a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1385
    :cond_ea
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v12, "barmoon_melad_sun"

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v12, "kholagy/hamal_baramon_milad_sun"

    if-eqz v0, :cond_ee

    .line 1387
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_eb

    .line 1388
    iput-object v12, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_3b

    .line 1389
    :cond_eb
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ec

    .line 1390
    iput-object v11, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_3b

    .line 1391
    :cond_ec
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ed

    .line 1392
    iput-object v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1393
    :cond_ed
    :goto_3b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1395
    :cond_ee
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v13, "barmoon_melad_lastday"

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f7

    .line 1398
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1399
    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-lt v0, v5, :cond_f3

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v0, v0, Lcom/app/orsozoxi/katamarsReaders;->after5:Z

    if-eqz v0, :cond_ef

    goto :goto_3d

    .line 1411
    :cond_ef
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f0

    .line 1412
    iput-object v7, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_3c

    .line 1413
    :cond_f0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f1

    .line 1414
    iput-object v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_3c

    .line 1415
    :cond_f1
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f2

    .line 1416
    iput-object v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1417
    :cond_f2
    :goto_3c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1401
    :cond_f3
    :goto_3d
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f4

    .line 1402
    const-string v0, "kholagy/hamal_baramon_milad_ayam"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_3e

    .line 1403
    :cond_f4
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f5

    .line 1404
    iput-object v11, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_3e

    .line 1405
    :cond_f5
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f6

    .line 1406
    iput-object v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1407
    :cond_f6
    :goto_3e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1421
    :cond_f7
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v13, "barmoon_melad_sat"

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_fb

    .line 1423
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f8

    .line 1424
    iput-object v12, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_3f

    .line 1425
    :cond_f8
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f9

    .line 1426
    iput-object v11, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_3f

    .line 1427
    :cond_f9
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_fa

    .line 1428
    iput-object v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1429
    :cond_fa
    :goto_3f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1431
    :cond_fb
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v13, "barmoon_melad_lastday_sun"

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_104

    .line 1433
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1434
    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-lt v0, v5, :cond_100

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v0, v0, Lcom/app/orsozoxi/katamarsReaders;->after5:Z

    if-eqz v0, :cond_fc

    goto :goto_41

    .line 1446
    :cond_fc
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_fd

    .line 1447
    iput-object v7, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_40

    .line 1448
    :cond_fd
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_fe

    .line 1449
    iput-object v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_40

    .line 1450
    :cond_fe
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ff

    .line 1451
    iput-object v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1452
    :cond_ff
    :goto_40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1436
    :cond_100
    :goto_41
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_101

    .line 1437
    iput-object v12, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_42

    .line 1438
    :cond_101
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_102

    .line 1439
    iput-object v11, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_42

    .line 1440
    :cond_102
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_103

    .line 1441
    iput-object v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1442
    :cond_103
    :goto_42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1456
    :cond_104
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v7, "soom_Younah_Mon"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v7, "kholagy/gergory_Younah_days"

    const-string v8, "kholagy/basely_Younah_days"

    if-eqz v0, :cond_108

    .line 1459
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_105

    .line 1460
    const-string v0, "kholagy/hamal_Younah_Mon"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_43

    .line 1461
    :cond_105
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    .line 1462
    iput-object v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_43

    .line 1463
    :cond_106
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_107

    .line 1464
    iput-object v7, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1465
    :cond_107
    :goto_43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1467
    :cond_108
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v10, "soom_Younah_Tue"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10c

    .line 1470
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_109

    .line 1471
    const-string v0, "kholagy/hamal_Younah_Tue"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_44

    .line 1472
    :cond_109
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10a

    .line 1473
    iput-object v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_44

    .line 1474
    :cond_10a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10b

    .line 1475
    iput-object v7, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1476
    :cond_10b
    :goto_44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1478
    :cond_10c
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v10, "soom_Younah_Wed"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_110

    .line 1481
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10d

    .line 1482
    const-string v0, "kholagy/hamal_Younah_Wed"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_45

    .line 1483
    :cond_10d
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10e

    .line 1484
    iput-object v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_45

    .line 1485
    :cond_10e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10f

    .line 1486
    iput-object v7, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1487
    :cond_10f
    :goto_45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1489
    :cond_110
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v7, "soom_Younah_Thu"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_114

    .line 1492
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_111

    .line 1493
    const-string v0, "kholagy/hamal_Younah_Thurs"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_46

    .line 1494
    :cond_111
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_112

    .line 1495
    const-string v0, "kholagy/basely_Younah_Thurs"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_46

    .line 1496
    :cond_112
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_113

    .line 1497
    const-string v0, "kholagy/gergory_Younah_Thurs"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1498
    :cond_113
    :goto_46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1501
    :cond_114
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "eid_7etan"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_118

    .line 1503
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_115

    .line 1504
    const-string v0, "kholagy/hamal_basic_khetan"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_47

    .line 1505
    :cond_115
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_116

    .line 1506
    const-string v0, "kholagy/basely_basic_khetan"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_47

    .line 1507
    :cond_116
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_117

    .line 1508
    iput-object v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1509
    :cond_117
    :goto_47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1511
    :cond_118
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "ors_kana_elgalel"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11c

    .line 1513
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_119

    .line 1514
    const-string v0, "kholagy/hamal_kana_elgalil"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_48

    .line 1515
    :cond_119
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11a

    .line 1516
    const-string v0, "kholagy/gergory_kana_elgalil"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_48

    .line 1517
    :cond_11a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11b

    .line 1518
    iput-object v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1519
    :cond_11b
    :goto_48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1521
    :cond_11c
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v7, "eid_gotas"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v7, "kholagy/gergory_basic_ghetas"

    const-string v8, "kholagy/basely_basic_ghetas"

    const-string v9, "kholagy/hamal_basic_ghetas"

    if-eqz v0, :cond_120

    .line 1523
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11d

    .line 1524
    iput-object v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_49

    .line 1525
    :cond_11d
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11e

    .line 1526
    iput-object v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_49

    .line 1527
    :cond_11e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11f

    .line 1528
    iput-object v7, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1529
    :cond_11f
    :goto_49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1531
    :cond_120
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v10, "eid_gotas_second_day"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_124

    .line 1533
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_121

    .line 1534
    const-string v0, "kholagy/hamal_after_ghetas"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_4a

    .line 1535
    :cond_121
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_122

    .line 1536
    const-string v0, "kholagy/basely_after_ghetas"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_4a

    .line 1537
    :cond_122
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_123

    .line 1538
    const-string v0, "kholagy/gergory_after_ghetas"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1539
    :cond_123
    :goto_4a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1541
    :cond_124
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v10, "barmoon_gotas"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v10, "kholagy/gergory_basic_baramon_ghetas"

    const-string v11, "kholagy/basely_basic_baramon_ghetas"

    if-eqz v0, :cond_128

    .line 1543
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_125

    .line 1544
    const-string v0, "kholagy/hamal_baramon_ghetas_ayam"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_4b

    .line 1545
    :cond_125
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_126

    .line 1546
    iput-object v11, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_4b

    .line 1547
    :cond_126
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_127

    .line 1548
    iput-object v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1549
    :cond_127
    :goto_4b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1551
    :cond_128
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v12, "barmoon_gotas_sun"

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12c

    .line 1553
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_129

    .line 1554
    const-string v0, "kholagy/hamal_baramon_ghetas_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_4c

    .line 1555
    :cond_129
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12a

    .line 1556
    iput-object v11, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_4c

    .line 1557
    :cond_12a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12b

    .line 1558
    iput-object v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1559
    :cond_12b
    :goto_4c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1561
    :cond_12c
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v12, "barmoon_gotas_lastday"

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_135

    .line 1564
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1565
    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-lt v0, v5, :cond_131

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v0, v0, Lcom/app/orsozoxi/katamarsReaders;->after5:Z

    if-eqz v0, :cond_12d

    goto :goto_4e

    .line 1577
    :cond_12d
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12e

    .line 1578
    iput-object v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_4d

    .line 1579
    :cond_12e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12f

    .line 1580
    iput-object v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_4d

    .line 1581
    :cond_12f
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_130

    .line 1582
    iput-object v7, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1583
    :cond_130
    :goto_4d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1567
    :cond_131
    :goto_4e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_132

    .line 1568
    const-string v0, "kholagy/hamal_baramon_ghetas_ayam"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_4f

    .line 1569
    :cond_132
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_133

    .line 1570
    iput-object v11, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_4f

    .line 1571
    :cond_133
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_134

    .line 1572
    iput-object v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1573
    :cond_134
    :goto_4f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1587
    :cond_135
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v12, "barmoon_gotas_sat"

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_139

    .line 1589
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_136

    .line 1590
    const-string v0, "kholagy/hamal_baramon_ghetas_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_50

    .line 1591
    :cond_136
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_137

    .line 1592
    iput-object v11, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_50

    .line 1593
    :cond_137
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_138

    .line 1594
    iput-object v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1595
    :cond_138
    :goto_50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1597
    :cond_139
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v12, "barmoon_gotas_lastday_sun"

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_142

    .line 1599
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1600
    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-lt v0, v5, :cond_13e

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v0, v0, Lcom/app/orsozoxi/katamarsReaders;->after5:Z

    if-eqz v0, :cond_13a

    goto :goto_52

    .line 1612
    :cond_13a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13b

    .line 1613
    iput-object v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_51

    .line 1614
    :cond_13b
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13c

    .line 1615
    iput-object v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_51

    .line 1616
    :cond_13c
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13d

    .line 1617
    iput-object v7, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1618
    :cond_13d
    :goto_51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1602
    :cond_13e
    :goto_52
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13f

    .line 1603
    const-string v0, "kholagy/hamal_baramon_ghetas_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_53

    .line 1604
    :cond_13f
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_140

    .line 1605
    iput-object v11, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_53

    .line 1606
    :cond_140
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_141

    .line 1607
    iput-object v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1608
    :cond_141
    :goto_53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1622
    :cond_142
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "jesus_hakal"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_146

    .line 1624
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_143

    .line 1625
    const-string v0, "kholagy/hamal_basic_Hakal"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_54

    .line 1626
    :cond_143
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_144

    .line 1627
    const-string v0, "kholagy/basely_Hakal"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_54

    .line 1628
    :cond_144
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_145

    .line 1629
    const-string v0, "kholagy/gergory_Hakal"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1630
    :cond_145
    :goto_54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1632
    :cond_146
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v5, "soom_kber_week1_sat_sun"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v5, "kholagy/hamal_Kabir_Sun"

    if-eqz v0, :cond_14a

    .line 1634
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_147

    .line 1635
    iput-object v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_55

    .line 1636
    :cond_147
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_148

    .line 1637
    const-string v0, "kholagy/basely_Kabir_Sun_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_55

    .line 1638
    :cond_148
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_149

    .line 1639
    const-string v0, "kholagy/gergory_Kabir_Sun_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1640
    :cond_149
    :goto_55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1642
    :cond_14a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v6, "soom_kber_week1"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v6, "kholagy/hamal_Kabir_week"

    if-eqz v0, :cond_14e

    .line 1644
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14b

    .line 1645
    iput-object v6, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_56

    .line 1646
    :cond_14b
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14c

    .line 1647
    const-string v0, "kholagy/basely_Kabir_week_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_56

    .line 1648
    :cond_14c
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14d

    .line 1649
    const-string v0, "kholagy/gergory_Kabir_week_1"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1650
    :cond_14d
    :goto_56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1652
    :cond_14e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v7, "soom_kber_week2_sat_sun"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_152

    .line 1654
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14f

    .line 1655
    iput-object v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_57

    .line 1656
    :cond_14f
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_150

    .line 1657
    const-string v0, "kholagy/basely_Kabir_Sun_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_57

    .line 1658
    :cond_150
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_151

    .line 1659
    const-string v0, "kholagy/gergory_Kabir_Sun_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1660
    :cond_151
    :goto_57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1662
    :cond_152
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v7, "soom_kber_week2"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_156

    .line 1664
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_153

    .line 1665
    iput-object v6, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_58

    .line 1666
    :cond_153
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_154

    .line 1667
    const-string v0, "kholagy/basely_Kabir_week_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_58

    .line 1668
    :cond_154
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_155

    .line 1669
    const-string v0, "kholagy/gergory_Kabir_week_2"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1670
    :cond_155
    :goto_58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1672
    :cond_156
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v7, "soom_kber_week3_sat_sun"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15a

    .line 1674
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_157

    .line 1675
    iput-object v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_59

    .line 1676
    :cond_157
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_158

    .line 1677
    const-string v0, "kholagy/basely_Kabir_Sun_3"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_59

    .line 1678
    :cond_158
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_159

    .line 1679
    const-string v0, "kholagy/gergory_Kabir_Sun_3"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1680
    :cond_159
    :goto_59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1682
    :cond_15a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v7, "soom_kber_week3"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15e

    .line 1684
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15b

    .line 1685
    iput-object v6, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_5a

    .line 1686
    :cond_15b
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15c

    .line 1687
    const-string v0, "kholagy/basely_Kabir_week_3"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_5a

    .line 1688
    :cond_15c
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15d

    .line 1689
    const-string v0, "kholagy/gergory_Kabir_week_3"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1690
    :cond_15d
    :goto_5a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1692
    :cond_15e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v7, "soom_kber_week4_sat_sun"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 1694
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15f

    .line 1695
    iput-object v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_5b

    .line 1696
    :cond_15f
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_160

    .line 1697
    const-string v0, "kholagy/basely_Kabir_Sun_4"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_5b

    .line 1698
    :cond_160
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_161

    .line 1699
    const-string v0, "kholagy/gergory_Kabir_Sun_4"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1700
    :cond_161
    :goto_5b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1702
    :cond_162
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v7, "soom_kber_week4"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_166

    .line 1704
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_163

    .line 1705
    iput-object v6, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_5c

    .line 1706
    :cond_163
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164

    .line 1707
    const-string v0, "kholagy/basely_Kabir_week_4"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_5c

    .line 1708
    :cond_164
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_165

    .line 1709
    const-string v0, "kholagy/gergory_Kabir_week_4"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1710
    :cond_165
    :goto_5c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1712
    :cond_166
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v7, "soom_kber_week5_sat_sun"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16a

    .line 1714
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_167

    .line 1715
    iput-object v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_5d

    .line 1716
    :cond_167
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_168

    .line 1717
    const-string v0, "kholagy/basely_Kabir_Sun_5"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_5d

    .line 1718
    :cond_168
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_169

    .line 1719
    const-string v0, "kholagy/gergory_Kabir_Sun_5"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1720
    :cond_169
    :goto_5d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1722
    :cond_16a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v7, "soom_kber_week5"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16e

    .line 1724
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16b

    .line 1725
    iput-object v6, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_5e

    .line 1726
    :cond_16b
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16c

    .line 1727
    const-string v0, "kholagy/basely_Kabir_week_5"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_5e

    .line 1728
    :cond_16c
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16d

    .line 1729
    const-string v0, "kholagy/gergory_Kabir_week_5"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1730
    :cond_16d
    :goto_5e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1732
    :cond_16e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v7, "soom_kber_week6_sat_sun"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_172

    .line 1734
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16f

    .line 1735
    iput-object v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_5f

    .line 1736
    :cond_16f
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_170

    .line 1737
    const-string v0, "kholagy/basely_Kabir_Sun_6"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_5f

    .line 1738
    :cond_170
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_171

    .line 1739
    const-string v0, "kholagy/gergory_Kabir_Sun_6"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1740
    :cond_171
    :goto_5f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1742
    :cond_172
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string/jumbo v5, "soom_kber_week6"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_176

    .line 1744
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_173

    .line 1745
    iput-object v6, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_60

    .line 1746
    :cond_173
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_174

    .line 1747
    const-string v0, "kholagy/basely_Kabir_week_6"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_60

    .line 1748
    :cond_174
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_175

    .line 1749
    const-string v0, "kholagy/gergory_Kabir_week_6"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1750
    :cond_175
    :goto_60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1752
    :cond_176
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "eid_beshara_sun"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17a

    .line 1754
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_177

    .line 1755
    const-string v0, "kholagy/hamal_bashara_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_61

    .line 1756
    :cond_177
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_178

    .line 1757
    const-string v0, "kholagy/basely_bashara_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_61

    .line 1758
    :cond_178
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_179

    .line 1759
    const-string v0, "kholagy/gergory_bashara_sun"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1760
    :cond_179
    :goto_61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1762
    :cond_17a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "eid_beshara"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17e

    .line 1764
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17b

    .line 1765
    const-string v0, "kholagy/hamal_bashara"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_62

    .line 1766
    :cond_17b
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17c

    .line 1767
    const-string v0, "kholagy/basely_bashara"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_62

    .line 1768
    :cond_17c
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17d

    .line 1769
    const-string v0, "kholagy/gergory_bashara"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1770
    :cond_17d
    :goto_62
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1772
    :cond_17e
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "gomaa_ketam"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_182

    .line 1774
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17f

    .line 1775
    const-string v0, "kholagy/hamal_Khatam"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_63

    .line 1776
    :cond_17f
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_180

    .line 1777
    const-string v0, "kholagy/basely_Khatam"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_63

    .line 1778
    :cond_180
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_181

    .line 1779
    const-string v0, "kholagy/gergory_Khatam"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1780
    :cond_181
    :goto_63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto/16 :goto_66

    .line 1782
    :cond_182
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "a7d_shaaneen"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_186

    .line 1784
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_183

    .line 1785
    const-string v0, "kholagy/hamal_shaaneen"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_64

    .line 1786
    :cond_183
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_184

    .line 1787
    const-string v0, "kholagy/basely_shaaneen"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_64

    .line 1788
    :cond_184
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_185

    .line 1789
    const-string v0, "kholagy/gergory_shaaneen"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1790
    :cond_185
    :goto_64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_66

    .line 1792
    :cond_186
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v5, "7ames_el_ahd"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18a

    .line 1794
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_187

    .line 1795
    const-string v0, "kholagy/hamal_el_aahd"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_65

    .line 1796
    :cond_187
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_188

    .line 1797
    const-string v0, "kholagy/basely_el_aahd"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    goto :goto_65

    .line 1798
    :cond_188
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_189

    .line 1799
    const-string v0, "kholagy/gergory_el_aahd"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1800
    :cond_189
    :goto_65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 1803
    :cond_18a
    :goto_66
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy;->readExcelFileType(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 1804
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$init$1$com-app-orsozoxi-MainActivity_kholagy(Ljava/io/Serializable;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1810
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {p1}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    .line 1811
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->setSpinner(Lcom/app/orsozoxi/KholgayBeans/kholagyItem;)V

    .line 1813
    invoke-static {}, Lcom/app/orsozoxi/app;->getKholagyConvert()Lcom/app/orsozoxi/KholgayBeans/KholagyConvert;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    move p1, v0

    .line 1815
    :goto_0
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1

    .line 1817
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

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

    .line 1819
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1, p1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p1, 0x0

    .line 1823
    invoke-static {p1}, Lcom/app/orsozoxi/app;->setKholagyConvert(Lcom/app/orsozoxi/KholgayBeans/KholagyConvert;)V

    .line 1826
    :cond_2
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object p1, p1, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v1, "a7d_shaaneen"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const v1, 0x7f0900bf

    if-eqz p1, :cond_3

    .line 1828
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 1829
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    const v0, 0x7f0800be

    .line 1830
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 1831
    const-string v0, "#ff0000"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    goto :goto_2

    .line 1833
    :cond_3
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object p1, p1, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v2, "7ames_el_ahd"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1835
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 1836
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 1837
    const-string/jumbo v0, "\u0627\u0644\u062f\u0644\u0627\u0644"

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1840
    :cond_4
    :goto_2
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    const-string v0, "hamal"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 1842
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object p1, p1, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v0, "eid_gotas"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object p1, p1, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v0, "kyama"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object p1, p1, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v0, "eid_melad"

    .line 1843
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 1844
    :cond_5
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    :cond_6
    return-void
.end method

.method synthetic lambda$testAsynch$2$com-app-orsozoxi-MainActivity_kholagy()Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1857
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy;->readData()V

    const/4 v0, 0x0

    .line 1858
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$testAsynch$3$com-app-orsozoxi-MainActivity_kholagy(Ljava/lang/Boolean;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    const v0, 0x7f0904df

    .line 1864
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const/4 v2, 0x0

    .line 1865
    invoke-virtual {v0, v2, v2}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    .line 1866
    iget-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    if-eqz v0, :cond_1

    .line 1868
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1870
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 1872
    :cond_0
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 1873
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 1874
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    iget-boolean v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    iget-boolean v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->isSanaksar:Z

    iget-boolean v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 1875
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1876
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    return-void

    .line 1878
    :cond_1
    iget-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    const-string v3, ""

    const/4 v4, 0x1

    if-eqz v0, :cond_3

    .line 1880
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 1882
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 1883
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 1884
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    iget-boolean v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    iget-boolean v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->isSanaksar:Z

    iget-boolean v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 1885
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_0

    .line 1889
    :cond_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1890
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 1891
    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1892
    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 1893
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1894
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 1895
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 1896
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 1897
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    iget-boolean v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    iget-boolean v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->isSanaksar:Z

    iget-boolean v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 1898
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1900
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    return-void

    .line 1904
    :cond_3
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    .line 1905
    const-string v5, "basely"

    iget-object v6, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "#ff0000"

    const v7, 0x7f0800be

    const-string v8, "#000000"

    const v9, 0x7f0800bc

    const-string v10, ".xls"

    const/4 v11, 0x4

    if-eqz v5, :cond_5

    .line 1907
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v12}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "kholagy/gergory"

    invoke-direct {p0, v5, v0}, Lcom/app/orsozoxi/MainActivity_kholagy;->listAssetFiles(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1909
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1910
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 1911
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setTextColor(I)V

    goto :goto_1

    .line 1915
    :cond_4
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1916
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    invoke-virtual {v0, v9}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 1917
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setTextColor(I)V

    goto :goto_1

    .line 1921
    :cond_5
    const-string v5, "gergory"

    iget-object v12, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 1924
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v12}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "kholagy/basely"

    invoke-direct {p0, v5, v0}, Lcom/app/orsozoxi/MainActivity_kholagy;->listAssetFiles(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1926
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1927
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 1928
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setTextColor(I)V

    goto :goto_1

    .line 1932
    :cond_6
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1933
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    invoke-virtual {v0, v9}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 1934
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setTextColor(I)V

    .line 1938
    :cond_7
    :goto_1
    sget-boolean v5, Lcom/app/orsozoxi/MainActivity_kholagy;->copAva:Z

    move v0, v4

    .line 1940
    sget-boolean v4, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicAva:Z

    .line 1942
    sget-boolean v6, Lcom/app/orsozoxi/MainActivity_kholagy;->araCopAva:Z

    .line 1944
    sget-boolean v7, Lcom/app/orsozoxi/MainActivity_kholagy;->english:Z

    .line 1946
    iget-object v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v8, :cond_b

    invoke-virtual {v8}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v8

    if-eqz v8, :cond_b

    iget-object v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v8}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-lez v8, :cond_b

    .line 1948
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_kholagy;->salwatSary:Z

    if-nez v0, :cond_a

    .line 1950
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1951
    :goto_2
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_9

    .line 1953
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isSary()Z

    move-result v0

    if-nez v0, :cond_8

    .line 1954
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 1956
    :cond_9
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 1957
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    sget-boolean v4, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicAva:Z

    sget-boolean v5, Lcom/app/orsozoxi/MainActivity_kholagy;->copAva:Z

    sget-boolean v6, Lcom/app/orsozoxi/MainActivity_kholagy;->araCopAva:Z

    sget-boolean v7, Lcom/app/orsozoxi/MainActivity_kholagy;->english:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    goto :goto_3

    .line 1962
    :cond_a
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 1963
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 1964
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    iget-boolean v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    iget-boolean v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->isSanaksar:Z

    const/4 v10, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 1967
    :goto_3
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto/16 :goto_6

    .line 1971
    :cond_b
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1972
    new-instance v5, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 1973
    invoke-virtual {v5, v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1974
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 1975
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1976
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0, v4}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 1977
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_kholagy;->salwatSary:Z

    if-nez v0, :cond_e

    .line 1979
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1980
    :goto_4
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_d

    .line 1982
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isSary()Z

    move-result v0

    if-nez v0, :cond_c

    .line 1983
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_c
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 1985
    :cond_d
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 1986
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    sget-boolean v4, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicAva:Z

    sget-boolean v5, Lcom/app/orsozoxi/MainActivity_kholagy;->copAva:Z

    sget-boolean v6, Lcom/app/orsozoxi/MainActivity_kholagy;->araCopAva:Z

    sget-boolean v7, Lcom/app/orsozoxi/MainActivity_kholagy;->english:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    goto :goto_5

    .line 1991
    :cond_e
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 1992
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 1993
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    iget-boolean v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    iget-boolean v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->isSanaksar:Z

    iget-boolean v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 1995
    :goto_5
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1997
    :goto_6
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 95
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 96
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f0c0035

    .line 98
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->setContentView(I)V

    .line 100
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string/jumbo v0, "type"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    const p1, 0x7f0900be

    .line 101
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    const p1, 0x7f09049c

    .line 105
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    const v0, 0x7f120462

    .line 106
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    .line 108
    new-instance p1, Landroid/view/GestureDetector;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy$SwipeDetector;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy$SwipeDetector;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy;Lcom/app/orsozoxi/MainActivity_kholagy$1;)V

    invoke-direct {p1, v0}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gestureDetector2:Landroid/view/GestureDetector;

    const p1, 0x7f0904df

    .line 110
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const v0, 0x7f0903d5

    .line 111
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;

    .line 112
    invoke-static {v0, p1}, Lcom/hieupt/android/standalonescrollbar/ViewExtensionsKt;->attachTo(Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;)V

    const p1, 0x7f0900bf

    .line 114
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 115
    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy$1;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900d4

    .line 124
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 125
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v2, 0x7f0c00bd

    .line 126
    invoke-virtual {v0, v2}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v2, 0x0

    .line 127
    invoke-virtual {p1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 128
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v3, 0x7f090245

    .line 129
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ExpandableListView;

    .line 130
    new-instance v4, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v5, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v6, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v4, p0, p0, v5, v6}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 132
    invoke-virtual {v3, v4}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 133
    new-instance v3, Lcom/app/orsozoxi/MainActivity_kholagy$2;

    invoke-direct {v3, p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy$2;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    const-string p1, "basely"

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 144
    const-string p1, "kholagy/basely_basic.xls"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 145
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 146
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    const v3, 0x7f1201ce

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setText(I)V

    goto :goto_0

    .line 148
    :cond_0
    const-string p1, "gergory"

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 149
    const-string p1, "kholagy/gergory_basic.xls"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 150
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 151
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    const v3, 0x7f120054

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setText(I)V

    goto :goto_0

    .line 153
    :cond_1
    const-string p1, "hamal"

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 154
    const-string p1, "kholagy/hamal_basic.xls"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 155
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 156
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 157
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    const v3, 0x7f120492

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setText(I)V

    .line 158
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    const v3, 0x7f0800be

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 159
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    const-string v3, "#ff0000"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setTextColor(I)V

    goto :goto_0

    .line 161
    :cond_2
    const-string p1, "all"

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->type:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 163
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "kholagy/"

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v4, "eid_index_file_name"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->typePath:Ljava/lang/String;

    .line 170
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gergoryBasilyConvertor:Landroid/widget/Button;

    new-instance v3, Lcom/app/orsozoxi/MainActivity_kholagy$3;

    invoke-direct {v3, p0}, Lcom/app/orsozoxi/MainActivity_kholagy$3;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy;)V

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 205
    invoke-static {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyAllow;->setAllowSary(Z)V

    const p1, 0x7f090421

    .line 206
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->spinner:Landroid/widget/Spinner;

    const p1, 0x7f09023a

    .line 207
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Views/NonScrollListView;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    .line 208
    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/Views/NonScrollListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 209
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {p1, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setClickable(Z)V

    .line 210
    new-instance p1, Landroid/view/GestureDetector;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy$SwipeDetector;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy$SwipeDetector;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy;Lcom/app/orsozoxi/MainActivity_kholagy$1;)V

    invoke-direct {p1, v0}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->gestureDetector2:Landroid/view/GestureDetector;

    .line 212
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_kholagy;->init()V

    .line 213
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->spinner:Landroid/widget/Spinner;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy$4;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    const p1, 0x7f09039c

    .line 229
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicBox:Landroid/widget/CheckBox;

    const p1, 0x7f09039e

    .line 230
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->copticBox:Landroid/widget/CheckBox;

    const p1, 0x7f09039f

    .line 231
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->englishBox:Landroid/widget/CheckBox;

    const p1, 0x7f09039a

    .line 232
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicCopticBox:Landroid/widget/CheckBox;

    const p1, 0x7f0903a0

    .line 233
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->salwatSarya:Landroid/widget/CheckBox;

    .line 234
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicBox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy$5;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy$5;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy;)V

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 265
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->copticBox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy$6;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy$6;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy;)V

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 287
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->arabicCopticBox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy$7;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy$7;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy;)V

    .line 288
    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 305
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->englishBox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy$8;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy$8;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy;)V

    .line 306
    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 323
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->salwatSarya:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy$9;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy$9;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy;)V

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method public readData()V
    .locals 9

    const/4 v0, 0x0

    .line 339
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->isSanaksar:Z

    .line 341
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    .line 342
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v4, "932"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_1

    .line 347
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 348
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 351
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 352
    invoke-virtual {v2, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 355
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v6, 0x7f030002

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v3

    .line 356
    iget-object v6, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget v6, v6, Lcom/app/orsozoxi/katamarsReaders;->copticDay:I

    sub-int/2addr v6, v5

    aget-object v3, v3, v6

    .line 357
    iget-object v6, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget v6, v6, Lcom/app/orsozoxi/katamarsReaders;->copticMonth:I

    add-int/2addr v6, v5

    invoke-virtual {p0, v6}, Lcom/app/orsozoxi/MainActivity_kholagy;->getmonthCoptic(I)Ljava/lang/String;

    move-result-object v6

    .line 359
    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget v7, v7, Lcom/app/orsozoxi/katamarsReaders;->copticDay:I

    const/16 v8, 0x10

    if-ge v7, v8, :cond_0

    .line 361
    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v0

    aput-object v6, v4, v5

    const v3, 0x7f1201f8

    invoke-virtual {p0, v3, v4}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    goto :goto_0

    .line 365
    :cond_0
    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v0

    aput-object v6, v4, v5

    const v3, 0x7f1201f7

    invoke-virtual {p0, v3, v4}, Lcom/app/orsozoxi/MainActivity_kholagy;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 368
    :goto_0
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 369
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 370
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    .line 371
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->isSanaksar:Z

    .line 372
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    return-void

    .line 375
    :cond_1
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v6, "933"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 380
    new-instance v1, Lcom/app/orsozoxi/SanksarReaders;

    invoke-direct {v1, p0, v5}, Lcom/app/orsozoxi/SanksarReaders;-><init>(Landroid/app/Activity;Z)V

    .line 381
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 382
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move v3, v0

    .line 384
    :goto_1
    iget-object v4, v1, Lcom/app/orsozoxi/SanksarReaders;->sayer:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_14

    .line 386
    new-instance v4, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 387
    invoke-virtual {v4, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 388
    iget-object v6, v1, Lcom/app/orsozoxi/SanksarReaders;->sayer:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 389
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 390
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v4, v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 391
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    .line 392
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->isSanaksar:Z

    .line 393
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 397
    :cond_2
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v6, "931"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 400
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 401
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 405
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isNewKatamarasFromExcel:Z

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isReadSoomKeber:Z

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    if-eqz v2, :cond_3

    .line 407
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    .line 408
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getFontID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    .line 409
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getEbraksis()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 412
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 413
    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 414
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 415
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    return-void

    :cond_3
    move v2, v0

    .line 420
    :goto_2
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v3, v3, Lcom/app/orsozoxi/katamarsReaders;->abraksisData:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_14

    .line 422
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 423
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 424
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v4, v4, Lcom/app/orsozoxi/katamarsReaders;->abraksisData:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 425
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 426
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 427
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    .line 428
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 432
    :cond_4
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x4

    invoke-virtual {v2, v0, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v7, "7001"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 435
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 436
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move v2, v0

    .line 438
    :goto_3
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v3, v3, Lcom/app/orsozoxi/katamarsReaders;->ashyaData:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_14

    .line 440
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 441
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 442
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v4, v4, Lcom/app/orsozoxi/katamarsReaders;->ashyaData:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 443
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 444
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 445
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    .line 446
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 450
    :cond_5
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v7, "7002"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 453
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 455
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move v2, v0

    .line 457
    :goto_4
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v3, v3, Lcom/app/orsozoxi/katamarsReaders;->bakrData:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_14

    .line 459
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 460
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 461
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v4, v4, Lcom/app/orsozoxi/katamarsReaders;->bakrData:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 462
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 463
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 464
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    .line 465
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 469
    :cond_6
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v7, "921"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 472
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 473
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 477
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isNewKatamarasFromExcel:Z

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isReadSoomKeber:Z

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    if-eqz v2, :cond_7

    .line 479
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    .line 480
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getFontID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    .line 481
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getBoles()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 484
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 485
    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 486
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 487
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    return-void

    :cond_7
    move v2, v0

    .line 491
    :goto_5
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v3, v3, Lcom/app/orsozoxi/katamarsReaders;->bolesData:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_14

    .line 492
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 493
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 494
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v4, v4, Lcom/app/orsozoxi/katamarsReaders;->bolesData:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 495
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 496
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 497
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    .line 498
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 503
    :cond_8
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v7, "937"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 506
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 507
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 511
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isNewKatamarasFromExcel:Z

    if-eqz v2, :cond_b

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isReadSoomKeber:Z

    if-eqz v2, :cond_b

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    if-eqz v2, :cond_b

    .line 513
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    .line 514
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getFontID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    .line 517
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasBibleInto()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 520
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 521
    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 522
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 526
    :cond_9
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 529
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 530
    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 531
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 534
    :cond_a
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    return-void

    :cond_b
    move v2, v0

    .line 538
    :goto_6
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v3, v3, Lcom/app/orsozoxi/katamarsReaders;->mzmorKodas:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_14

    .line 540
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 541
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 542
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v4, v4, Lcom/app/orsozoxi/katamarsReaders;->mzmorKodas:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 543
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 544
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 545
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    .line 546
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 551
    :cond_c
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v7, "940"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 554
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 555
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 559
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isNewKatamarasFromExcel:Z

    if-eqz v2, :cond_d

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isReadSoomKeber:Z

    if-eqz v2, :cond_d

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    if-eqz v2, :cond_d

    .line 561
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    .line 562
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getFontID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    .line 563
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasBible()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 566
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 567
    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 568
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 569
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    return-void

    :cond_d
    move v2, v0

    .line 573
    :goto_7
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v3, v3, Lcom/app/orsozoxi/katamarsReaders;->engelKodaswithoutMzmor:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_14

    .line 574
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 575
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 576
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v4, v4, Lcom/app/orsozoxi/katamarsReaders;->engelKodaswithoutMzmor:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 577
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 578
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 579
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    .line 580
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 585
    :cond_e
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "925"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 588
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 589
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 593
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isNewKatamarasFromExcel:Z

    if-eqz v2, :cond_f

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isReadSoomKeber:Z

    if-eqz v2, :cond_f

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    if-eqz v2, :cond_f

    .line 595
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    .line 596
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getFontID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    .line 597
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKathelekon()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 600
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 601
    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 602
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 603
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    return-void

    :cond_f
    move v2, v0

    .line 607
    :goto_8
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v3, v3, Lcom/app/orsozoxi/katamarsReaders;->kaselikonData:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_14

    .line 608
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 609
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 610
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v4, v4, Lcom/app/orsozoxi/katamarsReaders;->kaselikonData:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 611
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 612
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 613
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    .line 614
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 619
    :cond_10
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "7007"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 622
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 623
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 627
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isNewKatamarasFromExcel:Z

    if-eqz v2, :cond_13

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isReadSoomKeber:Z

    if-eqz v2, :cond_13

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    if-eqz v2, :cond_13

    .line 629
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    .line 630
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v3, v3, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getFontID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    .line 631
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getNbwat()Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_14

    .line 632
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_14

    move v3, v0

    .line 634
    :goto_9
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_12

    .line 636
    new-instance v4, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    if-nez v3, :cond_11

    .line 639
    invoke-virtual {v4, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setNbwat(Z)V

    .line 640
    invoke-virtual {v4, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setFirstNbwah(Z)V

    goto :goto_a

    .line 644
    :cond_11
    invoke-virtual {v4, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setNbwat(Z)V

    .line 645
    invoke-virtual {v4, v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setFirstNbwah(Z)V

    .line 647
    :goto_a
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-virtual {v4, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 648
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 650
    :cond_12
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    return-void

    :cond_13
    move v2, v0

    .line 654
    :goto_b
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v3, v3, Lcom/app/orsozoxi/katamarsReaders;->nabwoatData:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_14

    .line 655
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 656
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 657
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v4, v4, Lcom/app/orsozoxi/katamarsReaders;->nabwoatData:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 658
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 659
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 660
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    .line 661
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_14
    return-void

    .line 698
    :cond_15
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->specialData:Z

    .line 699
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->katamarasExcelSpecialData:Z

    .line 700
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v4

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 702
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".xls"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/app/orsozoxi/MainActivity_kholagy;->readExcelFile(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method public setSpinner(Lcom/app/orsozoxi/KholgayBeans/kholagyItem;)V
    .locals 3

    .line 2046
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 2047
    :goto_0
    invoke-virtual {p1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 2048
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

    .line 2050
    :cond_0
    new-instance p1, Landroid/widget/ArrayAdapter;

    const v1, 0x7f0c0174

    invoke-direct {p1, p0, v1, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->adapterglav:Landroid/widget/ArrayAdapter;

    const v0, 0x7f0c0173

    .line 2053
    invoke-virtual {p1, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 2055
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->spinner:Landroid/widget/Spinner;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy;->adapterglav:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method
