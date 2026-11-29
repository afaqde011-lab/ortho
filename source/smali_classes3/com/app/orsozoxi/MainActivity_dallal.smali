.class public Lcom/app/orsozoxi/MainActivity_dallal;
.super Lcom/app/orsozoxi/BaseActivity;
.source "MainActivity_dallal.java"


# static fields
.field private static contentItem:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/Items;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private books:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private content:Landroid/view/View;

.field private currentInputStream:Ljava/lang/String;

.field private dayBooks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private daysSpinner:Landroid/widget/Spinner;

.field private daysadapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public font:Landroid/graphics/Typeface;

.field private gestureDetector:Landroid/view/GestureDetector;

.field private loadingDialog:Landroid/app/ProgressDialog;

.field private menuDateView:Lcom/app/orsozoxi/Views/MenuDateView;

.field private newCategoriesViewPager:Lcom/app/orsozoxi/Views/WrapContentHeightViewPager;

.field private newPagerAdapter:Lcom/app/orsozoxi/Adapters/DallalAdapter;

.field private praysAdapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private praysSpinner:Landroid/widget/Spinner;

.field private selectedDay:I

.field private selectedFileName:Ljava/lang/String;

.field private titlesAdapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private titlesBooks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private titlesSpinner:Landroid/widget/Spinner;

.field xmlString:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    .line 685
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->xmlString:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/MainActivity_dallal;)Landroid/widget/Spinner;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->daysSpinner:Landroid/widget/Spinner;

    return-object p0
.end method

.method static synthetic access$002(Lcom/app/orsozoxi/MainActivity_dallal;Landroid/widget/Spinner;)Landroid/widget/Spinner;
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->daysSpinner:Landroid/widget/Spinner;

    return-object p1
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/MainActivity_dallal;)Landroid/widget/Spinner;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->praysSpinner:Landroid/widget/Spinner;

    return-object p0
.end method

.method static synthetic access$102(Lcom/app/orsozoxi/MainActivity_dallal;Landroid/widget/Spinner;)Landroid/widget/Spinner;
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->praysSpinner:Landroid/widget/Spinner;

    return-object p1
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/MainActivity_dallal;)Landroid/widget/Spinner;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->titlesSpinner:Landroid/widget/Spinner;

    return-object p0
.end method

.method static synthetic access$202(Lcom/app/orsozoxi/MainActivity_dallal;Landroid/widget/Spinner;)Landroid/widget/Spinner;
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->titlesSpinner:Landroid/widget/Spinner;

    return-object p1
.end method

.method static synthetic access$300()Ljava/util/ArrayList;
    .locals 1

    .line 43
    sget-object v0, Lcom/app/orsozoxi/MainActivity_dallal;->contentItem:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$302(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 0

    .line 43
    sput-object p0, Lcom/app/orsozoxi/MainActivity_dallal;->contentItem:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/MainActivity_dallal;)Lcom/app/orsozoxi/Adapters/DallalAdapter;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->newPagerAdapter:Lcom/app/orsozoxi/Adapters/DallalAdapter;

    return-object p0
.end method

.method static synthetic access$402(Lcom/app/orsozoxi/MainActivity_dallal;Lcom/app/orsozoxi/Adapters/DallalAdapter;)Lcom/app/orsozoxi/Adapters/DallalAdapter;
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->newPagerAdapter:Lcom/app/orsozoxi/Adapters/DallalAdapter;

    return-object p1
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/MainActivity_dallal;)Lcom/app/orsozoxi/Views/WrapContentHeightViewPager;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->newCategoriesViewPager:Lcom/app/orsozoxi/Views/WrapContentHeightViewPager;

    return-object p0
.end method

.method static synthetic access$502(Lcom/app/orsozoxi/MainActivity_dallal;Lcom/app/orsozoxi/Views/WrapContentHeightViewPager;)Lcom/app/orsozoxi/Views/WrapContentHeightViewPager;
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->newCategoriesViewPager:Lcom/app/orsozoxi/Views/WrapContentHeightViewPager;

    return-object p1
.end method

.method static synthetic access$600(Lcom/app/orsozoxi/MainActivity_dallal;)Ljava/util/ArrayList;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->dayBooks:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$602(Lcom/app/orsozoxi/MainActivity_dallal;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->dayBooks:Ljava/util/ArrayList;

    return-object p1
.end method

.method static synthetic access$700(Lcom/app/orsozoxi/MainActivity_dallal;)Landroid/widget/ArrayAdapter;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->daysadapter:Landroid/widget/ArrayAdapter;

    return-object p0
.end method

.method static synthetic access$702(Lcom/app/orsozoxi/MainActivity_dallal;Landroid/widget/ArrayAdapter;)Landroid/widget/ArrayAdapter;
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->daysadapter:Landroid/widget/ArrayAdapter;

    return-object p1
.end method

.method static synthetic access$800(Lcom/app/orsozoxi/MainActivity_dallal;)Ljava/util/ArrayList;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->titlesBooks:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$802(Lcom/app/orsozoxi/MainActivity_dallal;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->titlesBooks:Ljava/util/ArrayList;

    return-object p1
.end method

.method static synthetic access$900(Lcom/app/orsozoxi/MainActivity_dallal;)Landroid/widget/ArrayAdapter;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->titlesAdapter:Landroid/widget/ArrayAdapter;

    return-object p0
.end method

.method static synthetic access$902(Lcom/app/orsozoxi/MainActivity_dallal;Landroid/widget/ArrayAdapter;)Landroid/widget/ArrayAdapter;
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->titlesAdapter:Landroid/widget/ArrayAdapter;

    return-object p1
.end method

.method private testAsynch()V
    .locals 2

    const v0, 0x7f12035f

    .line 690
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_dallal;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 689
    invoke-static {p0, v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->showLoadingDialog(Landroid/app/Activity;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->loadingDialog:Landroid/app/ProgressDialog;

    .line 691
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->titlesBooks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 692
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->titlesAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    .line 693
    new-instance v0, Lcom/app/orsozoxi/MainActivity_dallal$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_dallal$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/MainActivity_dallal;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 708
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 709
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_dallal$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_dallal$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/MainActivity_dallal;)V

    .line 710
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method


# virtual methods
.method public fillContent(II)V
    .locals 11

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    .line 259
    const-string/jumbo p1, "sub.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_0
    const/4 v0, 0x1

    if-nez p1, :cond_1

    if-ne p2, v0, :cond_1

    .line 263
    const-string/jumbo p1, "suab.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_1
    const/4 v1, 0x2

    if-nez p1, :cond_2

    if-ne p2, v1, :cond_2

    .line 267
    const-string/jumbo p1, "suk.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_2
    const/4 v2, 0x3

    if-nez p1, :cond_3

    if-ne p2, v2, :cond_3

    .line 271
    const-string/jumbo p1, "sug.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_3
    const/4 v3, 0x4

    if-nez p1, :cond_4

    if-ne p2, v3, :cond_4

    .line 275
    const-string/jumbo p1, "su9.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_4
    const/4 v4, 0x5

    if-nez p1, :cond_5

    if-ne p2, v4, :cond_5

    .line 279
    const-string/jumbo p1, "su11.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_5
    if-ne p1, v0, :cond_6

    if-nez p2, :cond_6

    .line 284
    const-string/jumbo p1, "sun1.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_6
    if-ne p1, v0, :cond_7

    if-ne p2, v0, :cond_7

    .line 288
    const-string/jumbo p1, "sun3.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_7
    if-ne p1, v0, :cond_8

    if-ne p2, v1, :cond_8

    .line 292
    const-string/jumbo p1, "sun6.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_8
    if-ne p1, v0, :cond_9

    if-ne p2, v2, :cond_9

    .line 296
    const-string/jumbo p1, "sun9.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_9
    if-ne p1, v0, :cond_a

    if-ne p2, v3, :cond_a

    .line 300
    const-string/jumbo p1, "sun11.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_a
    if-ne p1, v0, :cond_b

    if-ne p2, v4, :cond_b

    .line 304
    const-string/jumbo p1, "sunt.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    .line 306
    :cond_b
    const-string/jumbo v5, "tan.orso"

    const/4 v6, 0x6

    if-ne p1, v0, :cond_c

    if-ne p2, v6, :cond_c

    .line 308
    iput-object v5, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_c
    if-ne p1, v1, :cond_d

    if-nez p2, :cond_d

    .line 314
    const-string p1, "mmb.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_d
    if-ne p1, v1, :cond_e

    if-ne p2, v0, :cond_e

    .line 318
    const-string p1, "mm1.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_e
    if-ne p1, v1, :cond_f

    if-ne p2, v1, :cond_f

    .line 322
    const-string p1, "mm3.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_f
    if-ne p1, v1, :cond_10

    if-ne p2, v2, :cond_10

    .line 326
    const-string p1, "mm6.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_10
    if-ne p1, v1, :cond_11

    if-ne p2, v3, :cond_11

    .line 330
    const-string p1, "mm9.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_11
    if-ne p1, v1, :cond_12

    if-ne p2, v4, :cond_12

    .line 334
    const-string p1, "mm11.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_12
    if-ne p1, v1, :cond_13

    if-ne p2, v6, :cond_13

    .line 338
    const-string p1, "mmt.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    .line 340
    :cond_13
    const-string/jumbo v7, "tam.orso"

    const/4 v8, 0x7

    if-ne p1, v1, :cond_14

    if-ne p2, v8, :cond_14

    .line 342
    iput-object v7, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_14
    if-ne p1, v2, :cond_15

    if-nez p2, :cond_15

    .line 348
    const-string p1, "mn1.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_15
    if-ne p1, v2, :cond_16

    if-ne p2, v0, :cond_16

    .line 352
    const-string p1, "mn3.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_16
    if-ne p1, v2, :cond_17

    if-ne p2, v1, :cond_17

    .line 356
    const-string p1, "mn6.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_17
    if-ne p1, v2, :cond_18

    if-ne p2, v2, :cond_18

    .line 360
    const-string p1, "mn9.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_18
    if-ne p1, v2, :cond_19

    if-ne p2, v3, :cond_19

    .line 364
    const-string p1, "mn11.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_19
    if-ne p1, v2, :cond_1a

    if-ne p2, v4, :cond_1a

    .line 368
    const-string p1, "mnt.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_1a
    if-ne p1, v2, :cond_1b

    if-ne p2, v6, :cond_1b

    .line 372
    iput-object v5, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_1b
    if-ne p1, v3, :cond_1c

    if-nez p2, :cond_1c

    .line 379
    const-string/jumbo p1, "tmb.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_1c
    if-ne p1, v3, :cond_1d

    if-ne p2, v0, :cond_1d

    .line 383
    const-string/jumbo p1, "tm1.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_1d
    if-ne p1, v3, :cond_1e

    if-ne p2, v1, :cond_1e

    .line 387
    const-string/jumbo p1, "tm3.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_1e
    if-ne p1, v3, :cond_1f

    if-ne p2, v2, :cond_1f

    .line 391
    const-string/jumbo p1, "tm6.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_1f
    if-ne p1, v3, :cond_20

    if-ne p2, v3, :cond_20

    .line 395
    const-string/jumbo p1, "tm9.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_20
    if-ne p1, v3, :cond_21

    if-ne p2, v4, :cond_21

    .line 399
    const-string/jumbo p1, "tm11.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_21
    if-ne p1, v3, :cond_22

    if-ne p2, v6, :cond_22

    .line 403
    const-string/jumbo p1, "tmt.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_22
    if-ne p1, v3, :cond_23

    if-ne p2, v8, :cond_23

    .line 407
    iput-object v7, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_23
    if-ne p1, v4, :cond_24

    if-nez p2, :cond_24

    .line 413
    const-string/jumbo p1, "tn1.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_24
    if-ne p1, v4, :cond_25

    if-ne p2, v0, :cond_25

    .line 417
    const-string/jumbo p1, "tn3.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_25
    if-ne p1, v4, :cond_26

    if-ne p2, v1, :cond_26

    .line 421
    const-string/jumbo p1, "tn6.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_26
    if-ne p1, v4, :cond_27

    if-ne p2, v2, :cond_27

    .line 425
    const-string/jumbo p1, "tn9.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_27
    if-ne p1, v4, :cond_28

    if-ne p2, v3, :cond_28

    .line 429
    const-string/jumbo p1, "tn11.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_28
    if-ne p1, v4, :cond_29

    if-ne p2, v4, :cond_29

    .line 433
    const-string/jumbo p1, "tnt.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_29
    if-ne p1, v4, :cond_2a

    if-ne p2, v6, :cond_2a

    .line 437
    iput-object v5, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_2a
    if-ne p1, v6, :cond_2b

    if-nez p2, :cond_2b

    .line 443
    const-string/jumbo p1, "wmb.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_2b
    if-ne p1, v6, :cond_2c

    if-ne p2, v0, :cond_2c

    .line 447
    const-string/jumbo p1, "wm1.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_2c
    if-ne p1, v6, :cond_2d

    if-ne p2, v1, :cond_2d

    .line 451
    const-string/jumbo p1, "wm3.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_2d
    if-ne p1, v6, :cond_2e

    if-ne p2, v2, :cond_2e

    .line 455
    const-string/jumbo p1, "wm6.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_2e
    if-ne p1, v6, :cond_2f

    if-ne p2, v3, :cond_2f

    .line 459
    const-string/jumbo p1, "wm9.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_2f
    if-ne p1, v6, :cond_30

    if-ne p2, v4, :cond_30

    .line 463
    const-string/jumbo p1, "wm11.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_30
    if-ne p1, v6, :cond_31

    if-ne p2, v6, :cond_31

    .line 467
    const-string/jumbo p1, "wmt.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_31
    if-ne p1, v6, :cond_32

    if-ne p2, v8, :cond_32

    .line 471
    iput-object v7, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_32
    if-ne p1, v8, :cond_33

    if-nez p2, :cond_33

    .line 477
    const-string/jumbo p1, "wn1.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_33
    if-ne p1, v8, :cond_34

    if-ne p2, v0, :cond_34

    .line 481
    const-string/jumbo p1, "wn3.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_34
    if-ne p1, v8, :cond_35

    if-ne p2, v1, :cond_35

    .line 485
    const-string/jumbo p1, "wn6.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_35
    if-ne p1, v8, :cond_36

    if-ne p2, v2, :cond_36

    .line 489
    const-string/jumbo p1, "wn9.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_36
    if-ne p1, v8, :cond_37

    if-ne p2, v3, :cond_37

    .line 493
    const-string/jumbo p1, "wn11.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_37
    if-ne p1, v8, :cond_38

    if-ne p2, v4, :cond_38

    .line 497
    const-string/jumbo p1, "wnt.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_38
    if-ne p1, v8, :cond_39

    if-ne p2, v6, :cond_39

    .line 501
    iput-object v5, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_39
    const/16 v9, 0x8

    if-ne p1, v9, :cond_3a

    if-nez p2, :cond_3a

    .line 507
    const-string/jumbo p1, "thmb.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_3a
    if-ne p1, v9, :cond_3b

    if-ne p2, v0, :cond_3b

    .line 511
    const-string/jumbo p1, "thm1.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_3b
    if-ne p1, v9, :cond_3c

    if-ne p2, v1, :cond_3c

    .line 515
    const-string/jumbo p1, "thm3.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_3c
    if-ne p1, v9, :cond_3d

    if-ne p2, v2, :cond_3d

    .line 519
    const-string/jumbo p1, "thm6.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_3d
    if-ne p1, v9, :cond_3e

    if-ne p2, v3, :cond_3e

    .line 523
    const-string/jumbo p1, "thm9.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_3e
    if-ne p1, v9, :cond_3f

    if-ne p2, v4, :cond_3f

    .line 527
    const-string/jumbo p1, "thl.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_3f
    if-ne p1, v9, :cond_40

    if-ne p2, v6, :cond_40

    .line 531
    const-string/jumbo p1, "thk.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_40
    if-ne p1, v9, :cond_41

    if-ne p2, v8, :cond_41

    .line 535
    const-string/jumbo p1, "thm11.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_41
    if-ne p1, v9, :cond_42

    if-ne p2, v9, :cond_42

    .line 539
    iput-object v7, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_42
    const/16 v10, 0x9

    if-ne p1, v10, :cond_43

    if-nez p2, :cond_43

    .line 545
    const-string/jumbo p1, "thn1.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_43
    if-ne p1, v10, :cond_44

    if-ne p2, v0, :cond_44

    .line 549
    const-string/jumbo p1, "thn3.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_44
    if-ne p1, v10, :cond_45

    if-ne p2, v1, :cond_45

    .line 553
    const-string/jumbo p1, "thn6.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_45
    if-ne p1, v10, :cond_46

    if-ne p2, v2, :cond_46

    .line 557
    const-string/jumbo p1, "thn9.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_46
    if-ne p1, v10, :cond_47

    if-ne p2, v3, :cond_47

    .line 561
    const-string/jumbo p1, "thn11.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_47
    if-ne p1, v10, :cond_48

    if-ne p2, v4, :cond_48

    .line 565
    const-string/jumbo p1, "thnt.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_48
    if-ne p1, v10, :cond_49

    if-ne p2, v6, :cond_49

    .line 569
    iput-object v5, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_49
    const/16 v5, 0xa

    if-ne p1, v5, :cond_4a

    if-nez p2, :cond_4a

    .line 575
    const-string p1, "fb.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_4a
    if-ne p1, v5, :cond_4b

    if-ne p2, v0, :cond_4b

    .line 579
    const-string p1, "f1.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_4b
    if-ne p1, v5, :cond_4c

    if-ne p2, v1, :cond_4c

    .line 583
    const-string p1, "f3.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_4c
    if-ne p1, v5, :cond_4d

    if-ne p2, v2, :cond_4d

    .line 587
    const-string p1, "f6.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_4d
    if-ne p1, v5, :cond_4e

    if-ne p2, v3, :cond_4e

    .line 591
    const-string p1, "amana.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_4e
    if-ne p1, v5, :cond_4f

    if-ne p2, v4, :cond_4f

    .line 595
    const-string p1, "f9.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_4f
    if-ne p1, v5, :cond_50

    if-ne p2, v6, :cond_50

    .line 599
    const-string p1, "f11.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_50
    if-ne p1, v5, :cond_51

    if-ne p2, v8, :cond_51

    .line 603
    const-string p1, "f12.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_51
    if-ne p1, v5, :cond_52

    if-ne p2, v9, :cond_52

    .line 607
    iput-object v7, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_52
    const/16 v7, 0xb

    if-ne p1, v7, :cond_53

    if-nez p2, :cond_53

    .line 612
    const-string p1, "sap151.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_53
    if-ne p1, v7, :cond_54

    if-ne p2, v0, :cond_54

    .line 616
    const-string p1, "sah2l.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_54
    if-ne p1, v7, :cond_55

    if-ne p2, v1, :cond_55

    .line 620
    const-string p1, "sah1.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_55
    if-ne p1, v7, :cond_56

    if-ne p2, v2, :cond_56

    .line 624
    const-string p1, "sah1l.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_56
    if-ne p1, v7, :cond_57

    if-ne p2, v3, :cond_57

    .line 628
    const-string p1, "sats1.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_57
    if-ne p1, v7, :cond_58

    if-ne p2, v4, :cond_58

    .line 632
    const-string p1, "sah3.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_58
    if-ne p1, v7, :cond_59

    if-ne p2, v6, :cond_59

    .line 636
    const-string p1, "saar.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto/16 :goto_0

    :cond_59
    if-ne p1, v7, :cond_5a

    if-ne p2, v8, :cond_5a

    .line 640
    const-string p1, "sate.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto :goto_0

    :cond_5a
    if-ne p1, v7, :cond_5b

    if-ne p2, v9, :cond_5b

    .line 644
    const-string p1, "sats2.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto :goto_0

    :cond_5b
    if-ne p1, v7, :cond_5c

    if-ne p2, v10, :cond_5c

    .line 648
    const-string p1, "sasu.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto :goto_0

    :cond_5c
    if-ne p1, v7, :cond_5d

    if-ne p2, v5, :cond_5d

    .line 652
    const-string p1, "sato.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto :goto_0

    :cond_5d
    if-ne p1, v7, :cond_5e

    if-ne p2, v7, :cond_5e

    .line 656
    const-string p1, "sab.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto :goto_0

    :cond_5e
    if-ne p1, v7, :cond_5f

    const/16 v0, 0xc

    if-ne p2, v0, :cond_5f

    .line 660
    const-string p1, "sa3.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto :goto_0

    :cond_5f
    if-ne p1, v7, :cond_60

    const/16 v0, 0xd

    if-ne p2, v0, :cond_60

    .line 664
    const-string p1, "sa6.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto :goto_0

    :cond_60
    if-ne p1, v7, :cond_61

    const/16 v0, 0xe

    if-ne p2, v0, :cond_61

    .line 668
    const-string p1, "sar.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto :goto_0

    :cond_61
    if-ne p1, v7, :cond_62

    const/16 v0, 0xf

    if-ne p2, v0, :cond_62

    .line 672
    const-string p1, "sa9.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    goto :goto_0

    :cond_62
    if-ne p1, v7, :cond_63

    const/16 p1, 0x10

    if-ne p2, p1, :cond_63

    .line 676
    const-string p1, "sak.orso"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    .line 678
    :cond_63
    :goto_0
    sget-object p1, Lcom/app/orsozoxi/MainActivity_dallal;->contentItem:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 679
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->newPagerAdapter:Lcom/app/orsozoxi/Adapters/DallalAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/DallalAdapter;->notifyDataSetChanged()V

    .line 682
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_dallal;->testAsynch()V

    return-void
.end method

.method public getCurrentInputStream()Ljava/lang/String;
    .locals 1

    .line 934
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->currentInputStream:Ljava/lang/String;

    return-object v0
.end method

.method public getSelectedDay()I
    .locals 1

    .line 58
    iget v0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedDay:I

    return v0
.end method

.method synthetic lambda$testAsynch$0$com-app-orsozoxi-MainActivity_dallal()Ljava/lang/Boolean;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 698
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "dallal/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "app"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 700
    :try_start_0
    new-instance v0, Ljava/lang/String;

    const-string v2, "orsozoxi"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedFileName:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v2, v1}, Lcom/app/orsozoxi/app;->decodeFile2(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->xmlString:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 703
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 705
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->xmlString:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_dallal;->setCurrentInputStream(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 706
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$testAsynch$1$com-app-orsozoxi-MainActivity_dallal(Ljava/lang/Boolean;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 713
    new-instance p1, Ljava/lang/String;

    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_dallal;->getCurrentInputStream()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 714
    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 718
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 719
    const-string v1, ""

    const/4 v2, 0x1

    const/4 v3, 0x0

    move-object v5, v1

    move v6, v2

    move v4, v3

    :goto_0
    array-length v7, p1

    if-ge v4, v7, :cond_6

    .line 720
    new-instance v7, Lcom/app/orsozoxi/Beans/Items;

    invoke-direct {v7}, Lcom/app/orsozoxi/Beans/Items;-><init>()V

    .line 721
    aget-object v8, p1, v4

    const-string v9, "+"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    const-string v10, "+++"

    if-eqz v8, :cond_0

    aget-object v8, p1, v4

    invoke-virtual {v8, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_0

    .line 722
    aget-object v5, p1, v4

    invoke-virtual {v5, v9, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_2

    .line 723
    :cond_0
    aget-object v8, p1, v4

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_2

    .line 724
    :cond_1
    aget-object v8, p1, v4

    invoke-virtual {v8, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_5

    aget-object v8, p1, v4

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    goto :goto_1

    .line 732
    :cond_2
    aget-object v7, p1, v4

    const-string v8, "&"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    const-string v9, "&&"

    if-eqz v7, :cond_3

    aget-object v7, p1, v4

    invoke-virtual {v7, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_3

    move v6, v3

    goto :goto_2

    .line 734
    :cond_3
    aget-object v7, p1, v4

    invoke-virtual {v7, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_4

    aget-object v7, p1, v4

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    move v6, v2

    goto :goto_2

    .line 737
    :cond_4
    new-instance v7, Lcom/app/orsozoxi/Beans/item_details;

    invoke-direct {v7}, Lcom/app/orsozoxi/Beans/item_details;-><init>()V

    .line 738
    aget-object v8, p1, v4

    invoke-virtual {v7, v8}, Lcom/app/orsozoxi/Beans/item_details;->setContent(Ljava/lang/String;)V

    .line 739
    invoke-virtual {v7, v6}, Lcom/app/orsozoxi/Beans/item_details;->setIsarabic(Z)V

    .line 740
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 725
    :cond_5
    :goto_1
    invoke-virtual {v7, v5}, Lcom/app/orsozoxi/Beans/Items;->setTitle(Ljava/lang/String;)V

    .line 726
    invoke-virtual {v7, v0}, Lcom/app/orsozoxi/Beans/Items;->setItem_details(Ljava/util/ArrayList;)V

    .line 727
    sget-object v0, Lcom/app/orsozoxi/MainActivity_dallal;->contentItem:Ljava/util/ArrayList;

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 728
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 729
    new-instance v5, Lcom/app/orsozoxi/Beans/Items;

    invoke-direct {v5}, Lcom/app/orsozoxi/Beans/Items;-><init>()V

    move-object v5, v1

    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_6
    move p1, v3

    .line 744
    :goto_3
    sget-object v0, Lcom/app/orsozoxi/MainActivity_dallal;->contentItem:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_7

    .line 746
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->titlesBooks:Ljava/util/ArrayList;

    sget-object v1, Lcom/app/orsozoxi/MainActivity_dallal;->contentItem:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Beans/Items;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Beans/Items;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    .line 748
    :cond_7
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->titlesAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    .line 749
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->newPagerAdapter:Lcom/app/orsozoxi/Adapters/DallalAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/DallalAdapter;->notifyDataSetChanged()V

    .line 750
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->titlesSpinner:Landroid/widget/Spinner;

    invoke-virtual {p1, v3}, Landroid/widget/Spinner;->setSelection(I)V

    .line 751
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {p1}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    return-void
.end method

.method public mainDaysScreen()V
    .locals 4

    .line 890
    :try_start_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_dallal;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "alamMainTitles.xml"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 891
    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v1

    .line 892
    new-array v1, v1, [B

    .line 893
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    .line 894
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    .line 895
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 897
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 898
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_dallal;->dayBooks:Ljava/util/ArrayList;

    aget-object v3, v0, v1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 900
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->daysadapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 78
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0028

    .line 79
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_dallal;->setContentView(I)V

    const p1, 0x7f0900d4

    .line 86
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_dallal;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 87
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 88
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 89
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 90
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v1, 0x7f090245

    .line 91
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_dallal;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 92
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 94
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 95
    new-instance v1, Lcom/app/orsozoxi/MainActivity_dallal$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/MainActivity_dallal$1;-><init>(Lcom/app/orsozoxi/MainActivity_dallal;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0904df

    .line 103
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_dallal;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const v0, 0x7f0903d5

    .line 104
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_dallal;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;

    .line 105
    invoke-static {v0, p1}, Lcom/hieupt/android/standalonescrollbar/ViewExtensionsKt;->attachTo(Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;)V

    .line 106
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/app/orsozoxi/MainActivity_dallal$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_dallal$2;-><init>(Lcom/app/orsozoxi/MainActivity_dallal;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 248
    const-string/jumbo p1, "\u0623\u0633\u0628\u0648\u0639 \u0627\u0644\u0622\u0644\u0627\u0645"

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_dallal;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 913
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/app/orsozoxi/MainActivity_dallal$3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_dallal$3;-><init>(Lcom/app/orsozoxi/MainActivity_dallal;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 920
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onResume()V

    return-void
.end method

.method public praysScreen(I)V
    .locals 3

    .line 832
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->books:Ljava/util/ArrayList;

    .line 833
    new-instance v0, Landroid/widget/ArrayAdapter;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->books:Ljava/util/ArrayList;

    const v2, 0x7f0c0069

    invoke-direct {v0, p0, v2, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->praysAdapter:Landroid/widget/ArrayAdapter;

    const v1, 0x1090009

    .line 835
    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 836
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->praysSpinner:Landroid/widget/Spinner;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->praysAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 837
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_dallal;->praysSpinner:Landroid/widget/Spinner;

    const v1, 0x7f120360

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_dallal;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    if-eq p1, v0, :cond_7

    const/4 v0, 0x3

    if-eq p1, v0, :cond_7

    const/4 v0, 0x5

    if-eq p1, v0, :cond_7

    const/4 v0, 0x7

    if-eq p1, v0, :cond_7

    const/16 v0, 0x9

    if-ne p1, v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x2

    if-eq p1, v0, :cond_6

    const/4 v0, 0x4

    if-eq p1, v0, :cond_6

    const/4 v0, 0x6

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    if-nez p1, :cond_2

    .line 854
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_dallal;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "alam7ad.xml"

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    goto :goto_2

    :cond_2
    const/16 v0, 0x8

    if-ne p1, v0, :cond_3

    .line 859
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_dallal;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "alamkames.xml"

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    goto :goto_2

    :cond_3
    const/16 v0, 0xa

    if-ne p1, v0, :cond_4

    .line 863
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_dallal;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "alamGomaa.xml"

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    goto :goto_2

    :cond_4
    const/16 v0, 0xb

    if-ne p1, v0, :cond_5

    .line 868
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_dallal;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "alamsabt.xml"

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    goto :goto_2

    :cond_5
    const/4 p1, 0x0

    goto :goto_2

    .line 849
    :cond_6
    :goto_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_dallal;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "alam.xml"

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    goto :goto_2

    .line 846
    :cond_7
    :goto_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_dallal;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "alamNight.xml"

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 871
    :goto_2
    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    move-result v0

    .line 872
    new-array v0, v0, [B

    .line 873
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    .line 874
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([B)V

    .line 875
    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 877
    :goto_3
    array-length v1, p1

    if-ge v0, v1, :cond_8

    .line 878
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->books:Ljava/util/ArrayList;

    aget-object v2, p1, v0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 880
    :cond_8
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->praysAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public setCurrentInputStream(Ljava/lang/String;)V
    .locals 0

    .line 938
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->currentInputStream:Ljava/lang/String;

    return-void
.end method

.method public setSelectedDay(I)V
    .locals 0

    .line 62
    iput p1, p0, Lcom/app/orsozoxi/MainActivity_dallal;->selectedDay:I

    return-void
.end method

.method public settingsButtonAction(Landroid/view/View;)V
    .locals 1

    .line 907
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 908
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_dallal;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
