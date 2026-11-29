.class public Lcom/app/orsozoxi/Katamaras;
.super Lcom/app/orsozoxi/BaseActivity;
.source "Katamaras.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/view/View$OnClickListener;


# static fields
.field static final DATE_DIALOG_ID:I = 0x3e7


# instance fields
.field private final CONTEXT_MENU_ID:I

.field ab:Ljava/lang/String;

.field arabic:Landroid/widget/TextView;

.field private arabicColumn:I

.field b:Ljava/lang/String;

.field ba:Ljava/lang/String;

.field bb:Ljava/lang/String;

.field bibleAdapter:Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;

.field bo:Ljava/lang/String;

.field book:I

.field books:[Ljava/lang/String;

.field chapter:I

.field chaptersnumbers:I

.field private content:Landroid/view/View;

.field coptic:Landroid/widget/TextView;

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

.field dailysearch:Landroid/widget/Button;

.field private datePickerListener:Landroid/app/DatePickerDialog$OnDateSetListener;

.field private dayy:I

.field def:I

.field event:Landroid/widget/TextView;

.field private gestureDetector:Landroid/view/GestureDetector;

.field private idAndFontColumn:I

.field is7amaseen:Z

.field public isNewKatamarasFromExcel:Z

.field public isReadSoomKeber:Z

.field isSoomKeber:Z

.field ka:Ljava/lang/String;

.field public katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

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

.field m:Ljava/lang/String;

.field private mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

.field ma:Ljava/lang/String;

.field private mainTitleColumn:I

.field mb:Ljava/lang/String;

.field private menuDateView:Lcom/app/orsozoxi/Views/MenuDateView;

.field mm:Ljava/lang/String;

.field private monthh:I

.field private mp:Landroid/media/MediaPlayer;

.field n:Ljava/lang/String;

.field playmusic:Landroid/widget/Button;

.field pos:I

.field search:Landroid/widget/Button;

.field slide_me:Lcom/navdrawer/SimpleSideDrawer;

.field soomKeberDayForTafser:I

.field spinner2:Landroid/widget/Spinner;

.field private subTitleColumn:I

.field private yearr:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 81
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 98
    iput v0, p0, Lcom/app/orsozoxi/Katamaras;->book:I

    .line 99
    iput v0, p0, Lcom/app/orsozoxi/Katamaras;->chapter:I

    .line 102
    iput v0, p0, Lcom/app/orsozoxi/Katamaras;->pos:I

    const/4 v1, 0x1

    .line 105
    iput v1, p0, Lcom/app/orsozoxi/Katamaras;->CONTEXT_MENU_ID:I

    .line 106
    const-string/jumbo v2, "\u0645\u0632\u0645\u0648\u0631 \u0639\u0634\u064a\u0629"

    iput-object v2, p0, Lcom/app/orsozoxi/Katamaras;->ma:Ljava/lang/String;

    .line 107
    const-string/jumbo v2, "\u0625\u0646\u062c\u064a\u0644 \u0639\u0634\u064a\u0629"

    iput-object v2, p0, Lcom/app/orsozoxi/Katamaras;->ba:Ljava/lang/String;

    .line 108
    const-string/jumbo v2, "\u0645\u0632\u0645\u0648\u0631 \u0628\u0627\u0643\u0631"

    iput-object v2, p0, Lcom/app/orsozoxi/Katamaras;->mb:Ljava/lang/String;

    .line 109
    const-string/jumbo v2, "\u0625\u0646\u062c\u064a\u0644 \u0628\u0627\u0643\u0631"

    iput-object v2, p0, Lcom/app/orsozoxi/Katamaras;->bb:Ljava/lang/String;

    .line 110
    const-string/jumbo v2, "\u0627\u0644\u0628\u0648\u0644\u0633"

    iput-object v2, p0, Lcom/app/orsozoxi/Katamaras;->bo:Ljava/lang/String;

    .line 111
    const-string/jumbo v2, "\u0627\u0644\u0643\u0627\u062b\u0648\u0644\u064a\u0643\u0648\u0646"

    iput-object v2, p0, Lcom/app/orsozoxi/Katamaras;->ka:Ljava/lang/String;

    .line 112
    const-string/jumbo v2, "\u0627\u0644\u0625\u0628\u0631\u0643\u0633\u064a\u0633"

    iput-object v2, p0, Lcom/app/orsozoxi/Katamaras;->ab:Ljava/lang/String;

    .line 113
    const-string/jumbo v2, "\u0645\u0632\u0645\u0648\u0631 \u0627\u0644\u0625\u0646\u062c\u064a\u0644"

    iput-object v2, p0, Lcom/app/orsozoxi/Katamaras;->m:Ljava/lang/String;

    .line 114
    const-string/jumbo v2, "\u0645\u0632\u0645\u0648\u0631 \u0627\u0644\u0645\u0633\u0627\u0621"

    iput-object v2, p0, Lcom/app/orsozoxi/Katamaras;->mm:Ljava/lang/String;

    .line 115
    const-string/jumbo v2, "\u0627\u0644\u0625\u0646\u062c\u064a\u0644"

    iput-object v2, p0, Lcom/app/orsozoxi/Katamaras;->b:Ljava/lang/String;

    .line 116
    const-string/jumbo v2, "\u0627\u0644\u0646\u0628\u0624\u0627\u062a"

    iput-object v2, p0, Lcom/app/orsozoxi/Katamaras;->n:Ljava/lang/String;

    .line 117
    iput v0, p0, Lcom/app/orsozoxi/Katamaras;->def:I

    .line 3334
    new-instance v2, Lcom/app/orsozoxi/Katamaras$8;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/Katamaras$8;-><init>(Lcom/app/orsozoxi/Katamaras;)V

    iput-object v2, p0, Lcom/app/orsozoxi/Katamaras;->datePickerListener:Landroid/app/DatePickerDialog$OnDateSetListener;

    .line 4112
    iput-boolean v1, p0, Lcom/app/orsozoxi/Katamaras;->isNewKatamarasFromExcel:Z

    .line 4114
    iput-boolean v0, p0, Lcom/app/orsozoxi/Katamaras;->isReadSoomKeber:Z

    .line 4116
    iput v0, p0, Lcom/app/orsozoxi/Katamaras;->idAndFontColumn:I

    .line 4117
    iput v1, p0, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    const/4 v2, 0x2

    .line 4118
    iput v2, p0, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    const/4 v2, 0x3

    .line 4119
    iput v2, p0, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    .line 4829
    iput-boolean v0, p0, Lcom/app/orsozoxi/Katamaras;->isSoomKeber:Z

    .line 4830
    iput-boolean v0, p0, Lcom/app/orsozoxi/Katamaras;->is7amaseen:Z

    .line 4831
    iput v1, p0, Lcom/app/orsozoxi/Katamaras;->soomKeberDayForTafser:I

    return-void
.end method

.method private ShowAfter5Message()V
    .locals 3

    .line 353
    new-instance v0, Lcom/app/orsozoxi/katamarsReaders;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/katamarsReaders;-><init>(Landroid/app/Activity;Z)V

    .line 354
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    const/16 v2, 0xb

    .line 356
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

    .line 357
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v2, "barmoon_gotas_lastday"

    .line 358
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

    .line 359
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

    .line 360
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 364
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f080287

    .line 365
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f12003d

    .line 366
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f12003b

    .line 367
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/Katamaras$6;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Katamaras$6;-><init>(Lcom/app/orsozoxi/Katamaras;)V

    const v2, 0x7f12032c

    .line 368
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 374
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Katamaras;)Lcom/github/clans/fab/FloatingActionMenu;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/app/orsozoxi/Katamaras;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Katamaras;)Landroid/media/MediaPlayer;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/app/orsozoxi/Katamaras;->mp:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$102(Lcom/app/orsozoxi/Katamaras;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/app/orsozoxi/Katamaras;->mp:Landroid/media/MediaPlayer;

    return-object p1
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Katamaras;)I
    .locals 0

    .line 81
    iget p0, p0, Lcom/app/orsozoxi/Katamaras;->yearr:I

    return p0
.end method

.method static synthetic access$202(Lcom/app/orsozoxi/Katamaras;I)I
    .locals 0

    .line 81
    iput p1, p0, Lcom/app/orsozoxi/Katamaras;->yearr:I

    return p1
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/Katamaras;)I
    .locals 0

    .line 81
    iget p0, p0, Lcom/app/orsozoxi/Katamaras;->monthh:I

    return p0
.end method

.method static synthetic access$302(Lcom/app/orsozoxi/Katamaras;I)I
    .locals 0

    .line 81
    iput p1, p0, Lcom/app/orsozoxi/Katamaras;->monthh:I

    return p1
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/Katamaras;)I
    .locals 0

    .line 81
    iget p0, p0, Lcom/app/orsozoxi/Katamaras;->dayy:I

    return p0
.end method

.method static synthetic access$402(Lcom/app/orsozoxi/Katamaras;I)I
    .locals 0

    .line 81
    iput p1, p0, Lcom/app/orsozoxi/Katamaras;->dayy:I

    return p1
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/Katamaras;I)Ljava/lang/String;
    .locals 0

    .line 81
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Katamaras;->dayOfWeek(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lcom/app/orsozoxi/Katamaras;)Lcom/app/orsozoxi/Views/NonScrollListView;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/app/orsozoxi/Katamaras;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    return-object p0
.end method

.method private dayOfWeek(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 443
    const-string p1, "Sun"

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 447
    const-string p1, "Mon"

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 451
    const-string p1, "Tue"

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 455
    const-string p1, "Wed"

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    .line 459
    const-string p1, "Thu"

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    .line 463
    const-string p1, "Fri"

    return-object p1

    .line 467
    :cond_5
    const-string p1, "Sat"

    return-object p1
.end method

.method private dayOfWeekArabic(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 472
    const-string v0, "Sun"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const p1, 0x7f12044f

    .line 474
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 476
    :cond_0
    const-string v0, "Mon"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const p1, 0x7f1202a0

    .line 478
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 480
    :cond_1
    const-string v0, "Tue"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const p1, 0x7f1204b4

    .line 482
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 484
    :cond_2
    const-string v0, "Wed"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const p1, 0x7f1204c3

    .line 486
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 488
    :cond_3
    const-string v0, "Thu"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const p1, 0x7f12048c

    .line 490
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 492
    :cond_4
    const-string v0, "Fri"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const p1, 0x7f1201c3

    .line 494
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5
    const p1, 0x7f12039a

    .line 498
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private initFloating()V
    .locals 2

    const v0, 0x7f0902a6

    .line 381
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/clans/fab/FloatingActionMenu;

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x0

    .line 382
    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setIconAnimated(Z)V

    .line 383
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setClosedOnTouchOutside(Z)V

    .line 384
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    new-instance v1, Lcom/app/orsozoxi/Katamaras$7;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Katamaras$7;-><init>(Lcom/app/orsozoxi/Katamaras;)V

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setOnMenuButtonClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a9

    .line 399
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I
    .locals 2

    .line 1559
    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p1

    sub-long/2addr v0, p1

    const-wide/32 p1, 0x5265c00

    .line 1561
    div-long/2addr v0, p1

    .line 1563
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    if-lez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method private load7maseenData(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    .line 4896
    iput-boolean v0, p0, Lcom/app/orsozoxi/Katamaras;->isSoomKeber:Z

    .line 4897
    iput-boolean v0, p0, Lcom/app/orsozoxi/Katamaras;->isReadSoomKeber:Z

    const/4 v1, 0x1

    .line 4898
    iput-boolean v1, p0, Lcom/app/orsozoxi/Katamaras;->is7amaseen:Z

    const v1, 0x7f0902a6

    .line 4899
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    const v1, 0x7f09037d

    .line 4900
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 4902
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 4904
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "katamars/Katamaras7maseen/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".xls"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 4905
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->loadKatamarasFromExcel(Ljava/lang/String;)V

    return-void
.end method

.method private loadSoomData(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x0

    .line 4835
    iput-boolean v0, p0, Lcom/app/orsozoxi/Katamaras;->is7amaseen:Z

    .line 4837
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x3

    const/16 v3, 0x39

    const/16 v4, 0x37

    const v5, 0x7f0902a6

    const/16 v6, 0x33

    const/4 v7, 0x1

    if-lt v1, v2, :cond_0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-gt v1, v6, :cond_0

    .line 4839
    invoke-virtual {p0, v5}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 4840
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    iput v1, p0, Lcom/app/orsozoxi/Katamaras;->soomKeberDayForTafser:I

    .line 4841
    iput-boolean v7, p0, Lcom/app/orsozoxi/Katamaras;->isSoomKeber:Z

    goto :goto_1

    .line 4843
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x8

    if-eq v1, v6, :cond_2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v1, v4, :cond_2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v3, :cond_1

    goto :goto_0

    .line 4849
    :cond_1
    invoke-virtual {p0, v5}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 4850
    iput-boolean v0, p0, Lcom/app/orsozoxi/Katamaras;->isSoomKeber:Z

    goto :goto_1

    .line 4845
    :cond_2
    :goto_0
    invoke-virtual {p0, v5}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 4846
    iput-boolean v7, p0, Lcom/app/orsozoxi/Katamaras;->isSoomKeber:Z

    :goto_1
    const v1, 0x7f09037d

    .line 4854
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 4856
    iput-boolean v7, p0, Lcom/app/orsozoxi/Katamaras;->isNewKatamarasFromExcel:Z

    .line 4857
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x32

    const/16 v5, 0x3c

    if-le v1, v2, :cond_4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ge v1, v5, :cond_4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v1, v6, :cond_4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v1, v4, :cond_4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v3, :cond_3

    goto :goto_2

    .line 4860
    :cond_3
    iput-boolean v0, p0, Lcom/app/orsozoxi/Katamaras;->isNewKatamarasFromExcel:Z

    goto :goto_3

    .line 4858
    :cond_4
    :goto_2
    iput-boolean v7, p0, Lcom/app/orsozoxi/Katamaras;->isNewKatamarasFromExcel:Z

    .line 4862
    :goto_3
    iget-boolean v0, p0, Lcom/app/orsozoxi/Katamaras;->isNewKatamarasFromExcel:Z

    if-eqz v0, :cond_7

    .line 4864
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v5, :cond_5

    .line 4867
    const-string p1, "katamars/soomKeber/beshara.xls"

    goto :goto_4

    :cond_5
    const/16 p2, 0x3d

    if-ne p1, p2, :cond_6

    .line 4869
    const-string p1, "katamars/soomKeber/saleb.xls"

    goto :goto_4

    .line 4871
    :cond_6
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "katamars/soomKeber/"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ".xls"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 4873
    :goto_4
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->loadKatamarasFromExcel(Ljava/lang/String;)V

    return-void

    .line 4877
    :cond_7
    new-instance v0, Lcom/app/orsozoxi/Katamaras$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2}, Lcom/app/orsozoxi/Katamaras$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/Katamaras;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object p1

    .line 4881
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 4882
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcom/app/orsozoxi/Katamaras$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/app/orsozoxi/Katamaras$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/Katamaras;)V

    .line 4883
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private loadYounanData(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 p2, 0x0

    .line 4058
    iput-boolean p2, p0, Lcom/app/orsozoxi/Katamaras;->isSoomKeber:Z

    .line 4059
    iput-boolean p2, p0, Lcom/app/orsozoxi/Katamaras;->isReadSoomKeber:Z

    .line 4060
    iput-boolean p2, p0, Lcom/app/orsozoxi/Katamaras;->is7amaseen:Z

    const v0, 0x7f0902a6

    .line 4061
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f09037d

    .line 4062
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/view/View;->setVisibility(I)V

    .line 4064
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "katamars/younan/"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".xls"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 4065
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "fileName= "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "fileName"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4066
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->loadKatamarasFromExcel(Ljava/lang/String;)V

    return-void
.end method

.method private loadingA7ad(II)V
    .locals 2

    const/4 v0, 0x0

    .line 1626
    iput-boolean v0, p0, Lcom/app/orsozoxi/Katamaras;->isSoomKeber:Z

    .line 1627
    iput-boolean v0, p0, Lcom/app/orsozoxi/Katamaras;->isReadSoomKeber:Z

    .line 1628
    iput-boolean v0, p0, Lcom/app/orsozoxi/Katamaras;->is7amaseen:Z

    const v0, 0x7f0902a6

    .line 1629
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 p2, p2, 0x1

    .line 1634
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "katamars/KatamarsA7adExcel/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "/"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ".xls"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1635
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "fileName= "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "fileName"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1636
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->loadKatamarasFromExcel(Ljava/lang/String;)V

    return-void
.end method

.method private loadingAyam(II)V
    .locals 2

    const/4 v0, 0x0

    .line 1581
    iput-boolean v0, p0, Lcom/app/orsozoxi/Katamaras;->isSoomKeber:Z

    .line 1582
    iput-boolean v0, p0, Lcom/app/orsozoxi/Katamaras;->isReadSoomKeber:Z

    .line 1583
    iput-boolean v0, p0, Lcom/app/orsozoxi/Katamaras;->is7amaseen:Z

    const v0, 0x7f0902a6

    .line 1584
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 p2, p2, 0x1

    .line 1590
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "katamars/KatamarsAyamExcel/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "/"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ".xls"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1591
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "fileName= "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "fileName"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1592
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->loadKatamarasFromExcel(Ljava/lang/String;)V

    return-void
.end method

.method private loadmazmor(Ljava/lang/String;ILjava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;)V"
        }
    .end annotation

    .line 3236
    const-string v0, "orso2"

    const-string v1, "\\+"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 3237
    aget-object v2, v2, v3

    .line 3242
    const-string v4, "orsozoxi"

    if-nez p2, :cond_0

    .line 3246
    :try_start_0
    new-instance p2, Ljava/lang/String;

    const-string v5, "katamars/mzamerSoom.orso"

    invoke-static {p0, v4, v5}, Lcom/app/orsozoxi/app;->decodeFile2(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p2, v4}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    goto :goto_0

    .line 3253
    :cond_0
    new-instance p2, Ljava/lang/String;

    const-string v5, "katamars/mzamer7maseen.orso"

    invoke-static {p0, v4, v5}, Lcom/app/orsozoxi/app;->decodeFile2(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p2, v4}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 3262
    :goto_0
    const-string v4, "\n"

    invoke-virtual {p2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 3265
    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move v1, v3

    move v4, v1

    .line 3266
    :goto_1
    array-length v5, p2

    if-ge v1, v5, :cond_6

    .line 3287
    aget-object v5, p2, v1

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 3289
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "line"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3290
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "xml"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v5, p2, v1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v4, 0x1

    goto :goto_3

    .line 3293
    :cond_1
    const-string v5, "@@"

    const-string v6, "@"

    const-string v7, ""

    if-eqz v4, :cond_2

    :try_start_1
    aget-object v8, p2, v1

    invoke-virtual {v8, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_2

    aget-object v8, p2, v1

    invoke-virtual {v8, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 3295
    new-instance v5, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v7, v8}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3296
    new-instance v5, Lcom/app/orsozoxi/Beans/Bible;

    aget-object v8, p2, v1

    invoke-virtual {v8, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v7, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 3298
    :cond_2
    aget-object v8, p2, v1

    invoke-virtual {v8, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4

    aget-object v5, p2, v1

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_2

    :cond_3
    if-eqz v4, :cond_5

    .line 3304
    new-instance v5, Lcom/app/orsozoxi/Beans/Bible;

    aget-object v6, p2, v1

    invoke-direct {v5, v7, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :cond_4
    :goto_2
    move v4, v3

    :cond_5
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1

    :catch_0
    move-exception p1

    .line 3313
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_4

    :catch_1
    move-exception p1

    .line 3310
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_6
    :goto_4
    return-void
.end method

.method private mappingKatamarasToBibleModel()V
    .locals 5

    .line 4672
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4674
    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getAshyaMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getAshyaMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4675
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getAshyaMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 4677
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4678
    iget-object v2, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getAshyaBibleInto()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4679
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4681
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4682
    iget-object v2, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getAshyaMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4683
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4685
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4686
    iget-object v2, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getAshyaBible()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4687
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4689
    :cond_0
    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getNbwat()Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getNbwat()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_2

    move v1, v2

    .line 4691
    :goto_0
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getNbwat()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_2

    .line 4693
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v3}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    const/4 v4, 0x1

    if-nez v1, :cond_1

    .line 4696
    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/Beans/Bible;->setNbwat(Z)V

    .line 4697
    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/Beans/Bible;->setFirstNbwah(Z)V

    goto :goto_1

    .line 4701
    :cond_1
    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/Beans/Bible;->setNbwat(Z)V

    .line 4702
    invoke-virtual {v3, v2}, Lcom/app/orsozoxi/Beans/Bible;->setFirstNbwah(Z)V

    .line 4704
    :goto_1
    iget-object v4, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getNbwat()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4705
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 4708
    :cond_2
    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getBakerMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4709
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getBakerMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4710
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getBakerMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_3

    .line 4712
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4713
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getBakerBibleInto()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4714
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4716
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4717
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getBakerMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4718
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4720
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4721
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getBakerBible()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4722
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4725
    :cond_3
    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getBoles()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4726
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getBoles()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4727
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getBoles()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_4

    .line 4729
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4730
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getBoles()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4731
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4734
    :cond_4
    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKathelekon()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKathelekon()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4735
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKathelekon()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_5

    .line 4737
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4738
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKathelekon()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4739
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4742
    :cond_5
    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getEbraksis()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4743
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getEbraksis()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4744
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getEbraksis()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_6

    .line 4746
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4747
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getEbraksis()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4748
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4751
    :cond_6
    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4752
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4753
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_7

    .line 4755
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4756
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasBibleInto()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4757
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4759
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4760
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4761
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4763
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4764
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasBible()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4765
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4769
    :cond_7
    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasBible2()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4770
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasBible2()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4771
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasBible2()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_8

    .line 4773
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4774
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasBible2()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4775
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4778
    :cond_8
    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasBible3()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4779
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasBible3()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4780
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasBible3()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_9

    .line 4782
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4783
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasBible3()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4784
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4787
    :cond_9
    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasMzmor4()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    if-eqz v1, :cond_a

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4788
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasMzmor4()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_a

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4789
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasMzmor4()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_a

    .line 4791
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4792
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasBibleInto4()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4793
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4795
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4796
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasMzmor4()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4797
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4799
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4800
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getKodasBible4()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4801
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4806
    :cond_a
    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getEveningMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4807
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getEveningMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4808
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getEveningMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_b

    .line 4810
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4811
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getEveningBibleInto()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4812
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4814
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4815
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getEveningMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4816
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4818
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>()V

    .line 4819
    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getEveningBible()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Beans/Bible;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 4820
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4823
    :cond_b
    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->legendList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const v0, 0x7f09037d

    .line 4824
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 4825
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->bibleAdapter:Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->notifyDataSetChanged()V

    .line 4826
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setSelection(I)V

    return-void
.end method


# virtual methods
.method public calculateEvents(IIIIIILjava/lang/String;)Ljava/lang/String;
    .locals 19

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    const v8, 0x7f0904df

    .line 536
    invoke-virtual {v0, v8}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    .line 538
    new-instance v9, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v10, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v9, v0, v10}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 539
    invoke-virtual {v9}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    if-eqz v9, :cond_1

    .line 542
    invoke-virtual {v9}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v9

    if-nez v9, :cond_0

    const v9, 0x7f080091

    .line 543
    invoke-virtual {v8, v9}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    goto :goto_0

    .line 545
    :cond_0
    const-string v9, "#ffffff"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v8, v9}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundColor(I)V

    goto :goto_0

    :cond_1
    const v9, 0x7f080091

    .line 549
    invoke-virtual {v8, v9}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    .line 551
    :goto_0
    iget-object v8, v0, Lcom/app/orsozoxi/Katamaras;->arabic:Landroid/widget/TextView;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {v0, v7}, Lcom/app/orsozoxi/Katamaras;->dayOfWeekArabic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v11, v5, 0x1

    invoke-virtual {v0, v11}, Lcom/app/orsozoxi/Katamaras;->getmonthArabic(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 552
    iget-object v8, v0, Lcom/app/orsozoxi/Katamaras;->coptic:Landroid/widget/TextView;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v11, v2, 0x1

    invoke-virtual {v0, v11}, Lcom/app/orsozoxi/Katamaras;->getmonthCoptic(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 554
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v8

    const/4 v9, 0x1

    .line 555
    invoke-virtual {v8, v9, v6}, Ljava/util/Calendar;->set(II)V

    const/4 v11, 0x2

    .line 556
    invoke-virtual {v8, v11, v5}, Ljava/util/Calendar;->set(II)V

    const/4 v12, 0x5

    .line 557
    invoke-virtual {v8, v12, v4}, Ljava/util/Calendar;->set(II)V

    .line 559
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "cal "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v14

    invoke-virtual {v14}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v14, "cal"

    invoke-static {v14, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "cal gmt "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v14

    invoke-virtual {v14}, Ljava/util/Date;->toGMTString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v14, "cal"

    invoke-static {v14, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 562
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/Katamaras;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v13

    .line 565
    invoke-virtual {v13, v12}, Ljava/util/Calendar;->get(I)I

    move-result v14

    .line 566
    invoke-virtual {v13, v11}, Ljava/util/Calendar;->get(I)I

    move-result v15

    .line 567
    invoke-virtual {v13, v9}, Ljava/util/Calendar;->get(I)I

    move-result v13

    if-ne v6, v13, :cond_2

    if-ne v5, v15, :cond_2

    if-ne v4, v14, :cond_2

    .line 573
    const-string v1, "1"

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Katamaras;->load7maseenData(Ljava/lang/String;)V

    .line 574
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f12014e

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 575
    const-string v1, "read eid kyama"

    return-object v1

    .line 581
    :cond_2
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/Katamaras;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v4

    const/4 v5, 0x6

    .line 583
    invoke-virtual {v4, v5}, Ljava/util/Calendar;->get(I)I

    move-result v13

    add-int/lit8 v13, v13, -0x45

    .line 582
    invoke-virtual {v4, v5, v13}, Ljava/util/Calendar;->set(II)V

    .line 587
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, ""

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v15

    invoke-virtual {v15}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v15, "cal"

    invoke-static {v15, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 590
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/Katamaras;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v13

    .line 592
    invoke-virtual {v13, v5}, Ljava/util/Calendar;->get(I)I

    move-result v15

    add-int/lit8 v15, v15, -0x42

    .line 591
    invoke-virtual {v13, v5, v15}, Ljava/util/Calendar;->set(II)V

    .line 596
    invoke-direct {v0, v8, v4}, Lcom/app/orsozoxi/Katamaras;->isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v15

    if-eqz v15, :cond_3

    .line 597
    invoke-virtual {v8, v4}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v15

    if-ne v15, v9, :cond_4

    .line 599
    :cond_3
    invoke-virtual {v8, v13}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v15

    const/4 v12, -0x1

    if-eq v15, v12, :cond_9b

    .line 601
    :cond_4
    invoke-virtual {v8, v13}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v12

    if-nez v12, :cond_5

    goto/16 :goto_15

    .line 624
    :cond_5
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/Katamaras;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v4

    .line 626
    invoke-virtual {v4, v5}, Ljava/util/Calendar;->get(I)I

    move-result v12

    add-int/lit8 v12, v12, -0x39

    .line 625
    invoke-virtual {v4, v5, v12}, Ljava/util/Calendar;->set(II)V

    .line 630
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/Katamaras;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v12

    .line 632
    invoke-virtual {v12, v5}, Ljava/util/Calendar;->get(I)I

    move-result v13

    add-int/lit8 v13, v13, -0x9

    .line 631
    invoke-virtual {v12, v5, v13}, Ljava/util/Calendar;->set(II)V

    .line 637
    invoke-direct {v0, v8, v4}, Lcom/app/orsozoxi/Katamaras;->isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v12

    const/16 v13, 0x1d

    const-string v11, "0"

    if-eqz v12, :cond_6

    .line 638
    invoke-virtual {v8, v4}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v12

    if-ne v12, v9, :cond_2e

    .line 639
    :cond_6
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/Katamaras;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v12

    const/4 v15, -0x1

    if-ne v12, v15, :cond_2e

    .line 640
    invoke-virtual {v8, v5}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v4, v5}, Ljava/util/Calendar;->get(I)I

    move-result v4

    sub-int/2addr v3, v4

    add-int/2addr v3, v9

    const/16 v4, 0x32

    if-ge v3, v4, :cond_7

    if-ne v1, v13, :cond_7

    if-ne v2, v5, :cond_7

    .line 646
    const-string v1, "60"

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 647
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f12013b

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 648
    const-string v1, "read eid el beshara from katamars el ayam"

    return-object v1

    :cond_7
    const/16 v4, 0x31

    if-ge v3, v4, :cond_8

    const/16 v4, 0xa

    if-ne v1, v4, :cond_8

    if-ne v2, v5, :cond_8

    .line 653
    const-string v1, "61"

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 654
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f12015e

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 655
    const-string v1, "read eid el saleb"

    return-object v1

    :cond_8
    if-ne v3, v9, :cond_9

    .line 663
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 664
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f12015b

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_8

    :cond_9
    const/4 v4, 0x2

    if-ne v3, v4, :cond_b

    const/4 v4, 0x5

    if-ne v2, v4, :cond_a

    const/16 v2, 0x8

    if-ne v1, v2, :cond_a

    .line 670
    invoke-direct {v0, v2, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 671
    const-string v1, "orso"

    const-string v2, "orso\u0639\u064a\u062f  \u062f\u062e\u0648\u0644 \u0627\u0644\u0633\u064a\u062f \u0627\u0644\u0645\u0633\u064a\u062d \u0627\u0644\u0647\u064a\u0643\u0644"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 672
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const v3, 0x7f120147

    invoke-virtual {v0, v3}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f120132

    invoke-virtual {v0, v3}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 673
    const-string v1, "read d7\'ol jesus el hykal from ayam katamars"

    return-object v1

    .line 676
    :cond_a
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120132

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 678
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_8

    :cond_b
    const/16 v1, 0x9

    if-ne v3, v1, :cond_c

    .line 683
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 684
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f12012f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_8

    :cond_c
    const/16 v1, 0x10

    if-ne v3, v1, :cond_d

    .line 689
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 690
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120136

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_8

    :cond_d
    const/16 v1, 0x17

    if-ne v3, v1, :cond_e

    .line 695
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 696
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f12012e

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_8

    :cond_e
    const/16 v1, 0x1e

    if-ne v3, v1, :cond_f

    .line 701
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 702
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120133

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_8

    :cond_f
    const/16 v1, 0x25

    if-ne v3, v1, :cond_10

    .line 707
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 708
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120130

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_8

    :cond_10
    const/16 v1, 0x2c

    if-ne v3, v1, :cond_11

    .line 713
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 714
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120131

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_8

    :cond_11
    const/16 v1, 0x31

    if-ne v3, v1, :cond_12

    .line 719
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 720
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120141

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_8

    :cond_12
    const/16 v1, 0x32

    if-ne v3, v1, :cond_13

    .line 725
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 726
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f12015d

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_8

    :cond_13
    const/16 v1, 0x33

    if-ne v3, v1, :cond_14

    .line 731
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 732
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120134

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_8

    :cond_14
    const/16 v1, 0x34

    if-ne v3, v1, :cond_15

    .line 737
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 738
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120155

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_8

    :cond_15
    const/16 v1, 0x35

    if-ne v3, v1, :cond_16

    .line 743
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 744
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f12016c

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_8

    :cond_16
    const/16 v1, 0x36

    if-ne v3, v1, :cond_17

    .line 749
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 750
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f12016f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_8

    :cond_17
    const/16 v1, 0x37

    if-ne v3, v1, :cond_18

    .line 755
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 756
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f12014c

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_8

    :cond_18
    const/16 v1, 0x38

    if-ne v3, v1, :cond_19

    .line 761
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 762
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120140

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_8

    :cond_19
    const/16 v1, 0x39

    if-ne v3, v1, :cond_1a

    .line 767
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    .line 768
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f12015c

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_8

    .line 773
    :cond_1a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x3

    if-eq v3, v1, :cond_25

    const/16 v4, 0xa

    if-eq v3, v4, :cond_25

    const/16 v1, 0x11

    if-eq v3, v1, :cond_25

    const/16 v1, 0x18

    if-eq v3, v1, :cond_25

    const/16 v1, 0x1f

    if-eq v3, v1, :cond_25

    const/16 v1, 0x26

    if-eq v3, v1, :cond_25

    const/16 v1, 0x2d

    if-ne v3, v1, :cond_1b

    goto/16 :goto_5

    :cond_1b
    const/4 v1, 0x4

    if-eq v3, v1, :cond_24

    const/16 v1, 0xb

    if-eq v3, v1, :cond_24

    const/16 v1, 0x12

    if-eq v3, v1, :cond_24

    const/16 v1, 0x19

    if-eq v3, v1, :cond_24

    const/16 v1, 0x20

    if-eq v3, v1, :cond_24

    const/16 v1, 0x27

    if-eq v3, v1, :cond_24

    const/16 v1, 0x2e

    if-ne v3, v1, :cond_1c

    goto/16 :goto_4

    :cond_1c
    const/4 v4, 0x5

    if-eq v3, v4, :cond_23

    const/16 v1, 0xc

    if-eq v3, v1, :cond_23

    const/16 v1, 0x13

    if-eq v3, v1, :cond_23

    const/16 v1, 0x1a

    if-eq v3, v1, :cond_23

    const/16 v1, 0x21

    if-eq v3, v1, :cond_23

    const/16 v1, 0x28

    if-eq v3, v1, :cond_23

    const/16 v1, 0x2f

    if-ne v3, v1, :cond_1d

    goto/16 :goto_3

    :cond_1d
    if-eq v3, v5, :cond_22

    const/16 v1, 0xd

    if-eq v3, v1, :cond_22

    const/16 v1, 0x14

    if-eq v3, v1, :cond_22

    const/16 v1, 0x1b

    if-eq v3, v1, :cond_22

    const/16 v1, 0x22

    if-eq v3, v1, :cond_22

    const/16 v1, 0x29

    if-eq v3, v1, :cond_22

    const/16 v1, 0x30

    if-ne v3, v1, :cond_1e

    goto :goto_2

    :cond_1e
    const/4 v1, 0x7

    if-eq v3, v1, :cond_21

    const/16 v1, 0xe

    if-eq v3, v1, :cond_21

    const/16 v1, 0x15

    if-eq v3, v1, :cond_21

    const/16 v1, 0x1c

    if-eq v3, v1, :cond_21

    const/16 v1, 0x23

    if-eq v3, v1, :cond_21

    const/16 v1, 0x2a

    if-ne v3, v1, :cond_1f

    goto :goto_1

    :cond_1f
    const/16 v2, 0x8

    if-eq v3, v2, :cond_20

    const/16 v1, 0xf

    if-eq v3, v1, :cond_20

    const/16 v1, 0x16

    if-eq v3, v1, :cond_20

    if-eq v3, v13, :cond_20

    const/16 v1, 0x24

    if-eq v3, v1, :cond_20

    const/16 v1, 0x2b

    if-ne v3, v1, :cond_26

    :cond_20
    const v1, 0x7f120162

    .line 797
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v14

    goto :goto_6

    :cond_21
    :goto_1
    const v1, 0x7f12013e

    .line 793
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v14

    goto :goto_6

    :cond_22
    :goto_2
    const v1, 0x7f12016a

    .line 789
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v14

    goto :goto_6

    :cond_23
    :goto_3
    const v1, 0x7f12016e

    .line 785
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v14

    goto :goto_6

    :cond_24
    :goto_4
    const v1, 0x7f12016b

    .line 781
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v14

    goto :goto_6

    :cond_25
    :goto_5
    const v1, 0x7f120154

    .line 777
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v14

    :cond_26
    :goto_6
    const/4 v1, 0x3

    if-lt v3, v1, :cond_27

    const/16 v2, 0x8

    if-gt v3, v2, :cond_27

    .line 801
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f120170

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    goto/16 :goto_7

    :cond_27
    const/16 v4, 0xa

    if-lt v3, v4, :cond_28

    const/16 v1, 0xf

    if-gt v3, v1, :cond_28

    .line 805
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f120171

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    goto/16 :goto_7

    :cond_28
    const/16 v1, 0x11

    if-lt v3, v1, :cond_29

    const/16 v1, 0x16

    if-gt v3, v1, :cond_29

    .line 809
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f120172

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    goto/16 :goto_7

    :cond_29
    const/16 v1, 0x18

    if-lt v3, v1, :cond_2a

    if-gt v3, v13, :cond_2a

    .line 813
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f120173

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    goto :goto_7

    :cond_2a
    const/16 v1, 0x1f

    if-lt v3, v1, :cond_2b

    const/16 v1, 0x24

    if-gt v3, v1, :cond_2b

    .line 817
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f120174

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    goto :goto_7

    :cond_2b
    const/16 v1, 0x26

    if-lt v3, v1, :cond_2c

    const/16 v1, 0x2b

    if-gt v3, v1, :cond_2c

    .line 821
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f120175

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    goto :goto_7

    :cond_2c
    const/16 v1, 0x2d

    if-lt v3, v1, :cond_2d

    .line 825
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f120176

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 828
    :cond_2d
    :goto_7
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 830
    :goto_8
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "read soom kyama we are in day="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 837
    :cond_2e
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/Katamaras;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v4

    .line 839
    invoke-virtual {v4, v5}, Ljava/util/Calendar;->get(I)I

    move-result v12

    add-int/2addr v12, v9

    invoke-virtual {v4, v5, v12}, Ljava/util/Calendar;->set(II)V

    .line 847
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/Katamaras;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v6

    .line 849
    invoke-virtual {v6, v5}, Ljava/util/Calendar;->get(I)I

    move-result v12

    add-int/lit8 v12, v12, 0x31

    .line 848
    invoke-virtual {v6, v5, v12}, Ljava/util/Calendar;->set(II)V

    .line 854
    invoke-direct {v0, v8, v4}, Lcom/app/orsozoxi/Katamaras;->isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v12

    if-eqz v12, :cond_2f

    .line 855
    invoke-virtual {v8, v4}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v12

    if-ne v12, v9, :cond_30

    .line 857
    :cond_2f
    invoke-virtual {v8, v6}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v12

    const/4 v15, -0x1

    if-eq v12, v15, :cond_31

    .line 858
    :cond_30
    invoke-direct {v0, v8, v6}, Lcom/app/orsozoxi/Katamaras;->isCalendarsEqual(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v6

    if-nez v6, :cond_34

    .line 865
    :cond_31
    invoke-virtual {v8, v5}, Ljava/util/Calendar;->get(I)I

    move-result v6

    invoke-virtual {v4, v5}, Ljava/util/Calendar;->get(I)I

    move-result v4

    sub-int/2addr v6, v4

    const/16 v17, 0x2

    add-int/lit8 v6, v6, 0x2

    .line 867
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Lcom/app/orsozoxi/Katamaras;->load7maseenData(Ljava/lang/String;)V

    const/16 v4, 0x28

    if-ne v6, v4, :cond_32

    .line 870
    iget-object v4, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v8, 0x7f120163

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(I)V

    goto :goto_9

    :cond_32
    const/16 v4, 0x32

    if-ne v6, v4, :cond_33

    .line 874
    iget-object v4, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v8, 0x7f120145

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(I)V

    goto :goto_9

    .line 878
    :cond_33
    iget-object v4, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v8, 0x7f12012d

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(I)V

    :goto_9
    const/16 v4, 0x33

    if-eq v6, v4, :cond_34

    .line 881
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "read from katmars el kamaseen we are in day="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 890
    :cond_34
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x2

    const/4 v8, 0x4

    invoke-virtual {v4, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 891
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    rem-int/2addr v4, v8

    const-string v6, "Fri"

    const-string v8, "read barmon melad 28 kiahk"

    const v12, 0x7f120139

    const-string v15, "Sun"

    if-nez v4, :cond_3e

    const/4 v4, 0x3

    if-ne v2, v4, :cond_3f

    const/16 v5, 0x1b

    if-ne v1, v5, :cond_35

    const/16 v5, 0x1c

    .line 895
    invoke-direct {v0, v5, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 896
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setText(I)V

    .line 897
    const-string v1, "read barmoon 28 kiahk instead of 27kiahk"

    return-object v1

    :cond_35
    const/16 v5, 0x1c

    if-eq v1, v5, :cond_3d

    if-ne v1, v13, :cond_36

    goto/16 :goto_a

    :cond_36
    const/16 v4, 0x1b

    if-ne v1, v4, :cond_37

    .line 907
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_37

    const/4 v4, 0x3

    .line 909
    invoke-direct {v0, v5, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 910
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setText(I)V

    return-object v8

    :cond_37
    const/4 v4, 0x3

    const/16 v5, 0x1e

    if-ne v1, v5, :cond_38

    if-ne v2, v4, :cond_38

    .line 915
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_38

    .line 917
    invoke-direct {v0, v5, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 919
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120153

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 920
    const-string v1, "read 30 kiahk"

    return-object v1

    :cond_38
    const/16 v4, 0x1a

    if-ne v1, v4, :cond_39

    .line 924
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_39

    const/4 v4, 0x3

    const/16 v5, 0x1c

    .line 926
    invoke-direct {v0, v5, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 927
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setText(I)V

    return-object v8

    :cond_39
    const/4 v4, 0x3

    const/16 v5, 0x1c

    const/16 v9, 0x1b

    if-ne v1, v9, :cond_3a

    .line 930
    const-string v9, "Sat"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3a

    .line 932
    invoke-direct {v0, v5, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 933
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setText(I)V

    return-object v8

    :cond_3a
    const/16 v9, 0x19

    if-ne v1, v9, :cond_3b

    .line 938
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3b

    .line 939
    invoke-direct {v0, v5, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 941
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setText(I)V

    return-object v8

    :cond_3b
    const/16 v9, 0x1a

    if-ne v1, v9, :cond_3c

    .line 945
    const-string v9, "Sat"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3c

    .line 947
    invoke-direct {v0, v5, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 948
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setText(I)V

    return-object v8

    :cond_3c
    const/16 v9, 0x1b

    if-ne v1, v9, :cond_3f

    .line 950
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3f

    .line 952
    invoke-direct {v0, v5, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 953
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setText(I)V

    return-object v8

    :cond_3d
    :goto_a
    const/4 v4, 0x3

    .line 900
    invoke-direct {v0, v13, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 901
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120151

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 902
    const-string v1, "read 29 kiahk"

    return-object v1

    :cond_3e
    const/4 v4, 0x3

    :cond_3f
    if-ne v2, v4, :cond_40

    const/16 v5, 0x1c

    if-ne v1, v5, :cond_40

    .line 959
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_40

    .line 961
    invoke-direct {v0, v5, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 962
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setText(I)V

    return-object v8

    :cond_40
    const/16 v5, 0x1e

    if-ne v1, v5, :cond_41

    if-ne v2, v4, :cond_41

    .line 967
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_41

    .line 969
    invoke-direct {v0, v5, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 971
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120153

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 972
    const-string v1, "read 30 kiahk"

    return-object v1

    :cond_41
    if-ne v2, v4, :cond_42

    const/16 v5, 0x1b

    if-ne v1, v5, :cond_42

    .line 976
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_42

    const/16 v5, 0x1c

    .line 978
    invoke-direct {v0, v5, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 979
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setText(I)V

    return-object v8

    :cond_42
    const/16 v5, 0x1c

    if-ne v2, v4, :cond_43

    if-ne v1, v5, :cond_43

    .line 981
    const-string v9, "Sat"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_43

    .line 983
    invoke-direct {v0, v5, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 984
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setText(I)V

    return-object v8

    :cond_43
    if-ne v2, v4, :cond_44

    if-ne v1, v13, :cond_44

    .line 987
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_44

    .line 989
    invoke-direct {v0, v13, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 990
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120151

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 991
    const-string v1, "read 29 kiahk"

    return-object v1

    :cond_44
    if-ne v2, v4, :cond_45

    const/16 v5, 0x1a

    if-ne v1, v5, :cond_45

    .line 995
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_45

    const/16 v5, 0x1c

    .line 997
    invoke-direct {v0, v5, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 998
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setText(I)V

    return-object v8

    :cond_45
    if-ne v2, v4, :cond_46

    const/16 v5, 0x1b

    if-ne v1, v5, :cond_46

    .line 1000
    const-string v5, "Sat"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_46

    const/16 v5, 0x1c

    .line 1002
    invoke-direct {v0, v5, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 1003
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setText(I)V

    return-object v8

    :cond_46
    const/16 v5, 0x1c

    if-ne v2, v4, :cond_47

    if-ne v1, v5, :cond_47

    .line 1005
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_47

    .line 1007
    invoke-direct {v0, v5, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 1008
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setText(I)V

    return-object v8

    :cond_47
    const/4 v8, 0x2

    if-eq v2, v8, :cond_49

    if-ne v2, v4, :cond_48

    goto :goto_b

    :cond_48
    const/4 v4, 0x4

    goto :goto_c

    .line 1019
    :cond_49
    :goto_b
    new-instance v9, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v9}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    const/4 v5, 0x1

    const/4 v12, 0x5

    .line 1020
    invoke-virtual {v9, v12, v5}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 1021
    invoke-virtual {v9, v8, v4}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 1022
    invoke-virtual {v9, v5, v3}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    const/4 v4, 0x7

    .line 1026
    invoke-virtual {v9, v4}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    invoke-direct {v0, v4}, Lcom/app/orsozoxi/Katamaras;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "Mon"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4a

    const/4 v3, 0x1

    const/4 v4, 0x4

    goto :goto_d

    :cond_4a
    const/4 v4, 0x7

    .line 1031
    invoke-virtual {v9, v4}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    invoke-direct {v0, v4}, Lcom/app/orsozoxi/Katamaras;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "Tue"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_48

    .line 1033
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    const/4 v8, 0x2

    invoke-virtual {v3, v8, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 1034
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    rem-int/2addr v3, v4

    if-nez v3, :cond_4b

    const/4 v3, 0x0

    const/4 v5, 0x1

    goto :goto_e

    :cond_4b
    :goto_c
    const/4 v3, 0x0

    :goto_d
    const/4 v5, 0x0

    :goto_e
    if-ne v2, v4, :cond_4c

    const/16 v8, 0x9

    if-ne v1, v8, :cond_4c

    .line 1044
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4c

    const/16 v8, 0xa

    .line 1046
    invoke-direct {v0, v8, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 1047
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120137

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 1048
    const-string v1, "read barmon eid 7\'otas 10 tobak"

    return-object v1

    :cond_4c
    const/16 v8, 0xa

    if-ne v2, v4, :cond_4d

    if-ne v1, v8, :cond_4d

    .line 1049
    const-string v9, "Sat"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4d

    .line 1051
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120137

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 1052
    invoke-direct {v0, v8, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 1053
    const-string v1, "read barmon eid 7\'otas 10 toba"

    return-object v1

    :cond_4d
    if-ne v2, v4, :cond_4e

    const/16 v8, 0x8

    if-ne v1, v8, :cond_4e

    .line 1057
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4e

    .line 1059
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120137

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    const/16 v8, 0xa

    .line 1060
    invoke-direct {v0, v8, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 1061
    const-string v1, "read barmon eid 7\'otas 10 toba"

    return-object v1

    :cond_4e
    if-ne v2, v4, :cond_4f

    const/16 v6, 0x9

    if-ne v1, v6, :cond_4f

    .line 1062
    const-string v6, "Sat"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4f

    .line 1064
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120137

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    const/16 v8, 0xa

    .line 1065
    invoke-direct {v0, v8, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 1066
    const-string v1, "read barmon eid 7\'otas 10 toba"

    return-object v1

    :cond_4f
    const/16 v8, 0xa

    if-ne v2, v4, :cond_50

    if-ne v1, v8, :cond_50

    .line 1067
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_50

    .line 1069
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120137

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 1070
    invoke-direct {v0, v8, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 1071
    const-string v1, "read barmon eid 7\'otas 10 toba"

    return-object v1

    :cond_50
    if-nez v2, :cond_51

    const/16 v4, 0x10

    if-le v1, v4, :cond_51

    const/16 v4, 0x14

    if-ge v1, v4, :cond_51

    .line 1078
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f12015e

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    .line 1079
    invoke-direct/range {p0 .. p2}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    return-object v14

    .line 1084
    :cond_51
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_83

    const/4 v4, 0x6

    const/4 v8, 0x4

    if-ne v1, v4, :cond_52

    if-ne v2, v8, :cond_52

    .line 1090
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f12012b

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 1091
    invoke-direct {v0, v4, v8}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 1092
    const-string v1, "read 7\'tan"

    return-object v1

    :cond_52
    const/16 v4, 0xb

    if-ne v1, v4, :cond_53

    if-ne v2, v8, :cond_53

    .line 1096
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120142

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 1097
    invoke-direct {v0, v4, v8}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    return-object v14

    :cond_53
    const/16 v4, 0xc

    if-ne v1, v4, :cond_54

    if-ne v2, v8, :cond_54

    .line 1102
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120144

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    const/16 v1, 0xc

    .line 1103
    invoke-direct {v0, v1, v8}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    return-object v14

    :cond_54
    const/16 v4, 0xd

    if-ne v1, v4, :cond_55

    if-ne v2, v8, :cond_55

    .line 1108
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120158

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 1109
    invoke-direct {v0, v4, v8}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    return-object v14

    :cond_55
    const/16 v8, 0x8

    if-ne v1, v8, :cond_56

    const/4 v4, 0x5

    if-ne v2, v4, :cond_56

    .line 1114
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120147

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 1115
    invoke-direct {v0, v8, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 1116
    const-string v1, "read 3id"

    return-object v1

    :cond_56
    const/16 v8, 0xa

    if-ne v1, v8, :cond_57

    const/4 v4, 0x6

    if-ne v2, v4, :cond_57

    .line 1120
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120160

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 1121
    invoke-direct {v0, v8, v4}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 1122
    const-string v1, "read 3id "

    return-object v1

    :cond_57
    if-ne v1, v13, :cond_59

    const/4 v4, 0x3

    if-eq v2, v4, :cond_59

    const/4 v8, 0x4

    if-eq v2, v8, :cond_59

    .line 1126
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v3, 0x7f12016d

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(I)V

    .line 1128
    const-string v1, "60"

    invoke-direct {v0, v1, v11}, Lcom/app/orsozoxi/Katamaras;->loadSoomData(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x6

    if-ne v2, v4, :cond_58

    .line 1130
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f12013b

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 1132
    :cond_58
    const-string v1, "read 3id "

    return-object v1

    :cond_59
    const/16 v4, 0x18

    if-ne v1, v4, :cond_5a

    const/16 v8, 0x8

    if-ne v2, v8, :cond_5a

    .line 1136
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120148

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    const/16 v1, 0x18

    .line 1137
    invoke-direct {v0, v1, v8}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 1138
    const-string v1, "read 3id "

    return-object v1

    :cond_5a
    const/16 v4, 0xd

    if-ne v1, v4, :cond_5b

    const/16 v6, 0xb

    if-ne v2, v6, :cond_5b

    .line 1142
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120169

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 1143
    invoke-direct {v0, v4, v6}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 1144
    const-string v1, "read 3id "

    return-object v1

    :cond_5b
    const/4 v4, 0x1

    if-ne v1, v4, :cond_5c

    if-nez v2, :cond_5c

    .line 1148
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120157

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    const/4 v1, 0x0

    .line 1149
    invoke-direct {v0, v4, v1}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 1150
    const-string v1, "read 3id "

    return-object v1

    :cond_5c
    const/16 v4, 0x11

    if-ne v1, v4, :cond_5d

    if-nez v2, :cond_5d

    .line 1154
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f12015e

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    const/16 v1, 0x11

    const/4 v2, 0x0

    .line 1155
    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 1156
    const-string v1, "read 3id "

    return-object v1

    :cond_5d
    const/16 v8, 0x8

    if-ge v1, v8, :cond_5e

    const v4, 0x7f1204c4

    .line 1165
    invoke-virtual {v0, v4}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x1

    goto :goto_f

    :cond_5e
    const/16 v4, 0xf

    if-ge v1, v4, :cond_5f

    const v4, 0x7f1204c5

    .line 1169
    invoke-virtual {v0, v4}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x2

    goto :goto_f

    :cond_5f
    const/16 v4, 0x16

    if-ge v1, v4, :cond_60

    const v4, 0x7f1204c6

    .line 1174
    invoke-virtual {v0, v4}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x3

    goto :goto_f

    :cond_60
    if-ge v1, v13, :cond_61

    const v4, 0x7f1204c7

    .line 1179
    invoke-virtual {v0, v4}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x4

    goto :goto_f

    :cond_61
    const v4, 0x7f1204c8

    .line 1184
    invoke-virtual {v0, v4}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x5

    :goto_f
    const/4 v8, 0x1

    if-nez v2, :cond_62

    if-ne v1, v8, :cond_62

    .line 1189
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_62

    const/4 v9, 0x0

    .line 1191
    invoke-direct {v0, v8, v9}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    return-object v14

    :cond_62
    const/4 v9, 0x0

    if-nez v2, :cond_63

    const/16 v11, 0x8

    if-ne v1, v11, :cond_63

    .line 1194
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_63

    .line 1196
    invoke-direct {v0, v8, v9}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    return-object v14

    :cond_63
    if-nez v2, :cond_64

    const/16 v8, 0xf

    if-ne v1, v8, :cond_64

    .line 1199
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_64

    const/4 v8, 0x2

    .line 1201
    invoke-direct {v0, v8, v9}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    return-object v14

    :cond_64
    if-nez v2, :cond_65

    const/16 v8, 0x16

    if-ne v1, v8, :cond_65

    .line 1204
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_65

    const/4 v8, 0x3

    .line 1206
    invoke-direct {v0, v8, v9}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    return-object v14

    :cond_65
    if-nez v2, :cond_66

    if-ne v1, v13, :cond_66

    .line 1209
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_66

    const/4 v8, 0x4

    .line 1211
    invoke-direct {v0, v8, v9}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    return-object v14

    :cond_66
    const v8, 0x7f12014a

    if-eqz v3, :cond_71

    const/16 v3, 0x1e

    if-ne v1, v3, :cond_67

    const/4 v3, 0x2

    if-ne v2, v3, :cond_67

    const/4 v3, 0x3

    const/4 v5, 0x1

    .line 1229
    invoke-direct {v0, v5, v3}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    .line 1230
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f1204c4

    invoke-virtual {v0, v3}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_13

    :cond_67
    const/4 v3, 0x7

    if-ne v1, v3, :cond_68

    const/4 v3, 0x3

    if-ne v2, v3, :cond_68

    const/4 v5, 0x2

    .line 1234
    invoke-direct {v0, v5, v3}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    .line 1235
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f1204c5

    invoke-virtual {v0, v3}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_13

    :cond_68
    const/16 v3, 0xe

    if-ne v1, v3, :cond_69

    const/4 v3, 0x3

    if-ne v2, v3, :cond_69

    .line 1239
    invoke-direct {v0, v3, v3}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    .line 1240
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f1204c6

    invoke-virtual {v0, v3}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_13

    :cond_69
    const/16 v3, 0x15

    if-ne v1, v3, :cond_6a

    const/4 v3, 0x3

    if-ne v2, v3, :cond_6a

    const/4 v5, 0x4

    .line 1244
    invoke-direct {v0, v5, v3}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    .line 1245
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f1204c7

    invoke-virtual {v0, v3}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_13

    :cond_6a
    const/4 v5, 0x1

    if-nez v2, :cond_6b

    if-ne v1, v5, :cond_6b

    .line 1248
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6b

    const/4 v9, 0x0

    .line 1250
    invoke-direct {v0, v5, v9}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    return-object v14

    :cond_6b
    const/4 v9, 0x0

    if-nez v2, :cond_6c

    const/16 v11, 0x8

    if-ne v1, v11, :cond_6c

    .line 1253
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6c

    .line 1255
    invoke-direct {v0, v5, v9}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    return-object v14

    :cond_6c
    if-nez v2, :cond_6d

    const/16 v3, 0xf

    if-ne v1, v3, :cond_6d

    .line 1258
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6d

    const/4 v3, 0x2

    .line 1260
    invoke-direct {v0, v3, v9}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    return-object v14

    :cond_6d
    if-nez v2, :cond_6e

    const/16 v3, 0x16

    if-ne v1, v3, :cond_6e

    .line 1263
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6e

    const/4 v3, 0x3

    .line 1265
    invoke-direct {v0, v3, v9}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    return-object v14

    :cond_6e
    if-nez v2, :cond_6f

    if-ne v1, v13, :cond_6f

    .line 1268
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6f

    const/4 v1, 0x4

    .line 1270
    invoke-direct {v0, v1, v9}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    return-object v14

    :cond_6f
    const/4 v12, 0x5

    if-ne v6, v12, :cond_70

    .line 1282
    invoke-direct {v0, v12, v2}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    goto :goto_10

    .line 1286
    :cond_70
    invoke-direct {v0, v6, v2}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    .line 1288
    :goto_10
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_13

    :cond_71
    if-eqz v5, :cond_7c

    if-ne v1, v13, :cond_72

    const/4 v3, 0x2

    if-ne v2, v3, :cond_72

    const/4 v3, 0x3

    const/4 v5, 0x1

    .line 1295
    invoke-direct {v0, v5, v3}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    .line 1296
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f1204c4

    invoke-virtual {v0, v3}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_13

    :cond_72
    const/4 v3, 0x6

    if-ne v1, v3, :cond_73

    const/4 v3, 0x3

    if-ne v2, v3, :cond_73

    const/4 v5, 0x2

    .line 1300
    invoke-direct {v0, v5, v3}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    .line 1301
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f1204c5

    invoke-virtual {v0, v3}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_13

    :cond_73
    const/16 v3, 0xd

    if-ne v1, v3, :cond_74

    const/4 v3, 0x3

    if-ne v2, v3, :cond_74

    .line 1305
    invoke-direct {v0, v3, v3}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    .line 1306
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f1204c6

    invoke-virtual {v0, v3}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_13

    :cond_74
    const/16 v3, 0x14

    if-ne v1, v3, :cond_75

    const/4 v3, 0x3

    if-ne v2, v3, :cond_75

    const/4 v5, 0x4

    .line 1310
    invoke-direct {v0, v5, v3}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    .line 1311
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f1204c7

    invoke-virtual {v0, v3}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_13

    :cond_75
    const/4 v5, 0x1

    if-nez v2, :cond_76

    if-ne v1, v5, :cond_76

    .line 1313
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_76

    const/4 v9, 0x0

    .line 1315
    invoke-direct {v0, v5, v9}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    return-object v14

    :cond_76
    const/4 v9, 0x0

    if-nez v2, :cond_77

    const/16 v11, 0x8

    if-ne v1, v11, :cond_77

    .line 1318
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_77

    .line 1320
    invoke-direct {v0, v5, v9}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    return-object v14

    :cond_77
    if-nez v2, :cond_78

    const/16 v3, 0xf

    if-ne v1, v3, :cond_78

    .line 1323
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_78

    const/4 v3, 0x2

    .line 1325
    invoke-direct {v0, v3, v9}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    return-object v14

    :cond_78
    if-nez v2, :cond_79

    const/16 v3, 0x16

    if-ne v1, v3, :cond_79

    .line 1328
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_79

    const/4 v3, 0x3

    .line 1330
    invoke-direct {v0, v3, v9}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    return-object v14

    :cond_79
    if-nez v2, :cond_7a

    if-ne v1, v13, :cond_7a

    .line 1333
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7a

    const/4 v1, 0x4

    .line 1335
    invoke-direct {v0, v1, v9}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    return-object v14

    :cond_7a
    const/4 v12, 0x5

    if-ne v6, v12, :cond_7b

    .line 1347
    invoke-direct {v0, v12, v2}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    goto :goto_11

    .line 1351
    :cond_7b
    invoke-direct {v0, v6, v2}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    .line 1353
    :goto_11
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_13

    :cond_7c
    const/4 v5, 0x1

    if-nez v2, :cond_7d

    if-ne v1, v5, :cond_7d

    .line 1358
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7d

    const/4 v9, 0x0

    .line 1360
    invoke-direct {v0, v5, v9}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    return-object v14

    :cond_7d
    const/4 v9, 0x0

    if-nez v2, :cond_7e

    const/16 v11, 0x8

    if-ne v1, v11, :cond_7e

    .line 1363
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7e

    .line 1365
    invoke-direct {v0, v5, v9}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    return-object v14

    :cond_7e
    if-nez v2, :cond_7f

    const/16 v3, 0xf

    if-ne v1, v3, :cond_7f

    .line 1368
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7f

    const/4 v3, 0x2

    .line 1370
    invoke-direct {v0, v3, v9}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    return-object v14

    :cond_7f
    if-nez v2, :cond_80

    const/16 v3, 0x16

    if-ne v1, v3, :cond_80

    .line 1373
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_80

    const/4 v3, 0x3

    .line 1375
    invoke-direct {v0, v3, v9}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    return-object v14

    :cond_80
    if-nez v2, :cond_81

    if-ne v1, v13, :cond_81

    .line 1378
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_81

    const/4 v1, 0x4

    .line 1380
    invoke-direct {v0, v1, v9}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    return-object v14

    :cond_81
    const/4 v12, 0x5

    if-ne v6, v12, :cond_82

    .line 1390
    invoke-direct {v0, v12, v2}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    goto :goto_12

    .line 1394
    :cond_82
    invoke-direct {v0, v6, v2}, Lcom/app/orsozoxi/Katamaras;->loadingA7ad(II)V

    .line 1396
    :goto_12
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1407
    :goto_13
    const-string v1, "read from katamars el a7ad"

    return-object v1

    :cond_83
    const/4 v3, 0x3

    if-ne v1, v13, :cond_84

    if-ne v2, v3, :cond_84

    .line 1415
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f120151

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_14

    :cond_84
    const/16 v5, 0x1c

    if-ne v1, v5, :cond_85

    if-ne v2, v3, :cond_85

    .line 1419
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f120139

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_14

    :cond_85
    const/4 v4, 0x6

    const/4 v8, 0x4

    if-ne v1, v4, :cond_86

    if-ne v2, v8, :cond_86

    .line 1423
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f12012b

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_14

    :cond_86
    const/16 v4, 0xa

    if-ne v1, v4, :cond_87

    if-ne v2, v8, :cond_87

    .line 1427
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f120137

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_14

    :cond_87
    const/16 v4, 0xb

    if-ne v1, v4, :cond_88

    if-ne v2, v8, :cond_88

    .line 1431
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f120142

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_14

    :cond_88
    const/16 v3, 0xc

    if-ne v1, v3, :cond_89

    if-ne v2, v8, :cond_89

    .line 1435
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f120144

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_14

    :cond_89
    const/16 v4, 0xd

    if-ne v1, v4, :cond_8a

    if-ne v2, v8, :cond_8a

    .line 1439
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f120158

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_14

    :cond_8a
    const/16 v3, 0x15

    if-ne v1, v3, :cond_8b

    if-ne v2, v8, :cond_8b

    .line 1443
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f12012a

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_14

    :cond_8b
    const/16 v8, 0x8

    if-ne v1, v8, :cond_8c

    const/4 v12, 0x5

    if-ne v2, v12, :cond_8c

    .line 1447
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f120147

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_14

    :cond_8c
    const/16 v8, 0xa

    const/4 v4, 0x6

    if-ne v1, v8, :cond_8d

    if-ne v2, v4, :cond_8d

    .line 1451
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f120160

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_14

    :cond_8d
    if-ne v1, v13, :cond_8e

    if-ne v2, v4, :cond_8e

    .line 1455
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f12013b

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_14

    :cond_8e
    const/16 v3, 0x18

    if-ne v1, v3, :cond_8f

    const/16 v8, 0x8

    if-ne v2, v8, :cond_8f

    .line 1459
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f120148

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_14

    :cond_8f
    const/4 v5, 0x1

    const/16 v4, 0xb

    if-ne v1, v5, :cond_90

    if-ne v2, v4, :cond_90

    .line 1463
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f120129

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_14

    :cond_90
    const/16 v3, 0xd

    if-ne v1, v3, :cond_91

    if-ne v2, v4, :cond_91

    .line 1467
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f120169

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_14

    :cond_91
    const/16 v3, 0x10

    if-ne v1, v3, :cond_92

    if-ne v2, v4, :cond_92

    .line 1471
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f12013f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto :goto_14

    :cond_92
    const/4 v5, 0x1

    if-ne v1, v5, :cond_93

    if-nez v2, :cond_93

    .line 1475
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f120157

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto :goto_14

    :cond_93
    const/16 v3, 0x11

    if-ne v1, v3, :cond_94

    if-nez v2, :cond_94

    .line 1479
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f12015e

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto :goto_14

    :cond_94
    const/16 v3, 0x10

    if-ne v1, v3, :cond_95

    const/4 v3, 0x2

    if-ne v2, v3, :cond_96

    .line 1483
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f120166

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto :goto_14

    :cond_95
    const/4 v3, 0x2

    :cond_96
    const/16 v4, 0x10

    if-le v1, v4, :cond_97

    if-eq v2, v3, :cond_98

    :cond_97
    const/16 v5, 0x1c

    const/4 v3, 0x3

    if-ge v1, v5, :cond_99

    if-ne v2, v3, :cond_99

    .line 1487
    :cond_98
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f120165

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto :goto_14

    :cond_99
    const/16 v5, 0x1e

    if-ne v1, v5, :cond_9a

    if-ne v2, v3, :cond_9a

    .line 1491
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f120153

    invoke-virtual {v0, v4}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_14

    .line 1495
    :cond_9a
    iget-object v3, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v4, 0x7f12014b

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    .line 1549
    :goto_14
    invoke-direct/range {p0 .. p2}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 1550
    const-string v1, "read from katamars ayam"

    return-object v1

    :cond_9b
    :goto_15
    const/4 v12, 0x5

    if-ne v2, v12, :cond_9c

    const/16 v11, 0x8

    if-ne v1, v11, :cond_9c

    .line 605
    invoke-direct {v0, v11, v12}, Lcom/app/orsozoxi/Katamaras;->loadingAyam(II)V

    .line 606
    iget-object v1, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v2, 0x7f120147

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 607
    const-string v1, "read d7\'ol jesus el hykal from ayam katamars"

    return-object v1

    :cond_9c
    const/4 v3, 0x6

    .line 611
    invoke-virtual {v8, v3}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v4, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    sub-int/2addr v1, v2

    const/16 v18, 0x1

    add-int/lit8 v1, v1, 0x1

    .line 613
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "2"

    invoke-direct {v0, v2, v3}, Lcom/app/orsozoxi/Katamaras;->loadYounanData(Ljava/lang/String;Ljava/lang/String;)V

    .line 614
    const-string v2, "Thu"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9d

    .line 615
    iget-object v2, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v3, 0x7f12013d

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    goto :goto_16

    .line 617
    :cond_9d
    iget-object v2, v0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v3, 0x7f120168

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    .line 618
    :goto_16
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "read yunan we are in day="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public choosebook(I)Ljava/lang/String;
    .locals 1

    if-nez p1, :cond_0

    .line 3589
    const-string p1, "arabbible0"

    return-object p1

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 3593
    const-string p1, "arabbible1"

    return-object p1

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 3597
    const-string p1, "arabbible2"

    return-object p1

    :cond_2
    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    .line 3601
    const-string p1, "arabbible3"

    return-object p1

    :cond_3
    const/4 v0, 0x4

    if-ne p1, v0, :cond_4

    .line 3605
    const-string p1, "arabbible4"

    return-object p1

    :cond_4
    const/4 v0, 0x5

    if-ne p1, v0, :cond_5

    .line 3609
    const-string p1, "arabbible5"

    return-object p1

    :cond_5
    const/4 v0, 0x6

    if-ne p1, v0, :cond_6

    .line 3614
    const-string p1, "arabbible6"

    return-object p1

    :cond_6
    const/4 v0, 0x7

    if-ne p1, v0, :cond_7

    .line 3618
    const-string p1, "arabbible7"

    return-object p1

    :cond_7
    const/16 v0, 0x8

    if-ne p1, v0, :cond_8

    .line 3622
    const-string p1, "arabbible8"

    return-object p1

    :cond_8
    const/16 v0, 0x9

    if-ne p1, v0, :cond_9

    .line 3626
    const-string p1, "arabbible9"

    return-object p1

    :cond_9
    const/16 v0, 0xa

    if-ne p1, v0, :cond_a

    .line 3630
    const-string p1, "arabbible10"

    return-object p1

    :cond_a
    const/16 v0, 0xb

    if-ne p1, v0, :cond_b

    .line 3634
    const-string p1, "arabbible11"

    return-object p1

    :cond_b
    const/16 v0, 0xc

    if-ne p1, v0, :cond_c

    .line 3638
    const-string p1, "arabbible12"

    return-object p1

    :cond_c
    const/16 v0, 0xd

    if-ne p1, v0, :cond_d

    .line 3642
    const-string p1, "arabbible13"

    return-object p1

    :cond_d
    const/16 v0, 0xe

    if-ne p1, v0, :cond_e

    .line 3646
    const-string p1, "arabbible14"

    return-object p1

    :cond_e
    const/16 v0, 0xf

    if-ne p1, v0, :cond_f

    .line 3650
    const-string p1, "arabbible15"

    return-object p1

    :cond_f
    const/16 v0, 0x10

    if-ne p1, v0, :cond_10

    .line 3655
    const-string p1, "arabbible16"

    return-object p1

    :cond_10
    const/16 v0, 0x11

    if-ne p1, v0, :cond_11

    .line 3659
    const-string p1, "arabbible17"

    return-object p1

    :cond_11
    const/16 v0, 0x12

    if-ne p1, v0, :cond_12

    .line 3663
    const-string p1, "arabbible18"

    return-object p1

    :cond_12
    const/16 v0, 0x13

    if-ne p1, v0, :cond_13

    .line 3667
    const-string p1, "arabbible19"

    return-object p1

    :cond_13
    const/16 v0, 0x14

    if-ne p1, v0, :cond_14

    .line 3671
    const-string p1, "arabbible20"

    return-object p1

    :cond_14
    const/16 v0, 0x15

    if-ne p1, v0, :cond_15

    .line 3675
    const-string p1, "arabbible21"

    return-object p1

    :cond_15
    const/16 v0, 0x16

    if-ne p1, v0, :cond_16

    .line 3679
    const-string p1, "arabbible22"

    return-object p1

    :cond_16
    const/16 v0, 0x17

    if-ne p1, v0, :cond_17

    .line 3683
    const-string p1, "arabbible23"

    return-object p1

    :cond_17
    const/16 v0, 0x18

    if-ne p1, v0, :cond_18

    .line 3687
    const-string p1, "arabbible24"

    return-object p1

    :cond_18
    const/16 v0, 0x19

    if-ne p1, v0, :cond_19

    .line 3691
    const-string p1, "arabbible25"

    return-object p1

    :cond_19
    const/16 v0, 0x1a

    if-ne p1, v0, :cond_1a

    .line 3696
    const-string p1, "arabbible26"

    return-object p1

    :cond_1a
    const/16 v0, 0x1b

    if-ne p1, v0, :cond_1b

    .line 3700
    const-string p1, "arabbible27"

    return-object p1

    :cond_1b
    const/16 v0, 0x1c

    if-ne p1, v0, :cond_1c

    .line 3704
    const-string p1, "arabbible28"

    return-object p1

    :cond_1c
    const/16 v0, 0x1d

    if-ne p1, v0, :cond_1d

    .line 3708
    const-string p1, "arabbible29"

    return-object p1

    :cond_1d
    const/16 v0, 0x1e

    if-ne p1, v0, :cond_1e

    .line 3712
    const-string p1, "arabbible30"

    return-object p1

    :cond_1e
    const/16 v0, 0x1f

    if-ne p1, v0, :cond_1f

    .line 3716
    const-string p1, "arabbible31"

    return-object p1

    :cond_1f
    const/16 v0, 0x20

    if-ne p1, v0, :cond_20

    .line 3720
    const-string p1, "arabbible32"

    return-object p1

    :cond_20
    const/16 v0, 0x21

    if-ne p1, v0, :cond_21

    .line 3724
    const-string p1, "arabbible33"

    return-object p1

    :cond_21
    const/16 v0, 0x22

    if-ne p1, v0, :cond_22

    .line 3728
    const-string p1, "arabbible34"

    return-object p1

    :cond_22
    const/16 v0, 0x23

    if-ne p1, v0, :cond_23

    .line 3732
    const-string p1, "arabbible35"

    return-object p1

    :cond_23
    const/16 v0, 0x24

    if-ne p1, v0, :cond_24

    .line 3736
    const-string p1, "arabbible36"

    return-object p1

    :cond_24
    const/16 v0, 0x25

    if-ne p1, v0, :cond_25

    .line 3740
    const-string p1, "arabbible37"

    return-object p1

    :cond_25
    const/16 v0, 0x26

    if-ne p1, v0, :cond_26

    .line 3744
    const-string p1, "arabbible38"

    return-object p1

    :cond_26
    const/16 v0, 0x27

    if-ne p1, v0, :cond_27

    .line 3748
    const-string p1, "arabbible39"

    return-object p1

    :cond_27
    const/16 v0, 0x28

    if-ne p1, v0, :cond_28

    .line 3752
    const-string p1, "arabbible40"

    return-object p1

    :cond_28
    const/16 v0, 0x29

    if-ne p1, v0, :cond_29

    .line 3756
    const-string p1, "arabbible41"

    return-object p1

    :cond_29
    const/16 v0, 0x2a

    if-ne p1, v0, :cond_2a

    .line 3760
    const-string p1, "arabbible42"

    return-object p1

    :cond_2a
    const/16 v0, 0x2b

    if-ne p1, v0, :cond_2b

    .line 3764
    const-string p1, "arabbible43"

    return-object p1

    :cond_2b
    const/16 v0, 0x2c

    if-ne p1, v0, :cond_2c

    .line 3768
    const-string p1, "arabbible44"

    return-object p1

    :cond_2c
    const/16 v0, 0x2d

    if-ne p1, v0, :cond_2d

    .line 3772
    const-string p1, "arabbible45"

    return-object p1

    :cond_2d
    const/16 v0, 0x2e

    if-ne p1, v0, :cond_2e

    .line 3777
    const-string p1, "arabbible46"

    return-object p1

    :cond_2e
    const/16 v0, 0x2f

    if-ne p1, v0, :cond_2f

    .line 3781
    const-string p1, "arabbible47"

    return-object p1

    :cond_2f
    const/16 v0, 0x30

    if-ne p1, v0, :cond_30

    .line 3785
    const-string p1, "arabbible48"

    return-object p1

    :cond_30
    const/16 v0, 0x31

    if-ne p1, v0, :cond_31

    .line 3789
    const-string p1, "arabbible49"

    return-object p1

    :cond_31
    const/16 v0, 0x32

    if-ne p1, v0, :cond_32

    .line 3793
    const-string p1, "arabbible50"

    return-object p1

    :cond_32
    const/16 v0, 0x33

    if-ne p1, v0, :cond_33

    .line 3797
    const-string p1, "arabbible51"

    return-object p1

    :cond_33
    const/16 v0, 0x34

    if-ne p1, v0, :cond_34

    .line 3801
    const-string p1, "arabbible52"

    return-object p1

    :cond_34
    const/16 v0, 0x35

    if-ne p1, v0, :cond_35

    .line 3805
    const-string p1, "arabbible53"

    return-object p1

    :cond_35
    const/16 v0, 0x36

    if-ne p1, v0, :cond_36

    .line 3809
    const-string p1, "arabbible54"

    return-object p1

    :cond_36
    const/16 v0, 0x37

    if-ne p1, v0, :cond_37

    .line 3813
    const-string p1, "arabbible55"

    return-object p1

    :cond_37
    const/16 v0, 0x38

    if-ne p1, v0, :cond_38

    .line 3818
    const-string p1, "arabbible56"

    return-object p1

    :cond_38
    const/16 v0, 0x39

    if-ne p1, v0, :cond_39

    .line 3822
    const-string p1, "arabbible57"

    return-object p1

    :cond_39
    const/16 v0, 0x3a

    if-ne p1, v0, :cond_3a

    .line 3826
    const-string p1, "arabbible58"

    return-object p1

    :cond_3a
    const/16 v0, 0x3b

    if-ne p1, v0, :cond_3b

    .line 3830
    const-string p1, "arabbible59"

    return-object p1

    :cond_3b
    const/16 v0, 0x3c

    if-ne p1, v0, :cond_3c

    .line 3834
    const-string p1, "arabbible60"

    return-object p1

    :cond_3c
    const/16 v0, 0x3d

    if-ne p1, v0, :cond_3d

    .line 3838
    const-string p1, "arabbible61"

    return-object p1

    :cond_3d
    const/16 v0, 0x3e

    if-ne p1, v0, :cond_3e

    .line 3842
    const-string p1, "arabbible62"

    return-object p1

    :cond_3e
    const/16 v0, 0x3f

    if-ne p1, v0, :cond_3f

    .line 3846
    const-string p1, "arabbible63"

    return-object p1

    :cond_3f
    const/16 v0, 0x40

    if-ne p1, v0, :cond_40

    .line 3850
    const-string p1, "arabbible64"

    return-object p1

    :cond_40
    const/16 v0, 0x41

    if-ne p1, v0, :cond_41

    .line 3854
    const-string p1, "arabbible65"

    return-object p1

    :cond_41
    const/16 v0, 0x42

    if-ne p1, v0, :cond_42

    .line 3859
    const-string p1, "arabbible66"

    return-object p1

    :cond_42
    const/16 v0, 0x43

    if-ne p1, v0, :cond_43

    .line 3863
    const-string p1, "arabbible67"

    return-object p1

    :cond_43
    const/16 v0, 0x44

    if-ne p1, v0, :cond_44

    .line 3867
    const-string p1, "arabbible68"

    return-object p1

    :cond_44
    const/16 v0, 0x45

    if-ne p1, v0, :cond_45

    .line 3871
    const-string p1, "arabbible69"

    return-object p1

    :cond_45
    const/16 v0, 0x46

    if-ne p1, v0, :cond_46

    .line 3875
    const-string p1, "arabbible70"

    return-object p1

    :cond_46
    const/16 v0, 0x47

    if-ne p1, v0, :cond_47

    .line 3879
    const-string p1, "arabbible71"

    return-object p1

    :cond_47
    const/16 v0, 0x48

    if-ne p1, v0, :cond_48

    .line 3883
    const-string p1, "arabbible72"

    return-object p1

    .line 3885
    :cond_48
    const-string p1, ""

    return-object p1
.end method

.method public getOrthodoxEaster(I)Ljava/util/Calendar;
    .locals 6

    .line 504
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 506
    rem-int/lit8 v1, p1, 0x4

    .line 507
    rem-int/lit8 v2, p1, 0x7

    .line 508
    rem-int/lit8 v3, p1, 0x13

    mul-int/lit8 v3, v3, 0x13

    add-int/lit8 v3, v3, 0xf

    .line 509
    rem-int/lit8 v3, v3, 0x1e

    const/4 v4, 0x2

    mul-int/2addr v1, v4

    const/4 v5, 0x4

    mul-int/2addr v2, v5

    add-int/2addr v1, v2

    mul-int/lit8 v2, v3, 0x6

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x6

    .line 510
    rem-int/lit8 v1, v1, 0x7

    add-int/2addr v1, v3

    add-int/lit8 v2, v1, 0xd

    const/16 v3, 0x27

    if-le v2, v3, :cond_0

    add-int/lit8 v1, v1, -0x1a

    .line 515
    invoke-virtual {v0, p1, v5, v1}, Ljava/util/Calendar;->set(III)V

    return-object v0

    :cond_0
    const/16 v3, 0x9

    if-le v2, v3, :cond_1

    add-int/2addr v1, v5

    const/4 v2, 0x3

    .line 518
    invoke-virtual {v0, p1, v2, v1}, Ljava/util/Calendar;->set(III)V

    return-object v0

    :cond_1
    add-int/lit8 v1, v1, 0x23

    .line 521
    invoke-virtual {v0, p1, v4, v1}, Ljava/util/Calendar;->set(III)V

    return-object v0
.end method

.method public getmonth(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 3527
    const-string p1, "jan"

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 3531
    const-string p1, "feb"

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 3535
    const-string p1, "Mar"

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 3539
    const-string p1, "Apr"

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    .line 3543
    const-string p1, "May"

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    .line 3547
    const-string p1, "Jun"

    return-object p1

    :cond_5
    const/4 v0, 0x7

    if-ne p1, v0, :cond_6

    .line 3551
    const-string p1, "Jul"

    return-object p1

    :cond_6
    const/16 v0, 0x8

    if-ne p1, v0, :cond_7

    .line 3555
    const-string p1, "Aug"

    return-object p1

    :cond_7
    const/16 v0, 0x9

    if-ne p1, v0, :cond_8

    .line 3559
    const-string p1, "Sep"

    return-object p1

    :cond_8
    const/16 v0, 0xa

    if-ne p1, v0, :cond_9

    .line 3563
    const-string p1, "Oct"

    return-object p1

    :cond_9
    const/16 v0, 0xb

    if-ne p1, v0, :cond_a

    .line 3567
    const-string p1, "Nov"

    return-object p1

    :cond_a
    const/16 v0, 0xc

    if-ne p1, v0, :cond_b

    .line 3571
    const-string p1, "Dec"

    return-object p1

    .line 3573
    :cond_b
    const-string p1, ""

    return-object p1
.end method

.method public getmonthArabic(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const p1, 0x7f12025f

    .line 3417
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    const p1, 0x7f120263

    .line 3421
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    const p1, 0x7f120264

    .line 3425
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    const p1, 0x7f120265

    .line 3429
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    const p1, 0x7f120266

    .line 3433
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    const p1, 0x7f120267

    .line 3437
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5
    const/4 v0, 0x7

    if-ne p1, v0, :cond_6

    const p1, 0x7f120268

    .line 3441
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_6
    const/16 v0, 0x8

    if-ne p1, v0, :cond_7

    const p1, 0x7f120269

    .line 3445
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/16 v0, 0x9

    if-ne p1, v0, :cond_8

    const p1, 0x7f12026a

    .line 3449
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_8
    const/16 v0, 0xa

    if-ne p1, v0, :cond_9

    const p1, 0x7f120260

    .line 3453
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9
    const/16 v0, 0xb

    if-ne p1, v0, :cond_a

    const p1, 0x7f120261

    .line 3457
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_a
    const/16 v0, 0xc

    if-ne p1, v0, :cond_b

    const p1, 0x7f120262

    .line 3461
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 3463
    :cond_b
    const-string p1, ""

    return-object p1
.end method

.method public getmonthCoptic(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const p1, 0x7f120064

    .line 3470
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    const p1, 0x7f120069

    .line 3474
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    const p1, 0x7f12006a

    .line 3478
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    const p1, 0x7f12006b

    .line 3482
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    const p1, 0x7f12006c

    .line 3486
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    const p1, 0x7f12006d

    .line 3490
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5
    const/4 v0, 0x7

    if-ne p1, v0, :cond_6

    const p1, 0x7f12006e

    .line 3494
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_6
    const/16 v0, 0x8

    if-ne p1, v0, :cond_7

    const p1, 0x7f12006f

    .line 3498
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/16 v0, 0x9

    if-ne p1, v0, :cond_8

    const p1, 0x7f120070

    .line 3502
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_8
    const/16 v0, 0xa

    if-ne p1, v0, :cond_9

    const p1, 0x7f120065

    .line 3506
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9
    const/16 v0, 0xb

    if-ne p1, v0, :cond_a

    const p1, 0x7f120066

    .line 3510
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_a
    const/16 v0, 0xc

    if-ne p1, v0, :cond_b

    const p1, 0x7f120067

    .line 3514
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b
    const/16 v0, 0xd

    if-ne p1, v0, :cond_c

    const p1, 0x7f120068

    .line 3518
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 3520
    :cond_c
    const-string p1, ""

    return-object p1
.end method

.method synthetic lambda$loadSoomData$0$com-app-orsozoxi-Katamaras(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 4879
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/app/orsozoxi/Katamaras;->loadingSoom(II)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$loadSoomData$1$com-app-orsozoxi-Katamaras(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 4885
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->legendList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const p1, 0x7f09037d

    .line 4886
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 4887
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->bibleAdapter:Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->notifyDataSetChanged()V

    .line 4888
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setSelection(I)V

    return-void
.end method

.method public loadKatamarasFromExcel(Ljava/lang/String;)V
    .locals 65

    move-object/from16 v1, p0

    .line 4125
    const-string v0, "newKat"

    const-string v2, ""

    const/4 v3, 0x1

    :try_start_0
    iput-boolean v3, v1, Lcom/app/orsozoxi/Katamaras;->isReadSoomKeber:Z

    .line 4127
    new-instance v4, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-direct {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;-><init>()V

    iput-object v4, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    .line 4130
    invoke-virtual {v1}, Lcom/app/orsozoxi/Katamaras;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    move-object/from16 v5, p1

    invoke-virtual {v4, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    .line 4133
    new-instance v5, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v5, v4}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 4136
    new-instance v4, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {v4, v5}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 v5, 0x0

    .line 4139
    invoke-virtual {v4, v5}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object v4

    .line 4141
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 4143
    new-instance v7, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v7}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    .line 4146
    new-instance v8, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v8}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    .line 4149
    new-instance v9, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v9}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    .line 4153
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 4154
    new-instance v11, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    .line 4158
    new-instance v12, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v12}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    .line 4161
    new-instance v13, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v13}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    .line 4164
    new-instance v14, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v14}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    .line 4168
    new-instance v15, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v15}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    .line 4172
    new-instance v5, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v5}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    .line 4176
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    move-object/from16 v16, v4

    .line 4180
    new-instance v4, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    move-object/from16 v17, v6

    .line 4183
    new-instance v6, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v6}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    move-object/from16 v18, v11

    .line 4186
    new-instance v11, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    move-object/from16 v19, v6

    .line 4190
    new-instance v6, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v6}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    move-object/from16 v20, v4

    .line 4194
    new-instance v4, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    move-object/from16 v21, v11

    .line 4198
    new-instance v11, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    move-object/from16 v22, v11

    .line 4201
    new-instance v11, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    move-object/from16 v23, v11

    .line 4204
    new-instance v11, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    move-object/from16 v24, v11

    .line 4209
    new-instance v11, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    move-object/from16 v25, v11

    .line 4212
    new-instance v11, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    move-object/from16 v26, v11

    .line 4215
    new-instance v11, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    .line 4222
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object v16

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x0

    const/16 v56, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    .line 4223
    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v59

    if-eqz v59, :cond_62

    .line 4224
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v59

    check-cast v59, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 4225
    invoke-virtual/range {v59 .. v59}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object v59

    move-object/from16 v60, v11

    move-object/from16 v11, v17

    move-object/from16 v17, v4

    move-object/from16 v4, v18

    .line 4226
    :goto_1
    invoke-interface/range {v59 .. v59}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_61

    .line 4227
    invoke-interface/range {v59 .. v59}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 4231
    const-string v61, "orsozoxi"

    move-object/from16 v62, v6

    invoke-virtual/range {v61 .. v61}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    move-object/from16 v61, v3

    .line 4232
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v3

    .line 4231
    invoke-static {v1, v6, v3}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "\n"

    .line 4232
    invoke-virtual {v3, v6, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 4234
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4235
    const-string v6, "++++++++++"

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4237
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    move-object/from16 v63, v5

    iget v5, v1, Lcom/app/orsozoxi/Katamaras;->idAndFontColumn:I

    if-ne v6, v5, :cond_0

    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getRowIndex()I

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_0

    .line 4238
    iget-object v5, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setNumber(Ljava/lang/String;)V

    :goto_2
    move-object/from16 v6, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v6

    move-object/from16 v64, v2

    :goto_3
    move-object/from16 v6, v25

    move-object/from16 v2, v60

    goto/16 :goto_5

    .line 4240
    :cond_0
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->idAndFontColumn:I

    if-ne v5, v6, :cond_3

    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getRowIndex()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_3

    .line 4242
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    .line 4243
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_4

    .line 4248
    :cond_1
    iget-object v5, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setFontID(Ljava/lang/String;)V

    goto :goto_2

    .line 4245
    :cond_2
    :goto_4
    iget-object v3, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3, v2}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setFontID(Ljava/lang/String;)V

    goto :goto_2

    .line 4252
    :cond_3
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_5

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_5

    const-string/jumbo v5, "\u0645\u0642\u062f\u0645\u0629 \u0627\u0646\u062c\u064a\u0644 \u0639\u0634\u064a\u0629"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 4254
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 4255
    invoke-virtual {v7, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v6, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v6

    move-object/from16 v64, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v27, 0x1

    :goto_5
    move-object/from16 v25, v21

    :goto_6
    move-object/from16 v21, v7

    :cond_4
    :goto_7
    const/4 v7, 0x1

    goto/16 :goto_15

    :cond_5
    if-eqz v27, :cond_6

    .line 4257
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v5, v6, :cond_6

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_6

    .line 4259
    invoke-virtual {v7, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    .line 4260
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 4261
    iget-object v3, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3, v7}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setAshyaBibleInto(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v6, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v6

    move-object/from16 v64, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v27, 0x0

    goto :goto_5

    .line 4265
    :cond_6
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_7

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_7

    const-string/jumbo v5, "\u0645\u0632\u0645\u0648\u0631 \u0639\u0634\u064a\u0629"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 4267
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 4268
    invoke-virtual {v8, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v6, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v6

    move-object/from16 v64, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v28, 0x1

    goto/16 :goto_5

    :cond_7
    if-eqz v28, :cond_8

    .line 4270
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v5, v6, :cond_8

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_8

    .line 4271
    invoke-virtual {v8, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_8
    if-eqz v28, :cond_9

    .line 4273
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    if-ne v5, v6, :cond_9

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_9

    .line 4275
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4276
    invoke-virtual {v8, v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setContentParts(Ljava/util/ArrayList;)V

    .line 4277
    iget-object v3, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3, v8}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setAshyaMzmor(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v6, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v6

    move-object/from16 v64, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v28, 0x0

    goto/16 :goto_5

    .line 4282
    :cond_9
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v64, v2

    const-string/jumbo v2, "\u062e\u062a\u0627\u0645"

    if-ne v5, v6, :cond_a

    :try_start_1
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_a

    const-string/jumbo v5, "\u0627\u0646\u062c\u064a\u0644 \u0639\u0634\u064a\u0629"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a

    .line 4284
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 4285
    invoke-virtual {v9, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v29, 0x1

    goto/16 :goto_5

    :cond_a
    if-eqz v29, :cond_b

    .line 4287
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v5, v6, :cond_b

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_b

    .line 4288
    invoke-virtual {v9, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    :goto_8
    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    goto/16 :goto_3

    :cond_b
    if-eqz v29, :cond_c

    .line 4290
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    if-ne v5, v6, :cond_c

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_c

    .line 4291
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 4293
    :cond_c
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_d

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_d

    const-string/jumbo v5, "\u062e\u062a\u0627\u0645 \u0627\u0646\u062c\u064a\u0644 \u0639\u0634\u064a\u0629"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_d

    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v29, 0x0

    const/16 v30, 0x1

    goto/16 :goto_5

    :cond_d
    if-eqz v30, :cond_e

    .line 4297
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v5, v6, :cond_e

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_e

    .line 4299
    invoke-virtual {v9, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setEnd(Ljava/lang/String;)V

    .line 4300
    invoke-virtual {v9, v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setContentParts(Ljava/util/ArrayList;)V

    .line 4301
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v9}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setAshyaBible(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v30, 0x0

    goto/16 :goto_5

    .line 4305
    :cond_e
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_f

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_f

    const-string/jumbo v5, "\u0627\u0644\u0646\u0628\u0648\u0627\u062a"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_f

    .line 4307
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 4308
    new-instance v4, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-direct {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;-><init>()V

    .line 4309
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v31, 0x1

    goto/16 :goto_5

    :cond_f
    if-eqz v31, :cond_10

    .line 4311
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v5, v6, :cond_10

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_10

    .line 4312
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    goto/16 :goto_8

    :cond_10
    if-eqz v31, :cond_11

    .line 4314
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    if-ne v5, v6, :cond_11

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_11

    .line 4315
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_8

    .line 4317
    :cond_11
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_12

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_12

    const-string/jumbo v5, "\u062e\u062a\u0627\u0645 \u0627\u0644\u0646\u0628\u0648\u0627\u062a"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_12

    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v31, 0x0

    const/16 v32, 0x1

    goto/16 :goto_5

    :cond_12
    if-eqz v32, :cond_13

    .line 4321
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v5, v6, :cond_13

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_13

    .line 4323
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setEnd(Ljava/lang/String;)V

    .line 4324
    invoke-virtual {v4, v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setContentParts(Ljava/util/ArrayList;)V

    .line 4326
    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v32, 0x0

    goto/16 :goto_5

    .line 4330
    :cond_13
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_14

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_14

    const-string/jumbo v5, "\u0645\u0642\u062f\u0645\u0629 \u0627\u0646\u062c\u064a\u0644 \u0628\u0627\u0643\u0631"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_14

    .line 4332
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 4333
    invoke-virtual {v12, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v33, 0x1

    goto/16 :goto_5

    :cond_14
    if-eqz v33, :cond_15

    .line 4335
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v5, v6, :cond_15

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_15

    .line 4337
    invoke-virtual {v12, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    .line 4338
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 4339
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v12}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setBakerBibleInto(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v33, 0x0

    goto/16 :goto_5

    .line 4343
    :cond_15
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_16

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_16

    const-string/jumbo v5, "\u0645\u0632\u0645\u0648\u0631 \u0628\u0627\u0643\u0631"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_16

    .line 4345
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 4346
    invoke-virtual {v13, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v34, 0x1

    goto/16 :goto_5

    :cond_16
    if-eqz v34, :cond_17

    .line 4348
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v5, v6, :cond_17

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_17

    .line 4349
    invoke-virtual {v13, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    goto/16 :goto_8

    :cond_17
    if-eqz v34, :cond_18

    .line 4351
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    if-ne v5, v6, :cond_18

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_18

    .line 4353
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4354
    invoke-virtual {v13, v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setContentParts(Ljava/util/ArrayList;)V

    .line 4355
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v13}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setBakerMzmor(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v34, 0x0

    goto/16 :goto_5

    .line 4360
    :cond_18
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_19

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_19

    const-string/jumbo v5, "\u0627\u0646\u062c\u064a\u0644 \u0628\u0627\u0643\u0631"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_19

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_19

    .line 4362
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 4363
    invoke-virtual {v14, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v35, 0x1

    goto/16 :goto_5

    :cond_19
    if-eqz v35, :cond_1a

    .line 4365
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v5, v6, :cond_1a

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_1a

    .line 4366
    invoke-virtual {v14, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    goto/16 :goto_8

    :cond_1a
    if-eqz v35, :cond_1b

    .line 4368
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    if-ne v5, v6, :cond_1b

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_1b

    .line 4369
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_8

    .line 4371
    :cond_1b
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_1c

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_1c

    const-string/jumbo v5, "\u062e\u062a\u0627\u0645 \u0627\u0646\u062c\u064a\u0644 \u0628\u0627\u0643\u0631"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1c

    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v35, 0x0

    const/16 v36, 0x1

    goto/16 :goto_5

    :cond_1c
    if-eqz v36, :cond_1d

    .line 4375
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v5, v6, :cond_1d

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_1d

    .line 4377
    invoke-virtual {v14, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setEnd(Ljava/lang/String;)V

    .line 4378
    invoke-virtual {v14, v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setContentParts(Ljava/util/ArrayList;)V

    .line 4379
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v14}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setBakerBible(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v36, 0x0

    goto/16 :goto_5

    .line 4383
    :cond_1d
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_1e

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_1e

    const-string/jumbo v5, "\u0627\u0644\u0628\u0648\u0644\u0633"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1e

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1e

    .line 4385
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 4386
    invoke-virtual {v15, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v37, 0x1

    goto/16 :goto_5

    :cond_1e
    if-eqz v37, :cond_1f

    .line 4388
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v5, v6, :cond_1f

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_1f

    .line 4389
    invoke-virtual {v15, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    goto/16 :goto_8

    :cond_1f
    if-eqz v37, :cond_20

    .line 4391
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    if-ne v5, v6, :cond_20

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_20

    .line 4392
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_8

    .line 4394
    :cond_20
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_21

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_21

    const-string/jumbo v5, "\u062e\u062a\u0627\u0645 \u0627\u0644\u0628\u0648\u0644\u0633"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_21

    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v37, 0x0

    const/16 v38, 0x1

    goto/16 :goto_5

    :cond_21
    if-eqz v38, :cond_22

    .line 4398
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v5, v6, :cond_22

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_22

    .line 4400
    invoke-virtual {v15, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setEnd(Ljava/lang/String;)V

    .line 4401
    invoke-virtual {v15, v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setContentParts(Ljava/util/ArrayList;)V

    .line 4402
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v15}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setBoles(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v2, v63

    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v38, 0x0

    goto/16 :goto_5

    .line 4406
    :cond_22
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_23

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_23

    const-string/jumbo v5, "\u0627\u0644\u0643\u0627\u062b\u0648\u0644\u064a\u0643\u0648\u0646"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_23

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_23

    .line 4408
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v5, v63

    .line 4409
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v63, v4

    move-object/from16 v6, v25

    move-object/from16 v4, v26

    move-object/from16 v2, v60

    const/16 v39, 0x1

    goto :goto_a

    :cond_23
    move-object/from16 v5, v63

    if-eqz v39, :cond_24

    .line 4411
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    move-object/from16 v63, v4

    iget v4, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v6, v4, :cond_25

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_25

    .line 4412
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    :goto_9
    move-object/from16 v6, v25

    move-object/from16 v4, v26

    move-object/from16 v2, v60

    goto :goto_a

    :cond_24
    move-object/from16 v63, v4

    :cond_25
    if-eqz v39, :cond_26

    .line 4414
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    if-ne v4, v6, :cond_26

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_26

    .line 4415
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 4417
    :cond_26
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v4, v6, :cond_27

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_27

    const-string/jumbo v4, "\u062e\u062a\u0627\u0645 \u0627\u0644\u0643\u0627\u062b\u0648\u0644\u064a\u0643\u0648\u0646"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_27

    move-object/from16 v6, v25

    move-object/from16 v4, v26

    move-object/from16 v2, v60

    const/16 v39, 0x0

    const/16 v40, 0x1

    :goto_a
    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v25, v21

    move-object/from16 v20, v24

    move-object/from16 v21, v7

    move-object/from16 v24, v23

    const/4 v7, 0x1

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v62

    move-object/from16 v62, v61

    move-object/from16 v61, v5

    goto/16 :goto_15

    :cond_27
    if-eqz v40, :cond_28

    .line 4421
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v4, v6, :cond_28

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_28

    .line 4423
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setEnd(Ljava/lang/String;)V

    .line 4424
    invoke-virtual {v5, v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setContentParts(Ljava/util/ArrayList;)V

    .line 4425
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v5}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setKathelekon(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v6, v25

    move-object/from16 v4, v26

    move-object/from16 v2, v60

    const/16 v40, 0x0

    goto :goto_a

    .line 4429
    :cond_28
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v4, v6, :cond_29

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_29

    const-string/jumbo v4, "\u0627\u0644\u0627\u0628\u0631\u0643\u0633\u064a\u0633"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_29

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_29

    .line 4431
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v4, v61

    .line 4432
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v2, v62

    move-object/from16 v62, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v2

    move-object/from16 v61, v5

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v41, 0x1

    goto/16 :goto_5

    :cond_29
    move-object/from16 v4, v61

    if-eqz v41, :cond_2a

    .line 4434
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    move-object/from16 v61, v5

    iget v5, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v6, v5, :cond_2b

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_2b

    .line 4435
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    :goto_b
    move-object/from16 v2, v62

    move-object/from16 v62, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v2

    goto/16 :goto_3

    :cond_2a
    move-object/from16 v61, v5

    :cond_2b
    if-eqz v41, :cond_2c

    .line 4437
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    if-ne v5, v6, :cond_2c

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_2c

    .line 4438
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 4440
    :cond_2c
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_2d

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_2d

    const-string/jumbo v5, "\u062e\u062a\u0627\u0645 \u0627\u0644\u0627\u0628\u0631\u0643\u0633\u064a\u0633"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2d

    move-object/from16 v2, v62

    move-object/from16 v62, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v41, 0x0

    const/16 v42, 0x1

    goto/16 :goto_5

    :cond_2d
    if-eqz v42, :cond_2e

    .line 4444
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v5, v6, :cond_2e

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_2e

    .line 4446
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setEnd(Ljava/lang/String;)V

    .line 4447
    invoke-virtual {v4, v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setContentParts(Ljava/util/ArrayList;)V

    .line 4448
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setEbraksis(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v2, v62

    move-object/from16 v62, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v42, 0x0

    goto/16 :goto_5

    .line 4453
    :cond_2e
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_2f

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_2f

    const-string/jumbo v5, "\u0627\u0646\u062c\u064a\u0644 \u0627\u0644\u0642\u062f\u0627\u0633 \u0627\u0644\u062b\u0627\u0646\u064a"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2f

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2f

    .line 4455
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v5, v62

    .line 4456
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v62, v4

    move-object/from16 v6, v25

    move-object/from16 v4, v26

    move-object/from16 v2, v60

    const/16 v43, 0x1

    goto :goto_d

    :cond_2f
    move-object/from16 v5, v62

    if-eqz v43, :cond_30

    .line 4458
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    move-object/from16 v62, v4

    iget v4, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v6, v4, :cond_31

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_31

    .line 4459
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    :goto_c
    move-object/from16 v6, v25

    move-object/from16 v4, v26

    move-object/from16 v2, v60

    goto :goto_d

    :cond_30
    move-object/from16 v62, v4

    :cond_31
    if-eqz v43, :cond_32

    .line 4461
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    if-ne v4, v6, :cond_32

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_32

    .line 4462
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 4464
    :cond_32
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v4, v6, :cond_33

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_33

    const-string/jumbo v4, "\u062e\u062a\u0627\u0645 \u0627\u0646\u062c\u064a\u0644 \u0627\u0644\u0642\u062f\u0627\u0633 \u0627\u0644\u062b\u0627\u0646\u064a"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_33

    move-object/from16 v6, v25

    move-object/from16 v4, v26

    move-object/from16 v2, v60

    const/16 v43, 0x0

    const/16 v44, 0x1

    :goto_d
    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v25, v21

    move-object/from16 v20, v24

    move-object/from16 v21, v7

    move-object/from16 v24, v23

    const/4 v7, 0x1

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v5

    goto/16 :goto_15

    :cond_33
    if-eqz v44, :cond_34

    .line 4468
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v4, v6, :cond_34

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_34

    .line 4470
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setEnd(Ljava/lang/String;)V

    .line 4471
    invoke-virtual {v5, v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setContentParts(Ljava/util/ArrayList;)V

    .line 4472
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v5}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setKodasBible2(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v6, v25

    move-object/from16 v4, v26

    move-object/from16 v2, v60

    const/16 v44, 0x0

    goto :goto_d

    .line 4476
    :cond_34
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v4, v6, :cond_35

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_35

    const-string/jumbo v4, "\u0627\u0646\u062c\u064a\u0644 \u0627\u0644\u0642\u062f\u0627\u0633 \u0627\u0644\u062b\u0627\u0644\u062b"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_35

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_35

    .line 4478
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v4, v17

    .line 4479
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v2, v22

    move-object/from16 v22, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v2

    move-object/from16 v17, v5

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v45, 0x1

    goto/16 :goto_5

    :cond_35
    move-object/from16 v4, v17

    if-eqz v45, :cond_36

    .line 4481
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    move-object/from16 v17, v5

    iget v5, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v6, v5, :cond_37

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_37

    .line 4482
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    :goto_e
    move-object/from16 v2, v22

    move-object/from16 v22, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v2

    goto/16 :goto_3

    :cond_36
    move-object/from16 v17, v5

    :cond_37
    if-eqz v45, :cond_38

    .line 4484
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    if-ne v5, v6, :cond_38

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_38

    .line 4485
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 4487
    :cond_38
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_39

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_39

    const-string/jumbo v5, "\u062e\u062a\u0627\u0645 \u0627\u0646\u062c\u064a\u0644 \u0627\u0644\u0642\u062f\u0627\u0633 \u0627\u0644\u062b\u0627\u0644\u062b"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_39

    move-object/from16 v2, v22

    move-object/from16 v22, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v45, 0x0

    const/16 v46, 0x1

    goto/16 :goto_5

    :cond_39
    if-eqz v46, :cond_3a

    .line 4491
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v5, v6, :cond_3a

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_3a

    .line 4493
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setEnd(Ljava/lang/String;)V

    .line 4494
    invoke-virtual {v4, v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setContentParts(Ljava/util/ArrayList;)V

    .line 4495
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setKodasBible3(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v2, v22

    move-object/from16 v22, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v46, 0x0

    goto/16 :goto_5

    .line 4500
    :cond_3a
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_3b

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_3b

    const-string/jumbo v5, "\u0645\u0642\u062f\u0645\u0629 \u0627\u0646\u062c\u064a\u0644 \u0627\u0644\u0642\u062f\u0627\u0633 \u0627\u0644\u0631\u0627\u0628\u0639"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3b

    .line 4502
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v5, v22

    .line 4503
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v22, v4

    move-object/from16 v6, v25

    move-object/from16 v4, v26

    move-object/from16 v2, v60

    const/16 v47, 0x1

    :goto_f
    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v25, v21

    move-object/from16 v20, v24

    move-object/from16 v21, v7

    move-object/from16 v24, v23

    const/4 v7, 0x1

    move-object/from16 v23, v5

    goto/16 :goto_15

    :cond_3b
    move-object/from16 v5, v22

    if-eqz v47, :cond_3c

    .line 4505
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    move-object/from16 v22, v4

    iget v4, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v6, v4, :cond_3d

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_3d

    .line 4507
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    .line 4508
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 4509
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v5}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setKodasBibleInto4(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v6, v25

    move-object/from16 v4, v26

    move-object/from16 v2, v60

    const/16 v47, 0x0

    goto :goto_f

    :cond_3c
    move-object/from16 v22, v4

    .line 4513
    :cond_3d
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v4, v6, :cond_3e

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_3e

    const-string/jumbo v4, "\u0645\u0632\u0645\u0648\u0631 \u0627\u0644\u0642\u062f\u0627\u0633 \u0627\u0644\u0631\u0627\u0628\u0639"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3e

    .line 4515
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v4, v23

    .line 4516
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v2, v24

    move-object/from16 v24, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v2

    move-object/from16 v23, v5

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v48, 0x1

    goto/16 :goto_5

    :cond_3e
    move-object/from16 v4, v23

    if-eqz v48, :cond_3f

    .line 4518
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    move-object/from16 v23, v5

    iget v5, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v6, v5, :cond_40

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_40

    .line 4519
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    move-object/from16 v2, v24

    move-object/from16 v24, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v2

    goto/16 :goto_3

    :cond_3f
    move-object/from16 v23, v5

    :cond_40
    if-eqz v48, :cond_41

    .line 4521
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    if-ne v5, v6, :cond_41

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_41

    .line 4523
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4524
    invoke-virtual {v4, v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setContentParts(Ljava/util/ArrayList;)V

    .line 4525
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setKodasMzmor4(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v2, v24

    move-object/from16 v24, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v2

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/16 v48, 0x0

    goto/16 :goto_5

    .line 4530
    :cond_41
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v6, :cond_42

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_42

    const-string/jumbo v5, "\u0627\u0646\u062c\u064a\u0644 \u0627\u0644\u0642\u062f\u0627\u0633 \u0627\u0644\u0631\u0627\u0628\u0639"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_42

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_42

    .line 4532
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v5, v24

    .line 4533
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v24, v4

    move-object/from16 v6, v25

    move-object/from16 v4, v26

    move-object/from16 v2, v60

    const/16 v49, 0x1

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v25, v21

    move-object/from16 v20, v5

    goto/16 :goto_6

    :cond_42
    move-object/from16 v5, v24

    if-eqz v49, :cond_43

    .line 4535
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    move-object/from16 v24, v4

    iget v4, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v6, v4, :cond_44

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_44

    move-object/from16 v4, v21

    .line 4536
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    move-object/from16 v21, v7

    :goto_10
    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/4 v7, 0x1

    goto :goto_11

    :cond_43
    move-object/from16 v24, v4

    :cond_44
    move-object/from16 v4, v21

    if-eqz v49, :cond_45

    .line 4538
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    move-object/from16 v21, v7

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    if-ne v6, v7, :cond_46

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_46

    .line 4539
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :cond_45
    move-object/from16 v21, v7

    .line 4541
    :cond_46
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v6, v7, :cond_47

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_47

    const-string/jumbo v6, "\u062e\u062a\u0627\u0645 \u0627\u0646\u062c\u064a\u0644 \u0627\u0644\u0642\u062f\u0627\u0633 \u0627\u0644\u0631\u0627\u0628\u0639"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_47

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/4 v7, 0x1

    const/16 v49, 0x0

    const/16 v50, 0x1

    :goto_11
    move-object/from16 v25, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v5

    goto/16 :goto_15

    :cond_47
    if-eqz v50, :cond_48

    .line 4545
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v6, v7, :cond_48

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_48

    .line 4547
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setEnd(Ljava/lang/String;)V

    .line 4548
    invoke-virtual {v5, v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setContentParts(Ljava/util/ArrayList;)V

    .line 4549
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v5}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setKodasBible4(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/4 v7, 0x1

    const/16 v50, 0x0

    goto :goto_11

    .line 4554
    :cond_48
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v6, v7, :cond_49

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_49

    const-string/jumbo v6, "\u0645\u0642\u062f\u0645\u0629 \u0627\u0646\u062c\u064a\u0644 \u0627\u0644\u0642\u062f\u0627\u0633"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_49

    .line 4556
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v6, v20

    .line 4557
    invoke-virtual {v6, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v2, v25

    move-object/from16 v25, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v6

    move-object v6, v2

    move-object/from16 v20, v5

    move-object/from16 v2, v60

    const/4 v7, 0x1

    const/16 v51, 0x1

    goto/16 :goto_15

    :cond_49
    move-object/from16 v6, v20

    if-eqz v51, :cond_4a

    .line 4559
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v7

    move-object/from16 v20, v5

    iget v5, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v7, v5, :cond_4b

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x1

    if-le v5, v7, :cond_4b

    .line 4561
    invoke-virtual {v6, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    .line 4562
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 4563
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v6}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setKodasBibleInto(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v2, v25

    move-object/from16 v25, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v6

    move-object v6, v2

    move-object/from16 v2, v60

    const/4 v7, 0x1

    const/16 v51, 0x0

    goto/16 :goto_15

    :cond_4a
    move-object/from16 v20, v5

    .line 4567
    :cond_4b
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v7, :cond_4c

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x1

    if-le v5, v7, :cond_4c

    const-string/jumbo v5, "\u0645\u0632\u0645\u0648\u0631 \u0627\u0644\u0642\u062f\u0627\u0633"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4c

    .line 4569
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v5, v19

    .line 4570
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v19, v6

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/4 v7, 0x1

    const/16 v52, 0x1

    :goto_12
    move-object/from16 v25, v4

    move-object/from16 v4, v26

    :goto_13
    move-object/from16 v26, v5

    goto/16 :goto_15

    :cond_4c
    move-object/from16 v5, v19

    if-eqz v52, :cond_4d

    .line 4572
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v7

    move-object/from16 v19, v6

    iget v6, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v7, v6, :cond_4e

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_4e

    .line 4573
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    :goto_14
    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/4 v7, 0x1

    goto :goto_12

    :cond_4d
    move-object/from16 v19, v6

    :cond_4e
    if-eqz v52, :cond_4f

    .line 4575
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    if-ne v6, v7, :cond_4f

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_4f

    .line 4577
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4578
    invoke-virtual {v5, v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setContentParts(Ljava/util/ArrayList;)V

    .line 4579
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v5}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setKodasMzmor(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/4 v7, 0x1

    const/16 v52, 0x0

    goto :goto_12

    .line 4584
    :cond_4f
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v6, v7, :cond_50

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_50

    const-string/jumbo v6, "\u0627\u0646\u062c\u064a\u0644 \u0627\u0644\u0642\u062f\u0627\u0633"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_50

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_50

    .line 4586
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 4587
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/4 v7, 0x1

    const/16 v53, 0x1

    goto/16 :goto_12

    :cond_50
    if-eqz v53, :cond_51

    .line 4589
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v6, v7, :cond_51

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_51

    .line 4590
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    goto :goto_14

    :cond_51
    if-eqz v53, :cond_52

    .line 4592
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    if-ne v6, v7, :cond_52

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_52

    .line 4593
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_14

    .line 4595
    :cond_52
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v6, v7, :cond_53

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_53

    const-string/jumbo v6, "\u062e\u062a\u0627\u0645 \u0627\u0646\u062c\u064a\u0644 \u0627\u0644\u0642\u062f\u0627\u0633"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_53

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/4 v7, 0x1

    const/16 v53, 0x0

    const/16 v54, 0x1

    goto/16 :goto_12

    :cond_53
    if-eqz v54, :cond_54

    .line 4599
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v6, v7, :cond_54

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_54

    .line 4601
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setEnd(Ljava/lang/String;)V

    .line 4602
    invoke-virtual {v4, v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setContentParts(Ljava/util/ArrayList;)V

    .line 4603
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setKodasBible(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v6, v25

    move-object/from16 v2, v60

    const/4 v7, 0x1

    const/16 v54, 0x0

    goto/16 :goto_12

    .line 4608
    :cond_54
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v6

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v6, v7, :cond_55

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_55

    const-string/jumbo v6, "\u0645\u0642\u062f\u0645\u0629 \u0627\u0646\u062c\u064a\u0644 \u0627\u0644\u0645\u0633\u0627\u0621"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_55

    .line 4610
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v6, v25

    .line 4611
    invoke-virtual {v6, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v25, v4

    move-object/from16 v4, v26

    move-object/from16 v2, v60

    const/4 v7, 0x1

    const/16 v55, 0x1

    goto/16 :goto_13

    :cond_55
    move-object/from16 v6, v25

    if-eqz v55, :cond_56

    .line 4613
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v7

    move-object/from16 v25, v4

    iget v4, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v7, v4, :cond_57

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v7, 0x1

    if-le v4, v7, :cond_57

    .line 4615
    invoke-virtual {v6, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    .line 4616
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 4617
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v6}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setEveningBibleInto(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v4, v26

    move-object/from16 v2, v60

    const/4 v7, 0x1

    const/16 v55, 0x0

    goto/16 :goto_13

    :cond_56
    move-object/from16 v25, v4

    .line 4621
    :cond_57
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v4, v7, :cond_58

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v7, 0x1

    if-le v4, v7, :cond_58

    const-string/jumbo v4, "\u0645\u0632\u0645\u0648\u0631 \u0627\u0644\u0645\u0633\u0627\u0621"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_58

    .line 4623
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v4, v26

    .line 4624
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    move-object/from16 v26, v5

    move-object/from16 v2, v60

    const/4 v7, 0x1

    const/16 v56, 0x1

    goto/16 :goto_15

    :cond_58
    move-object/from16 v4, v26

    if-eqz v56, :cond_59

    .line 4626
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v7

    move-object/from16 v26, v5

    iget v5, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v7, v5, :cond_5a

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x1

    if-le v5, v7, :cond_5a

    .line 4627
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    move-object/from16 v2, v60

    goto/16 :goto_7

    :cond_59
    move-object/from16 v26, v5

    :cond_5a
    if-eqz v56, :cond_5b

    .line 4629
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    if-ne v5, v7, :cond_5b

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x1

    if-le v5, v7, :cond_5b

    .line 4631
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4632
    invoke-virtual {v4, v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setContentParts(Ljava/util/ArrayList;)V

    .line 4633
    iget-object v2, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setEveningMzmor(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    move-object/from16 v2, v60

    const/4 v7, 0x1

    const/16 v56, 0x0

    goto/16 :goto_15

    .line 4638
    :cond_5b
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v7, :cond_5c

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x1

    if-le v5, v7, :cond_5c

    const-string/jumbo v5, "\u0627\u0646\u062c\u064a\u0644 \u0627\u0644\u0645\u0633\u0627\u0621"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5c

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5c

    .line 4640
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v2, v60

    .line 4641
    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setMainTitle(Ljava/lang/String;)V

    const/4 v7, 0x1

    const/16 v57, 0x1

    goto/16 :goto_15

    :cond_5c
    move-object/from16 v2, v60

    if-eqz v57, :cond_5d

    .line 4643
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v5, v7, :cond_5d

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x1

    if-le v5, v7, :cond_5d

    .line 4644
    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setIntro(Ljava/lang/String;)V

    goto/16 :goto_7

    :cond_5d
    if-eqz v57, :cond_5e

    .line 4646
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->arabicColumn:I

    if-ne v5, v7, :cond_5e

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x1

    if-le v5, v7, :cond_5e

    .line 4647
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_7

    .line 4649
    :cond_5e
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->mainTitleColumn:I

    if-ne v5, v7, :cond_5f

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x1

    if-le v5, v7, :cond_5f

    const-string/jumbo v5, "\u062e\u062a\u0627\u0645 \u0627\u0646\u062c\u064a\u0644 \u0627\u0644\u0645\u0633\u0627\u0621"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5f

    const/4 v7, 0x1

    const/16 v57, 0x0

    const/16 v58, 0x1

    goto :goto_15

    :cond_5f
    if-eqz v58, :cond_4

    .line 4653
    invoke-virtual/range {v18 .. v18}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v7, v1, Lcom/app/orsozoxi/Katamaras;->subTitleColumn:I

    if-ne v5, v7, :cond_4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x1

    if-le v5, v7, :cond_60

    .line 4655
    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setEnd(Ljava/lang/String;)V

    .line 4656
    invoke-virtual {v2, v11}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->setContentParts(Ljava/util/ArrayList;)V

    .line 4657
    iget-object v3, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3, v2}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setEveningBible(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    const/16 v58, 0x0

    :cond_60
    :goto_15
    move-object/from16 v60, v2

    move-object/from16 v7, v21

    move-object/from16 v21, v25

    move-object/from16 v5, v61

    move-object/from16 v3, v62

    move-object/from16 v2, v64

    move-object/from16 v25, v6

    move-object/from16 v6, v17

    move-object/from16 v17, v22

    move-object/from16 v22, v23

    move-object/from16 v23, v24

    move-object/from16 v24, v20

    move-object/from16 v20, v19

    move-object/from16 v19, v26

    move-object/from16 v26, v4

    move-object/from16 v4, v63

    goto/16 :goto_1

    :cond_61
    move-object/from16 v63, v4

    move-object/from16 v4, v26

    move-object/from16 v26, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v6

    move-object/from16 v6, v25

    move-object/from16 v25, v21

    move-object/from16 v18, v26

    move-object/from16 v26, v4

    move-object/from16 v4, v22

    move-object/from16 v22, v23

    move-object/from16 v23, v24

    move-object/from16 v24, v20

    move-object/from16 v20, v19

    move-object/from16 v19, v18

    move-object/from16 v18, v63

    move-object/from16 v25, v6

    move-object/from16 v6, v17

    move-object/from16 v17, v11

    move-object/from16 v11, v60

    goto/16 :goto_0

    .line 4662
    :cond_62
    iget-object v0, v1, Lcom/app/orsozoxi/Katamaras;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v0, v10}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->setNbwat(Ljava/util/ArrayList;)V

    .line 4663
    invoke-direct {v1}, Lcom/app/orsozoxi/Katamaras;->mappingKatamarasToBibleModel()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 4665
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const v0, 0x7f09037d

    .line 4666
    invoke-virtual {v1, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public loadTextFile(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 5242
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    .line 5243
    new-array v1, v1, [B

    .line 5245
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    .line 5246
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 5247
    :cond_0
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF8"

    invoke-direct {p1, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p1
.end method

.method public loading7maseen(II)Ljava/util/List;
    .locals 43
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    move/from16 v0, p1

    .line 2710
    const-string v2, "frommmm:-"

    const-string v3, "dis:"

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 2711
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "7maseenday="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "orso2"

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2735
    :try_start_0
    new-instance v5, Ljava/lang/String;

    const-string v7, "orsozoxi"

    const-string v8, "katamars/7maseen.orso"

    invoke-static {v1, v7, v8}, Lcom/app/orsozoxi/app;->decodeFile2(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v7}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 2737
    const-string v7, "\n"

    invoke-virtual {v5, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2741
    const-string v8, ""

    move-object v11, v8

    move-object v12, v11

    move-object v13, v12

    move-object v14, v13

    move-object v15, v14

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    :try_start_1
    array-length v7, v5

    if-ge v9, v7, :cond_40

    .line 2743
    aget-object v7, v5, v9

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    move/from16 v16, v7

    if-eqz v16, :cond_0

    move-object/from16 v18, v2

    move-object/from16 v27, v5

    move/from16 v26, v9

    move-object/from16 v19, v11

    move-object/from16 v17, v12

    move-object/from16 v22, v15

    goto/16 :goto_1

    .line 2746
    :cond_0
    aget-object v7, v5, v9

    move-object/from16 v17, v12

    const/4 v12, 0x0

    invoke-virtual {v7, v12}, Ljava/lang/String;->charAt(I)C

    move-result v7
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/16 v12, 0x2b

    move-object/from16 v18, v2

    const-string v2, "+"

    move-object/from16 v19, v11

    const-string v11, " "

    if-eq v7, v12, :cond_2

    :try_start_2
    aget-object v7, v5, v9

    invoke-virtual {v7, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 2748
    aget-object v2, v5, v9

    invoke-virtual {v2, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2750
    aget-object v2, v5, v9

    invoke-virtual {v2, v11, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 2752
    :cond_1
    aget-object v2, v5, v9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v10

    move-object/from16 v36, v3

    move-object/from16 v39, v5

    move-object/from16 v28, v6

    move-object/from16 v12, v17

    move-object/from16 v7, v18

    move-object/from16 v11, v19

    goto :goto_4

    .line 2754
    :cond_2
    aget-object v7, v5, v9

    const/4 v12, 0x0

    invoke-virtual {v7, v12}, Ljava/lang/String;->charAt(I)C

    move-result v7
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const-string v12, "=="

    move-object/from16 v21, v11

    const-string/jumbo v11, "type:"

    move-object/from16 v22, v15

    const/16 v24, 0x3

    const-string v15, "+++"

    move/from16 v26, v9

    const-string v9, "\\+"

    move-object/from16 v27, v5

    const/16 v5, 0x2b

    if-eq v7, v5, :cond_a

    :try_start_3
    aget-object v5, v27, v26

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    aget-object v5, v27, v26

    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    aget-object v5, v27, v26

    invoke-virtual {v5, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a

    aget-object v5, v27, v26

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x2

    if-ge v5, v7, :cond_3

    goto/16 :goto_8

    .line 3168
    :cond_3
    aget-object v2, v27, v26

    invoke-virtual {v2, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    :goto_1
    move-object/from16 v36, v3

    move-object/from16 v28, v6

    move-object/from16 v12, v17

    move-object/from16 v7, v18

    move-object/from16 v11, v19

    move-object/from16 v15, v22

    :goto_2
    move/from16 v9, v26

    :goto_3
    move-object/from16 v39, v27

    :goto_4
    const/16 v16, 0x1

    goto/16 :goto_27

    .line 3191
    :cond_4
    aget-object v2, v27, v26

    invoke-virtual {v2, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v12, 0x0

    .line 3192
    aget-object v15, v2, v12

    if-ne v0, v10, :cond_6

    .line 3193
    const-string v5, "Mm"

    invoke-virtual {v15, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "MM"

    invoke-virtual {v15, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "mm"

    invoke-virtual {v15, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "m"

    invoke-virtual {v15, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "M"

    invoke-virtual {v15, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "Mb"

    invoke-virtual {v15, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "mb"

    invoke-virtual {v15, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "Ma"

    invoke-virtual {v15, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "ma"

    invoke-virtual {v15, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 3195
    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "inside"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3196
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "soomday"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " day="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3197
    aget-object v2, v27, v26

    const/4 v5, 0x1

    invoke-direct {v1, v2, v5, v4}, Lcom/app/orsozoxi/Katamaras;->loadmazmor(Ljava/lang/String;ILjava/util/List;)V

    add-int/lit8 v9, v26, 0x1

    move-object/from16 v36, v3

    move-object/from16 v28, v6

    move-object/from16 v12, v17

    move-object/from16 v7, v18

    move-object/from16 v11, v19

    goto/16 :goto_3

    :cond_6
    const/4 v12, 0x0

    .line 3203
    aget-object v15, v2, v12

    .line 3204
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "day:"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v9, v27, v26

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/16 v16, 0x1

    .line 3205
    aget-object v5, v2, v16

    .line 3206
    array-length v7, v2

    const/4 v9, 0x2

    if-le v7, v9, :cond_7

    .line 3207
    aget-object v7, v2, v9

    move-object v12, v7

    goto :goto_5

    :cond_7
    move-object v12, v8

    .line 3208
    :goto_5
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3209
    array-length v7, v2

    const/4 v9, 0x4

    if-ne v7, v9, :cond_8

    .line 3211
    aget-object v7, v2, v24

    move-object v13, v7

    goto :goto_6

    :cond_8
    move-object v13, v8

    .line 3213
    :goto_6
    array-length v7, v2

    const/4 v9, 0x5

    if-ne v7, v9, :cond_9

    .line 3215
    aget-object v13, v2, v24

    const/16 v23, 0x4

    .line 3216
    aget-object v14, v2, v23

    move-object/from16 v36, v3

    move-object v11, v5

    move-object/from16 v28, v6

    goto :goto_7

    :cond_9
    move-object/from16 v36, v3

    move-object v11, v5

    move-object/from16 v28, v6

    move-object v14, v8

    :goto_7
    move-object/from16 v7, v18

    goto/16 :goto_2

    :cond_a
    :goto_8
    if-lez v26, :cond_c

    add-int/lit8 v5, v26, -0x1

    .line 2759
    aget-object v7, v27, v5

    invoke-virtual {v7, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    move/from16 v20, v5

    const/4 v5, 0x1

    if-ne v7, v5, :cond_b

    .line 2765
    new-instance v5, Lcom/app/orsozoxi/Beans/Bible;

    move-object/from16 v28, v6

    aget-object v6, v27, v20

    invoke-virtual {v6, v12, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_b
    move-object/from16 v28, v6

    goto :goto_9

    :cond_c
    move-object/from16 v28, v6

    const/4 v7, 0x0

    :goto_9
    if-ne v0, v10, :cond_3d

    if-nez v7, :cond_3d

    .line 2772
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/16 v16, 0x1

    add-int/lit8 v5, v5, -0x1

    .line 2773
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    .line 2774
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2778
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_d

    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_d

    .line 2780
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/16 v16, 0x1

    add-int/lit8 v7, v7, -0x1

    .line 2781
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    add-int/lit8 v12, v12, -0x1

    goto :goto_b

    .line 2784
    :cond_d
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_e

    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_e

    .line 2786
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/16 v16, 0x1

    add-int/lit8 v7, v7, -0x1

    goto :goto_a

    :cond_e
    const/4 v7, 0x0

    :goto_a
    const/4 v12, 0x0

    .line 2796
    :goto_b
    new-instance v20, Ljava/util/ArrayList;

    invoke-direct/range {v20 .. v20}, Ljava/util/ArrayList;-><init>()V

    move/from16 v20, v7

    .line 2797
    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/Katamaras;->choosebook(I)Ljava/lang/String;

    move-result-object v7

    .line 2798
    invoke-virtual {v1, v7, v5, v6}, Lcom/app/orsozoxi/Katamaras;->loadinmapp(Ljava/lang/String;II)V

    .line 2799
    iget-object v6, v1, Lcom/app/orsozoxi/Katamaras;->levelsMap:Ljava/util/HashMap;

    invoke-virtual {v6}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object/from16 v30, v8

    const/4 v7, 0x1

    const/16 v29, 0x0

    :goto_c
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v31

    if-eqz v31, :cond_3d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v31

    check-cast v31, Ljava/util/Map$Entry;

    .line 2800
    invoke-interface/range {v31 .. v31}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v32

    move/from16 v33, v5

    move-object/from16 v5, v32

    check-cast v5, Ljava/lang/String;

    move-object/from16 v32, v6

    .line 2801
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 v34, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2802
    const-string v6, "0"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3c

    .line 2805
    invoke-interface/range {v31 .. v31}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    .line 2806
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/lit8 v7, v26, 0x1

    .line 2808
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v31
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    move-object/from16 v35, v2

    const-string v2, "data"

    move-object/from16 v36, v3

    const-string v3, " , "

    move-object/from16 v37, v5

    const-string v5, " - "

    move/from16 v38, v10

    const-string v10, " : "

    if-nez v31, :cond_1c

    :try_start_4
    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v31

    if-nez v31, :cond_1c

    move/from16 v31, v12

    move-object/from16 v12, v27

    move-object/from16 v27, v3

    .line 2811
    array-length v3, v12

    const/16 v16, 0x1

    add-int/lit8 v3, v3, -0x1

    move-object/from16 v39, v13

    move/from16 v13, v26

    if-ge v13, v3, :cond_1b

    .line 2812
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 v26, v13

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v40, v5

    array-length v5, v12

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "data2:"

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v5, "xml:"

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v5, v12, v7

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2813
    aget-object v3, v12, v7

    invoke-virtual {v3, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v5, v26, -0x3

    if-ltz v5, :cond_11

    .line 2818
    aget-object v7, v12, v5

    invoke-virtual {v7, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_10

    .line 2820
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v41, v5

    aget-object v5, v12, v41

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2821
    aget-object v5, v12, v41

    invoke-virtual {v5, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    .line 2822
    aget-object v13, v5, v7

    move-object/from16 v7, v22

    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_f

    .line 2824
    new-instance v5, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v7}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v5, v8, v13}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v13, v19

    goto :goto_d

    :cond_f
    const/16 v16, 0x1

    .line 2826
    aget-object v5, v5, v16

    move-object/from16 v13, v19

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_10
    move/from16 v41, v5

    move-object/from16 v13, v19

    move-object/from16 v7, v22

    .line 2833
    new-instance v5, Lcom/app/orsozoxi/Beans/Bible;

    move-object/from16 v19, v12

    invoke-virtual {v1, v7}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v5, v8, v12}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    :cond_11
    move/from16 v41, v5

    move-object/from16 v13, v19

    move-object/from16 v7, v22

    :goto_d
    move-object/from16 v19, v12

    :goto_e
    const/4 v12, 0x0

    .line 2840
    aget-object v5, v3, v12

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_16

    const/16 v16, 0x1

    aget-object v5, v3, v16

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_16

    .line 2845
    aget-object v2, v3, v16

    const/16 v25, 0x2

    .line 2846
    aget-object v2, v3, v25

    .line 2847
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2848
    array-length v5, v3

    const/4 v12, 0x4

    if-ne v5, v12, :cond_12

    .line 2850
    aget-object v5, v3, v24

    goto :goto_f

    :cond_12
    move-object v5, v8

    .line 2852
    :goto_f
    array-length v12, v3

    move-object/from16 v22, v3

    const/4 v3, 0x5

    if-ne v12, v3, :cond_13

    .line 2854
    aget-object v5, v22, v24

    const/16 v23, 0x4

    .line 2855
    aget-object v3, v22, v23

    goto :goto_10

    :cond_13
    move-object v3, v8

    .line 2857
    :goto_10
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_14

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_14

    .line 2859
    new-instance v12, Lcom/app/orsozoxi/Beans/Bible;

    move-object/from16 v22, v11

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v42, v13

    iget-object v13, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v41

    invoke-virtual/range {v41 .. v41}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v13, v13, v33

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v13, v21

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, v40

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v21, v7

    move-object/from16 v7, v39

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v39, v9

    move-object/from16 v9, v27

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v12, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v27, v15

    goto/16 :goto_11

    :cond_14
    move-object/from16 v22, v11

    move-object/from16 v42, v13

    move-object/from16 v13, v21

    move-object/from16 v11, v40

    move-object/from16 v21, v7

    move-object/from16 v7, v39

    move-object/from16 v39, v9

    move-object/from16 v9, v27

    .line 2861
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_15

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    .line 2864
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v27, v15

    iget-object v15, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v40

    invoke-virtual/range {v40 .. v40}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v15, v15, v33

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_15
    move-object/from16 v27, v15

    .line 2868
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v12, v12, v33

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_11
    move-object/from16 v12, v21

    move-object/from16 v5, v27

    move-object/from16 v3, v39

    goto/16 :goto_12

    :cond_16
    move-object/from16 v22, v11

    move-object/from16 v42, v13

    move-object/from16 v27, v15

    move-object/from16 v13, v21

    move-object/from16 v11, v40

    move-object/from16 v21, v7

    move-object/from16 v7, v39

    move-object/from16 v39, v9

    if-ltz v41, :cond_1a

    .line 2878
    aget-object v3, v19, v41

    move-object/from16 v5, v27

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_19

    .line 2880
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v19, v41

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2881
    aget-object v2, v19, v41

    move-object/from16 v3, v39

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v12, 0x0

    .line 2882
    aget-object v9, v2, v12

    move-object/from16 v12, v21

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_17

    .line 2884
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v15, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v15, v15, v33

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_12

    :cond_17
    const/16 v16, 0x1

    .line 2887
    aget-object v2, v2, v16

    move-object/from16 v15, v42

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_18

    .line 2889
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v42, v15

    iget-object v15, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v15, v15, v33

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_12

    :cond_18
    move-object/from16 v42, v15

    goto/16 :goto_12

    :cond_19
    move-object/from16 v12, v21

    move-object/from16 v3, v39

    .line 2895
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v15, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v15, v15, v33

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_1a
    move-object/from16 v12, v21

    move-object/from16 v5, v27

    move-object/from16 v3, v39

    .line 2901
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v12}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v2, v8, v9}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2902
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v15, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v15, v15, v33

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_12
    move-object/from16 v27, v7

    move-object v15, v12

    move-object/from16 v39, v19

    const/4 v12, 0x0

    const/16 v23, 0x4

    const/16 v25, 0x2

    goto :goto_13

    :cond_1b
    move/from16 v26, v13

    move-object v5, v15

    move-object/from16 v42, v19

    move-object/from16 v13, v21

    move-object/from16 v19, v12

    move-object/from16 v12, v22

    move-object v3, v9

    move-object/from16 v22, v11

    move-object v15, v12

    move-object/from16 v27, v39

    const/4 v12, 0x0

    const/16 v23, 0x4

    const/16 v25, 0x2

    move-object/from16 v39, v19

    :goto_13
    move-object/from16 v19, v14

    goto/16 :goto_1e

    :cond_1c
    move-object/from16 v31, v9

    move-object v9, v3

    move-object/from16 v3, v31

    move-object/from16 v31, v11

    move-object v11, v5

    move-object v5, v15

    move-object/from16 v15, v22

    move-object/from16 v22, v31

    move/from16 v31, v12

    move-object/from16 v42, v19

    move-object/from16 v19, v27

    move v12, v7

    move-object v7, v13

    move-object/from16 v13, v21

    .line 2917
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-nez v21, :cond_29

    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_29

    .line 2919
    aget-object v11, v19, v12

    invoke-virtual {v11, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    add-int/lit8 v11, v26, -0x3

    if-ltz v11, :cond_1f

    move/from16 v21, v11

    .line 2924
    aget-object v11, v19, v21

    invoke-virtual {v11, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_1e

    .line 2926
    aget-object v11, v19, v21

    invoke-virtual {v11, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    const/16 v27, 0x0

    .line 2927
    aget-object v11, v11, v27

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1d

    .line 2929
    new-instance v11, Lcom/app/orsozoxi/Beans/Bible;

    move/from16 v27, v12

    invoke-virtual {v1, v15}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v8, v12}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_1d
    move/from16 v27, v12

    goto :goto_14

    :cond_1e
    move/from16 v27, v12

    .line 2934
    new-instance v11, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v15}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v8, v12}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_1f
    move/from16 v21, v11

    move/from16 v27, v12

    .line 2940
    new-instance v11, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v15}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v8, v12}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_14
    move-object/from16 v12, v19

    .line 2944
    array-length v11, v12

    const/16 v25, 0x2

    add-int/lit8 v11, v11, -0x2

    move-object/from16 v19, v14

    move/from16 v14, v26

    if-ge v14, v11, :cond_27

    .line 2945
    aget-object v11, v12, v27

    invoke-virtual {v11, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    move/from16 v26, v14

    const/16 v27, 0x0

    .line 2946
    aget-object v14, v11, v27

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_24

    const/16 v16, 0x1

    .line 2951
    aget-object v2, v11, v16

    const/16 v25, 0x2

    .line 2952
    aget-object v2, v11, v25

    .line 2953
    sget-object v14, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v39, v12

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v40, v3

    move-object/from16 v3, v22

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v14, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2954
    array-length v12, v11

    const/4 v14, 0x4

    if-ne v12, v14, :cond_20

    .line 2956
    aget-object v12, v11, v24

    goto :goto_15

    :cond_20
    move-object v12, v8

    .line 2958
    :goto_15
    array-length v14, v11

    move-object/from16 v22, v11

    const/4 v11, 0x5

    if-ne v14, v11, :cond_21

    .line 2960
    aget-object v12, v22, v24

    const/16 v23, 0x4

    .line 2961
    aget-object v11, v22, v23

    goto :goto_16

    :cond_21
    move-object v11, v8

    .line 2963
    :goto_16
    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_22

    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_22

    .line 2965
    new-instance v14, Lcom/app/orsozoxi/Beans/Bible;

    move-object/from16 v22, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v41, v15

    iget-object v15, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v15, v15, v33

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " -"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v14, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_17

    :cond_22
    move-object/from16 v22, v3

    move-object/from16 v41, v15

    .line 2967
    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_23

    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 2970
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v14, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v14, v14, v33

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_17

    .line 2974
    :cond_23
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v11, v11, v33

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", "

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_17
    move-object/from16 v3, v40

    move-object/from16 v15, v41

    goto/16 :goto_18

    :cond_24
    move-object/from16 v40, v3

    move-object/from16 v39, v12

    move-object/from16 v41, v15

    if-ltz v21, :cond_26

    .line 2984
    aget-object v3, v39, v21

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_25

    .line 2986
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v39, v21

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2987
    aget-object v2, v39, v21

    move-object/from16 v3, v40

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v12, 0x0

    .line 2988
    aget-object v2, v2, v12

    move-object/from16 v15, v41

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_28

    .line 2990
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v11, v11, v33

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_25
    move-object/from16 v3, v40

    move-object/from16 v15, v41

    .line 2997
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v11, v11, v33

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_26
    move-object/from16 v3, v40

    move-object/from16 v15, v41

    .line 3003
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v15}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_27
    move-object/from16 v39, v12

    move/from16 v26, v14

    :cond_28
    :goto_18
    move-object/from16 v27, v7

    goto/16 :goto_1d

    :cond_29
    move/from16 v27, v12

    move-object/from16 v39, v19

    move-object/from16 v19, v14

    .line 3019
    aget-object v12, v39, v27

    invoke-virtual {v12, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    add-int/lit8 v12, v26, -0x3

    if-ltz v12, :cond_2b

    .line 3024
    aget-object v14, v39, v12

    invoke-virtual {v14, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_2a

    .line 3026
    aget-object v14, v39, v12

    invoke-virtual {v14, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v14

    const/16 v21, 0x0

    .line 3027
    aget-object v14, v14, v21

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_2b

    .line 3029
    new-instance v14, Lcom/app/orsozoxi/Beans/Bible;

    move/from16 v21, v12

    invoke-virtual {v1, v15}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v14, v8, v12}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_19

    :cond_2a
    move/from16 v21, v12

    .line 3034
    new-instance v12, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v15}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v12, v8, v14}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_19

    :cond_2b
    move/from16 v21, v12

    :goto_19
    move-object/from16 v12, v39

    .line 3044
    array-length v14, v12

    const/16 v25, 0x2

    add-int/lit8 v14, v14, -0x2

    move-object/from16 v39, v12

    move/from16 v12, v26

    if-ge v12, v14, :cond_33

    aget-object v14, v39, v12

    invoke-virtual {v14, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_33

    .line 3045
    aget-object v14, v39, v27

    invoke-virtual {v14, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v14

    move/from16 v26, v12

    const/16 v27, 0x0

    .line 3046
    aget-object v12, v14, v27

    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_30

    const/16 v16, 0x1

    .line 3051
    aget-object v2, v14, v16

    const/16 v25, 0x2

    .line 3052
    aget-object v2, v14, v25

    .line 3053
    sget-object v12, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v27, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v40, v3

    move-object/from16 v3, v22

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v12, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3054
    array-length v7, v14

    const/4 v12, 0x4

    if-ne v7, v12, :cond_2c

    .line 3056
    aget-object v7, v14, v24

    goto :goto_1a

    :cond_2c
    move-object v7, v8

    .line 3058
    :goto_1a
    array-length v12, v14

    move-object/from16 v22, v3

    const/4 v3, 0x5

    if-ne v12, v3, :cond_2d

    .line 3060
    aget-object v7, v14, v24

    const/16 v23, 0x4

    .line 3061
    aget-object v12, v14, v23

    goto :goto_1b

    :cond_2d
    const/16 v23, 0x4

    move-object v12, v8

    .line 3063
    :goto_1b
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_2e

    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_2e

    .line 3065
    new-instance v14, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v41, v15

    iget-object v15, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v15, v15, v33

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v14, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    :cond_2e
    move-object/from16 v41, v15

    .line 3067
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2f

    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 3070
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v12, v12, v33

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    .line 3074
    :cond_2f
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v10, v10, v33

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1c
    move-object/from16 v3, v40

    move-object/from16 v15, v41

    const/4 v12, 0x0

    goto/16 :goto_1e

    :cond_30
    move-object/from16 v40, v3

    move-object/from16 v27, v7

    move-object/from16 v41, v15

    const/16 v23, 0x4

    const/16 v25, 0x2

    if-ltz v21, :cond_32

    .line 3084
    aget-object v3, v39, v21

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_31

    .line 3086
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v39, v21

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3087
    aget-object v2, v39, v21

    move-object/from16 v3, v40

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v12, 0x0

    .line 3088
    aget-object v2, v2, v12

    move-object/from16 v15, v41

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_34

    .line 3090
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v9, v9, v33

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    :cond_31
    move-object/from16 v3, v40

    move-object/from16 v15, v41

    const/4 v12, 0x0

    .line 3098
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v9, v9, v33

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    :cond_32
    move-object/from16 v3, v40

    move-object/from16 v15, v41

    const/4 v12, 0x0

    .line 3104
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v15}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    :cond_33
    move-object/from16 v27, v7

    move/from16 v26, v12

    :goto_1d
    const/4 v12, 0x0

    const/16 v23, 0x4

    const/16 v25, 0x2

    .line 3121
    :cond_34
    :goto_1e
    invoke-virtual/range {v37 .. v37}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v6, v12

    move/from16 v9, v20

    move/from16 v10, v29

    move-object/from16 v11, v30

    move/from16 v7, v34

    :goto_1f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_3b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    move-object/from16 v12, v27

    .line 3123
    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v20
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    const-string v1, "<br>"

    if-nez v20, :cond_38

    move-object/from16 v21, v2

    move-object/from16 v2, v19

    :try_start_5
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-nez v19, :cond_37

    if-lt v6, v9, :cond_36

    move-object/from16 v40, v3

    .line 3127
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 v19, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v20, v7

    move-object/from16 v7, v18

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3128
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3129
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move/from16 v3, v31

    if-gt v9, v3, :cond_35

    add-int/lit8 v9, v9, 0x1

    .line 3134
    new-instance v6, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v6, v11, v14}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_35
    move-object v11, v1

    goto :goto_20

    :cond_36
    move-object/from16 v40, v3

    move/from16 v19, v6

    move/from16 v20, v7

    move-object/from16 v7, v18

    move/from16 v3, v31

    :goto_20
    add-int/lit8 v6, v19, 0x1

    goto :goto_23

    :cond_37
    move-object/from16 v40, v3

    move/from16 v19, v6

    move/from16 v20, v7

    move-object/from16 v7, v18

    move/from16 v3, v31

    goto :goto_21

    :cond_38
    move-object/from16 v21, v2

    move-object/from16 v2, v19

    move-object/from16 v40, v3

    move/from16 v20, v7

    move-object/from16 v7, v18

    move/from16 v3, v31

    move/from16 v19, v6

    .line 3139
    :goto_21
    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3a

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3a

    if-ne v9, v10, :cond_39

    add-int/lit8 v1, v9, 0x1

    .line 3144
    new-instance v6, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v6, v1, v14}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_39
    add-int/lit8 v10, v10, 0x1

    :goto_22
    move/from16 v6, v19

    goto :goto_23

    .line 3151
    :cond_3a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 3152
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static/range {v20 .. v20}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v6, v14}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v20, 0x1

    move/from16 v20, v1

    goto :goto_22

    :goto_23
    move-object/from16 v1, p0

    move-object/from16 v19, v2

    move/from16 v31, v3

    move-object/from16 v18, v7

    move-object/from16 v27, v12

    move/from16 v7, v20

    move-object/from16 v2, v21

    move-object/from16 v3, v40

    const/4 v12, 0x0

    goto/16 :goto_1f

    :cond_3b
    move-object/from16 v40, v3

    move/from16 v20, v7

    move-object/from16 v2, v19

    move-object/from16 v12, v27

    move/from16 v3, v31

    move/from16 v29, v10

    move-object/from16 v30, v11

    move/from16 v34, v20

    move/from16 v20, v9

    goto :goto_24

    :cond_3c
    move-object/from16 v35, v2

    move-object/from16 v36, v3

    move-object/from16 v40, v9

    move/from16 v38, v10

    move v3, v12

    move-object v12, v13

    move-object v2, v14

    move-object v5, v15

    move-object/from16 v42, v19

    move-object/from16 v13, v21

    move-object/from16 v15, v22

    move-object/from16 v39, v27

    const/16 v23, 0x4

    const/16 v25, 0x2

    move-object/from16 v22, v11

    :goto_24
    move-object/from16 v7, v18

    move-object/from16 v1, p0

    move-object v14, v2

    move-object/from16 v18, v7

    move-object/from16 v21, v13

    move-object/from16 v11, v22

    move-object/from16 v6, v32

    move/from16 v7, v34

    move-object/from16 v2, v35

    move/from16 v10, v38

    move-object/from16 v27, v39

    move-object/from16 v9, v40

    move-object/from16 v19, v42

    move-object v13, v12

    move-object/from16 v22, v15

    move v12, v3

    move-object v15, v5

    move/from16 v5, v33

    move-object/from16 v3, v36

    goto/16 :goto_c

    :cond_3d
    move-object/from16 v36, v3

    move/from16 v38, v10

    move-object v12, v13

    move-object v2, v14

    move-object v5, v15

    move-object/from16 v7, v18

    move-object/from16 v42, v19

    move-object/from16 v15, v22

    move-object/from16 v39, v27

    .line 3160
    aget-object v1, v39, v26

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3f

    aget-object v1, v39, v26

    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    if-eqz v1, :cond_3e

    goto :goto_25

    :cond_3e
    move-object v14, v2

    move-object v13, v12

    move-object/from16 v12, v17

    move/from16 v10, v38

    move-object/from16 v11, v42

    goto :goto_26

    :cond_3f
    :goto_25
    move-object v11, v8

    move-object v12, v11

    move-object v13, v12

    move-object v14, v13

    const/4 v10, 0x0

    :goto_26
    move/from16 v9, v26

    goto/16 :goto_4

    :goto_27
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, p0

    move-object v2, v7

    move-object/from16 v6, v28

    move-object/from16 v3, v36

    move-object/from16 v5, v39

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 3228
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_28

    :catch_1
    move-exception v0

    .line 3225
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_40
    :goto_28
    return-object v4
.end method

.method public loadingSoom(II)Ljava/util/List;
    .locals 43
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    move/from16 v0, p1

    .line 2186
    const-string v2, "frommmm:-"

    const-string v3, "dis:"

    const-string v4, "orso2"

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 2210
    :try_start_0
    new-instance v6, Ljava/lang/String;

    const-string v7, "orsozoxi"

    const-string v8, "katamars/soomkyber.orso"

    invoke-static {v1, v7, v8}, Lcom/app/orsozoxi/app;->decodeFile2(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 2212
    const-string v7, "\n"

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2217
    const-string v8, ""

    move-object v11, v8

    move-object v12, v11

    move-object v13, v12

    move-object v14, v13

    move-object v15, v14

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    :try_start_1
    array-length v7, v6

    if-ge v9, v7, :cond_40

    .line 2219
    aget-object v7, v6, v9

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    move/from16 v16, v7

    if-eqz v16, :cond_0

    move-object/from16 v18, v2

    move-object/from16 v27, v6

    move/from16 v26, v9

    move-object/from16 v19, v11

    move-object/from16 v17, v12

    move-object/from16 v22, v15

    const/16 v16, 0x1

    goto/16 :goto_1

    :cond_0
    const/16 v16, 0x1

    .line 2222
    aget-object v7, v6, v9

    move-object/from16 v17, v12

    const/4 v12, 0x0

    invoke-virtual {v7, v12}, Ljava/lang/String;->charAt(I)C

    move-result v7
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/16 v12, 0x2b

    move-object/from16 v18, v2

    const-string v2, "+"

    move-object/from16 v19, v11

    const-string v11, " "

    if-eq v7, v12, :cond_2

    :try_start_2
    aget-object v7, v6, v9

    invoke-virtual {v7, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 2224
    aget-object v2, v6, v9

    invoke-virtual {v2, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2226
    aget-object v2, v6, v9

    invoke-virtual {v2, v11, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 2228
    :cond_1
    aget-object v2, v6, v9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v10

    move-object/from16 v36, v3

    move-object/from16 v20, v4

    move-object/from16 v39, v6

    move-object/from16 v12, v17

    move-object/from16 v7, v18

    move-object/from16 v11, v19

    goto/16 :goto_26

    .line 2230
    :cond_2
    aget-object v7, v6, v9

    const/4 v12, 0x0

    invoke-virtual {v7, v12}, Ljava/lang/String;->charAt(I)C

    move-result v7
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const-string v12, "=="

    move-object/from16 v21, v11

    const-string/jumbo v11, "type:"

    move-object/from16 v22, v15

    const/16 v24, 0x3

    const-string v15, "+++"

    move/from16 v26, v9

    const-string v9, "\\+"

    move-object/from16 v27, v6

    const/16 v6, 0x2b

    if-eq v7, v6, :cond_a

    :try_start_3
    aget-object v6, v27, v26

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a

    aget-object v6, v27, v26

    invoke-virtual {v6, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a

    aget-object v6, v27, v26

    invoke-virtual {v6, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a

    aget-object v6, v27, v26

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x2

    if-ge v6, v7, :cond_3

    goto/16 :goto_7

    .line 2644
    :cond_3
    aget-object v2, v27, v26

    invoke-virtual {v2, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    :goto_1
    move-object/from16 v36, v3

    move-object/from16 v20, v4

    move-object/from16 v12, v17

    move-object/from16 v7, v18

    move-object/from16 v11, v19

    move-object/from16 v15, v22

    :goto_2
    move/from16 v9, v26

    :goto_3
    move-object/from16 v39, v27

    goto/16 :goto_26

    .line 2667
    :cond_4
    aget-object v2, v27, v26

    invoke-virtual {v2, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v12, 0x0

    .line 2668
    aget-object v15, v2, v12

    if-ne v0, v10, :cond_6

    .line 2669
    const-string v6, "Mm"

    invoke-virtual {v15, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    const-string v6, "MM"

    invoke-virtual {v15, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    const-string v6, "mm"

    invoke-virtual {v15, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    const-string v6, "m"

    invoke-virtual {v15, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    const-string v6, "M"

    invoke-virtual {v15, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    const-string v6, "Mb"

    invoke-virtual {v15, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    const-string v6, "mb"

    invoke-virtual {v15, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    const-string v6, "Ma"

    invoke-virtual {v15, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    const-string v6, "ma"

    invoke-virtual {v15, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 2671
    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "inside"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2672
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "soomday"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " day="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2673
    aget-object v2, v27, v26

    const/4 v12, 0x0

    invoke-direct {v1, v2, v12, v5}, Lcom/app/orsozoxi/Katamaras;->loadmazmor(Ljava/lang/String;ILjava/util/List;)V

    add-int/lit8 v9, v26, 0x1

    move-object/from16 v36, v3

    move-object/from16 v20, v4

    move-object/from16 v12, v17

    move-object/from16 v7, v18

    move-object/from16 v11, v19

    goto/16 :goto_3

    :cond_6
    const/4 v12, 0x0

    .line 2679
    aget-object v15, v2, v12

    .line 2680
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "day:"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v9, v27, v26

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2681
    aget-object v6, v2, v16

    .line 2682
    array-length v7, v2

    const/4 v9, 0x2

    if-le v7, v9, :cond_7

    .line 2683
    aget-object v7, v2, v9

    move-object v12, v7

    goto :goto_4

    :cond_7
    move-object v12, v8

    .line 2684
    :goto_4
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2685
    array-length v7, v2

    const/4 v9, 0x4

    if-ne v7, v9, :cond_8

    .line 2687
    aget-object v7, v2, v24

    move-object v13, v7

    goto :goto_5

    :cond_8
    move-object v13, v8

    .line 2689
    :goto_5
    array-length v7, v2

    const/4 v9, 0x5

    if-ne v7, v9, :cond_9

    .line 2691
    aget-object v13, v2, v24

    const/16 v23, 0x4

    .line 2692
    aget-object v14, v2, v23

    move-object/from16 v36, v3

    move-object/from16 v20, v4

    move-object v11, v6

    goto :goto_6

    :cond_9
    move-object/from16 v36, v3

    move-object/from16 v20, v4

    move-object v11, v6

    move-object v14, v8

    :goto_6
    move-object/from16 v7, v18

    goto/16 :goto_2

    :cond_a
    :goto_7
    if-lez v26, :cond_b

    add-int/lit8 v6, v26, -0x1

    .line 2235
    aget-object v7, v27, v6

    invoke-virtual {v7, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    move-object/from16 v20, v4

    move/from16 v4, v16

    if-ne v7, v4, :cond_c

    .line 2241
    new-instance v4, Lcom/app/orsozoxi/Beans/Bible;

    aget-object v6, v27, v6

    invoke-virtual {v6, v12, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_b
    move-object/from16 v20, v4

    const/4 v7, 0x0

    :cond_c
    :goto_8
    if-ne v0, v10, :cond_3d

    if-nez v7, :cond_3d

    .line 2248
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/16 v16, 0x1

    add-int/lit8 v4, v4, -0x1

    .line 2249
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    .line 2250
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2254
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_d

    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_d

    .line 2256
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/16 v16, 0x1

    add-int/lit8 v7, v7, -0x1

    .line 2257
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    add-int/lit8 v12, v12, -0x1

    goto :goto_a

    .line 2260
    :cond_d
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_e

    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_e

    .line 2262
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/16 v16, 0x1

    add-int/lit8 v7, v7, -0x1

    goto :goto_9

    :cond_e
    const/4 v7, 0x0

    :goto_9
    const/4 v12, 0x0

    .line 2272
    :goto_a
    new-instance v28, Ljava/util/ArrayList;

    invoke-direct/range {v28 .. v28}, Ljava/util/ArrayList;-><init>()V

    move/from16 v28, v7

    .line 2273
    invoke-virtual {v1, v4}, Lcom/app/orsozoxi/Katamaras;->choosebook(I)Ljava/lang/String;

    move-result-object v7

    .line 2274
    invoke-virtual {v1, v7, v4, v6}, Lcom/app/orsozoxi/Katamaras;->loadinmapp(Ljava/lang/String;II)V

    .line 2275
    iget-object v6, v1, Lcom/app/orsozoxi/Katamaras;->levelsMap:Ljava/util/HashMap;

    invoke-virtual {v6}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object/from16 v30, v8

    const/4 v7, 0x1

    const/16 v29, 0x0

    :goto_b
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v31

    if-eqz v31, :cond_3d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v31

    check-cast v31, Ljava/util/Map$Entry;

    .line 2276
    invoke-interface/range {v31 .. v31}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v32

    move/from16 v33, v4

    move-object/from16 v4, v32

    check-cast v4, Ljava/lang/String;

    move-object/from16 v32, v6

    .line 2277
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 v34, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2278
    const-string v6, "0"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3c

    .line 2281
    invoke-interface/range {v31 .. v31}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    .line 2282
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/lit8 v7, v26, 0x1

    .line 2284
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v31
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    move-object/from16 v35, v2

    const-string v2, "data"

    move-object/from16 v36, v3

    const-string v3, " , "

    move-object/from16 v37, v4

    const-string v4, " - "

    move/from16 v38, v10

    const-string v10, " : "

    if-nez v31, :cond_1c

    :try_start_4
    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v31

    if-nez v31, :cond_1c

    move/from16 v31, v12

    move-object/from16 v12, v27

    move-object/from16 v27, v3

    .line 2287
    array-length v3, v12

    const/16 v16, 0x1

    add-int/lit8 v3, v3, -0x1

    move-object/from16 v39, v13

    move/from16 v13, v26

    if-ge v13, v3, :cond_1b

    .line 2288
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 v26, v13

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v40, v4

    array-length v4, v12

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "data2:"

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "xml:"

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v12, v7

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2289
    aget-object v3, v12, v7

    invoke-virtual {v3, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v4, v26, -0x3

    if-ltz v4, :cond_11

    .line 2294
    aget-object v7, v12, v4

    invoke-virtual {v7, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_10

    .line 2296
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v41, v4

    aget-object v4, v12, v41

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2297
    aget-object v4, v12, v41

    invoke-virtual {v4, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    .line 2298
    aget-object v13, v4, v7

    move-object/from16 v7, v22

    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_f

    .line 2300
    new-instance v4, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v7}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v4, v8, v13}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v13, v19

    goto :goto_c

    :cond_f
    const/16 v16, 0x1

    .line 2302
    aget-object v4, v4, v16

    move-object/from16 v13, v19

    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_10
    move/from16 v41, v4

    move-object/from16 v13, v19

    move-object/from16 v7, v22

    .line 2309
    new-instance v4, Lcom/app/orsozoxi/Beans/Bible;

    move-object/from16 v19, v12

    invoke-virtual {v1, v7}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v4, v8, v12}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_11
    move/from16 v41, v4

    move-object/from16 v13, v19

    move-object/from16 v7, v22

    :goto_c
    move-object/from16 v19, v12

    :goto_d
    const/4 v12, 0x0

    .line 2316
    aget-object v4, v3, v12

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    const/16 v16, 0x1

    aget-object v4, v3, v16

    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    .line 2321
    aget-object v2, v3, v16

    const/16 v25, 0x2

    .line 2322
    aget-object v2, v3, v25

    .line 2323
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2324
    array-length v4, v3

    const/4 v12, 0x4

    if-ne v4, v12, :cond_12

    .line 2326
    aget-object v4, v3, v24

    goto :goto_e

    :cond_12
    move-object v4, v8

    .line 2328
    :goto_e
    array-length v12, v3

    move-object/from16 v22, v3

    const/4 v3, 0x5

    if-ne v12, v3, :cond_13

    .line 2330
    aget-object v4, v22, v24

    const/16 v23, 0x4

    .line 2331
    aget-object v3, v22, v23

    goto :goto_f

    :cond_13
    move-object v3, v8

    .line 2333
    :goto_f
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_14

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_14

    .line 2335
    new-instance v12, Lcom/app/orsozoxi/Beans/Bible;

    move-object/from16 v22, v11

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v42, v13

    iget-object v13, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v41

    invoke-virtual/range {v41 .. v41}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v13, v13, v33

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v13, v21

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, v40

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v21, v7

    move-object/from16 v7, v39

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v39, v9

    move-object/from16 v9, v27

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v12, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v27, v15

    goto/16 :goto_10

    :cond_14
    move-object/from16 v22, v11

    move-object/from16 v42, v13

    move-object/from16 v13, v21

    move-object/from16 v11, v40

    move-object/from16 v21, v7

    move-object/from16 v7, v39

    move-object/from16 v39, v9

    move-object/from16 v9, v27

    .line 2337
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_15

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    .line 2340
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v27, v15

    iget-object v15, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v40

    invoke-virtual/range {v40 .. v40}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v15, v15, v33

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :cond_15
    move-object/from16 v27, v15

    .line 2344
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v12, v12, v33

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_10
    move-object/from16 v12, v21

    move-object/from16 v4, v27

    move-object/from16 v3, v39

    goto/16 :goto_11

    :cond_16
    move-object/from16 v22, v11

    move-object/from16 v42, v13

    move-object/from16 v27, v15

    move-object/from16 v13, v21

    move-object/from16 v11, v40

    move-object/from16 v21, v7

    move-object/from16 v7, v39

    move-object/from16 v39, v9

    if-ltz v41, :cond_1a

    .line 2354
    aget-object v3, v19, v41

    move-object/from16 v4, v27

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_19

    .line 2356
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v19, v41

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2357
    aget-object v2, v19, v41

    move-object/from16 v3, v39

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v12, 0x0

    .line 2358
    aget-object v9, v2, v12

    move-object/from16 v12, v21

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_17

    .line 2360
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v15, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v15, v15, v33

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_11

    :cond_17
    const/16 v16, 0x1

    .line 2363
    aget-object v2, v2, v16

    move-object/from16 v15, v42

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_18

    .line 2365
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v42, v15

    iget-object v15, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v15, v15, v33

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_11

    :cond_18
    move-object/from16 v42, v15

    goto/16 :goto_11

    :cond_19
    move-object/from16 v12, v21

    move-object/from16 v3, v39

    .line 2371
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v15, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v15, v15, v33

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_1a
    move-object/from16 v12, v21

    move-object/from16 v4, v27

    move-object/from16 v3, v39

    .line 2377
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v12}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v2, v8, v9}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2378
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v15, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v15, v15, v33

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_11
    move-object/from16 v27, v7

    move-object v15, v12

    move-object/from16 v39, v19

    const/4 v12, 0x0

    const/16 v23, 0x4

    const/16 v25, 0x2

    goto :goto_12

    :cond_1b
    move/from16 v26, v13

    move-object v4, v15

    move-object/from16 v42, v19

    move-object/from16 v13, v21

    move-object/from16 v19, v12

    move-object/from16 v12, v22

    move-object v3, v9

    move-object/from16 v22, v11

    move-object v15, v12

    move-object/from16 v27, v39

    const/4 v12, 0x0

    const/16 v23, 0x4

    const/16 v25, 0x2

    move-object/from16 v39, v19

    :goto_12
    move-object/from16 v19, v14

    goto/16 :goto_1d

    :cond_1c
    move-object/from16 v31, v9

    move-object v9, v3

    move-object/from16 v3, v31

    move-object/from16 v31, v11

    move-object v11, v4

    move-object v4, v15

    move-object/from16 v15, v22

    move-object/from16 v22, v31

    move/from16 v31, v12

    move-object/from16 v42, v19

    move-object/from16 v19, v27

    move v12, v7

    move-object v7, v13

    move-object/from16 v13, v21

    .line 2393
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-nez v21, :cond_29

    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_29

    .line 2395
    aget-object v11, v19, v12

    invoke-virtual {v11, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    add-int/lit8 v11, v26, -0x3

    if-ltz v11, :cond_1f

    move/from16 v21, v11

    .line 2400
    aget-object v11, v19, v21

    invoke-virtual {v11, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_1e

    .line 2402
    aget-object v11, v19, v21

    invoke-virtual {v11, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    const/16 v27, 0x0

    .line 2403
    aget-object v11, v11, v27

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1d

    .line 2405
    new-instance v11, Lcom/app/orsozoxi/Beans/Bible;

    move/from16 v27, v12

    invoke-virtual {v1, v15}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v8, v12}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_1d
    move/from16 v27, v12

    goto :goto_13

    :cond_1e
    move/from16 v27, v12

    .line 2410
    new-instance v11, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v15}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v8, v12}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_1f
    move/from16 v21, v11

    move/from16 v27, v12

    .line 2416
    new-instance v11, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v15}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v8, v12}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_13
    move-object/from16 v12, v19

    .line 2420
    array-length v11, v12

    const/16 v25, 0x2

    add-int/lit8 v11, v11, -0x2

    move-object/from16 v19, v14

    move/from16 v14, v26

    if-ge v14, v11, :cond_27

    .line 2421
    aget-object v11, v12, v27

    invoke-virtual {v11, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    move/from16 v26, v14

    const/16 v27, 0x0

    .line 2422
    aget-object v14, v11, v27

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_24

    const/16 v16, 0x1

    .line 2427
    aget-object v2, v11, v16

    const/16 v25, 0x2

    .line 2428
    aget-object v2, v11, v25

    .line 2429
    sget-object v14, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v39, v12

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v40, v3

    move-object/from16 v3, v22

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v14, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2430
    array-length v12, v11

    const/4 v14, 0x4

    if-ne v12, v14, :cond_20

    .line 2432
    aget-object v12, v11, v24

    goto :goto_14

    :cond_20
    move-object v12, v8

    .line 2434
    :goto_14
    array-length v14, v11

    move-object/from16 v22, v11

    const/4 v11, 0x5

    if-ne v14, v11, :cond_21

    .line 2436
    aget-object v12, v22, v24

    const/16 v23, 0x4

    .line 2437
    aget-object v11, v22, v23

    goto :goto_15

    :cond_21
    move-object v11, v8

    .line 2439
    :goto_15
    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_22

    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_22

    .line 2441
    new-instance v14, Lcom/app/orsozoxi/Beans/Bible;

    move-object/from16 v22, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v41, v15

    iget-object v15, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v15, v15, v33

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " -"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v14, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_16

    :cond_22
    move-object/from16 v22, v3

    move-object/from16 v41, v15

    .line 2443
    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_23

    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 2446
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v14, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v14, v14, v33

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 2450
    :cond_23
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v11, v11, v33

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", "

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_16
    move-object/from16 v3, v40

    move-object/from16 v15, v41

    goto/16 :goto_17

    :cond_24
    move-object/from16 v40, v3

    move-object/from16 v39, v12

    move-object/from16 v41, v15

    if-ltz v21, :cond_26

    .line 2460
    aget-object v3, v39, v21

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_25

    .line 2462
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v39, v21

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2463
    aget-object v2, v39, v21

    move-object/from16 v3, v40

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v12, 0x0

    .line 2464
    aget-object v2, v2, v12

    move-object/from16 v15, v41

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_28

    .line 2466
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v11, v11, v33

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_17

    :cond_25
    move-object/from16 v3, v40

    move-object/from16 v15, v41

    .line 2473
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v11, v11, v33

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_17

    :cond_26
    move-object/from16 v3, v40

    move-object/from16 v15, v41

    .line 2479
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v15}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_17

    :cond_27
    move-object/from16 v39, v12

    move/from16 v26, v14

    :cond_28
    :goto_17
    move-object/from16 v27, v7

    goto/16 :goto_1c

    :cond_29
    move/from16 v27, v12

    move-object/from16 v39, v19

    move-object/from16 v19, v14

    .line 2495
    aget-object v12, v39, v27

    invoke-virtual {v12, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    add-int/lit8 v12, v26, -0x3

    if-ltz v12, :cond_2b

    .line 2500
    aget-object v14, v39, v12

    invoke-virtual {v14, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_2a

    .line 2502
    aget-object v14, v39, v12

    invoke-virtual {v14, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v14

    const/16 v21, 0x0

    .line 2503
    aget-object v14, v14, v21

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_2b

    .line 2505
    new-instance v14, Lcom/app/orsozoxi/Beans/Bible;

    move/from16 v21, v12

    invoke-virtual {v1, v15}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v14, v8, v12}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_2a
    move/from16 v21, v12

    .line 2510
    new-instance v12, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v15}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v12, v8, v14}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_2b
    move/from16 v21, v12

    :goto_18
    move-object/from16 v12, v39

    .line 2520
    array-length v14, v12

    const/16 v25, 0x2

    add-int/lit8 v14, v14, -0x2

    move-object/from16 v39, v12

    move/from16 v12, v26

    if-ge v12, v14, :cond_33

    aget-object v14, v39, v12

    invoke-virtual {v14, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_33

    .line 2521
    aget-object v14, v39, v27

    invoke-virtual {v14, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v14

    move/from16 v26, v12

    const/16 v27, 0x0

    .line 2522
    aget-object v12, v14, v27

    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_30

    const/16 v16, 0x1

    .line 2527
    aget-object v2, v14, v16

    const/16 v25, 0x2

    .line 2528
    aget-object v2, v14, v25

    .line 2529
    sget-object v12, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v27, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v40, v3

    move-object/from16 v3, v22

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v12, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2530
    array-length v7, v14

    const/4 v12, 0x4

    if-ne v7, v12, :cond_2c

    .line 2532
    aget-object v7, v14, v24

    goto :goto_19

    :cond_2c
    move-object v7, v8

    .line 2534
    :goto_19
    array-length v12, v14

    move-object/from16 v22, v3

    const/4 v3, 0x5

    if-ne v12, v3, :cond_2d

    .line 2536
    aget-object v7, v14, v24

    const/16 v23, 0x4

    .line 2537
    aget-object v12, v14, v23

    goto :goto_1a

    :cond_2d
    const/16 v23, 0x4

    move-object v12, v8

    .line 2539
    :goto_1a
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_2e

    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_2e

    .line 2541
    new-instance v14, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v41, v15

    iget-object v15, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v15, v15, v33

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v14, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    :cond_2e
    move-object/from16 v41, v15

    .line 2543
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2f

    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 2546
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v12, v12, v33

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    .line 2550
    :cond_2f
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v10, v10, v33

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v8, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1b
    move-object/from16 v3, v40

    move-object/from16 v15, v41

    const/4 v12, 0x0

    goto/16 :goto_1d

    :cond_30
    move-object/from16 v40, v3

    move-object/from16 v27, v7

    move-object/from16 v41, v15

    const/16 v23, 0x4

    const/16 v25, 0x2

    if-ltz v21, :cond_32

    .line 2560
    aget-object v3, v39, v21

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_31

    .line 2562
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v39, v21

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2563
    aget-object v2, v39, v21

    move-object/from16 v3, v40

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v12, 0x0

    .line 2564
    aget-object v2, v2, v12

    move-object/from16 v15, v41

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_34

    .line 2566
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v9, v9, v33

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :cond_31
    move-object/from16 v3, v40

    move-object/from16 v15, v41

    const/4 v12, 0x0

    .line 2574
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v9, v9, v33

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :cond_32
    move-object/from16 v3, v40

    move-object/from16 v15, v41

    const/4 v12, 0x0

    .line 2580
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v15}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v8, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :cond_33
    move-object/from16 v27, v7

    move/from16 v26, v12

    :goto_1c
    const/4 v12, 0x0

    const/16 v23, 0x4

    const/16 v25, 0x2

    .line 2597
    :cond_34
    :goto_1d
    invoke-virtual/range {v37 .. v37}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v6, v12

    move/from16 v9, v28

    move/from16 v10, v29

    move-object/from16 v11, v30

    move/from16 v7, v34

    :goto_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_3b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    move-object/from16 v12, v27

    .line 2599
    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    const-string v1, "<br>"

    if-nez v21, :cond_38

    move-object/from16 v21, v2

    move-object/from16 v2, v19

    :try_start_5
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-nez v19, :cond_37

    if-lt v6, v9, :cond_36

    move-object/from16 v40, v3

    .line 2603
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 v19, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v27, v7

    move-object/from16 v7, v18

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2604
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2605
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move/from16 v3, v31

    if-gt v9, v3, :cond_35

    add-int/lit8 v9, v9, 0x1

    .line 2610
    new-instance v6, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v6, v11, v14}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_35
    move-object v11, v1

    goto :goto_1f

    :cond_36
    move-object/from16 v40, v3

    move/from16 v19, v6

    move/from16 v27, v7

    move-object/from16 v7, v18

    move/from16 v3, v31

    :goto_1f
    add-int/lit8 v6, v19, 0x1

    goto :goto_22

    :cond_37
    move-object/from16 v40, v3

    move/from16 v19, v6

    move/from16 v27, v7

    move-object/from16 v7, v18

    move/from16 v3, v31

    goto :goto_20

    :cond_38
    move-object/from16 v21, v2

    move-object/from16 v2, v19

    move-object/from16 v40, v3

    move/from16 v27, v7

    move-object/from16 v7, v18

    move/from16 v3, v31

    move/from16 v19, v6

    .line 2615
    :goto_20
    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3a

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3a

    if-ne v9, v10, :cond_39

    add-int/lit8 v1, v9, 0x1

    .line 2620
    new-instance v6, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v6, v1, v14}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_39
    add-int/lit8 v10, v10, 0x1

    :goto_21
    move/from16 v6, v19

    goto :goto_22

    .line 2627
    :cond_3a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 2628
    new-instance v1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static/range {v27 .. v27}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v6, v14}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v27, 0x1

    move/from16 v27, v1

    goto :goto_21

    :goto_22
    move-object/from16 v1, p0

    move-object/from16 v19, v2

    move/from16 v31, v3

    move-object/from16 v18, v7

    move-object/from16 v2, v21

    move/from16 v7, v27

    move-object/from16 v3, v40

    move-object/from16 v27, v12

    const/4 v12, 0x0

    goto/16 :goto_1e

    :cond_3b
    move-object/from16 v40, v3

    move-object/from16 v2, v19

    move-object/from16 v12, v27

    move/from16 v3, v31

    move/from16 v27, v7

    move/from16 v28, v9

    move/from16 v29, v10

    move-object/from16 v30, v11

    move/from16 v34, v27

    goto :goto_23

    :cond_3c
    move-object/from16 v35, v2

    move-object/from16 v36, v3

    move-object/from16 v40, v9

    move/from16 v38, v10

    move v3, v12

    move-object v12, v13

    move-object v2, v14

    move-object v4, v15

    move-object/from16 v42, v19

    move-object/from16 v13, v21

    move-object/from16 v15, v22

    move-object/from16 v39, v27

    const/16 v23, 0x4

    const/16 v25, 0x2

    move-object/from16 v22, v11

    :goto_23
    move-object/from16 v7, v18

    move-object/from16 v1, p0

    move-object v14, v2

    move-object/from16 v18, v7

    move-object/from16 v21, v13

    move-object/from16 v11, v22

    move-object/from16 v6, v32

    move/from16 v7, v34

    move-object/from16 v2, v35

    move/from16 v10, v38

    move-object/from16 v27, v39

    move-object/from16 v9, v40

    move-object/from16 v19, v42

    move-object v13, v12

    move-object/from16 v22, v15

    move v12, v3

    move-object v15, v4

    move/from16 v4, v33

    move-object/from16 v3, v36

    goto/16 :goto_b

    :cond_3d
    move-object/from16 v36, v3

    move/from16 v38, v10

    move-object v12, v13

    move-object v2, v14

    move-object v4, v15

    move-object/from16 v7, v18

    move-object/from16 v42, v19

    move-object/from16 v15, v22

    move-object/from16 v39, v27

    .line 2636
    aget-object v1, v39, v26

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3f

    aget-object v1, v39, v26

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    if-eqz v1, :cond_3e

    goto :goto_24

    :cond_3e
    move-object v14, v2

    move-object v13, v12

    move-object/from16 v12, v17

    move/from16 v10, v38

    move-object/from16 v11, v42

    goto :goto_25

    :cond_3f
    :goto_24
    move-object v11, v8

    move-object v12, v11

    move-object v13, v12

    move-object v14, v13

    const/4 v10, 0x0

    :goto_25
    move/from16 v9, v26

    const/16 v16, 0x1

    :goto_26
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, p0

    move-object v2, v7

    move-object/from16 v4, v20

    move-object/from16 v3, v36

    move-object/from16 v6, v39

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 2703
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_27

    :catch_1
    move-exception v0

    .line 2700
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_40
    :goto_27
    return-object v5
.end method

.method public loadingyunan(II)Ljava/util/List;
    .locals 42
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    .line 1665
    const-string v0, "frommmm:-"

    const-string v2, "dis:"

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1683
    :try_start_0
    new-instance v4, Ljava/lang/String;

    const-string v5, "orsozoxi"

    const-string v6, "katamars/yunan.orso"

    invoke-static {v1, v5, v6}, Lcom/app/orsozoxi/app;->decodeFile2(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 1684
    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x0

    .line 1695
    const-string v6, ""

    move v7, v5

    move v8, v7

    move-object v9, v6

    move-object v10, v9

    move-object v11, v10

    move-object v12, v11

    move-object v13, v12

    :goto_0
    :try_start_1
    array-length v14, v4

    if-ge v7, v14, :cond_3e

    .line 1697
    aget-object v14, v4, v7

    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_0

    move/from16 v24, v7

    move-object/from16 v19, v9

    move-object/from16 v16, v10

    move-object/from16 v23, v13

    goto/16 :goto_1

    .line 1700
    :cond_0
    aget-object v14, v4, v7

    invoke-virtual {v14, v5}, Ljava/lang/String;->charAt(I)C

    move-result v14
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/16 v15, 0x2b

    const-string v5, "+"

    move-object/from16 v16, v10

    const-string v10, " "

    if-eq v14, v15, :cond_2

    :try_start_2
    aget-object v14, v4, v7

    invoke-virtual {v14, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_2

    .line 1702
    aget-object v5, v4, v7

    invoke-virtual {v5, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1704
    aget-object v5, v4, v7

    invoke-virtual {v5, v10, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 1706
    :cond_1
    aget-object v5, v4, v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v8

    move-object/from16 v33, v2

    move-object/from16 v37, v4

    move/from16 v24, v7

    move-object/from16 v10, v16

    goto/16 :goto_20

    .line 1708
    :cond_2
    aget-object v14, v4, v7

    const/4 v15, 0x0

    invoke-virtual {v14, v15}, Ljava/lang/String;->charAt(I)C

    move-result v14
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const-string v15, "=="

    move-object/from16 v18, v10

    const-string/jumbo v10, "type:"

    move-object/from16 v19, v9

    const/16 v21, 0x3

    const-string v9, "+++"

    move-object/from16 v23, v13

    const-string v13, "\\+"

    move/from16 v24, v7

    const/16 v7, 0x2b

    const/16 v25, 0x1

    if-eq v14, v7, :cond_7

    :try_start_3
    aget-object v7, v4, v24

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    aget-object v7, v4, v24

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    aget-object v7, v4, v24

    invoke-virtual {v7, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_7

    aget-object v7, v4, v24

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v14, 0x2

    if-ge v7, v14, :cond_3

    goto/16 :goto_4

    .line 2122
    :cond_3
    aget-object v5, v4, v24

    invoke-virtual {v5, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    :goto_1
    move-object/from16 v33, v2

    move-object/from16 v37, v4

    move-object/from16 v10, v16

    move-object/from16 v9, v19

    move-object/from16 v13, v23

    goto/16 :goto_20

    .line 2129
    :cond_4
    aget-object v5, v4, v24

    invoke-virtual {v5, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    const/4 v15, 0x0

    .line 2130
    aget-object v13, v5, v15

    .line 2131
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "day:"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v11, v4, v24

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2132
    aget-object v9, v5, v25

    const/16 v20, 0x2

    .line 2133
    aget-object v7, v5, v20

    .line 2134
    sget-object v11, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2135
    array-length v10, v5

    const/4 v11, 0x4

    if-ne v10, v11, :cond_5

    .line 2137
    aget-object v10, v5, v21

    move-object v11, v10

    goto :goto_2

    :cond_5
    move-object v11, v6

    .line 2139
    :goto_2
    array-length v10, v5

    const/4 v12, 0x5

    if-ne v10, v12, :cond_6

    .line 2141
    aget-object v11, v5, v21

    const/16 v22, 0x4

    .line 2142
    aget-object v12, v5, v22

    move-object/from16 v33, v2

    move-object/from16 v37, v4

    goto :goto_3

    :cond_6
    move-object/from16 v33, v2

    move-object/from16 v37, v4

    move-object v12, v6

    :goto_3
    move-object v10, v7

    goto/16 :goto_20

    :cond_7
    :goto_4
    if-lez v24, :cond_9

    add-int/lit8 v7, v24, -0x1

    .line 1713
    aget-object v14, v4, v7

    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    move/from16 v17, v7

    move/from16 v7, v25

    if-ne v14, v7, :cond_8

    .line 1719
    new-instance v7, Lcom/app/orsozoxi/Beans/Bible;

    move/from16 v26, v14

    aget-object v14, v4, v17

    invoke-virtual {v14, v15, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v7, v6, v14}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_8
    move/from16 v26, v14

    goto :goto_5

    :cond_9
    const/16 v26, 0x0

    :goto_5
    move/from16 v7, p1

    if-ne v7, v8, :cond_3b

    if-nez v26, :cond_3b

    .line 1726
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    const/16 v25, 0x1

    add-int/lit8 v14, v14, -0x1

    .line 1727
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    add-int/lit8 v15, v15, -0x1

    .line 1728
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1732
    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_a

    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_a

    .line 1734
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/16 v25, 0x1

    add-int/lit8 v7, v7, -0x1

    .line 1735
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v17

    add-int/lit8 v17, v17, -0x1

    move/from16 v41, v17

    move/from16 v17, v7

    move/from16 v7, v41

    goto :goto_6

    .line 1738
    :cond_a
    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b

    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 1740
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/16 v25, 0x1

    add-int/lit8 v7, v7, -0x1

    move/from16 v17, v7

    const/4 v7, 0x0

    goto :goto_6

    :cond_b
    const/4 v7, 0x0

    const/16 v17, 0x0

    .line 1750
    :goto_6
    new-instance v26, Ljava/util/ArrayList;

    invoke-direct/range {v26 .. v26}, Ljava/util/ArrayList;-><init>()V

    move/from16 v26, v8

    .line 1751
    invoke-virtual {v1, v14}, Lcom/app/orsozoxi/Katamaras;->choosebook(I)Ljava/lang/String;

    move-result-object v8

    .line 1752
    invoke-virtual {v1, v8, v14, v15}, Lcom/app/orsozoxi/Katamaras;->loadinmapp(Ljava/lang/String;II)V

    .line 1753
    iget-object v8, v1, Lcom/app/orsozoxi/Katamaras;->levelsMap:Ljava/util/HashMap;

    invoke-virtual {v8}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move-object/from16 v28, v6

    const/4 v15, 0x1

    const/16 v27, 0x0

    :goto_7
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v29

    if-eqz v29, :cond_3a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v29

    check-cast v29, Ljava/util/Map$Entry;

    .line 1754
    invoke-interface/range {v29 .. v29}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v30

    move-object/from16 v31, v8

    move-object/from16 v8, v30

    check-cast v8, Ljava/lang/String;

    move/from16 v30, v14

    .line 1755
    sget-object v14, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 v32, v15

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1756
    const-string v14, "0"

    invoke-virtual {v8, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_39

    .line 1759
    invoke-interface/range {v29 .. v29}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/ArrayList;

    .line 1760
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    add-int/lit8 v15, v24, 0x1

    .line 1762
    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v29
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    move-object/from16 v33, v2

    const-string v2, "data"

    move-object/from16 v34, v5

    const-string v5, " , "

    move-object/from16 v35, v8

    const-string v8, " - "

    move/from16 v36, v7

    const-string v7, " : "

    if-nez v29, :cond_19

    :try_start_4
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v29

    if-nez v29, :cond_19

    move-object/from16 v29, v5

    .line 1765
    array-length v5, v4

    const/16 v25, 0x1

    add-int/lit8 v5, v5, -0x1

    move-object/from16 v37, v11

    move/from16 v11, v24

    if-ge v11, v5, :cond_18

    .line 1766
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 v24, v11

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v38, v8

    array-length v8, v4

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "data2:"

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v8, "xml:"

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v8, v4, v15

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1767
    aget-object v5, v4, v15

    invoke-virtual {v5, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v8, v24, -0x3

    if-ltz v8, :cond_e

    .line 1772
    aget-object v11, v4, v8

    invoke-virtual {v11, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_d

    .line 1774
    sget-object v11, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v39, v8

    aget-object v8, v4, v39

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1775
    aget-object v8, v4, v39

    invoke-virtual {v8, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    const/4 v15, 0x0

    .line 1776
    aget-object v11, v8, v15

    move-object/from16 v15, v23

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_c

    .line 1778
    new-instance v8, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v15}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v8, v6, v11}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v11, v19

    goto :goto_8

    :cond_c
    const/16 v25, 0x1

    .line 1780
    aget-object v8, v8, v25

    move-object/from16 v11, v19

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_d
    move/from16 v39, v8

    move-object/from16 v11, v19

    move-object/from16 v15, v23

    .line 1787
    new-instance v8, Lcom/app/orsozoxi/Beans/Bible;

    move-object/from16 v19, v4

    invoke-virtual {v1, v15}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v8, v6, v4}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_e
    move/from16 v39, v8

    move-object/from16 v11, v19

    move-object/from16 v15, v23

    :goto_8
    move-object/from16 v19, v4

    :goto_9
    const/4 v4, 0x0

    .line 1794
    aget-object v8, v5, v4

    invoke-virtual {v8, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13

    const/16 v25, 0x1

    aget-object v4, v5, v25

    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13

    .line 1799
    aget-object v2, v5, v25

    const/16 v20, 0x2

    .line 1800
    aget-object v2, v5, v20

    .line 1801
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1802
    array-length v4, v5

    const/4 v8, 0x4

    if-ne v4, v8, :cond_f

    .line 1804
    aget-object v4, v5, v21

    goto :goto_a

    :cond_f
    move-object v4, v6

    .line 1806
    :goto_a
    array-length v8, v5

    move-object/from16 v23, v4

    const/4 v4, 0x5

    if-ne v8, v4, :cond_10

    .line 1808
    aget-object v4, v5, v21

    const/16 v22, 0x4

    .line 1809
    aget-object v5, v5, v22

    goto :goto_b

    :cond_10
    move-object v5, v6

    move-object/from16 v4, v23

    .line 1811
    :goto_b
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_11

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_11

    .line 1813
    new-instance v8, Lcom/app/orsozoxi/Beans/Bible;

    move-object/from16 v23, v10

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v40, v11

    iget-object v11, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v39

    invoke-virtual/range {v39 .. v39}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v11, v11, v30

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v11, v18

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v14, v38

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v18, v15

    move-object/from16 v15, v37

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v37, v13

    move-object/from16 v13, v29

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v8, v6, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v29, v9

    goto/16 :goto_c

    :cond_11
    move-object/from16 v23, v10

    move-object/from16 v40, v11

    move-object/from16 v11, v18

    move-object/from16 v8, v38

    move-object/from16 v18, v15

    move-object/from16 v15, v37

    move-object/from16 v37, v13

    move-object/from16 v13, v29

    .line 1815
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_12

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    .line 1818
    new-instance v5, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v29, v9

    iget-object v9, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v38

    invoke-virtual/range {v38 .. v38}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v9, v9, v30

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v6, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_12
    move-object/from16 v29, v9

    .line 1822
    new-instance v4, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v9, v9, v30

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v6, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_c
    move-object/from16 v9, v18

    move-object/from16 v5, v29

    move-object/from16 v4, v37

    goto/16 :goto_d

    :cond_13
    move-object/from16 v29, v9

    move-object/from16 v23, v10

    move-object/from16 v40, v11

    move-object/from16 v11, v18

    move-object/from16 v8, v38

    move-object/from16 v18, v15

    move-object/from16 v15, v37

    move-object/from16 v37, v13

    if-ltz v39, :cond_17

    .line 1832
    aget-object v4, v19, v39

    move-object/from16 v5, v29

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_16

    .line 1834
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v19, v39

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1835
    aget-object v2, v19, v39

    move-object/from16 v4, v37

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x0

    .line 1836
    aget-object v10, v2, v9

    move-object/from16 v9, v18

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_14

    .line 1838
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v13, v13, v30

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v6, v7}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_d

    :cond_14
    const/16 v25, 0x1

    .line 1841
    aget-object v2, v2, v25

    move-object/from16 v10, v40

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_15

    .line 1843
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v40, v10

    iget-object v10, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v10, v10, v30

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v6, v7}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_d

    :cond_15
    move-object/from16 v40, v10

    goto/16 :goto_d

    :cond_16
    move-object/from16 v9, v18

    move-object/from16 v4, v37

    .line 1849
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v13, v13, v30

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v6, v7}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_17
    move-object/from16 v9, v18

    move-object/from16 v5, v29

    move-object/from16 v4, v37

    .line 1855
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v9}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v2, v6, v10}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1856
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v13, v13, v30

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v6, v7}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_d
    move-object/from16 v29, v15

    move-object/from16 v37, v19

    const/4 v15, 0x0

    const/16 v20, 0x2

    const/16 v22, 0x4

    const/16 v25, 0x1

    goto :goto_e

    :cond_18
    move-object v5, v9

    move/from16 v24, v11

    move-object/from16 v11, v18

    move-object/from16 v40, v19

    move-object/from16 v9, v23

    move-object/from16 v19, v4

    move-object/from16 v23, v10

    move-object v4, v13

    move-object/from16 v29, v37

    const/4 v15, 0x0

    const/16 v20, 0x2

    const/16 v22, 0x4

    const/16 v25, 0x1

    move-object/from16 v37, v19

    :goto_e
    move-object/from16 v19, v12

    goto/16 :goto_18

    :cond_19
    move-object/from16 v40, v23

    move-object/from16 v23, v10

    move-object/from16 v10, v40

    move-object/from16 v40, v19

    move-object/from16 v19, v4

    move-object v4, v13

    move-object v13, v5

    move-object v5, v9

    move v9, v15

    move-object v15, v11

    move-object/from16 v11, v18

    .line 1871
    invoke-virtual {v15, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-nez v18, :cond_25

    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_25

    .line 1873
    aget-object v8, v19, v9

    invoke-virtual {v8, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    add-int/lit8 v8, v24, -0x3

    if-ltz v8, :cond_1c

    move/from16 v18, v8

    .line 1878
    aget-object v8, v19, v18

    invoke-virtual {v8, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_1b

    .line 1880
    aget-object v8, v19, v18

    invoke-virtual {v8, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    const/16 v29, 0x0

    .line 1881
    aget-object v8, v8, v29

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1a

    .line 1883
    new-instance v8, Lcom/app/orsozoxi/Beans/Bible;

    move/from16 v29, v9

    invoke-virtual {v1, v10}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v6, v9}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_1a
    move/from16 v29, v9

    goto :goto_f

    :cond_1b
    move/from16 v29, v9

    .line 1888
    new-instance v8, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v10}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v6, v9}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_1c
    move/from16 v18, v8

    move/from16 v29, v9

    .line 1894
    new-instance v8, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v10}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v6, v9}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_f
    move-object/from16 v9, v19

    .line 1898
    array-length v8, v9

    const/16 v20, 0x2

    add-int/lit8 v8, v8, -0x2

    move-object/from16 v19, v12

    move/from16 v12, v24

    if-ge v12, v8, :cond_24

    .line 1899
    aget-object v8, v9, v29

    invoke-virtual {v8, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    move/from16 v24, v12

    const/16 v29, 0x0

    .line 1900
    aget-object v12, v8, v29

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_21

    const/16 v25, 0x1

    .line 1905
    aget-object v2, v8, v25

    const/16 v20, 0x2

    .line 1906
    aget-object v2, v8, v20

    .line 1907
    sget-object v12, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v37, v9

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v38, v4

    move-object/from16 v4, v23

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v12, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1908
    array-length v9, v8

    const/4 v12, 0x4

    if-ne v9, v12, :cond_1d

    .line 1910
    aget-object v9, v8, v21

    goto :goto_10

    :cond_1d
    move-object v9, v6

    .line 1912
    :goto_10
    array-length v12, v8

    move-object/from16 v23, v8

    const/4 v8, 0x5

    if-ne v12, v8, :cond_1e

    .line 1914
    aget-object v9, v23, v21

    const/16 v22, 0x4

    .line 1915
    aget-object v8, v23, v22

    goto :goto_11

    :cond_1e
    move-object v8, v6

    .line 1917
    :goto_11
    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1f

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1f

    .line 1919
    new-instance v12, Lcom/app/orsozoxi/Beans/Bible;

    move-object/from16 v23, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v39, v10

    iget-object v10, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v10, v10, v30

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " -"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v12, v6, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_12

    :cond_1f
    move-object/from16 v23, v4

    move-object/from16 v39, v10

    .line 1921
    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_20

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_20

    .line 1924
    new-instance v4, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v10, v10, v30

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v6, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 1928
    :cond_20
    new-instance v4, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v9, v9, v30

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v6, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_12
    move-object/from16 v4, v38

    move-object/from16 v9, v39

    goto/16 :goto_17

    :cond_21
    move-object/from16 v38, v4

    move-object/from16 v37, v9

    move-object/from16 v39, v10

    if-ltz v18, :cond_23

    .line 1938
    aget-object v4, v37, v18

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_22

    .line 1940
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v37, v18

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1941
    aget-object v2, v37, v18

    move-object/from16 v4, v38

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/16 v29, 0x0

    .line 1942
    aget-object v2, v2, v29

    move-object/from16 v9, v39

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_30

    .line 1944
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v10, v10, v30

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v6, v7}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_17

    :cond_22
    move-object/from16 v4, v38

    move-object/from16 v9, v39

    .line 1951
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v10, v10, v30

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v6, v7}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_17

    :cond_23
    move-object/from16 v4, v38

    move-object/from16 v9, v39

    .line 1957
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v9}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v6, v7}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_17

    :cond_24
    move-object/from16 v37, v9

    move-object v9, v10

    move/from16 v24, v12

    goto/16 :goto_17

    :cond_25
    move/from16 v29, v9

    move-object v9, v10

    move-object/from16 v37, v19

    move-object/from16 v19, v12

    .line 1973
    aget-object v10, v37, v29

    invoke-virtual {v10, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    add-int/lit8 v10, v24, -0x3

    if-ltz v10, :cond_27

    .line 1978
    aget-object v12, v37, v10

    invoke-virtual {v12, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_26

    .line 1980
    aget-object v12, v37, v10

    invoke-virtual {v12, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    const/16 v18, 0x0

    .line 1981
    aget-object v12, v12, v18

    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_27

    .line 1983
    new-instance v12, Lcom/app/orsozoxi/Beans/Bible;

    move/from16 v18, v10

    invoke-virtual {v1, v9}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v12, v6, v10}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_26
    move/from16 v18, v10

    .line 1988
    new-instance v10, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v9}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v10, v6, v12}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_27
    move/from16 v18, v10

    :goto_13
    move-object/from16 v10, v37

    .line 1998
    array-length v12, v10

    const/16 v20, 0x2

    add-int/lit8 v12, v12, -0x2

    move-object/from16 v37, v10

    move/from16 v10, v24

    if-ge v10, v12, :cond_2f

    aget-object v12, v37, v10

    invoke-virtual {v12, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_2f

    .line 1999
    aget-object v12, v37, v29

    invoke-virtual {v12, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    move/from16 v24, v10

    const/16 v29, 0x0

    .line 2000
    aget-object v10, v12, v29

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2c

    const/16 v25, 0x1

    .line 2005
    aget-object v2, v12, v25

    const/16 v20, 0x2

    .line 2006
    aget-object v2, v12, v20

    .line 2007
    sget-object v10, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v29, v15

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v38, v4

    move-object/from16 v4, v23

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v10, v15}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2008
    array-length v10, v12

    const/4 v15, 0x4

    if-ne v10, v15, :cond_28

    .line 2010
    aget-object v10, v12, v21

    goto :goto_14

    :cond_28
    move-object v10, v6

    .line 2012
    :goto_14
    array-length v15, v12

    move-object/from16 v23, v4

    const/4 v4, 0x5

    if-ne v15, v4, :cond_29

    .line 2014
    aget-object v10, v12, v21

    const/16 v22, 0x4

    .line 2015
    aget-object v12, v12, v22

    goto :goto_15

    :cond_29
    const/16 v22, 0x4

    move-object v12, v6

    .line 2017
    :goto_15
    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_2a

    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_2a

    .line 2019
    new-instance v15, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v39, v9

    iget-object v9, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v9, v9, v30

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v15, v6, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    :cond_2a
    move-object/from16 v39, v9

    .line 2021
    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2b

    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b

    .line 2024
    new-instance v4, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v9, v9, v30

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v6, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 2028
    :cond_2b
    new-instance v4, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v8, v8, v30

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v6, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_16
    move-object/from16 v4, v38

    move-object/from16 v9, v39

    const/4 v15, 0x0

    goto/16 :goto_18

    :cond_2c
    move-object/from16 v38, v4

    move-object/from16 v39, v9

    move-object/from16 v29, v15

    const/16 v20, 0x2

    const/16 v22, 0x4

    const/16 v25, 0x1

    if-ltz v18, :cond_2e

    .line 2038
    aget-object v4, v37, v18

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2d

    .line 2040
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v37, v18

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2041
    aget-object v2, v37, v18

    move-object/from16 v4, v38

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v15, 0x0

    .line 2042
    aget-object v2, v2, v15

    move-object/from16 v9, v39

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_31

    .line 2044
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v8, v8, v30

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v6, v7}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_2d
    move-object/from16 v4, v38

    move-object/from16 v9, v39

    const/4 v15, 0x0

    .line 2052
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v1, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v8, v8, v30

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v6, v7}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_2e
    move-object/from16 v4, v38

    move-object/from16 v9, v39

    const/4 v15, 0x0

    .line 2058
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v1, v9}, Lcom/app/orsozoxi/Katamaras;->typeofslah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v6, v7}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_2f
    move/from16 v24, v10

    :cond_30
    :goto_17
    move-object/from16 v29, v15

    const/4 v15, 0x0

    const/16 v20, 0x2

    const/16 v22, 0x4

    const/16 v25, 0x1

    .line 2075
    :cond_31
    :goto_18
    invoke-virtual/range {v35 .. v35}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v7, v15

    move/from16 v8, v17

    move/from16 v10, v27

    move-object/from16 v12, v28

    :goto_19
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_38

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    move-object/from16 v14, v29

    .line 2077
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    const-string v15, "<br>"

    if-nez v17, :cond_34

    move-object/from16 v1, v19

    :try_start_5
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_35

    if-lt v7, v8, :cond_33

    move-object/from16 v18, v2

    .line 2081
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v38, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2082
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2083
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move/from16 v4, v36

    if-gt v8, v4, :cond_32

    add-int/lit8 v8, v8, 0x1

    .line 2088
    new-instance v12, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v12, v15, v13}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_32
    move-object v12, v2

    goto :goto_1a

    :cond_33
    move-object/from16 v18, v2

    move-object/from16 v38, v4

    move/from16 v4, v36

    :goto_1a
    add-int/lit8 v7, v7, 0x1

    goto :goto_1b

    :cond_34
    move-object/from16 v1, v19

    :cond_35
    move-object/from16 v18, v2

    move-object/from16 v38, v4

    move/from16 v4, v36

    .line 2093
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_37

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_37

    if-ne v8, v10, :cond_36

    add-int/lit8 v2, v8, 0x1

    .line 2098
    new-instance v15, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v15, v2, v13}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_36
    add-int/lit8 v10, v10, 0x1

    goto :goto_1b

    .line 2105
    :cond_37
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 2106
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static/range {v32 .. v32}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v2, v15, v13}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v32, v32, 0x1

    :goto_1b
    move-object/from16 v19, v1

    move/from16 v36, v4

    move-object/from16 v29, v14

    move-object/from16 v2, v18

    move-object/from16 v4, v38

    const/4 v15, 0x0

    move-object/from16 v1, p0

    goto/16 :goto_19

    :cond_38
    move-object/from16 v38, v4

    move-object/from16 v1, v19

    move-object/from16 v14, v29

    move/from16 v4, v36

    move/from16 v17, v8

    move/from16 v27, v10

    move-object/from16 v28, v12

    goto :goto_1c

    :cond_39
    move-object/from16 v33, v2

    move-object/from16 v37, v4

    move-object/from16 v34, v5

    move v4, v7

    move-object v5, v9

    move-object v14, v11

    move-object v1, v12

    move-object/from16 v38, v13

    move-object/from16 v11, v18

    move-object/from16 v40, v19

    move-object/from16 v9, v23

    const/16 v20, 0x2

    const/16 v22, 0x4

    const/16 v25, 0x1

    move-object/from16 v23, v10

    :goto_1c
    move/from16 v15, v32

    move-object v12, v1

    move v7, v4

    move-object/from16 v18, v11

    move-object v11, v14

    move-object/from16 v10, v23

    move/from16 v14, v30

    move-object/from16 v8, v31

    move-object/from16 v2, v33

    move-object/from16 v4, v37

    move-object/from16 v13, v38

    move-object/from16 v19, v40

    move-object/from16 v1, p0

    move-object/from16 v23, v9

    move-object v9, v5

    move-object/from16 v5, v34

    goto/16 :goto_7

    :cond_3a
    move-object/from16 v33, v2

    move-object/from16 v37, v4

    goto :goto_1d

    :cond_3b
    move-object/from16 v33, v2

    move-object/from16 v37, v4

    move/from16 v26, v8

    :goto_1d
    move-object v5, v9

    move-object v14, v11

    move-object v1, v12

    move-object/from16 v40, v19

    move-object/from16 v9, v23

    .line 2114
    aget-object v2, v37, v24

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3d

    aget-object v2, v37, v24

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    if-eqz v2, :cond_3c

    goto :goto_1e

    :cond_3c
    move-object v12, v1

    move-object v11, v14

    move-object/from16 v10, v16

    move/from16 v8, v26

    goto :goto_1f

    :cond_3d
    :goto_1e
    move-object v10, v6

    move-object v11, v10

    move-object v12, v11

    move-object/from16 v40, v12

    const/4 v8, 0x0

    :goto_1f
    move-object v13, v9

    move-object/from16 v9, v40

    :goto_20
    add-int/lit8 v7, v24, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, v33

    move-object/from16 v4, v37

    const/4 v5, 0x0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 2179
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_21

    :catch_1
    move-exception v0

    .line 2176
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_3e
    :goto_21
    return-object v3
.end method

.method public loadinmapp(Ljava/lang/String;II)V
    .locals 3

    .line 4037
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "beshooooooooo"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 4039
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->levelsMap:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 4040
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->levels:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 4041
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/Katamaras;->levelsMap:Ljava/util/HashMap;

    .line 4042
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/Katamaras;->levels:Ljava/util/ArrayList;

    .line 4045
    invoke-virtual {p0, p2, p3}, Lcom/app/orsozoxi/Katamaras;->updatelistOld(II)[Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 4046
    :goto_0
    array-length p3, p1

    if-ge p2, p3, :cond_0

    .line 4048
    iget-object p3, p0, Lcom/app/orsozoxi/Katamaras;->levels:Ljava/util/ArrayList;

    aget-object v0, p1, p2

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 4051
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->levelsMap:Ljava/util/HashMap;

    new-instance p2, Ljava/util/ArrayList;

    iget-object p3, p0, Lcom/app/orsozoxi/Katamaras;->levels:Ljava/util/ArrayList;

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string p3, "0"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4052
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->levels:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 406
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    iget v1, p0, Lcom/app/orsozoxi/Katamaras;->pos:I

    invoke-interface {v0, v1}, Landroid/widget/ListAdapter;->getItemId(I)J

    .line 408
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/app/orsozoxi/Katamaras;->arabic:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/app/orsozoxi/Katamaras;->coptic:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    move v3, v2

    .line 409
    :goto_0
    iget-object v4, p0, Lcom/app/orsozoxi/Katamaras;->legendList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 411
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->legendList:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 413
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v1, 0x7f09019d

    if-eq p1, v1, :cond_3

    const v1, 0x7f0901a6

    if-eq p1, v1, :cond_2

    const v0, 0x7f0901a9

    if-eq p1, v0, :cond_1

    return-void

    .line 425
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v2}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 428
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/app/orsozoxi/KatamarasTafserActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 431
    const-string/jumbo v0, "tafserDay"

    iget v1, p0, Lcom/app/orsozoxi/Katamaras;->soomKeberDayForTafser:I

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 432
    const-string/jumbo v0, "title"

    const-string/jumbo v1, "\u062a\u0641\u0633\u064a\u0631 \u0642\u0637\u0645\u0627\u0631\u0633 \u0627\u0644\u0635\u0648\u0645"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 433
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Katamaras;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 421
    :cond_2
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v2}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 422
    invoke-static {p0, v0}, Lcom/app/orsozoxi/app;->shareText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 416
    :cond_3
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v2}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 417
    invoke-static {p0, v0}, Lcom/app/orsozoxi/app;->copyText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 0

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 11

    .line 129
    invoke-super/range {p0 .. p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f0c0034

    .line 130
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->setContentView(I)V

    .line 132
    invoke-virtual {p0}, Lcom/app/orsozoxi/Katamaras;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    new-instance v2, Lcom/app/orsozoxi/Katamaras$1;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Lcom/app/orsozoxi/Katamaras$1;-><init>(Lcom/app/orsozoxi/Katamaras;Z)V

    invoke-virtual {v0, p0, v2}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    const v0, 0x7f120464

    .line 148
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->ma:Ljava/lang/String;

    const v0, 0x7f12045c

    .line 149
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->ba:Ljava/lang/String;

    const v0, 0x7f120465

    .line 150
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->mb:Ljava/lang/String;

    const v0, 0x7f12045d

    .line 151
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->bb:Ljava/lang/String;

    const v0, 0x7f12045a

    .line 152
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->bo:Ljava/lang/String;

    const v0, 0x7f120461

    .line 153
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->ka:Ljava/lang/String;

    const v0, 0x7f120453

    .line 154
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->ab:Ljava/lang/String;

    const v0, 0x7f120466

    .line 155
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->m:Ljava/lang/String;

    const v0, 0x7f120467

    .line 156
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->mm:Ljava/lang/String;

    const v0, 0x7f120471

    .line 157
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->b:Ljava/lang/String;

    const v0, 0x7f12046c

    .line 158
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->n:Ljava/lang/String;

    const v0, 0x7f0900cb

    .line 161
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->playmusic:Landroid/widget/Button;

    const/4 v2, 0x0

    .line 162
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 163
    invoke-virtual {p0}, Lcom/app/orsozoxi/Katamaras;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v4, 0x7f110005

    invoke-static {v0, v4}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->mp:Landroid/media/MediaPlayer;

    .line 164
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->playmusic:Landroid/widget/Button;

    const v4, 0x7f0800ad

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 165
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->playmusic:Landroid/widget/Button;

    new-instance v4, Lcom/app/orsozoxi/Katamaras$2;

    invoke-direct {v4, p0}, Lcom/app/orsozoxi/Katamaras$2;-><init>(Lcom/app/orsozoxi/Katamaras;)V

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 187
    iput-object p0, p0, Lcom/app/orsozoxi/Katamaras;->ctx:Landroid/content/Context;

    .line 189
    invoke-virtual {p0}, Lcom/app/orsozoxi/Katamaras;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v4, 0x80

    invoke-virtual {v0, v4}, Landroid/view/Window;->addFlags(I)V

    .line 190
    new-instance v0, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 192
    invoke-direct {p0}, Lcom/app/orsozoxi/Katamaras;->initFloating()V

    const v0, 0x7f0904b3

    .line 195
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->arabic:Landroid/widget/TextView;

    const v0, 0x7f0904b7

    .line 196
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->coptic:Landroid/widget/TextView;

    const v0, 0x7f0904bc

    .line 197
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    const v0, 0x7f0904df

    .line 199
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const v4, 0x7f0903d5

    .line 201
    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;

    .line 202
    invoke-static {v4, v0}, Lcom/hieupt/android/standalonescrollbar/ViewExtensionsKt;->attachTo(Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;)V

    .line 203
    new-instance v4, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v5, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v4, p0, v5}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 204
    invoke-virtual {v4}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v5, 0x7f080091

    if-eqz v4, :cond_1

    .line 207
    invoke-virtual {v4}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v4

    if-nez v4, :cond_0

    .line 208
    invoke-virtual {v0, v5}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    goto :goto_0

    .line 211
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->arabic:Landroid/widget/TextView;

    const-string v4, "#000000"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 212
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->coptic:Landroid/widget/TextView;

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 213
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->event:Landroid/widget/TextView;

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 217
    :cond_1
    invoke-virtual {v0, v5}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    :goto_0
    const v0, 0x7f0900d4

    .line 220
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 222
    new-instance v4, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v4, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    iput-object v4, p0, Lcom/app/orsozoxi/Katamaras;->slide_me:Lcom/navdrawer/SimpleSideDrawer;

    const v5, 0x7f0c00bd

    .line 223
    invoke-virtual {v4, v5}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    .line 225
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 227
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v4, 0x7f090245

    .line 229
    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ExpandableListView;

    .line 230
    new-instance v5, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v6, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v7, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v5, p0, p0, v6, v7}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 232
    invoke-virtual {v4, v5}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 233
    new-instance v4, Lcom/app/orsozoxi/Katamaras$3;

    invoke-direct {v4, p0}, Lcom/app/orsozoxi/Katamaras$3;-><init>(Lcom/app/orsozoxi/Katamaras;)V

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 243
    invoke-virtual {p0}, Lcom/app/orsozoxi/Katamaras;->getResources()Landroid/content/res/Resources;

    .line 244
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->legendList:Ljava/util/List;

    const v0, 0x7f090134

    .line 247
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->dailysearch:Landroid/widget/Button;

    .line 248
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->d:Ljava/util/Dictionary;

    const/16 v0, 0x49

    .line 249
    new-array v4, v0, [Ljava/lang/String;

    iput-object v4, p0, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    .line 250
    iput v2, p0, Lcom/app/orsozoxi/Katamaras;->book:I

    .line 251
    iput v2, p0, Lcom/app/orsozoxi/Katamaras;->chapter:I

    .line 252
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Lcom/app/orsozoxi/Katamaras;->levelsMap:Ljava/util/HashMap;

    .line 253
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lcom/app/orsozoxi/Katamaras;->levels:Ljava/util/ArrayList;

    .line 256
    :try_start_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Katamaras;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    const-string v5, "biblenames.xml"

    invoke-virtual {v4, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    .line 257
    invoke-virtual {v4}, Ljava/io/InputStream;->available()I

    move-result v5

    .line 258
    new-array v5, v5, [B

    .line 259
    invoke-virtual {v4, v5}, Ljava/io/InputStream;->read([B)I

    .line 260
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([B)V

    .line 261
    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 262
    new-array v5, v0, [Ljava/lang/String;

    iput-object v5, p0, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    .line 263
    new-instance v5, Ljava/util/Hashtable;

    invoke-direct {v5}, Ljava/util/Hashtable;-><init>()V

    iput-object v5, p0, Lcom/app/orsozoxi/Katamaras;->d:Ljava/util/Dictionary;

    move v5, v2

    .line 264
    :goto_1
    array-length v6, v4

    if-ge v5, v6, :cond_3

    if-ge v5, v0, :cond_2

    .line 270
    iget-object v6, p0, Lcom/app/orsozoxi/Katamaras;->d:Ljava/util/Dictionary;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aget-object v8, v4, v5

    invoke-virtual {v6, v7, v8}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 271
    iget-object v6, p0, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    aget-object v7, v4, v5

    aput-object v7, v6, v5
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :catch_0
    move-exception v0

    .line 276
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_3
    const v0, 0x7f09023a

    .line 278
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Views/NonScrollListView;

    iput-object v0, p0, Lcom/app/orsozoxi/Katamaras;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    .line 279
    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setBackgroundColor(I)V

    .line 280
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setCacheColorHint(I)V

    .line 281
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 282
    new-instance v4, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Katamaras;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    iget-object v7, p0, Lcom/app/orsozoxi/Katamaras;->legendList:Ljava/util/List;

    iget-object v8, p0, Lcom/app/orsozoxi/Katamaras;->books:[Ljava/lang/String;

    const/4 v9, 0x0

    const/4 v10, -0x1

    const v6, 0x7f0c0165

    invoke-direct/range {v4 .. v10}, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;-><init>(Landroid/content/Context;ILjava/util/List;[Ljava/lang/String;Ljava/util/ArrayList;I)V

    iput-object v4, p0, Lcom/app/orsozoxi/Katamaras;->bibleAdapter:Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;

    .line 283
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v0, v4}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 285
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 286
    new-instance v2, Ljava/sql/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-direct {v2, v4, v5}, Ljava/sql/Date;-><init>(J)V

    .line 287
    invoke-virtual {v2}, Ljava/sql/Date;->toGMTString()Ljava/lang/String;

    move-result-object v2

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 289
    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    iput v2, p0, Lcom/app/orsozoxi/Katamaras;->yearr:I

    const/4 v2, 0x2

    .line 290
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v4

    iput v4, p0, Lcom/app/orsozoxi/Katamaras;->monthh:I

    const/4 v4, 0x5

    .line 291
    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Katamaras;->dayy:I

    .line 296
    invoke-direct {p0}, Lcom/app/orsozoxi/Katamaras;->ShowAfter5Message()V

    .line 298
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 300
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v5

    const/16 v6, 0xb

    .line 301
    invoke-virtual {v5, v6}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual {v5, v6, v7}, Ljava/util/Calendar;->set(II)V

    .line 302
    invoke-virtual {v5, v6}, Ljava/util/Calendar;->get(I)I

    move-result v5

    const/16 v7, 0x11

    const/4 v8, 0x7

    if-lt v5, v7, :cond_4

    .line 304
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v5

    .line 305
    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v5, v6, v0}, Ljava/util/Calendar;->set(II)V

    .line 306
    new-instance v0, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v0}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    const/4 v6, 0x6

    .line 309
    invoke-virtual {v5, v6}, Ljava/util/Calendar;->get(I)I

    move-result v7

    add-int/2addr v7, v3

    .line 308
    invoke-virtual {v5, v6, v7}, Ljava/util/Calendar;->set(II)V

    .line 312
    invoke-virtual {v0, v6}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v7

    add-int/2addr v7, v3

    .line 311
    invoke-virtual {v0, v6, v7}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 314
    invoke-virtual {v0, v4}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v6

    invoke-virtual {v0, v2}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v7

    invoke-virtual {v0, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v0

    .line 315
    invoke-virtual {v5, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    move v9, v6

    invoke-virtual {v5, v2}, Ljava/util/Calendar;->get(I)I

    move-result v6

    move v2, v7

    invoke-virtual {v5, v3}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual {v5, v8}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-direct {p0, v3}, Lcom/app/orsozoxi/Katamaras;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v8

    move-object v1, p0

    move v3, v2

    move v5, v4

    move v2, v9

    move v4, v0

    .line 314
    invoke-virtual/range {v1 .. v8}, Lcom/app/orsozoxi/Katamaras;->calculateEvents(IIIIIILjava/lang/String;)Ljava/lang/String;

    goto :goto_2

    .line 319
    :cond_4
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 320
    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v0, v6, v5}, Ljava/util/Calendar;->set(II)V

    .line 321
    new-instance v5, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v5}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    .line 323
    invoke-virtual {v5, v4}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v6

    invoke-virtual {v5, v2}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v7

    invoke-virtual {v5, v3}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    .line 324
    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v0, v8}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/app/orsozoxi/Katamaras;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v8

    move v1, v6

    move v6, v2

    move v2, v1

    move v1, v7

    move v7, v3

    move v3, v1

    move v1, v5

    move v5, v4

    move v4, v1

    move-object v1, p0

    .line 323
    invoke-virtual/range {v1 .. v8}, Lcom/app/orsozoxi/Katamaras;->calculateEvents(IIIIIILjava/lang/String;)Ljava/lang/String;

    .line 328
    :goto_2
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->dailysearch:Landroid/widget/Button;

    new-instance v2, Lcom/app/orsozoxi/Katamaras$4;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/Katamaras$4;-><init>(Lcom/app/orsozoxi/Katamaras;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090135

    .line 337
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 338
    new-instance v2, Lcom/app/orsozoxi/Katamaras$5;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/Katamaras$5;-><init>(Lcom/app/orsozoxi/Katamaras;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 7

    const/16 v0, 0x3e7

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 3326
    :cond_0
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "monthhdialog"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/app/orsozoxi/Katamaras;->monthh:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "++"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/app/orsozoxi/Katamaras;->yearr:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "=="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/app/orsozoxi/Katamaras;->dayy:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3327
    new-instance v1, Landroid/app/DatePickerDialog;

    iget-object v3, p0, Lcom/app/orsozoxi/Katamaras;->datePickerListener:Landroid/app/DatePickerDialog$OnDateSetListener;

    iget v4, p0, Lcom/app/orsozoxi/Katamaras;->yearr:I

    iget v5, p0, Lcom/app/orsozoxi/Katamaras;->monthh:I

    iget v6, p0, Lcom/app/orsozoxi/Katamaras;->dayy:I

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V

    return-object v1
.end method

.method protected onDestroy()V
    .locals 1

    .line 3583
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 3584
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 14

    .line 3954
    invoke-static {p0}, Lcom/app/orsozoxi/AppLeftSlider;->setCurrentActivity(Landroid/app/Activity;)V

    .line 3955
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 3962
    new-instance v1, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v1}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    const/16 v2, 0xb

    .line 3963
    invoke-virtual {v1, v2}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 3964
    new-instance v3, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v3}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    .line 3966
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v4

    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getDay()I

    move-result v4

    const/4 v5, 0x5

    invoke-virtual {v3, v5, v4}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 3967
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v4

    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getMonth()I

    move-result v4

    const/4 v6, 0x1

    sub-int/2addr v4, v6

    const/4 v7, 0x2

    invoke-virtual {v3, v7, v4}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 3968
    invoke-static {}, Lcom/app/orsozoxi/app;->getCopticDate()Lcom/app/orsozoxi/KholgayBeans/CopticDate;

    move-result-object v4

    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->getYear()I

    move-result v4

    invoke-virtual {v3, v6, v4}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 3970
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    .line 3971
    invoke-virtual {v4, v2}, Ljava/util/Calendar;->get(I)I

    move-result v8

    invoke-virtual {v4, v2, v8}, Ljava/util/Calendar;->set(II)V

    .line 3972
    invoke-virtual {v4, v2}, Ljava/util/Calendar;->get(I)I

    move-result v4

    const/16 v8, 0x17

    if-ge v4, v8, :cond_0

    .line 3973
    invoke-virtual {v1, v2}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    add-int/2addr v4, v6

    invoke-virtual {v3, v2, v4}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    goto :goto_0

    .line 3975
    :cond_0
    invoke-virtual {v1, v2}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v4

    invoke-virtual {v3, v2, v4}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    :goto_0
    const/16 v4, 0xc

    .line 3977
    invoke-virtual {v1, v4}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v8

    invoke-virtual {v3, v4, v8}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    const/16 v8, 0xd

    .line 3978
    invoke-virtual {v1, v8}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v9

    invoke-virtual {v3, v8, v9}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 3980
    invoke-virtual {v3}, Lcom/ibm/icu/util/CopticCalendar;->getTimeInMillis()J

    move-result-wide v9

    invoke-virtual {v1}, Lcom/ibm/icu/util/CopticCalendar;->getTimeInMillis()J

    move-result-wide v11

    sub-long/2addr v9, v11

    const-wide/32 v11, 0x5265c00

    .line 3982
    div-long/2addr v9, v11

    .line 3984
    sget-object v11, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "dayss"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3985
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ""

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 3987
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v10

    .line 3989
    sget-object v11, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3990
    sget-object v11, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "dayssthatDay"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object v13

    invoke-virtual {v13}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3991
    sget-object v11, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "daysstoday"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object v13

    invoke-virtual {v13}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3994
    new-instance v11, Ljava/text/SimpleDateFormat;

    const-string v12, "MMM dd, yyyy hh:mm:ss a"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v13

    invoke-direct {v11, v12, v13}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 3997
    :try_start_0
    invoke-virtual {v3}, Lcom/ibm/icu/util/CopticCalendar;->getTime()Ljava/util/Date;

    move-result-object v12

    invoke-virtual {v12}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const/4 v11, 0x6

    .line 3999
    invoke-virtual {v10, v11}, Ljava/util/Calendar;->get(I)I

    move-result v12

    add-int/2addr v12, v9

    invoke-virtual {v10, v11, v12}, Ljava/util/Calendar;->set(II)V

    .line 4000
    invoke-virtual {v1, v2}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v9

    invoke-virtual {v10, v2, v9}, Ljava/util/Calendar;->set(II)V

    .line 4001
    invoke-virtual {v1, v4}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v2

    invoke-virtual {v10, v4, v2}, Ljava/util/Calendar;->set(II)V

    .line 4002
    invoke-virtual {v1, v8}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    invoke-virtual {v10, v8, v1}, Ljava/util/Calendar;->set(II)V

    .line 4007
    :goto_1
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "dayssnewCalendar"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 4009
    invoke-static {v1}, Lcom/app/orsozoxi/app;->setCopticDate(Lcom/app/orsozoxi/KholgayBeans/CopticDate;)V

    .line 4010
    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->legendList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 4011
    invoke-virtual {v3, v5}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    invoke-virtual {v3, v7}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v2

    invoke-virtual {v3, v6}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v3

    .line 4012
    invoke-virtual {v10, v5}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v10, v7}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v10, v6}, Ljava/util/Calendar;->get(I)I

    move-result v6

    const/4 v7, 0x7

    invoke-virtual {v10, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-direct {p0, v7}, Lcom/app/orsozoxi/Katamaras;->dayOfWeek(I)Ljava/lang/String;

    move-result-object v7

    move-object v0, p0

    .line 4011
    invoke-virtual/range {v0 .. v7}, Lcom/app/orsozoxi/Katamaras;->calculateEvents(IIIIIILjava/lang/String;)Ljava/lang/String;

    .line 4014
    iget-object v1, p0, Lcom/app/orsozoxi/Katamaras;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setSelection(I)V

    .line 4016
    :cond_1
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onResume()V

    return-void
.end method

.method public playSong()V
    .locals 2

    .line 4026
    :try_start_0
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->mp:Landroid/media/MediaPlayer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 4027
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 4028
    iget-object v0, p0, Lcom/app/orsozoxi/Katamaras;->playmusic:Landroid/widget/Button;

    const v1, 0x7f0800ad

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 4032
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 4030
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public typeofslah(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 3889
    const-string v0, "ma"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    const-string v0, "Ma"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_b

    .line 3893
    :cond_0
    const-string v0, "ba"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    const-string v1, "Ba"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_a

    .line 3897
    :cond_1
    const-string v2, "mb"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_15

    const-string v2, "Mb"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_9

    .line 3901
    :cond_2
    const-string v2, "bb"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_14

    const-string v2, "Bb"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto/16 :goto_8

    .line 3905
    :cond_3
    const-string v2, "bo"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13

    const-string v2, "Bo"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto/16 :goto_7

    .line 3909
    :cond_4
    const-string v2, "ka"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    const-string v2, "Ka"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto/16 :goto_6

    .line 3913
    :cond_5
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_5

    .line 3917
    :cond_6
    const-string v0, "ab"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "Ab"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_4

    .line 3921
    :cond_7
    const-string v0, "m"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "M"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_3

    .line 3925
    :cond_8
    const-string v0, "Mm"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    const-string v0, "mm"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_2

    .line 3929
    :cond_9
    const-string v0, "b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    const-string v0, "B"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_1

    .line 3933
    :cond_a
    const-string v0, "n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "N"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    goto :goto_0

    .line 3937
    :cond_b
    const-string p1, ""

    return-object p1

    .line 3935
    :cond_c
    :goto_0
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->n:Ljava/lang/String;

    return-object p1

    .line 3931
    :cond_d
    :goto_1
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->b:Ljava/lang/String;

    return-object p1

    .line 3927
    :cond_e
    :goto_2
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->mm:Ljava/lang/String;

    return-object p1

    .line 3923
    :cond_f
    :goto_3
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->m:Ljava/lang/String;

    return-object p1

    .line 3919
    :cond_10
    :goto_4
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->ab:Ljava/lang/String;

    return-object p1

    .line 3915
    :cond_11
    :goto_5
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->ba:Ljava/lang/String;

    return-object p1

    .line 3911
    :cond_12
    :goto_6
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->ka:Ljava/lang/String;

    return-object p1

    .line 3907
    :cond_13
    :goto_7
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->bo:Ljava/lang/String;

    return-object p1

    .line 3903
    :cond_14
    :goto_8
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->bb:Ljava/lang/String;

    return-object p1

    .line 3899
    :cond_15
    :goto_9
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->mb:Ljava/lang/String;

    return-object p1

    .line 3895
    :cond_16
    :goto_a
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->ba:Ljava/lang/String;

    return-object p1

    .line 3891
    :cond_17
    :goto_b
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras;->ma:Ljava/lang/String;

    return-object p1
.end method

.method public updatelistOld(II)[Ljava/lang/String;
    .locals 80

    move/from16 v0, p1

    const-string v1, "mybible/old/46-Makabyeen2/"

    const-string v2, "mybible/old/45-Makabyeen1/"

    const-string v3, "mybible/old/44-Malakhy/"

    const-string v4, "mybible/old/43-Zakaria/"

    const-string v5, "mybible/old/42-Heggi/"

    const-string v6, "mybible/old/41-Saphnia/"

    const-string v7, "mybible/old/40-Habakouk/"

    const-string v8, "mybible/old/39-Na7oum/"

    const-string v9, "mybible/old/38-Mikha/"

    const-string v10, "mybible/new/73-RoyaYou7ana/"

    const-string v11, "mybible/old/37-Younan/"

    const-string v12, "mybible/new/72-Yahouza/"

    const-string v13, "mybible/old/36-Obadiah/"

    const-string v14, "mybible/new/71-You7ana3/"

    const-string v15, "mybible/old/35-Amous/"

    move-object/from16 v16, v10

    const-string v10, "mybible/new/70-You7ana2/"

    move-object/from16 v17, v12

    const-string v12, "mybible/old/34-Uoyel/"

    move-object/from16 v18, v14

    const-string v14, "mybible/new/69-You7ana1/"

    move-object/from16 v19, v10

    const-string v10, "mybible/old/33-Hosa3/"

    move-object/from16 v20, v14

    const-string v14, "mybible/new/68-Botros2/"

    move-object/from16 v21, v14

    const-string v14, "mybible/old/32-Daniel/"

    move-object/from16 v22, v1

    const-string v1, "mybible/new/67-Botros1/"

    move-object/from16 v23, v1

    const-string v1, "mybible/old/31-Ezkial/"

    move-object/from16 v24, v2

    const-string v2, "mybible/new/66-Yaquob/"

    move-object/from16 v25, v2

    const-string v2, "mybible/old/30-Baroo5/"

    move-object/from16 v26, v3

    const-string v3, "mybible/new/65-Abranyen/"

    move-object/from16 v27, v3

    const-string v3, "mybible/old/29-MarasyArmya/"

    move-object/from16 v28, v4

    const-string v4, "mybible/new/64-Philimon/"

    move-object/from16 v29, v4

    const-string v4, "mybible/old/28-Armya/"

    move-object/from16 v30, v5

    const-string v5, "mybible/new/63-Titues/"

    move-object/from16 v31, v5

    const-string v5, "mybible/old/27-Ash3ya/"

    move-object/from16 v32, v6

    const-string v6, "mybible/new/62-Timosawes2/"

    move-object/from16 v33, v6

    const-string v6, "mybible/old/26-Yasho3EbnSira5/"

    move-object/from16 v34, v7

    const-string v7, "mybible/new/61-Timosawes1/"

    move-object/from16 v35, v7

    const-string v7, "mybible/old/25-7ekma/"

    move-object/from16 v36, v8

    const-string v8, "mybible/new/60-Tsaloneky2/"

    move-object/from16 v37, v8

    const-string v8, "mybible/old/24-NashedElAnshad/"

    move-object/from16 v38, v9

    const-string v9, "mybible/new/59-Tsaloneky1/"

    move-object/from16 v39, v9

    const-string v9, "mybible/old/23-Gam3a/"

    move-object/from16 v40, v11

    const-string v11, "mybible/new/58-Kolosy/"

    move-object/from16 v41, v11

    const-string v11, "mybible/old/22-Amsal/"

    move-object/from16 v42, v13

    const-string v13, "mybible/new/57-Philipy/"

    move-object/from16 v43, v13

    const-string v13, "mybible/old/21-Psalms/"

    move-object/from16 v44, v15

    const-string v15, "mybible/new/56-Afasos/"

    move-object/from16 v45, v15

    const-string v15, "mybible/old/20-Ayob/"

    move-object/from16 v46, v12

    const-string v12, "mybible/new/55-Ghalatia/"

    move-object/from16 v47, v12

    const-string v12, "mybible/old/19-Aster/"

    move-object/from16 v48, v10

    const-string v10, "mybible/new/54-Koronsos2/"

    move-object/from16 v49, v10

    const-string v10, "mybible/old/18-Yahodet/"

    move-object/from16 v50, v14

    const-string v14, "mybible/new/53-Koronsos1/"

    move-object/from16 v51, v14

    const-string v14, "mybible/old/17-Tobya/"

    move-object/from16 v52, v1

    const-string v1, "mybible/new/52-Romia/"

    move-object/from16 v53, v1

    const-string v1, "mybible/old/16-Na7amya/"

    move-object/from16 v54, v2

    const-string v2, "mybible/new/51-A3mal/"

    move-object/from16 v55, v2

    const-string v2, "mybible/old/15-Ezra/"

    move-object/from16 v56, v3

    const-string v3, "mybible/new/50-Yo7ana/"

    move-object/from16 v57, v3

    const-string v3, "mybible/old/14-AkhbarAyam2/"

    move-object/from16 v58, v4

    const-string v4, "mybible/new/49-Loka/"

    move-object/from16 v59, v4

    const-string v4, "mybible/old/13-AkhbarAyam1/"

    move-object/from16 v60, v5

    const-string v5, "mybible/new/48-Morkos/"

    move-object/from16 v61, v5

    const-string v5, "mybible/old/12-Mlokk2/"

    move-object/from16 v62, v6

    const-string v6, "mybible/new/47-Matta/"

    move-object/from16 v63, v6

    const-string v6, "mybible/old/11-Mlokk1/"

    move-object/from16 v64, v7

    const-string v7, "mybible/old/10-Samuel2/"

    move-object/from16 v65, v8

    const-string v8, "mybible/old/09-Samuel1/"

    move-object/from16 v66, v9

    const-string v9, "mybible/old/08-Ra3os/"

    move-object/from16 v67, v11

    const-string v11, "mybible/old/07-Kodah/"

    move-object/from16 v68, v13

    const-string v13, "mybible/old/06-Yasho3/"

    move-object/from16 v69, v15

    const-string v15, "mybible/old/05-Tasnya/"

    move-object/from16 v70, v12

    const-string v12, "mybible/old/04-Addad/"

    move-object/from16 v71, v10

    const-string v10, "mybible/old/03-Laween/"

    move-object/from16 v72, v14

    const-string v14, "mybible/old/02-Khrog/"

    move-object/from16 v73, v1

    const-string v1, "mybible/old/01-Takwen/"

    move-object/from16 v74, v2

    .line 4926
    invoke-virtual/range {p0 .. p0}, Lcom/app/orsozoxi/Katamaras;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    move-object/from16 v75, v2

    const/16 v76, 0x1

    add-int/lit8 v2, p2, 0x1

    const/16 v77, 0x0

    .line 4930
    :try_start_0
    const-string v78, ""
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v79, v3

    .line 4931
    const-string v3, ".txt"

    if-nez v0, :cond_0

    .line 4933
    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_0
    move/from16 v1, v76

    if-ne v0, v1, :cond_1

    .line 4937
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 4941
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_2
    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    .line 4945
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_3
    const/4 v1, 0x4

    if-ne v0, v1, :cond_4

    .line 4949
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_4
    const/4 v1, 0x5

    if-ne v0, v1, :cond_5

    .line 4953
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_5
    const/4 v1, 0x6

    if-ne v0, v1, :cond_6

    .line 4957
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_6
    const/4 v1, 0x7

    if-ne v0, v1, :cond_7

    .line 4961
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_7
    const/16 v1, 0x8

    if-ne v0, v1, :cond_8

    .line 4965
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_8
    const/16 v1, 0x9

    if-ne v0, v1, :cond_9

    .line 4969
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_9
    const/16 v1, 0xa

    if-ne v0, v1, :cond_a

    .line 4973
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_a
    const/16 v1, 0xb

    if-ne v0, v1, :cond_b

    .line 4977
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_b
    const/16 v1, 0xc

    if-ne v0, v1, :cond_c

    .line 4981
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_c
    const/16 v1, 0xd

    if-ne v0, v1, :cond_d

    .line 4985
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v79

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_d
    const/16 v1, 0xe

    if-ne v0, v1, :cond_e

    .line 4989
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v74

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_e
    const/16 v1, 0xf

    if-ne v0, v1, :cond_f

    .line 4993
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v73

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_f
    const/16 v1, 0x10

    if-ne v0, v1, :cond_10

    .line 4997
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v72

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_10
    const/16 v1, 0x11

    if-ne v0, v1, :cond_11

    .line 5001
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v71

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_11
    const/16 v1, 0x12

    if-ne v0, v1, :cond_12

    .line 5005
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v70

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_12
    const/16 v1, 0x13

    if-ne v0, v1, :cond_13

    .line 5009
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v69

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_13
    const/16 v1, 0x14

    if-ne v0, v1, :cond_14

    .line 5013
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v68

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_14
    const/16 v1, 0x15

    if-ne v0, v1, :cond_15

    .line 5017
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v67

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_15
    const/16 v1, 0x16

    if-ne v0, v1, :cond_16

    .line 5021
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v66

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_16
    const/16 v1, 0x17

    if-ne v0, v1, :cond_17

    .line 5025
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v65

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_17
    const/16 v1, 0x18

    if-ne v0, v1, :cond_18

    .line 5029
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v64

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_18
    const/16 v1, 0x19

    if-ne v0, v1, :cond_19

    .line 5033
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v62

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_19
    const/16 v1, 0x1a

    if-ne v0, v1, :cond_1a

    .line 5037
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v60

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_1a
    const/16 v1, 0x1b

    if-ne v0, v1, :cond_1b

    .line 5041
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v58

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_1b
    const/16 v1, 0x1c

    if-ne v0, v1, :cond_1c

    .line 5045
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v56

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_1c
    const/16 v1, 0x1d

    if-ne v0, v1, :cond_1d

    .line 5049
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v54

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_1d
    const/16 v1, 0x1e

    if-ne v0, v1, :cond_1e

    .line 5053
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v52

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_1e
    const/16 v1, 0x1f

    if-ne v0, v1, :cond_1f

    .line 5057
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v50

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_1f
    const/16 v1, 0x20

    if-ne v0, v1, :cond_20

    .line 5061
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v48

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_20
    const/16 v1, 0x21

    if-ne v0, v1, :cond_21

    .line 5065
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v46

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_21
    const/16 v1, 0x22

    if-ne v0, v1, :cond_22

    .line 5069
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v44

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_22
    const/16 v1, 0x23

    if-ne v0, v1, :cond_23

    .line 5073
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v42

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_23
    const/16 v1, 0x24

    if-ne v0, v1, :cond_24

    .line 5077
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v40

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_24
    const/16 v1, 0x25

    if-ne v0, v1, :cond_25

    .line 5081
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v38

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_25
    const/16 v1, 0x26

    if-ne v0, v1, :cond_26

    .line 5085
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v36

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_26
    const/16 v1, 0x27

    if-ne v0, v1, :cond_27

    .line 5089
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v34

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_27
    const/16 v1, 0x28

    if-ne v0, v1, :cond_28

    .line 5093
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v32

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_0

    :cond_28
    const/16 v1, 0x29

    if-ne v0, v1, :cond_29

    .line 5097
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v30

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto :goto_0

    :cond_29
    const/16 v1, 0x2a

    if-ne v0, v1, :cond_2a

    .line 5101
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v28

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto :goto_0

    :cond_2a
    const/16 v1, 0x2b

    if-ne v0, v1, :cond_2b

    .line 5105
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v26

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto :goto_0

    :cond_2b
    const/16 v1, 0x2c

    if-ne v0, v1, :cond_2c

    .line 5109
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v24

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto :goto_0

    :cond_2c
    const/16 v1, 0x2d

    if-ne v0, v1, :cond_2d

    .line 5113
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v4, v22

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    :cond_2d
    :goto_0
    const/16 v1, 0x2e

    if-ne v0, v1, :cond_2f

    .line 5117
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v63

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    :cond_2e
    :goto_1
    move-object/from16 v1, v75

    move-object/from16 v0, v78

    goto/16 :goto_2

    :cond_2f
    const/16 v1, 0x2f

    if-ne v0, v1, :cond_30

    .line 5121
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v61

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto :goto_1

    :cond_30
    const/16 v1, 0x30

    if-ne v0, v1, :cond_31

    .line 5125
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v59

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto :goto_1

    :cond_31
    const/16 v1, 0x31

    if-ne v0, v1, :cond_32

    .line 5129
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v57

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto :goto_1

    :cond_32
    const/16 v1, 0x32

    if-ne v0, v1, :cond_33

    .line 5133
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v55

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto :goto_1

    :cond_33
    const/16 v1, 0x33

    if-ne v0, v1, :cond_34

    .line 5137
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v53

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto :goto_1

    :cond_34
    const/16 v1, 0x34

    if-ne v0, v1, :cond_35

    .line 5141
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v51

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_35
    const/16 v1, 0x35

    if-ne v0, v1, :cond_36

    .line 5145
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v49

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_36
    const/16 v1, 0x36

    if-ne v0, v1, :cond_37

    .line 5149
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v47

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_37
    const/16 v1, 0x37

    if-ne v0, v1, :cond_38

    .line 5153
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v45

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_38
    const/16 v1, 0x38

    if-ne v0, v1, :cond_39

    .line 5157
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v43

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_39
    const/16 v1, 0x39

    if-ne v0, v1, :cond_3a

    .line 5161
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v41

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_3a
    const/16 v1, 0x3a

    if-ne v0, v1, :cond_3b

    .line 5165
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v39

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_3b
    const/16 v1, 0x3b

    if-ne v0, v1, :cond_3c

    .line 5169
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v37

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_3c
    const/16 v1, 0x3c

    if-ne v0, v1, :cond_3d

    .line 5173
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v35

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_3d
    const/16 v1, 0x3d

    if-ne v0, v1, :cond_3e

    .line 5177
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v33

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_3e
    const/16 v1, 0x3e

    if-ne v0, v1, :cond_3f

    .line 5181
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v31

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_3f
    const/16 v1, 0x3f

    if-ne v0, v1, :cond_40

    .line 5185
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v29

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_40
    const/16 v1, 0x40

    if-ne v0, v1, :cond_41

    .line 5189
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v27

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_41
    const/16 v1, 0x41

    if-ne v0, v1, :cond_42

    .line 5193
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v25

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_42
    const/16 v1, 0x42

    if-ne v0, v1, :cond_43

    .line 5197
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v23

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_43
    const/16 v1, 0x43

    if-ne v0, v1, :cond_44

    .line 5201
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v21

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_44
    const/16 v1, 0x44

    if-ne v0, v1, :cond_45

    .line 5205
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v20

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_45
    const/16 v1, 0x45

    if-ne v0, v1, :cond_46

    .line 5209
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v19

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_46
    const/16 v1, 0x46

    if-ne v0, v1, :cond_47

    .line 5213
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v18

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_47
    const/16 v1, 0x47

    if-ne v0, v1, :cond_48

    .line 5217
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v17

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    :cond_48
    const/16 v1, 0x48

    if-ne v0, v1, :cond_2e

    .line 5221
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v16

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    .line 5223
    :goto_2
    invoke-virtual {v1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v2, p0

    .line 5225
    :try_start_2
    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Katamaras;->loadTextFile(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 5226
    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v1, :cond_49

    .line 5234
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    :cond_49
    return-object v0

    :catch_1
    move-exception v0

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object/from16 v2, p0

    goto :goto_4

    :catch_2
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v1, v77

    .line 5230
    :goto_3
    :try_start_4
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v1, :cond_4a

    .line 5234
    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    :catch_3
    :cond_4a
    return-object v77

    :catchall_1
    move-exception v0

    move-object/from16 v77, v1

    :goto_4
    if-eqz v77, :cond_4b

    :try_start_6
    invoke-virtual/range {v77 .. v77}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4

    .line 5238
    :catch_4
    :cond_4b
    throw v0
.end method
