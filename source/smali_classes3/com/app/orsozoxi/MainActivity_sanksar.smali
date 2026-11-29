.class public Lcom/app/orsozoxi/MainActivity_sanksar;
.super Lcom/app/orsozoxi/BaseActivity;
.source "MainActivity_sanksar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/MainActivity_sanksar$SwipeDetector;
    }
.end annotation


# static fields
.field static final DATE_DIALOG_ID:I = 0x3e7

.field private static final SWIPE_MAX_OFF_PATH:I = 0xfa

.field private static final SWIPE_MIN_DISTANCE:I = 0xfa

.field private static final SWIPE_THRESHOLD_VELOCITY:I = 0x1f4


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

.field agpyaAdapter:Lcom/app/orsozoxi/Adapters/SanaksarAdapter;

.field chaptersnumbers:I

.field copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

.field counterr:I

.field private ctx:Landroid/content/Context;

.field private datePickerListener:Landroid/app/DatePickerDialog$OnDateSetListener;

.field dayy:I

.field private gestureDetector2:Landroid/view/GestureDetector;

.field private isEaster:Z

.field private isKamasen:Z

.field private isSood:Z

.field legendList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;"
        }
    .end annotation
.end field

.field private listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

.field private mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

.field monthh:I

.field private mp:Landroid/media/MediaPlayer;

.field private playmusic:Landroid/widget/Button;

.field pos:I

.field sanksarDayTitle:Ljava/lang/String;

.field sayer:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field sayerTitle:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field slide_me:Lcom/navdrawer/SimpleSideDrawer;

.field spinner2:Landroid/widget/Spinner;

.field t:Landroid/widget/TextView;

.field yearr:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 54
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    .line 69
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->sanksarDayTitle:Ljava/lang/String;

    const/4 v0, 0x0

    .line 71
    iput v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->pos:I

    .line 72
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isEaster:Z

    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isSood:Z

    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isKamasen:Z

    .line 529
    new-instance v0, Lcom/app/orsozoxi/MainActivity_sanksar$6;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_sanksar$6;-><init>(Lcom/app/orsozoxi/MainActivity_sanksar;)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->datePickerListener:Landroid/app/DatePickerDialog$OnDateSetListener;

    return-void
.end method

.method private ShowAfter5Message()V
    .locals 3

    .line 297
    new-instance v0, Lcom/app/orsozoxi/katamarsReaders;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/katamarsReaders;-><init>(Landroid/app/Activity;Z)V

    .line 298
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    const/16 v2, 0xb

    .line 300
    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/16 v2, 0x11

    if-lt v1, v2, :cond_0

    iget-object v1, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v2, "kyama"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v2, "gomaa_azema"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v2, "sabt_farah"

    .line 301
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v2, "barmoon_gotas_lastday"

    .line 302
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v2, "barmoon_gotas_lastday_sun"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v2, "eid_gotas"

    .line 303
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v2, "barmoon_melad_lastday"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v1, "eid_melad"

    .line 304
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 308
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f080287

    .line 309
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f120039

    .line 310
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f12003c

    .line 311
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_sanksar$4;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_sanksar$4;-><init>(Lcom/app/orsozoxi/MainActivity_sanksar;)V

    const v2, 0x7f12032c

    .line 312
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 318
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_0
    return-void
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/MainActivity_sanksar;)Lcom/github/clans/fab/FloatingActionMenu;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/app/orsozoxi/MainActivity_sanksar;)Z
    .locals 0

    .line 54
    iget-boolean p0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isKamasen:Z

    return p0
.end method

.method static synthetic access$1002(Lcom/app/orsozoxi/MainActivity_sanksar;Z)Z
    .locals 0

    .line 54
    iput-boolean p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isKamasen:Z

    return p1
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/MainActivity_sanksar;)Landroid/media/MediaPlayer;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->mp:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$202(Lcom/app/orsozoxi/MainActivity_sanksar;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->mp:Landroid/media/MediaPlayer;

    return-object p1
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/MainActivity_sanksar;)Landroid/widget/Button;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->playmusic:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$302(Lcom/app/orsozoxi/MainActivity_sanksar;Landroid/widget/Button;)Landroid/widget/Button;
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->playmusic:Landroid/widget/Button;

    return-object p1
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/MainActivity_sanksar;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_sanksar;->initFloating()V

    return-void
.end method

.method static synthetic access$502(Lcom/app/orsozoxi/MainActivity_sanksar;Landroid/content/Context;)Landroid/content/Context;
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->ctx:Landroid/content/Context;

    return-object p1
.end method

.method static synthetic access$600(Lcom/app/orsozoxi/MainActivity_sanksar;)Lcom/app/orsozoxi/Views/NonScrollListView;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    return-object p0
.end method

.method static synthetic access$602(Lcom/app/orsozoxi/MainActivity_sanksar;Lcom/app/orsozoxi/Views/NonScrollListView;)Lcom/app/orsozoxi/Views/NonScrollListView;
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    return-object p1
.end method

.method static synthetic access$700(Lcom/app/orsozoxi/MainActivity_sanksar;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_sanksar;->ShowAfter5Message()V

    return-void
.end method

.method static synthetic access$800(Lcom/app/orsozoxi/MainActivity_sanksar;)Z
    .locals 0

    .line 54
    iget-boolean p0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isEaster:Z

    return p0
.end method

.method static synthetic access$802(Lcom/app/orsozoxi/MainActivity_sanksar;Z)Z
    .locals 0

    .line 54
    iput-boolean p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isEaster:Z

    return p1
.end method

.method static synthetic access$900(Lcom/app/orsozoxi/MainActivity_sanksar;)Z
    .locals 0

    .line 54
    iget-boolean p0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isSood:Z

    return p0
.end method

.method static synthetic access$902(Lcom/app/orsozoxi/MainActivity_sanksar;Z)Z
    .locals 0

    .line 54
    iput-boolean p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isSood:Z

    return p1
.end method

.method private highlight(I)V
    .locals 3

    .line 377
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->legendList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    .line 378
    new-instance v0, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;-><init>(Landroid/content/Context;)V

    .line 379
    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->open()Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;

    .line 380
    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->fetchOne(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 381
    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->fetchOne(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->deleteone(Ljava/lang/String;)V

    goto :goto_0

    .line 383
    :cond_0
    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->insert(Ljava/lang/String;)J

    .line 385
    :goto_0
    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->close()V

    .line 386
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->agpyaAdapter:Lcom/app/orsozoxi/Adapters/SanaksarAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private initFloating()V
    .locals 2

    const v0, 0x7f0902a6

    .line 325
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/clans/fab/FloatingActionMenu;

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x0

    .line 326
    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setIconAnimated(Z)V

    .line 327
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setClosedOnTouchOutside(Z)V

    .line 328
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    new-instance v1, Lcom/app/orsozoxi/MainActivity_sanksar$5;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_sanksar$5;-><init>(Lcom/app/orsozoxi/MainActivity_sanksar;)V

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setOnMenuButtonClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09019d

    .line 336
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a1

    .line 337
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a6

    .line 338
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public ReadData(IIII)V
    .locals 8

    .line 662
    const-string p3, "\n"

    .line 0
    const-string v0, "sanksar2/"

    const-string v1, "0"

    .line 662
    :try_start_0
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->sayer:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 663
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->sayerTitle:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, -0x1

    .line 668
    const-string v3, "orsozoxi"

    const/4 v4, 0x1

    if-ne p4, v2, :cond_1

    const/16 p4, 0xa

    .line 671
    const-string v2, ")"

    const-string v5, " ("

    if-ge p2, p4, :cond_0

    .line 673
    :try_start_1
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 676
    :cond_0
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 678
    :goto_0
    new-instance p4, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "/"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".orso"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v3, p1}, Lcom/app/orsozoxi/app;->decodeFile2(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    if-nez p4, :cond_2

    .line 684
    new-instance p4, Ljava/lang/String;

    const-string p1, "sanksar2/special/1.orso"

    invoke-static {p0, v3, p1}, Lcom/app/orsozoxi/app;->decodeFile2(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    if-ne p4, v4, :cond_3

    .line 690
    new-instance p4, Ljava/lang/String;

    const-string p1, "sanksar2/special/40.orso"

    invoke-static {p0, v3, p1}, Lcom/app/orsozoxi/app;->decodeFile2(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const/4 p1, 0x2

    if-ne p4, p1, :cond_4

    .line 697
    new-instance p4, Ljava/lang/String;

    const-string p1, "sanksar2/special/50.orso"

    invoke-static {p0, v3, p1}, Lcom/app/orsozoxi/app;->decodeFile2(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    const/4 p4, 0x0

    .line 708
    :goto_1
    invoke-virtual {p4, p3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/4 p2, 0x0

    .line 713
    const-string p4, ""

    move v0, p2

    move v2, v0

    move v3, v2

    move-object v1, p4

    :goto_2
    :try_start_2
    array-length v5, p1

    if-ge v0, v5, :cond_c

    .line 714
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, p1, v0

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "=size"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, p1, v0

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    if-nez v0, :cond_5

    .line 717
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, p1, v0

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_4

    .line 719
    :cond_5
    aget-object v5, p1, v0

    if-eqz v5, :cond_9

    invoke-virtual {v5, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    aget-object v5, p1, v0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x3

    if-lt v5, v6, :cond_9

    aget-object v5, p1, v0

    const-string v6, "\r"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_3

    :cond_6
    if-nez v2, :cond_7

    .line 730
    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->sayerTitle:Ljava/util/ArrayList;

    aget-object v6, p1, v0

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 732
    :cond_7
    array-length v5, p1

    sub-int/2addr v5, v4

    if-ne v0, v5, :cond_8

    .line 734
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, p1, v0

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 735
    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->sayer:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v1, p4

    goto :goto_4

    :cond_8
    if-lez v3, :cond_b

    .line 741
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, p1, v0

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_9
    :goto_3
    if-eqz v3, :cond_a

    .line 724
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->sayer:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v1, p4

    :cond_a
    add-int/lit8 v3, v3, 0x1

    move v2, v4

    :cond_b
    :goto_4
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2

    .line 746
    :cond_c
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->sayerTitle:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    .line 747
    :goto_5
    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->sayerTitle:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-ge p2, p3, :cond_d

    .line 749
    iget-object p3, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->sayerTitle:Ljava/util/ArrayList;

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    aput-object p3, p1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_5

    .line 751
    :cond_d
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->setspinnn([Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 757
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_6

    :catch_1
    move-exception p1

    .line 754
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_6
    return-void
.end method

.method public copticMonth(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const p1, 0x7f120064

    .line 485
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    const p1, 0x7f120069

    .line 487
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    const p1, 0x7f12006a

    .line 489
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    const p1, 0x7f12006b

    .line 491
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    const p1, 0x7f12006c

    .line 493
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    const p1, 0x7f12006d

    .line 495
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5
    const/4 v0, 0x7

    if-ne p1, v0, :cond_6

    const p1, 0x7f12006e

    .line 497
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_6
    const/16 v0, 0x8

    if-ne p1, v0, :cond_7

    const p1, 0x7f12006f

    .line 499
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/16 v0, 0x9

    if-ne p1, v0, :cond_8

    const p1, 0x7f120070

    .line 501
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_8
    const/16 v0, 0xa

    if-ne p1, v0, :cond_9

    const p1, 0x7f120065

    .line 503
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9
    const/16 v0, 0xb

    if-ne p1, v0, :cond_a

    const p1, 0x7f120066

    .line 505
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_a
    const/16 v0, 0xc

    if-ne p1, v0, :cond_b

    const p1, 0x7f120067

    .line 507
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b
    const/16 v0, 0xd

    if-ne p1, v0, :cond_c

    const p1, 0x7f120068

    .line 509
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 511
    :cond_c
    const-string p1, ""

    return-object p1
.end method

.method public copticToString(I)Ljava/lang/String;
    .locals 8

    .line 448
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    const/4 v1, 0x5

    .line 449
    invoke-virtual {v0, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v0

    .line 448
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 450
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 451
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    add-int/2addr v4, v3

    const/4 v6, -0x1

    if-ne p1, v6, :cond_4

    const/4 v6, 0x4

    .line 456
    invoke-virtual {v2, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 457
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    rem-int/2addr v5, v6

    if-nez v5, :cond_3

    if-ne v4, v6, :cond_3

    .line 459
    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    const/16 v6, 0x1b

    const/16 v7, 0x1c

    if-ne v5, v6, :cond_0

    .line 461
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v1, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    invoke-virtual {p0, v7, v4, v1, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    goto :goto_1

    .line 463
    :cond_0
    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    const/16 v6, 0x1d

    if-eq v5, v6, :cond_2

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    if-ne v5, v7, :cond_1

    goto :goto_0

    .line 468
    :cond_1
    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v3

    invoke-virtual {p0, v1, v4, v3, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    goto :goto_1

    .line 465
    :cond_2
    :goto_0
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v1, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    invoke-virtual {p0, v6, v4, v1, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    goto :goto_1

    .line 472
    :cond_3
    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v3

    invoke-virtual {p0, v1, v4, v3, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    goto :goto_1

    .line 475
    :cond_4
    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v3

    invoke-virtual {p0, v1, v4, v3, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    .line 477
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/MainActivity_sanksar;->copticMonth(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, "sanksar"

    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/MainActivity_sanksar;->copticMonth(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 935
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->gestureDetector2:Landroid/view/GestureDetector;

    if-eqz v0, :cond_0

    .line 936
    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 941
    :cond_0
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public getOrthodoxEaster(I)Ljava/util/Calendar;
    .locals 6

    .line 391
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 393
    rem-int/lit8 v1, p1, 0x4

    .line 394
    rem-int/lit8 v2, p1, 0x7

    .line 395
    rem-int/lit8 v3, p1, 0x13

    mul-int/lit8 v3, v3, 0x13

    add-int/lit8 v3, v3, 0xf

    .line 396
    rem-int/lit8 v3, v3, 0x1e

    const/4 v4, 0x2

    mul-int/2addr v1, v4

    const/4 v5, 0x4

    mul-int/2addr v2, v5

    add-int/2addr v1, v2

    mul-int/lit8 v2, v3, 0x6

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x6

    .line 397
    rem-int/lit8 v1, v1, 0x7

    add-int/2addr v1, v3

    add-int/lit8 v2, v1, 0xd

    const/16 v3, 0x27

    if-le v2, v3, :cond_0

    add-int/lit8 v1, v1, -0x1a

    .line 402
    invoke-virtual {v0, p1, v5, v1}, Ljava/util/Calendar;->set(III)V

    return-object v0

    :cond_0
    const/16 v3, 0x9

    if-le v2, v3, :cond_1

    add-int/2addr v1, v5

    const/4 v2, 0x3

    .line 405
    invoke-virtual {v0, p1, v2, v1}, Ljava/util/Calendar;->set(III)V

    return-object v0

    :cond_1
    add-int/lit8 v1, v1, 0x23

    .line 408
    invoke-virtual {v0, p1, v4, v1}, Ljava/util/Calendar;->set(III)V

    return-object v0
.end method

.method public getmonthInt(Ljava/lang/String;)I
    .locals 2

    .line 774
    const-string v0, "Jan"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 777
    :cond_0
    const-string v0, "Feb"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 780
    :cond_1
    const-string v0, "Mar"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p1, 0x2

    return p1

    .line 783
    :cond_2
    const-string v0, "Apr"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 p1, 0x3

    return p1

    .line 786
    :cond_3
    const-string v0, "May"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p1, 0x4

    return p1

    .line 789
    :cond_4
    const-string v0, "Jun"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 p1, 0x5

    return p1

    .line 792
    :cond_5
    const-string v0, "Jul"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 p1, 0x6

    return p1

    .line 795
    :cond_6
    const-string v0, "Aug"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 p1, 0x7

    return p1

    .line 798
    :cond_7
    const-string v0, "Sep"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 p1, 0x8

    return p1

    .line 801
    :cond_8
    const-string v0, "Oct"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const/16 p1, 0x9

    return p1

    .line 804
    :cond_9
    const-string v0, "Nov"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/16 p1, 0xa

    return p1

    .line 807
    :cond_a
    const-string v0, "Dec"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    const/16 p1, 0xb

    return p1

    :cond_b
    return v1
.end method

.method protected loadData()V
    .locals 5

    .line 417
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->legendList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 418
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isEaster:Z

    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isKamasen:Z

    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isSood:Z

    .line 419
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->sayer:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 420
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->legendList:Ljava/util/List;

    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->sayer:Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v4}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, ""

    invoke-direct {v2, v4, v3}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 422
    :cond_0
    new-instance v1, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->ctx:Landroid/content/Context;

    const v3, 0x7f0c0165

    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->legendList:Ljava/util/List;

    invoke-direct {v1, v2, v3, v4}, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->agpyaAdapter:Lcom/app/orsozoxi/Adapters/SanaksarAdapter;

    .line 425
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 426
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->agpyaAdapter:Lcom/app/orsozoxi/Adapters/SanaksarAdapter;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;->notifyDataSetChanged()V

    const v1, 0x7f0904df

    .line 428
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_sanksar;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    .line 429
    invoke-virtual {v1, v0, v0}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    .line 431
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v0, p0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 432
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v2, 0x7f080091

    if-eqz v0, :cond_2

    .line 435
    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v0

    if-nez v0, :cond_1

    .line 436
    invoke-virtual {v1, v2}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    return-void

    .line 438
    :cond_1
    const-string v0, "#ffffff"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundColor(I)V

    return-void

    .line 442
    :cond_2
    invoke-virtual {v1, v2}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 347
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->sanksarDayTitle:Ljava/lang/String;

    .line 348
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v1, 0x7f09019d

    const-string v2, " "

    const v3, 0x7f120399

    const-string v4, "\n"

    const/4 v5, 0x0

    if-eq p1, v1, :cond_2

    const v1, 0x7f0901a1

    if-eq p1, v1, :cond_1

    const v1, 0x7f0901a6

    if-eq p1, v1, :cond_0

    return-void

    .line 364
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v5}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 366
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    .line 367
    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->legendList:Ljava/util/List;

    .line 368
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 370
    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->shareText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 360
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v5}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 361
    invoke-direct {p0, v5}, Lcom/app/orsozoxi/MainActivity_sanksar;->highlight(I)V

    return-void

    .line 351
    :cond_2
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v5}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 352
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    .line 353
    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->legendList:Ljava/util/List;

    .line 354
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 356
    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->copyText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 79
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0054

    .line 80
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->setContentView(I)V

    .line 81
    new-instance p1, Landroid/view/GestureDetector;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_sanksar$SwipeDetector;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/MainActivity_sanksar$SwipeDetector;-><init>(Lcom/app/orsozoxi/MainActivity_sanksar;Lcom/app/orsozoxi/MainActivity_sanksar$1;)V

    invoke-direct {p1, v0}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->gestureDetector2:Landroid/view/GestureDetector;

    .line 83
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_sanksar;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/MainActivity_sanksar$1;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/MainActivity_sanksar$1;-><init>(Lcom/app/orsozoxi/MainActivity_sanksar;Z)V

    invoke-virtual {p1, p0, v0}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    const p1, 0x7f0904df

    .line 98
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const v0, 0x7f0903d5

    .line 100
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;

    .line 101
    invoke-static {v0, p1}, Lcom/hieupt/android/standalonescrollbar/ViewExtensionsKt;->attachTo(Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;)V

    .line 102
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 103
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v1, 0x7f080091

    if-eqz v0, :cond_0

    .line 106
    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v0

    if-nez v0, :cond_1

    .line 107
    invoke-virtual {p1, v1}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    goto :goto_0

    .line 110
    :cond_0
    invoke-virtual {p1, v1}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    :cond_1
    :goto_0
    const p1, 0x7f0900d4

    .line 112
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 114
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->slide_me:Lcom/navdrawer/SimpleSideDrawer;

    const v1, 0x7f0c00bd

    .line 115
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v0, 0x0

    .line 117
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 119
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v0, 0x7f090245

    .line 122
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ExpandableListView;

    .line 123
    new-instance v1, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v2, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v1, p0, p0, v2, v3}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 125
    invoke-virtual {v0, v1}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 126
    new-instance v0, Lcom/app/orsozoxi/MainActivity_sanksar$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_sanksar$2;-><init>(Lcom/app/orsozoxi/MainActivity_sanksar;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 137
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/app/orsozoxi/MainActivity_sanksar$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_sanksar$3;-><init>(Lcom/app/orsozoxi/MainActivity_sanksar;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 6

    const/16 v0, 0x3e7

    if-eq p1, v0, :cond_0

    .line 526
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreateDialog(I)Landroid/app/Dialog;

    move-result-object p1

    return-object p1

    .line 523
    :cond_0
    new-instance v0, Landroid/app/DatePickerDialog;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->datePickerListener:Landroid/app/DatePickerDialog$OnDateSetListener;

    iget v3, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->yearr:I

    iget v4, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->monthh:I

    iget v5, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->dayy:I

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V

    return-object v0
.end method

.method protected onDestroy()V
    .locals 1

    .line 922
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 923
    invoke-static {v0}, Lcom/app/orsozoxi/app;->setCopticDate(Lcom/app/orsozoxi/KholgayBeans/CopticDate;)V

    .line 924
    :cond_0
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 915
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 916
    invoke-static {v0}, Lcom/app/orsozoxi/app;->setCopticDate(Lcom/app/orsozoxi/KholgayBeans/CopticDate;)V

    .line 917
    :cond_0
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 10

    .line 818
    invoke-static {p0}, Lcom/app/orsozoxi/AppLeftSlider;->setCurrentActivity(Landroid/app/Activity;)V

    .line 819
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 821
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getYear()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getMonth()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/MainActivity_sanksar;->copticMonth(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getDay()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->sanksarDayTitle:Ljava/lang/String;

    .line 824
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 828
    new-instance v2, Lcom/ibm/icu/util/CopticCalendar;

    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v3

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getYear()I

    move-result v3

    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v4

    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getMonth()I

    move-result v4

    const/4 v9, 0x1

    sub-int/2addr v4, v9

    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v5

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getDay()I

    move-result v5

    const/16 v6, 0xb

    .line 829
    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v6

    const/16 v7, 0xc

    invoke-virtual {v0, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    const/16 v8, 0xd

    invoke-virtual {v0, v8}, Ljava/util/Calendar;->get(I)I

    move-result v8

    invoke-direct/range {v2 .. v8}, Lcom/ibm/icu/util/CopticCalendar;-><init>(IIIIII)V

    .line 838
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "coptic time="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "orso"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 839
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/Date;->toGMTString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 840
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 842
    invoke-virtual {v2}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 843
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_0

    .line 845
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "index="

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v5, v0, v2

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x5

    .line 848
    aget-object v3, v0, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/MainActivity_sanksar;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v3

    .line 850
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "coptic time orth0="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 851
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/Date;->toGMTString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 852
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 855
    invoke-virtual {v3, v9}, Ljava/util/Calendar;->get(I)I

    move-result v4

    aget-object v5, v0, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v6, 0x2

    if-ne v4, v5, :cond_1

    .line 856
    invoke-virtual {v3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v4

    aget-object v5, v0, v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v4, v5, :cond_1

    .line 857
    invoke-virtual {v3, v6}, Ljava/util/Calendar;->get(I)I

    move-result v4

    aget-object v5, v0, v9

    invoke-virtual {p0, v5}, Lcom/app/orsozoxi/MainActivity_sanksar;->getmonthInt(Ljava/lang/String;)I

    move-result v5

    if-ne v4, v5, :cond_1

    .line 859
    iput-boolean v9, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isEaster:Z

    .line 860
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v4

    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getDay()I

    move-result v4

    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v5

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getMonth()I

    move-result v5

    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v7

    invoke-virtual {v7}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getYear()I

    move-result v7

    invoke-virtual {p0, v4, v5, v7, v1}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    :cond_1
    const/4 v1, 0x6

    .line 864
    invoke-virtual {v3, v1}, Ljava/util/Calendar;->get(I)I

    move-result v4

    add-int/lit8 v4, v4, 0x27

    invoke-virtual {v3, v1, v4}, Ljava/util/Calendar;->set(II)V

    .line 866
    invoke-virtual {v3, v9}, Ljava/util/Calendar;->get(I)I

    move-result v4

    aget-object v5, v0, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v4, v5, :cond_2

    .line 867
    invoke-virtual {v3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v4

    aget-object v5, v0, v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v4, v5, :cond_2

    .line 868
    invoke-virtual {v3, v6}, Ljava/util/Calendar;->get(I)I

    move-result v3

    aget-object v4, v0, v9

    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/MainActivity_sanksar;->getmonthInt(Ljava/lang/String;)I

    move-result v4

    if-ne v3, v4, :cond_2

    .line 870
    iput-boolean v9, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isSood:Z

    .line 871
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v3

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getDay()I

    move-result v3

    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v4

    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getMonth()I

    move-result v4

    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v5

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getYear()I

    move-result v5

    invoke-virtual {p0, v3, v4, v5, v9}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    .line 873
    :cond_2
    aget-object v3, v0, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/MainActivity_sanksar;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v3

    .line 875
    invoke-virtual {v3, v1}, Ljava/util/Calendar;->get(I)I

    move-result v4

    add-int/lit8 v4, v4, 0x31

    invoke-virtual {v3, v1, v4}, Ljava/util/Calendar;->set(II)V

    .line 877
    invoke-virtual {v3, v9}, Ljava/util/Calendar;->get(I)I

    move-result v1

    aget-object v4, v0, v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v1, v4, :cond_3

    .line 878
    invoke-virtual {v3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    aget-object v2, v0, v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v1, v2, :cond_3

    .line 879
    invoke-virtual {v3, v6}, Ljava/util/Calendar;->get(I)I

    move-result v1

    aget-object v0, v0, v9

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->getmonthInt(Ljava/lang/String;)I

    move-result v0

    if-ne v1, v0, :cond_3

    .line 881
    iput-boolean v9, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isKamasen:Z

    .line 882
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getDay()I

    move-result v0

    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getMonth()I

    move-result v1

    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getYear()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2, v6}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    .line 885
    :cond_3
    iget-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isEaster:Z

    if-nez v0, :cond_8

    iget-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isKamasen:Z

    if-nez v0, :cond_8

    iget-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->isSood:Z

    if-nez v0, :cond_8

    .line 887
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getMonth()I

    move-result v0

    .line 888
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getYear()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v1, v6, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 889
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    rem-int/2addr v1, v2

    const/4 v3, -0x1

    if-nez v1, :cond_7

    if-ne v0, v2, :cond_7

    .line 891
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getDay()I

    move-result v1

    const/16 v2, 0x1b

    const/16 v4, 0x1c

    if-ne v1, v2, :cond_4

    .line 893
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getYear()I

    move-result v1

    invoke-virtual {p0, v4, v0, v1, v3}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    goto :goto_2

    .line 895
    :cond_4
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getDay()I

    move-result v1

    const/16 v2, 0x1d

    if-eq v1, v2, :cond_6

    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getDay()I

    move-result v1

    if-ne v1, v4, :cond_5

    goto :goto_1

    .line 900
    :cond_5
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getDay()I

    move-result v1

    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getYear()I

    move-result v2

    invoke-virtual {p0, v1, v0, v2, v3}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    goto :goto_2

    .line 897
    :cond_6
    :goto_1
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getYear()I

    move-result v1

    invoke-virtual {p0, v2, v0, v1, v3}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    goto :goto_2

    .line 904
    :cond_7
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getDay()I

    move-result v1

    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getYear()I

    move-result v2

    invoke-virtual {p0, v1, v0, v2, v3}, Lcom/app/orsozoxi/MainActivity_sanksar;->ReadData(IIII)V

    .line 906
    :cond_8
    :goto_2
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_sanksar;->loadData()V

    const/4 v0, 0x0

    .line 907
    invoke-static {v0}, Lcom/app/orsozoxi/app;->setCopticDate(Lcom/app/orsozoxi/KholgayBeans/CopticDate;)V

    .line 910
    :cond_9
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onResume()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 946
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->gestureDetector2:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public playSong()V
    .locals 2

    .line 1016
    :try_start_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->mp:Landroid/media/MediaPlayer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 1017
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 1018
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->playmusic:Landroid/widget/Button;

    const v1, 0x7f0800ad

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 1022
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 1020
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public setspinnn([Ljava/lang/String;)V
    .locals 2

    .line 762
    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x7f0c0174

    invoke-direct {v0, p0, v1, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->adapterglav:Landroid/widget/ArrayAdapter;

    const p1, 0x7f0c0173

    .line 765
    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 767
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->adapterglav:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 768
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    const v0, 0x7f1201dc

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    return-void
.end method
