.class public Lcom/app/orsozoxi/AgpyaActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "AgpyaActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/AgpyaActivity$SwipeDetector;
    }
.end annotation


# static fields
.field private static final SWIPE_MAX_OFF_PATH:I = 0xfa

.field private static final SWIPE_MIN_DISTANCE:I = 0xfa

.field private static final SWIPE_THRESHOLD_VELOCITY:I = 0x1f4


# instance fields
.field adapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field adapterglav:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field agpyaAdapter:Lcom/app/orsozoxi/Adapters/SanaksarAdapter;

.field agynames:[Ljava/lang/String;

.field private cd:Lcom/app/orsozoxi/Others/ConnectionDetector;

.field chaptersnumbers:I

.field private content:Landroid/view/View;

.field counterr:I

.field private ctx:Landroid/content/Context;

.field d:Ljava/util/Dictionary;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Dictionary<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field def:I

.field fileWithinMyDirHTML:Ljava/io/File;

.field private gestureDetector:Landroid/view/GestureDetector;

.field private gestureDetector2:Landroid/view/GestureDetector;

.field info:Landroid/widget/AdapterView$AdapterContextMenuInfo;

.field legendList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;"
        }
    .end annotation
.end field

.field levels:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field levelsMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

.field private mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

.field private mProgressDialog:Landroid/app/ProgressDialog;

.field private menuDateView:Lcom/app/orsozoxi/Views/MenuDateView;

.field private mp:Landroid/media/MediaPlayer;

.field private playmusic:Landroid/widget/Button;

.field pos:I

.field signFilePath:Ljava/lang/String;

.field slide_me:Lcom/navdrawer/SimpleSideDrawer;

.field sp2:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field spinner:Landroid/widget/Spinner;

.field spinner2:Landroid/widget/Spinner;

.field t:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 75
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 81
    iput v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->def:I

    .line 96
    iput v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->pos:I

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/AgpyaActivity;)Lcom/github/clans/fab/FloatingActionMenu;
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/app/orsozoxi/AgpyaActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/AgpyaActivity;)Landroid/media/MediaPlayer;
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/app/orsozoxi/AgpyaActivity;->mp:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/app/orsozoxi/AgpyaActivity;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Lcom/app/orsozoxi/AgpyaActivity;->downloadHTMLFileAsync()V

    return-void
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/AgpyaActivity;)Landroid/widget/Button;
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/app/orsozoxi/AgpyaActivity;->playmusic:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/AgpyaActivity;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Lcom/app/orsozoxi/AgpyaActivity;->signLanguageReader()V

    return-void
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/AgpyaActivity;)Landroid/content/Context;
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/app/orsozoxi/AgpyaActivity;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$402(Lcom/app/orsozoxi/AgpyaActivity;Landroid/content/Context;)Landroid/content/Context;
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->ctx:Landroid/content/Context;

    return-object p1
.end method

.method static synthetic access$502(Lcom/app/orsozoxi/AgpyaActivity;Landroid/view/GestureDetector;)Landroid/view/GestureDetector;
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->gestureDetector2:Landroid/view/GestureDetector;

    return-object p1
.end method

.method static synthetic access$700(Lcom/app/orsozoxi/AgpyaActivity;I)V
    .locals 0

    .line 75
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/AgpyaActivity;->setBanner(I)V

    return-void
.end method

.method static synthetic access$800(Lcom/app/orsozoxi/AgpyaActivity;)Lcom/app/orsozoxi/Views/NonScrollListView;
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/app/orsozoxi/AgpyaActivity;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    return-object p0
.end method

.method static synthetic access$802(Lcom/app/orsozoxi/AgpyaActivity;Lcom/app/orsozoxi/Views/NonScrollListView;)Lcom/app/orsozoxi/Views/NonScrollListView;
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    return-object p1
.end method

.method static synthetic access$900(Lcom/app/orsozoxi/AgpyaActivity;)Landroid/app/ProgressDialog;
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/app/orsozoxi/AgpyaActivity;->mProgressDialog:Landroid/app/ProgressDialog;

    return-object p0
.end method

.method static synthetic access$902(Lcom/app/orsozoxi/AgpyaActivity;Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->mProgressDialog:Landroid/app/ProgressDialog;

    return-object p1
.end method

.method private downloadHTMLFileAsync()V
    .locals 2

    .line 563
    new-instance v0, Lcom/app/orsozoxi/AgpyaActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/AgpyaActivity$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/AgpyaActivity;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 611
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 612
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/AgpyaActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/AgpyaActivity$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/AgpyaActivity;)V

    .line 613
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private highlight(I)V
    .locals 3

    .line 720
    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->legendList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    .line 721
    new-instance v0, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;

    iget-object v1, p0, Lcom/app/orsozoxi/AgpyaActivity;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;-><init>(Landroid/content/Context;)V

    .line 722
    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->open()Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;

    .line 723
    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->fetchOne(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 724
    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->fetchOne(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->deleteone(Ljava/lang/String;)V

    goto :goto_0

    .line 726
    :cond_0
    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->insert(Ljava/lang/String;)J

    .line 728
    :goto_0
    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->close()V

    .line 729
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->agpyaAdapter:Lcom/app/orsozoxi/Adapters/SanaksarAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private initFloating()V
    .locals 2

    const v0, 0x7f0902a6

    .line 662
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/clans/fab/FloatingActionMenu;

    iput-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x0

    .line 663
    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setIconAnimated(Z)V

    .line 664
    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setClosedOnTouchOutside(Z)V

    .line 665
    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    new-instance v1, Lcom/app/orsozoxi/AgpyaActivity$8;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/AgpyaActivity$8;-><init>(Lcom/app/orsozoxi/AgpyaActivity;)V

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setOnMenuButtonClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09019d

    .line 673
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a1

    .line 674
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a6

    .line 675
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private manageData()V
    .locals 3

    .line 522
    const-string/jumbo v0, "tag"

    const-string v1, "id="

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 525
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f120031

    .line 527
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12011e

    .line 529
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12032c

    .line 530
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/AgpyaActivity$6;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/AgpyaActivity$6;-><init>(Lcom/app/orsozoxi/AgpyaActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f120080

    .line 548
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/AgpyaActivity$7;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/AgpyaActivity$7;-><init>(Lcom/app/orsozoxi/AgpyaActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 554
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private setBanner(I)V
    .locals 3

    const v0, 0x7f090205

    .line 626
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 627
    invoke-virtual {p0}, Lcom/app/orsozoxi/AgpyaActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 628
    const-string/jumbo v2, "type"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "agypa"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    packed-switch p1, :pswitch_data_0

    const p1, 0x7f080387

    .line 654
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void

    :pswitch_0
    const p1, 0x7f080086

    .line 651
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void

    :pswitch_1
    const p1, 0x7f080085

    .line 648
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void

    :pswitch_2
    const p1, 0x7f080084

    .line 645
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void

    :pswitch_3
    const p1, 0x7f080082

    .line 642
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void

    :pswitch_4
    const p1, 0x7f080081

    .line 639
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void

    :pswitch_5
    const p1, 0x7f080080

    .line 636
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void

    :pswitch_6
    const p1, 0x7f080083

    .line 633
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    :cond_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private signLanguageReader()V
    .locals 2

    .line 458
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/app/orsozoxi/Others/CommonUtilities;->getInternalPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "agbeya.pdf"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->signFilePath:Ljava/lang/String;

    .line 460
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/app/orsozoxi/AgpyaActivity;->signFilePath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 461
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 466
    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->signFilePath:Ljava/lang/String;

    const v1, 0x7f120031

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/app/orsozoxi/PdfHelper;->openPdf(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 469
    :cond_0
    invoke-direct {p0}, Lcom/app/orsozoxi/AgpyaActivity;->manageData()V

    return-void
.end method


# virtual methods
.method public checkinternet()Z
    .locals 2

    .line 511
    new-instance v0, Lcom/app/orsozoxi/Others/ConnectionDetector;

    invoke-virtual {p0}, Lcom/app/orsozoxi/AgpyaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Others/ConnectionDetector;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->cd:Lcom/app/orsozoxi/Others/ConnectionDetector;

    .line 513
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/ConnectionDetector;->isConnectingToInternet()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 758
    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->gestureDetector2:Landroid/view/GestureDetector;

    if-eqz v0, :cond_0

    .line 759
    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 764
    :cond_0
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public isStoragePermissionGranted()Z
    .locals 4

    .line 474
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/4 v2, 0x1

    if-lt v0, v1, :cond_0

    .line 476
    invoke-direct {p0}, Lcom/app/orsozoxi/AgpyaActivity;->manageData()V

    return v2

    .line 480
    :cond_0
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AgpyaActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    const-string v3, "Orso"

    if-nez v1, :cond_1

    .line 482
    const-string v0, "Permission is granted"

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 483
    invoke-direct {p0}, Lcom/app/orsozoxi/AgpyaActivity;->manageData()V

    return v2

    .line 487
    :cond_1
    const-string v1, "Permission is revoked"

    invoke-static {v3, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 488
    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$downloadHTMLFileAsync$0$com-app-orsozoxi-AgpyaActivity()Ljava/lang/Boolean;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    const/4 v0, 0x0

    .line 566
    :try_start_0
    const-string/jumbo v1, "test"

    const-string v2, "download"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 567
    new-instance v1, Ljava/net/URL;

    const-string v2, "https://www.orsozoxi.net/app_update/dd/agbeya.pdf"

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 570
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    .line 571
    const-string v2, "Content-Type"

    const-string/jumbo v3, "text/plain; charset=utf-8"

    invoke-virtual {v1, v2, v3}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 572
    const-string v2, "Expect"

    const-string v3, "100-continue"

    invoke-virtual {v1, v2, v3}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 575
    invoke-virtual {v1, v2}, Ljava/net/URLConnection;->setDoOutput(Z)V

    .line 578
    invoke-virtual {v1}, Ljava/net/URLConnection;->connect()V

    .line 580
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/app/orsozoxi/AgpyaActivity;->signFilePath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/app/orsozoxi/AgpyaActivity;->fileWithinMyDirHTML:Ljava/io/File;

    .line 582
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 583
    iget-object v2, p0, Lcom/app/orsozoxi/AgpyaActivity;->fileWithinMyDirHTML:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 584
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/app/orsozoxi/AgpyaActivity;->signFilePath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/app/orsozoxi/AgpyaActivity;->fileWithinMyDirHTML:Ljava/io/File;

    .line 589
    :cond_0
    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lcom/app/orsozoxi/AgpyaActivity;->fileWithinMyDirHTML:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 592
    invoke-virtual {v1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const/16 v3, 0x400

    .line 594
    new-array v3, v3, [B

    .line 600
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_1

    .line 603
    invoke-virtual {v2, v3, v0, v4}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 605
    :cond_1
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 607
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 609
    :goto_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$downloadHTMLFileAsync$1$com-app-orsozoxi-AgpyaActivity(Ljava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 615
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V

    .line 619
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->signFilePath:Ljava/lang/String;

    const v0, 0x7f120031

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/app/orsozoxi/PdfHelper;->openPdf(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 684
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09019d

    const-string v1, "lakan"

    const-string v2, "agypa"

    const-string/jumbo v3, "type"

    const-string v4, "\n"

    const/4 v5, 0x0

    if-eq p1, v0, :cond_4

    const v0, 0x7f0901a1

    if-eq p1, v0, :cond_3

    const v0, 0x7f0901a6

    if-eq p1, v0, :cond_0

    return-void

    .line 704
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v5}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 705
    invoke-virtual {p0}, Lcom/app/orsozoxi/AgpyaActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/app/orsozoxi/AgpyaActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 711
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->legendList:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 707
    :cond_2
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->legendList:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 713
    :goto_1
    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->shareText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 700
    :cond_3
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v5}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 701
    invoke-direct {p0, v5}, Lcom/app/orsozoxi/AgpyaActivity;->highlight(I)V

    return-void

    .line 687
    :cond_4
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v5}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 688
    invoke-virtual {p0}, Lcom/app/orsozoxi/AgpyaActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    invoke-virtual {p0}, Lcom/app/orsozoxi/AgpyaActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_2

    .line 694
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->legendList:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    .line 690
    :cond_6
    :goto_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->legendList:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 696
    :goto_3
    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->copyText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 110
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c001d

    .line 111
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AgpyaActivity;->setContentView(I)V

    .line 115
    invoke-virtual {p0}, Lcom/app/orsozoxi/AgpyaActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/AgpyaActivity$1;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/AgpyaActivity$1;-><init>(Lcom/app/orsozoxi/AgpyaActivity;Z)V

    invoke-virtual {p1, p0, v0}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    .line 131
    invoke-direct {p0}, Lcom/app/orsozoxi/AgpyaActivity;->initFloating()V

    const p1, 0x7f0900cb

    .line 133
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->playmusic:Landroid/widget/Button;

    .line 134
    invoke-virtual {p0}, Lcom/app/orsozoxi/AgpyaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f110005

    invoke-static {p1, v0}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->mp:Landroid/media/MediaPlayer;

    .line 135
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->playmusic:Landroid/widget/Button;

    const v0, 0x7f0800ad

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 136
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->playmusic:Landroid/widget/Button;

    new-instance v0, Lcom/app/orsozoxi/AgpyaActivity$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/AgpyaActivity$2;-><init>(Lcom/app/orsozoxi/AgpyaActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0904df

    .line 156
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const v0, 0x7f0903d5

    .line 158
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;

    .line 159
    invoke-static {v0, p1}, Lcom/hieupt/android/standalonescrollbar/ViewExtensionsKt;->attachTo(Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;)V

    .line 161
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 162
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v1, 0x7f080091

    if-eqz v0, :cond_0

    .line 165
    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v0

    if-nez v0, :cond_1

    .line 166
    invoke-virtual {p1, v1}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    goto :goto_0

    .line 169
    :cond_0
    invoke-virtual {p1, v1}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    :cond_1
    :goto_0
    const p1, 0x7f0900d4

    .line 171
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 173
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->slide_me:Lcom/navdrawer/SimpleSideDrawer;

    const v1, 0x7f0c00bd

    .line 174
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v0, 0x0

    .line 176
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 178
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v0, 0x7f090245

    .line 180
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ExpandableListView;

    .line 181
    new-instance v1, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v2, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v1, p0, p0, v2, v3}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 183
    invoke-virtual {v0, v1}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 184
    new-instance v0, Lcom/app/orsozoxi/AgpyaActivity$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/AgpyaActivity$3;-><init>(Lcom/app/orsozoxi/AgpyaActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900d3

    .line 193
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/AgpyaActivity$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/AgpyaActivity$4;-><init>(Lcom/app/orsozoxi/AgpyaActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 202
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/app/orsozoxi/AgpyaActivity$5;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/AgpyaActivity$5;-><init>(Lcom/app/orsozoxi/AgpyaActivity;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 930
    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 931
    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 932
    :cond_0
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onDestroy()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2

    .line 501
    invoke-super {p0, p1, p2, p3}, Lcom/app/orsozoxi/BaseActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/4 p1, 0x0

    .line 502
    aget v0, p3, p1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    aget v0, p3, v0

    if-nez v0, :cond_0

    .line 503
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Permission: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object p2, p2, p1

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p2, "was "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget p1, p3, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Orso"

    invoke-static {p2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    invoke-direct {p0}, Lcom/app/orsozoxi/AgpyaActivity;->manageData()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 735
    invoke-static {p0}, Lcom/app/orsozoxi/AppLeftSlider;->setCurrentActivity(Landroid/app/Activity;)V

    .line 737
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onResume()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 769
    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->gestureDetector2:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public playSong()V
    .locals 2

    .line 918
    :try_start_0
    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->mp:Landroid/media/MediaPlayer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 919
    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 920
    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->playmusic:Landroid/widget/Button;

    const v1, 0x7f0800ad

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 924
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 922
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public setspinn([Ljava/lang/String;)V
    .locals 2

    .line 901
    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x7f0c0174

    invoke-direct {v0, p0, v1, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->adapterglav:Landroid/widget/ArrayAdapter;

    const p1, 0x7f0c0173

    .line 904
    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 906
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->spinner2:Landroid/widget/Spinner;

    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->adapterglav:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 907
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->spinner2:Landroid/widget/Spinner;

    const v0, 0x7f1201dc

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public updatelist(II)V
    .locals 10

    .line 840
    iget v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->counterr:I

    const/4 v1, 0x1

    if-nez v0, :cond_0

    add-int/2addr v0, v1

    .line 841
    iput v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->counterr:I

    goto :goto_0

    .line 844
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity;->legendList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 846
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "+"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 847
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "yarabbb"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 850
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 851
    iget-object p2, p0, Lcom/app/orsozoxi/AgpyaActivity;->levelsMap:Ljava/util/HashMap;

    invoke-virtual {p2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    const-string v2, ""

    move v3, v0

    :cond_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 852
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 854
    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    add-int/lit8 v3, v3, 0x1

    .line 856
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    .line 857
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v5, v1

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 858
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string/jumbo v9, "yarabbbbbb"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 859
    const-string v7, "@"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    const-string v9, "<br>"

    if-eqz v8, :cond_2

    .line 860
    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 861
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 862
    iget-object v6, p0, Lcom/app/orsozoxi/AgpyaActivity;->legendList:Ljava/util/List;

    new-instance v8, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    aget-object v7, v7, v1

    invoke-direct {v8, v9, v7}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 865
    :cond_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 866
    iget-object v7, p0, Lcom/app/orsozoxi/AgpyaActivity;->legendList:Ljava/util/List;

    new-instance v8, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    if-nez v3, :cond_4

    return-void

    .line 876
    :cond_4
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity;->agpyaAdapter:Lcom/app/orsozoxi/Adapters/SanaksarAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;->notifyDataSetChanged()V

    const p1, 0x7f0904df

    .line 878
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    .line 879
    invoke-virtual {p1, v0, v0}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    .line 881
    new-instance p2, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v0, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p2, p0, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 882
    invoke-virtual {p2}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v0, 0x7f080091

    if-eqz p2, :cond_6

    const v1, 0x7f0900d3

    .line 885
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 886
    invoke-virtual {p2}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result p2

    const-string v2, "#ffffff"

    if-nez p2, :cond_5

    .line 887
    invoke-virtual {p1, v0}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    .line 888
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setTextColor(I)V

    return-void

    .line 891
    :cond_5
    const-string p2, "#000000"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/widget/Button;->setTextColor(I)V

    .line 892
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundColor(I)V

    return-void

    .line 896
    :cond_6
    invoke-virtual {p1, v0}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    return-void
.end method
