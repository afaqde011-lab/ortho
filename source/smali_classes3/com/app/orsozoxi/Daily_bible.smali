.class public Lcom/app/orsozoxi/Daily_bible;
.super Lcom/app/orsozoxi/BaseActivity;
.source "Daily_bible.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/view/View$OnClickListener;


# static fields
.field static final DATE_DIALOG_ID:I = 0x3e7


# instance fields
.field private asksSpin:Landroid/widget/Spinner;

.field bibleAdapter:Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;

.field book:I

.field bookPath:Ljava/lang/String;

.field bookPathChapters:I

.field books:[Ljava/lang/String;

.field chapter:I

.field chaptersnumbers:I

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

.field private gestureDetector:Landroid/view/GestureDetector;

.field info:Landroid/widget/AdapterView$AdapterContextMenuInfo;

.field private introSpin:Landroid/widget/Spinner;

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

.field private listAdapter:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

.field private listViewFootballLegend:Landroid/widget/ListView;

.field private mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

.field private monthh:I

.field mp:Landroid/media/MediaPlayer;

.field playmusic:Landroid/widget/Button;

.field pos:I

.field search:Landroid/widget/Button;

.field slide_me:Lcom/navdrawer/SimpleSideDrawer;

.field private sp1:Z

.field private sp2:Z

.field spinner2:Landroid/widget/Spinner;

.field private yearr:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 65
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 83
    iput v0, p0, Lcom/app/orsozoxi/Daily_bible;->book:I

    .line 84
    iput v0, p0, Lcom/app/orsozoxi/Daily_bible;->chapter:I

    .line 87
    iput v0, p0, Lcom/app/orsozoxi/Daily_bible;->pos:I

    .line 95
    iput-boolean v0, p0, Lcom/app/orsozoxi/Daily_bible;->sp1:Z

    iput-boolean v0, p0, Lcom/app/orsozoxi/Daily_bible;->sp2:Z

    .line 661
    new-instance v1, Lcom/app/orsozoxi/Daily_bible$8;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Daily_bible$8;-><init>(Lcom/app/orsozoxi/Daily_bible;)V

    iput-object v1, p0, Lcom/app/orsozoxi/Daily_bible;->datePickerListener:Landroid/app/DatePickerDialog$OnDateSetListener;

    .line 1142
    const-string v1, ""

    iput-object v1, p0, Lcom/app/orsozoxi/Daily_bible;->bookPath:Ljava/lang/String;

    .line 1143
    iput v0, p0, Lcom/app/orsozoxi/Daily_bible;->bookPathChapters:I

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Daily_bible;)Lcom/github/clans/fab/FloatingActionMenu;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/app/orsozoxi/Daily_bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Daily_bible;)Z
    .locals 0

    .line 65
    iget-boolean p0, p0, Lcom/app/orsozoxi/Daily_bible;->sp1:Z

    return p0
.end method

.method static synthetic access$102(Lcom/app/orsozoxi/Daily_bible;Z)Z
    .locals 0

    .line 65
    iput-boolean p1, p0, Lcom/app/orsozoxi/Daily_bible;->sp1:Z

    return p1
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Daily_bible;)Z
    .locals 0

    .line 65
    iget-boolean p0, p0, Lcom/app/orsozoxi/Daily_bible;->sp2:Z

    return p0
.end method

.method static synthetic access$202(Lcom/app/orsozoxi/Daily_bible;Z)Z
    .locals 0

    .line 65
    iput-boolean p1, p0, Lcom/app/orsozoxi/Daily_bible;->sp2:Z

    return p1
.end method

.method static synthetic access$302(Lcom/app/orsozoxi/Daily_bible;I)I
    .locals 0

    .line 65
    iput p1, p0, Lcom/app/orsozoxi/Daily_bible;->yearr:I

    return p1
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/Daily_bible;)I
    .locals 0

    .line 65
    iget p0, p0, Lcom/app/orsozoxi/Daily_bible;->monthh:I

    return p0
.end method

.method static synthetic access$402(Lcom/app/orsozoxi/Daily_bible;I)I
    .locals 0

    .line 65
    iput p1, p0, Lcom/app/orsozoxi/Daily_bible;->monthh:I

    return p1
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/Daily_bible;)I
    .locals 0

    .line 65
    iget p0, p0, Lcom/app/orsozoxi/Daily_bible;->dayy:I

    return p0
.end method

.method static synthetic access$502(Lcom/app/orsozoxi/Daily_bible;I)I
    .locals 0

    .line 65
    iput p1, p0, Lcom/app/orsozoxi/Daily_bible;->dayy:I

    return p1
.end method

.method static synthetic access$600(Lcom/app/orsozoxi/Daily_bible;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2}, Lcom/app/orsozoxi/Daily_bible;->updateData(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lcom/app/orsozoxi/Daily_bible;)Landroid/widget/ListView;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/app/orsozoxi/Daily_bible;->listViewFootballLegend:Landroid/widget/ListView;

    return-object p0
.end method

.method private initFloating()V
    .locals 2

    const v0, 0x7f0902a6

    .line 1599
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/clans/fab/FloatingActionMenu;

    iput-object v0, p0, Lcom/app/orsozoxi/Daily_bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x0

    .line 1600
    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setIconAnimated(Z)V

    .line 1601
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setClosedOnTouchOutside(Z)V

    .line 1602
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    new-instance v1, Lcom/app/orsozoxi/Daily_bible$9;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Daily_bible$9;-><init>(Lcom/app/orsozoxi/Daily_bible;)V

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setOnMenuButtonClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09019d

    .line 1610
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a1

    .line 1611
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a6

    .line 1612
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09019c

    .line 1613
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a2

    .line 1614
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a8

    .line 1615
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private updateData(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const v0, 0x7f09037d

    .line 1147
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1148
    new-instance v0, Lcom/app/orsozoxi/Daily_bible$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2}, Lcom/app/orsozoxi/Daily_bible$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/Daily_bible;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object p1

    .line 1151
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 1152
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcom/app/orsozoxi/Daily_bible$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/app/orsozoxi/Daily_bible$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/Daily_bible;)V

    .line 1153
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method


# virtual methods
.method public choosebook(I)Ljava/lang/String;
    .locals 1

    if-nez p1, :cond_0

    .line 820
    const-string p1, "arabbible0"

    return-object p1

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 824
    const-string p1, "arabbible1"

    return-object p1

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 828
    const-string p1, "arabbible2"

    return-object p1

    :cond_2
    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    .line 832
    const-string p1, "arabbible3"

    return-object p1

    :cond_3
    const/4 v0, 0x4

    if-ne p1, v0, :cond_4

    .line 836
    const-string p1, "arabbible4"

    return-object p1

    :cond_4
    const/4 v0, 0x5

    if-ne p1, v0, :cond_5

    .line 840
    const-string p1, "arabbible5"

    return-object p1

    :cond_5
    const/4 v0, 0x6

    if-ne p1, v0, :cond_6

    .line 845
    const-string p1, "arabbible6"

    return-object p1

    :cond_6
    const/4 v0, 0x7

    if-ne p1, v0, :cond_7

    .line 849
    const-string p1, "arabbible7"

    return-object p1

    :cond_7
    const/16 v0, 0x8

    if-ne p1, v0, :cond_8

    .line 853
    const-string p1, "arabbible8"

    return-object p1

    :cond_8
    const/16 v0, 0x9

    if-ne p1, v0, :cond_9

    .line 857
    const-string p1, "arabbible9"

    return-object p1

    :cond_9
    const/16 v0, 0xa

    if-ne p1, v0, :cond_a

    .line 861
    const-string p1, "arabbible10"

    return-object p1

    :cond_a
    const/16 v0, 0xb

    if-ne p1, v0, :cond_b

    .line 865
    const-string p1, "arabbible11"

    return-object p1

    :cond_b
    const/16 v0, 0xc

    if-ne p1, v0, :cond_c

    .line 869
    const-string p1, "arabbible12"

    return-object p1

    :cond_c
    const/16 v0, 0xd

    if-ne p1, v0, :cond_d

    .line 873
    const-string p1, "arabbible13"

    return-object p1

    :cond_d
    const/16 v0, 0xe

    if-ne p1, v0, :cond_e

    .line 877
    const-string p1, "arabbible14"

    return-object p1

    :cond_e
    const/16 v0, 0xf

    if-ne p1, v0, :cond_f

    .line 881
    const-string p1, "arabbible15"

    return-object p1

    :cond_f
    const/16 v0, 0x10

    if-ne p1, v0, :cond_10

    .line 886
    const-string p1, "arabbible16"

    return-object p1

    :cond_10
    const/16 v0, 0x11

    if-ne p1, v0, :cond_11

    .line 890
    const-string p1, "arabbible17"

    return-object p1

    :cond_11
    const/16 v0, 0x12

    if-ne p1, v0, :cond_12

    .line 894
    const-string p1, "arabbible18"

    return-object p1

    :cond_12
    const/16 v0, 0x13

    if-ne p1, v0, :cond_13

    .line 898
    const-string p1, "arabbible19"

    return-object p1

    :cond_13
    const/16 v0, 0x14

    if-ne p1, v0, :cond_14

    .line 902
    const-string p1, "arabbible20"

    return-object p1

    :cond_14
    const/16 v0, 0x15

    if-ne p1, v0, :cond_15

    .line 906
    const-string p1, "arabbible21"

    return-object p1

    :cond_15
    const/16 v0, 0x16

    if-ne p1, v0, :cond_16

    .line 910
    const-string p1, "arabbible22"

    return-object p1

    :cond_16
    const/16 v0, 0x17

    if-ne p1, v0, :cond_17

    .line 914
    const-string p1, "arabbible23"

    return-object p1

    :cond_17
    const/16 v0, 0x18

    if-ne p1, v0, :cond_18

    .line 918
    const-string p1, "arabbible24"

    return-object p1

    :cond_18
    const/16 v0, 0x19

    if-ne p1, v0, :cond_19

    .line 922
    const-string p1, "arabbible25"

    return-object p1

    :cond_19
    const/16 v0, 0x1a

    if-ne p1, v0, :cond_1a

    .line 927
    const-string p1, "arabbible26"

    return-object p1

    :cond_1a
    const/16 v0, 0x1b

    if-ne p1, v0, :cond_1b

    .line 931
    const-string p1, "arabbible27"

    return-object p1

    :cond_1b
    const/16 v0, 0x1c

    if-ne p1, v0, :cond_1c

    .line 935
    const-string p1, "arabbible28"

    return-object p1

    :cond_1c
    const/16 v0, 0x1d

    if-ne p1, v0, :cond_1d

    .line 939
    const-string p1, "arabbible29"

    return-object p1

    :cond_1d
    const/16 v0, 0x1e

    if-ne p1, v0, :cond_1e

    .line 943
    const-string p1, "arabbible30"

    return-object p1

    :cond_1e
    const/16 v0, 0x1f

    if-ne p1, v0, :cond_1f

    .line 947
    const-string p1, "arabbible31"

    return-object p1

    :cond_1f
    const/16 v0, 0x20

    if-ne p1, v0, :cond_20

    .line 951
    const-string p1, "arabbible32"

    return-object p1

    :cond_20
    const/16 v0, 0x21

    if-ne p1, v0, :cond_21

    .line 955
    const-string p1, "arabbible33"

    return-object p1

    :cond_21
    const/16 v0, 0x22

    if-ne p1, v0, :cond_22

    .line 959
    const-string p1, "arabbible34"

    return-object p1

    :cond_22
    const/16 v0, 0x23

    if-ne p1, v0, :cond_23

    .line 963
    const-string p1, "arabbible35"

    return-object p1

    :cond_23
    const/16 v0, 0x24

    if-ne p1, v0, :cond_24

    .line 967
    const-string p1, "arabbible36"

    return-object p1

    :cond_24
    const/16 v0, 0x25

    if-ne p1, v0, :cond_25

    .line 971
    const-string p1, "arabbible37"

    return-object p1

    :cond_25
    const/16 v0, 0x26

    if-ne p1, v0, :cond_26

    .line 975
    const-string p1, "arabbible38"

    return-object p1

    :cond_26
    const/16 v0, 0x27

    if-ne p1, v0, :cond_27

    .line 979
    const-string p1, "arabbible39"

    return-object p1

    :cond_27
    const/16 v0, 0x28

    if-ne p1, v0, :cond_28

    .line 983
    const-string p1, "arabbible40"

    return-object p1

    :cond_28
    const/16 v0, 0x29

    if-ne p1, v0, :cond_29

    .line 987
    const-string p1, "arabbible41"

    return-object p1

    :cond_29
    const/16 v0, 0x2a

    if-ne p1, v0, :cond_2a

    .line 991
    const-string p1, "arabbible42"

    return-object p1

    :cond_2a
    const/16 v0, 0x2b

    if-ne p1, v0, :cond_2b

    .line 995
    const-string p1, "arabbible43"

    return-object p1

    :cond_2b
    const/16 v0, 0x2c

    if-ne p1, v0, :cond_2c

    .line 999
    const-string p1, "arabbible44"

    return-object p1

    :cond_2c
    const/16 v0, 0x2d

    if-ne p1, v0, :cond_2d

    .line 1003
    const-string p1, "arabbible45"

    return-object p1

    :cond_2d
    const/16 v0, 0x2e

    if-ne p1, v0, :cond_2e

    .line 1008
    const-string p1, "arabbible46"

    return-object p1

    :cond_2e
    const/16 v0, 0x2f

    if-ne p1, v0, :cond_2f

    .line 1012
    const-string p1, "arabbible47"

    return-object p1

    :cond_2f
    const/16 v0, 0x30

    if-ne p1, v0, :cond_30

    .line 1016
    const-string p1, "arabbible48"

    return-object p1

    :cond_30
    const/16 v0, 0x31

    if-ne p1, v0, :cond_31

    .line 1020
    const-string p1, "arabbible49"

    return-object p1

    :cond_31
    const/16 v0, 0x32

    if-ne p1, v0, :cond_32

    .line 1024
    const-string p1, "arabbible50"

    return-object p1

    :cond_32
    const/16 v0, 0x33

    if-ne p1, v0, :cond_33

    .line 1028
    const-string p1, "arabbible51"

    return-object p1

    :cond_33
    const/16 v0, 0x34

    if-ne p1, v0, :cond_34

    .line 1032
    const-string p1, "arabbible52"

    return-object p1

    :cond_34
    const/16 v0, 0x35

    if-ne p1, v0, :cond_35

    .line 1036
    const-string p1, "arabbible53"

    return-object p1

    :cond_35
    const/16 v0, 0x36

    if-ne p1, v0, :cond_36

    .line 1040
    const-string p1, "arabbible54"

    return-object p1

    :cond_36
    const/16 v0, 0x37

    if-ne p1, v0, :cond_37

    .line 1044
    const-string p1, "arabbible55"

    return-object p1

    :cond_37
    const/16 v0, 0x38

    if-ne p1, v0, :cond_38

    .line 1049
    const-string p1, "arabbible56"

    return-object p1

    :cond_38
    const/16 v0, 0x39

    if-ne p1, v0, :cond_39

    .line 1053
    const-string p1, "arabbible57"

    return-object p1

    :cond_39
    const/16 v0, 0x3a

    if-ne p1, v0, :cond_3a

    .line 1057
    const-string p1, "arabbible58"

    return-object p1

    :cond_3a
    const/16 v0, 0x3b

    if-ne p1, v0, :cond_3b

    .line 1061
    const-string p1, "arabbible59"

    return-object p1

    :cond_3b
    const/16 v0, 0x3c

    if-ne p1, v0, :cond_3c

    .line 1065
    const-string p1, "arabbible60"

    return-object p1

    :cond_3c
    const/16 v0, 0x3d

    if-ne p1, v0, :cond_3d

    .line 1069
    const-string p1, "arabbible61"

    return-object p1

    :cond_3d
    const/16 v0, 0x3e

    if-ne p1, v0, :cond_3e

    .line 1073
    const-string p1, "arabbible62"

    return-object p1

    :cond_3e
    const/16 v0, 0x3f

    if-ne p1, v0, :cond_3f

    .line 1077
    const-string p1, "arabbible63"

    return-object p1

    :cond_3f
    const/16 v0, 0x40

    if-ne p1, v0, :cond_40

    .line 1081
    const-string p1, "arabbible64"

    return-object p1

    :cond_40
    const/16 v0, 0x41

    if-ne p1, v0, :cond_41

    .line 1085
    const-string p1, "arabbible65"

    return-object p1

    :cond_41
    const/16 v0, 0x42

    if-ne p1, v0, :cond_42

    .line 1090
    const-string p1, "arabbible66"

    return-object p1

    :cond_42
    const/16 v0, 0x43

    if-ne p1, v0, :cond_43

    .line 1094
    const-string p1, "arabbible67"

    return-object p1

    :cond_43
    const/16 v0, 0x44

    if-ne p1, v0, :cond_44

    .line 1098
    const-string p1, "arabbible68"

    return-object p1

    :cond_44
    const/16 v0, 0x45

    if-ne p1, v0, :cond_45

    .line 1102
    const-string p1, "arabbible69"

    return-object p1

    :cond_45
    const/16 v0, 0x46

    if-ne p1, v0, :cond_46

    .line 1106
    const-string p1, "arabbible70"

    return-object p1

    :cond_46
    const/16 v0, 0x47

    if-ne p1, v0, :cond_47

    .line 1110
    const-string p1, "arabbible71"

    return-object p1

    :cond_47
    const/16 v0, 0x48

    if-ne p1, v0, :cond_48

    .line 1114
    const-string p1, "arabbible72"

    return-object p1

    .line 1116
    :cond_48
    const-string p1, ""

    return-object p1
.end method

.method public getmonth(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 693
    const-string p1, "jan"

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 697
    const-string p1, "feb"

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 701
    const-string p1, "mar"

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 705
    const-string p1, "apr"

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    .line 709
    const-string p1, "may"

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    .line 713
    const-string p1, "jun"

    return-object p1

    :cond_5
    const/4 v0, 0x7

    if-ne p1, v0, :cond_6

    .line 717
    const-string p1, "jul"

    return-object p1

    :cond_6
    const/16 v0, 0x8

    if-ne p1, v0, :cond_7

    .line 721
    const-string p1, "aug"

    return-object p1

    :cond_7
    const/16 v0, 0x9

    if-ne p1, v0, :cond_8

    .line 725
    const-string/jumbo p1, "sep"

    return-object p1

    :cond_8
    const/16 v0, 0xa

    if-ne p1, v0, :cond_9

    .line 729
    const-string p1, "oct"

    return-object p1

    :cond_9
    const/16 v0, 0xb

    if-ne p1, v0, :cond_a

    .line 733
    const-string p1, "nov"

    return-object p1

    :cond_a
    const/16 v0, 0xc

    if-ne p1, v0, :cond_b

    .line 737
    const-string p1, "dec"

    return-object p1

    .line 739
    :cond_b
    const-string p1, ""

    return-object p1
.end method

.method public highlight()V
    .locals 5

    .line 743
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible;->listViewFootballLegend:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    iget v1, p0, Lcom/app/orsozoxi/Daily_bible;->pos:I

    invoke-interface {v0, v1}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide v0

    long-to-int v0, v0

    .line 749
    iget-object v1, p0, Lcom/app/orsozoxi/Daily_bible;->legendList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v0

    .line 750
    new-instance v1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v1, p0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 751
    invoke-virtual {v1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Beans/highlightAyat;

    if-eqz v1, :cond_0

    .line 755
    invoke-virtual {v1}, Lcom/app/orsozoxi/Beans/highlightAyat;->getAyat()Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_0

    .line 759
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    const/4 v2, 0x0

    move v3, v2

    .line 762
    :goto_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_2

    .line 764
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 766
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    const/4 v3, 0x1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    if-nez v3, :cond_3

    .line 770
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 772
    :cond_3
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v0, p0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 773
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/highlightAyat;

    if-eqz v0, :cond_4

    .line 776
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v0, p0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 777
    new-instance v2, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v2}, Lcom/app/orsozoxi/Beans/highlightAyat;-><init>()V

    .line 778
    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Beans/highlightAyat;->setAyat(Ljava/util/ArrayList;)V

    .line 779
    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    goto :goto_2

    .line 783
    :cond_4
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v0, p0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 784
    new-instance v2, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v2}, Lcom/app/orsozoxi/Beans/highlightAyat;-><init>()V

    .line 785
    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Beans/highlightAyat;->setAyat(Ljava/util/ArrayList;)V

    .line 786
    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    .line 788
    :goto_2
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method synthetic lambda$updateData$0$com-app-orsozoxi-Daily_bible(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1149
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/app/orsozoxi/Daily_bible;->loading(ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$updateData$1$com-app-orsozoxi-Daily_bible(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1156
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible;->legendList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const p1, 0x7f09037d

    .line 1157
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1158
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->notifyDataSetChanged()V

    .line 1159
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->listViewFootballLegend:Landroid/widget/ListView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    const p1, 0x7f0904df

    .line 1161
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    .line 1162
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 1163
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v1, 0x7f080091

    if-eqz v0, :cond_1

    .line 1166
    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1167
    invoke-virtual {p1, v1}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    return-void

    .line 1169
    :cond_0
    const-string v0, "#ffffff"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundColor(I)V

    return-void

    .line 1173
    :cond_1
    invoke-virtual {p1, v1}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    return-void
.end method

.method public loadTextFile(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1582
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    .line 1583
    new-array v1, v1, [B

    .line 1585
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    .line 1586
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1587
    :cond_0
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF8"

    invoke-direct {p1, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p1
.end method

.method public loading(ILjava/lang/String;)Ljava/util/List;
    .locals 39
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;"
        }
    .end annotation

    move/from16 v0, p1

    move-object/from16 v2, p2

    .line 438
    const-string v3, "  "

    const-string v4, "+++"

    .line 0
    const-string v5, "beshooooooooooooooooooooooooolrnght"

    .line 438
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 441
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/app/orsozoxi/Daily_bible;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    const-string v8, "daily_bible.xml"

    invoke-virtual {v7, v8}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v7

    .line 442
    invoke-virtual {v7}, Ljava/io/InputStream;->available()I

    move-result v8

    .line 443
    new-array v8, v8, [B

    .line 444
    invoke-virtual {v7, v8}, Ljava/io/InputStream;->read([B)I

    .line 445
    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, v8}, Ljava/lang/String;-><init>([B)V

    .line 447
    const-string v8, "\\r?\\n"

    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 450
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v5, v7

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6

    .line 452
    const-string v8, ""

    move-object v11, v8

    move-object v12, v11

    move-object v13, v12

    move-object v14, v13

    move-object v15, v14

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v16, 0x0

    :goto_0
    :try_start_1
    array-length v5, v7

    if-ge v9, v5, :cond_18

    .line 454
    aget-object v5, v7, v9

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move-object/from16 v33, v3

    move-object/from16 v34, v4

    move-object v3, v6

    move-object/from16 v18, v7

    move/from16 v19, v9

    move-object/from16 v20, v12

    move-object/from16 v21, v13

    :goto_1
    move-object/from16 v4, p0

    goto/16 :goto_a

    .line 457
    :cond_0
    aget-object v5, v7, v9

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_6

    move/from16 v17, v5

    const-string v5, "-"

    move-object/from16 v18, v7

    const-string v7, "naas"

    move/from16 v19, v9

    const-string v9, "kamel"

    move-object/from16 v20, v12

    const-string v12, "found"

    move-object/from16 v21, v13

    const-string v13, "0"

    move-object/from16 v22, v9

    const-string/jumbo v9, "to"

    move-object/from16 v23, v6

    const-string v6, "from:"

    move-object/from16 v24, v5

    const-string v5, "key1"

    move-object/from16 v25, v7

    const-string v7, "key2"

    move-object/from16 v26, v12

    const-string/jumbo v12, "yarab"

    move-object/from16 v27, v13

    const-string/jumbo v13, "yarabbb"

    const-string v1, "<br>"

    move-object/from16 v28, v1

    const-string v1, "dis:"

    move-object/from16 v29, v1

    const-string v1, "key"

    move-object/from16 v30, v7

    const-string v7, "dd"

    move-object/from16 v31, v9

    const-string v9, "+"

    const/16 v32, 0x1

    if-nez v17, :cond_f

    move-object/from16 v17, v6

    :try_start_2
    aget-object v6, v18, v19

    invoke-virtual {v6, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    move-object/from16 v6, v29

    move-object/from16 v29, v25

    move-object/from16 v25, v6

    move-object/from16 v33, v3

    move-object/from16 v3, v17

    goto/16 :goto_d

    .line 546
    :cond_1
    aget-object v6, v18, v19

    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    if-nez v6, :cond_3

    .line 548
    :try_start_3
    aget-object v1, v18, v19

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    const-string v5, " "

    if-eqz v1, :cond_2

    .line 550
    :try_start_4
    aget-object v1, v18, v19

    invoke-virtual {v1, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 552
    :cond_2
    aget-object v1, v18, v19

    invoke-virtual {v1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 553
    aget-object v11, v1, v32

    .line 554
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "month:-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 555
    aget-object v1, v1, v16

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v10
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    move-object/from16 v33, v3

    move-object/from16 v34, v4

    move-object/from16 v12, v20

    move-object/from16 v13, v21

    move-object/from16 v2, v23

    goto/16 :goto_14

    :catch_0
    move-exception v0

    move-object/from16 v2, v23

    goto/16 :goto_15

    .line 557
    :cond_3
    :try_start_5
    aget-object v6, v18, v19

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    .line 559
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v33, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    if-ne v0, v10, :cond_c

    .line 560
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 562
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .line 563
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    .line 564
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 565
    sget-object v9, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 568
    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    if-nez v9, :cond_4

    :try_start_6
    invoke-virtual {v15, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4

    .line 570
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    .line 571
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    add-int/lit8 v12, v12, -0x1

    .line 572
    sget-object v13, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v34, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v17

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v5, v31

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_2

    :cond_4
    move-object/from16 v34, v4

    .line 576
    :try_start_7
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v9, v30

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move/from16 v9, v16

    move v12, v9

    .line 579
    :goto_2
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    move-object/from16 v4, p0

    .line 580
    :try_start_8
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/Daily_bible;->choosebook(I)Ljava/lang/String;

    move-result-object v5

    .line 581
    invoke-virtual {v4, v5, v3, v6}, Lcom/app/orsozoxi/Daily_bible;->loadinmapp(Ljava/lang/String;II)V

    .line 582
    iget-object v5, v4, Lcom/app/orsozoxi/Daily_bible;->levelsMap:Ljava/util/HashMap;

    invoke-virtual {v5}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v6, v8

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/Map$Entry;

    .line 583
    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v17

    move/from16 v30, v3

    move-object/from16 v3, v17

    check-cast v3, Ljava/lang/String;

    move-object/from16 v17, v5

    .line 584
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v31, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v35, v9

    move-object/from16 v9, v29

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move-object/from16 v6, v27

    .line 585
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 587
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v27, v6

    move-object/from16 v6, v26

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 588
    invoke-interface {v13}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    .line 589
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 590
    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_5

    invoke-virtual {v15, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_5

    .line 592
    sget-object v13, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v26, v3

    move-object/from16 v3, v25

    invoke-virtual {v13, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 593
    new-instance v13, Lcom/app/orsozoxi/Beans/Bible;

    move-object/from16 v25, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v29, v3

    iget-object v3, v4, Lcom/app/orsozoxi/Daily_bible;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v36

    invoke-virtual/range {v36 .. v36}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v3, v3, v30

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, v24

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v24, v3

    const-string v3, ":"

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v13, v8, v3}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1

    move-object/from16 v3, v23

    :try_start_9
    invoke-interface {v3, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v23, v6

    goto :goto_4

    :cond_5
    move-object/from16 v26, v3

    move-object/from16 v3, v23

    move-object/from16 v29, v25

    move-object/from16 v25, v7

    .line 597
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v13, v22

    invoke-virtual {v7, v13}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 598
    new-instance v7, Lcom/app/orsozoxi/Beans/Bible;

    move-object/from16 v22, v13

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v23, v6

    iget-object v6, v4, Lcom/app/orsozoxi/Daily_bible;->books:[Ljava/lang/String;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v36

    invoke-virtual/range {v36 .. v36}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v6, v6, v30

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v7, v8, v5}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 601
    :goto_4
    invoke-virtual/range {v26 .. v26}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move/from16 v13, v16

    move-object/from16 v6, v31

    move/from16 v7, v35

    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v26

    if-eqz v26, :cond_9

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v26

    move-object/from16 v36, v5

    move-object/from16 v5, v26

    check-cast v5, Ljava/lang/String;

    .line 603
    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v26

    if-nez v26, :cond_8

    invoke-virtual {v15, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v26

    if-nez v26, :cond_8

    if-lt v13, v7, :cond_7

    move/from16 v26, v13

    .line 607
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, v28

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    if-gt v7, v12, :cond_6

    move-object/from16 v28, v6

    .line 610
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 v37, v12

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v31, v13

    const-string v13, "fromto"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v7, v7, 0x1

    .line 612
    new-instance v6, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v6, v12, v5}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v12, v28

    goto :goto_6

    :cond_6
    move/from16 v37, v12

    move-object/from16 v31, v13

    move-object v12, v6

    :goto_6
    move-object/from16 v6, v31

    goto :goto_7

    :cond_7
    move/from16 v37, v12

    move/from16 v26, v13

    move-object/from16 v12, v28

    :goto_7
    add-int/lit8 v13, v26, 0x1

    goto :goto_8

    :cond_8
    move/from16 v37, v12

    move/from16 v26, v13

    move-object/from16 v12, v28

    .line 620
    sget-object v13, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 v28, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v13, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 621
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 622
    new-instance v7, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static/range {v32 .. v32}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v7, v13, v5}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v32, v32, 0x1

    move/from16 v13, v26

    move/from16 v7, v28

    :goto_8
    move-object/from16 v28, v12

    move-object/from16 v5, v36

    move/from16 v12, v37

    goto/16 :goto_5

    :cond_9
    move/from16 v37, v12

    move-object/from16 v12, v28

    move/from16 v28, v7

    move/from16 v35, v28

    goto :goto_9

    :cond_a
    move-object/from16 v27, v6

    move/from16 v37, v12

    move-object/from16 v3, v23

    move-object/from16 v29, v25

    move-object/from16 v23, v26

    move-object/from16 v12, v28

    move-object/from16 v25, v7

    move-object/from16 v6, v31

    :goto_9
    move-object/from16 v28, v12

    move-object/from16 v5, v17

    move-object/from16 v26, v23

    move-object/from16 v7, v25

    move-object/from16 v25, v29

    move/from16 v12, v37

    move-object/from16 v23, v3

    move-object/from16 v29, v9

    move/from16 v3, v30

    move/from16 v9, v35

    goto/16 :goto_3

    :cond_b
    move-object/from16 v3, v23

    goto :goto_a

    :catch_1
    move-exception v0

    goto :goto_b

    :cond_c
    move-object/from16 v34, v4

    move-object/from16 v3, v23

    goto/16 :goto_1

    :goto_a
    move-object v2, v3

    move-object/from16 v12, v20

    move-object/from16 v13, v21

    goto/16 :goto_14

    :cond_d
    move-object/from16 v33, v3

    move-object/from16 v34, v4

    move-object/from16 v3, v23

    move-object/from16 v4, p0

    .line 633
    aget-object v1, v18, v19

    const-string v5, "\\+"

    invoke-virtual {v1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 634
    aget-object v12, v1, v16

    .line 635
    aget-object v13, v1, v32

    .line 636
    array-length v5, v1

    const/4 v6, 0x4

    if-ne v5, v6, :cond_e

    const/4 v5, 0x2

    .line 638
    aget-object v14, v1, v5

    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "sizeee"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v7, v1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v5, 0x3

    .line 639
    aget-object v15, v1, v5
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_2

    move-object v2, v3

    goto/16 :goto_14

    :cond_e
    move-object v2, v3

    move-object v14, v8

    move-object v15, v14

    goto/16 :goto_14

    :catch_2
    move-exception v0

    goto :goto_c

    :catch_3
    move-exception v0

    move-object/from16 v4, p0

    :goto_b
    move-object/from16 v3, v23

    :goto_c
    move-object v2, v3

    goto/16 :goto_15

    :cond_f
    move-object/from16 v17, v29

    move-object/from16 v29, v25

    move-object/from16 v25, v17

    move-object/from16 v33, v3

    move-object v3, v6

    :goto_d
    move-object/from16 v34, v4

    move-object v4, v9

    move-object/from16 v17, v23

    move-object/from16 v23, v26

    move-object/from16 v38, v28

    move-object/from16 v6, v31

    .line 459
    :try_start_a
    sget-object v9, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v31, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    if-ne v0, v10, :cond_17

    .line 460
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_17

    .line 462
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    .line 463
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    .line 464
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 465
    sget-object v9, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 468
    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_10

    invoke-virtual {v15, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_10

    .line 470
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    .line 471
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    add-int/lit8 v10, v10, -0x1

    .line 472
    sget-object v11, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v5, v31

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_e

    .line 476
    :cond_10
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v9, v30

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move/from16 v9, v16

    move v10, v9

    .line 479
    :goto_e
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v3, p0

    .line 480
    invoke-virtual {v3, v6}, Lcom/app/orsozoxi/Daily_bible;->choosebook(I)Ljava/lang/String;

    move-result-object v5

    .line 481
    invoke-virtual {v3, v5, v6, v7}, Lcom/app/orsozoxi/Daily_bible;->loadinmapp(Ljava/lang/String;II)V

    .line 482
    iget-object v5, v3, Lcom/app/orsozoxi/Daily_bible;->levelsMap:Ljava/util/HashMap;

    invoke-virtual {v5}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v7, v8

    :goto_f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_17

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    .line 483
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 484
    sget-object v13, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v2, v25

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move-object/from16 v0, v27

    .line 485
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_15

    .line 487
    sget-object v12, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v27, v0

    move-object/from16 v0, v23

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 488
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/ArrayList;

    .line 489
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 490
    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_11

    invoke-virtual {v15, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_11

    .line 492
    sget-object v13, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v26, v0

    move-object/from16 v0, v29

    invoke-virtual {v13, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 493
    new-instance v13, Lcom/app/orsozoxi/Beans/Bible;

    move-object/from16 v25, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v29, v2

    iget-object v2, v3, Lcom/app/orsozoxi/Daily_bible;->books:[Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v2, v2, v6

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, v24

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v24, v2

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v13, v8, v0}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5

    move-object/from16 v2, v17

    :try_start_b
    invoke-interface {v2, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v17, v4

    move-object/from16 v20, v5

    move-object/from16 v13, v22

    goto :goto_10

    :cond_11
    move-object/from16 v26, v0

    move-object/from16 v25, v29

    move-object/from16 v29, v2

    move-object/from16 v2, v17

    .line 497
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v13, v22

    invoke-virtual {v0, v13}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 498
    new-instance v0, Lcom/app/orsozoxi/Beans/Bible;

    move-object/from16 v17, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v5

    iget-object v5, v3, Lcom/app/orsozoxi/Daily_bible;->books:[Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-object v5, v5, v6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v8, v4}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 501
    :goto_10
    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move/from16 v4, v16

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 503
    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_14

    invoke-virtual {v15, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_14

    if-lt v4, v9, :cond_13

    .line 508
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v12, v38

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    if-gt v9, v10, :cond_12

    .line 511
    sget-object v11, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v22, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fromto"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v9, v9, 0x1

    .line 513
    new-instance v0, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3, v5}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_12
    move-object/from16 v22, v0

    goto :goto_12

    :cond_13
    move-object/from16 v22, v0

    move-object/from16 v12, v38

    :goto_12
    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    :cond_14
    move-object/from16 v22, v0

    move-object/from16 v12, v38

    .line 520
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 521
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 522
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static/range {v32 .. v32}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v7, v5}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v32, v32, 0x1

    move-object v7, v0

    :goto_13
    move-object/from16 v3, p0

    move-object/from16 v38, v12

    move-object/from16 v0, v22

    goto/16 :goto_11

    :cond_15
    move-object/from16 v27, v0

    move-object/from16 v20, v5

    move-object/from16 v13, v22

    move-object/from16 v26, v23

    move-object/from16 v25, v29

    move-object/from16 v29, v2

    move-object/from16 v2, v17

    move-object/from16 v17, v4

    :cond_16
    move-object/from16 v12, v38

    move-object/from16 v0, v29

    move-object/from16 v29, v25

    move-object/from16 v25, v0

    move-object/from16 v3, p0

    move/from16 v0, p1

    move-object/from16 v38, v12

    move-object/from16 v22, v13

    move-object/from16 v4, v17

    move-object/from16 v5, v20

    move-object/from16 v23, v26

    move-object/from16 v17, v2

    move-object/from16 v2, p2

    goto/16 :goto_f

    :cond_17
    move-object/from16 v2, v17

    .line 531
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "size"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_4

    move-object v11, v8

    move-object v12, v11

    move-object v13, v12

    move-object v14, v13

    move-object v15, v14

    move/from16 v10, v16

    :goto_14
    add-int/lit8 v9, v19, 0x1

    move/from16 v0, p1

    move-object v6, v2

    move-object/from16 v7, v18

    move-object/from16 v3, v33

    move-object/from16 v4, v34

    move-object/from16 v2, p2

    goto/16 :goto_0

    :catch_4
    move-exception v0

    goto :goto_15

    :catch_5
    move-exception v0

    move-object/from16 v2, v17

    goto :goto_15

    :cond_18
    move-object v2, v6

    return-object v2

    :catch_6
    move-exception v0

    move-object v2, v6

    .line 645
    :goto_15
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    return-object v2
.end method

.method public loadinmapp(Ljava/lang/String;II)V
    .locals 3

    .line 1122
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "beshooooooooo"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1124
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->levelsMap:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 1125
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->levels:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 1126
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->levelsMap:Ljava/util/HashMap;

    .line 1127
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->levels:Ljava/util/ArrayList;

    .line 1130
    invoke-virtual {p0, p2, p3}, Lcom/app/orsozoxi/Daily_bible;->updatelistOld(II)[Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 1132
    :goto_0
    array-length p3, p1

    if-ge p2, p3, :cond_0

    .line 1134
    iget-object p3, p0, Lcom/app/orsozoxi/Daily_bible;->levels:Ljava/util/ArrayList;

    aget-object v0, p1, p2

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 1137
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->levelsMap:Ljava/util/HashMap;

    new-instance p2, Ljava/util/ArrayList;

    iget-object p3, p0, Lcom/app/orsozoxi/Daily_bible;->levels:Ljava/util/ArrayList;

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string p3, "0"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1138
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->levels:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1622
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible;->listViewFootballLegend:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    iget v1, p0, Lcom/app/orsozoxi/Daily_bible;->pos:I

    invoke-interface {v0, v1}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide v0

    long-to-int v0, v0

    const v1, 0x7f0904df

    .line 1624
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    .line 1625
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v2, "\n"

    const/4 v3, 0x0

    sparse-switch p1, :sswitch_data_0

    return-void

    .line 1639
    :sswitch_0
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v3}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 1640
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/app/orsozoxi/ShowHighlightsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1641
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 1649
    :sswitch_1
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v3}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 1650
    const-string p1, ""

    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible;->legendList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_0

    .line 1652
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->legendList:Ljava/util/List;

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1654
    :cond_0
    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->shareText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 1662
    :sswitch_2
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v3}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 1663
    invoke-virtual {v1, v3, v3}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    .line 1664
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->introSpin:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->performClick()Z

    return-void

    .line 1644
    :sswitch_3
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v3}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 1646
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f12035e

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 1628
    :sswitch_4
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v3}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 1630
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->legendList:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    .line 1631
    :goto_1
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible;->legendList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_1

    .line 1633
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->legendList:Ljava/util/List;

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1635
    :cond_1
    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->copyText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 1657
    :sswitch_5
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v3}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 1658
    invoke-virtual {v1, v3, v3}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    .line 1659
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->asksSpin:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->performClick()Z

    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f09019c -> :sswitch_5
        0x7f09019d -> :sswitch_4
        0x7f0901a1 -> :sswitch_3
        0x7f0901a2 -> :sswitch_2
        0x7f0901a6 -> :sswitch_1
        0x7f0901a8 -> :sswitch_0
    .end sparse-switch
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 809
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible;->playSong()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 11

    .line 98
    const-string v0, "\n"

    const-string v1, "biblenames.xml"

    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0027

    .line 99
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible;->setContentView(I)V

    .line 101
    iput-object p0, p0, Lcom/app/orsozoxi/Daily_bible;->ctx:Landroid/content/Context;

    .line 103
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    new-instance v2, Lcom/app/orsozoxi/Daily_bible$1;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Lcom/app/orsozoxi/Daily_bible$1;-><init>(Lcom/app/orsozoxi/Daily_bible;Z)V

    invoke-virtual {p1, p0, v2}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    const p1, 0x7f0904df

    .line 119
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const v2, 0x7f0903d5

    .line 121
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;

    .line 122
    invoke-static {v2, p1}, Lcom/hieupt/android/standalonescrollbar/ViewExtensionsKt;->attachTo(Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;)V

    .line 124
    new-instance v2, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v4, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v2, p0, v4}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 125
    invoke-virtual {v2}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v4, 0x7f080091

    if-eqz v2, :cond_0

    .line 128
    invoke-virtual {v2}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v2

    if-nez v2, :cond_1

    .line 129
    invoke-virtual {p1, v4}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    goto :goto_0

    .line 132
    :cond_0
    invoke-virtual {p1, v4}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    :cond_1
    :goto_0
    const p1, 0x7f090414

    .line 134
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->introSpin:Landroid/widget/Spinner;

    const p1, 0x7f09040e

    .line 135
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->asksSpin:Landroid/widget/Spinner;

    .line 137
    invoke-direct {p0}, Lcom/app/orsozoxi/Daily_bible;->initFloating()V

    const/16 p1, 0x49

    const/4 v2, 0x0

    .line 141
    :try_start_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    .line 142
    invoke-virtual {v4}, Ljava/io/InputStream;->available()I

    move-result v5

    .line 143
    new-array v5, v5, [B

    .line 144
    invoke-virtual {v4, v5}, Ljava/io/InputStream;->read([B)I

    .line 145
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([B)V

    .line 147
    invoke-virtual {v4, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 150
    new-array v5, p1, [Ljava/lang/String;

    iput-object v5, p0, Lcom/app/orsozoxi/Daily_bible;->books:[Ljava/lang/String;

    .line 151
    new-instance v5, Ljava/util/Hashtable;

    invoke-direct {v5}, Ljava/util/Hashtable;-><init>()V

    iput-object v5, p0, Lcom/app/orsozoxi/Daily_bible;->d:Ljava/util/Dictionary;

    move v5, v2

    .line 152
    :goto_1
    array-length v6, v4

    if-ge v5, v6, :cond_3

    if-ge v5, p1, :cond_2

    .line 154
    iget-object v6, p0, Lcom/app/orsozoxi/Daily_bible;->d:Ljava/util/Dictionary;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aget-object v8, v4, v5

    invoke-virtual {v6, v7, v8}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    iget-object v6, p0, Lcom/app/orsozoxi/Daily_bible;->books:[Ljava/lang/String;

    aget-object v7, v4, v5

    aput-object v7, v6, v5

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 158
    :cond_3
    new-instance v4, Landroid/widget/ArrayAdapter;

    iget-object v5, p0, Lcom/app/orsozoxi/Daily_bible;->books:[Ljava/lang/String;

    const v6, 0x7f0c0174

    invoke-direct {v4, p0, v6, v5}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    const v5, 0x1090009

    .line 160
    invoke-virtual {v4, v5}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 161
    iget-object v5, p0, Lcom/app/orsozoxi/Daily_bible;->introSpin:Landroid/widget/Spinner;

    invoke-virtual {v5, v4}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 162
    iget-object v5, p0, Lcom/app/orsozoxi/Daily_bible;->introSpin:Landroid/widget/Spinner;

    const v6, 0x7f120058

    invoke-virtual {p0, v6}, Lcom/app/orsozoxi/Daily_bible;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 164
    iget-object v5, p0, Lcom/app/orsozoxi/Daily_bible;->asksSpin:Landroid/widget/Spinner;

    invoke-virtual {v5, v4}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 165
    iget-object v4, p0, Lcom/app/orsozoxi/Daily_bible;->asksSpin:Landroid/widget/Spinner;

    const v5, 0x7f120059

    invoke-virtual {p0, v5}, Lcom/app/orsozoxi/Daily_bible;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 167
    iget-object v4, p0, Lcom/app/orsozoxi/Daily_bible;->asksSpin:Landroid/widget/Spinner;

    new-instance v5, Lcom/app/orsozoxi/Daily_bible$2;

    invoke-direct {v5, p0}, Lcom/app/orsozoxi/Daily_bible$2;-><init>(Lcom/app/orsozoxi/Daily_bible;)V

    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 237
    iget-object v4, p0, Lcom/app/orsozoxi/Daily_bible;->introSpin:Landroid/widget/Spinner;

    new-instance v5, Lcom/app/orsozoxi/Daily_bible$3;

    invoke-direct {v5, p0}, Lcom/app/orsozoxi/Daily_bible$3;-><init>(Lcom/app/orsozoxi/Daily_bible;)V

    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 304
    :catch_0
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "dd-MM-yyyy"

    invoke-direct {v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 305
    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    .line 307
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f110005

    invoke-static {v4, v5}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v4

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible;->mp:Landroid/media/MediaPlayer;

    const v4, 0x7f0900cb

    .line 308
    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible;->playmusic:Landroid/widget/Button;

    .line 309
    invoke-virtual {v4, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 310
    iget-object v4, p0, Lcom/app/orsozoxi/Daily_bible;->playmusic:Landroid/widget/Button;

    const v5, 0x7f0800ad

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 311
    iget-object v4, p0, Lcom/app/orsozoxi/Daily_bible;->playmusic:Landroid/widget/Button;

    new-instance v5, Lcom/app/orsozoxi/Daily_bible$4;

    invoke-direct {v5, p0}, Lcom/app/orsozoxi/Daily_bible$4;-><init>(Lcom/app/orsozoxi/Daily_bible;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v4, 0x7f0900d4

    .line 330
    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 331
    new-instance v5, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v5, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v6, 0x7f0c00bd

    .line 332
    invoke-virtual {v5, v6}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    .line 333
    invoke-virtual {v4, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 334
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v6, 0x7f090245

    .line 335
    invoke-virtual {p0, v6}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ExpandableListView;

    .line 336
    new-instance v7, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v8, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v9, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v7, p0, p0, v8, v9}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 338
    invoke-virtual {v6, v7}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 339
    new-instance v6, Lcom/app/orsozoxi/Daily_bible$5;

    invoke-direct {v6, p0, v5}, Lcom/app/orsozoxi/Daily_bible$5;-><init>(Lcom/app/orsozoxi/Daily_bible;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 348
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible;->getWindow()Landroid/view/Window;

    move-result-object v4

    const/16 v5, 0x80

    invoke-virtual {v4, v5}, Landroid/view/Window;->addFlags(I)V

    .line 349
    new-instance v4, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v4}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    const v4, 0x7f120458

    .line 351
    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/Daily_bible;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/app/orsozoxi/Daily_bible;->setTitle(Ljava/lang/CharSequence;)V

    const v5, 0x7f0904be

    .line 353
    invoke-virtual {p0, v5}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 354
    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/Daily_bible;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 355
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible;->getResources()Landroid/content/res/Resources;

    .line 356
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible;->legendList:Ljava/util/List;

    const v4, 0x7f090134

    .line 359
    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible;->dailysearch:Landroid/widget/Button;

    .line 360
    invoke-virtual {v4, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 361
    new-instance v4, Ljava/util/Hashtable;

    invoke-direct {v4}, Ljava/util/Hashtable;-><init>()V

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible;->d:Ljava/util/Dictionary;

    .line 362
    new-array v4, p1, [Ljava/lang/String;

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible;->books:[Ljava/lang/String;

    .line 363
    iput v2, p0, Lcom/app/orsozoxi/Daily_bible;->book:I

    .line 364
    iput v2, p0, Lcom/app/orsozoxi/Daily_bible;->chapter:I

    .line 365
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible;->levelsMap:Ljava/util/HashMap;

    .line 366
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible;->levels:Ljava/util/ArrayList;

    .line 369
    :try_start_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 370
    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result v4

    .line 371
    new-array v4, v4, [B

    .line 372
    invoke-virtual {v1, v4}, Ljava/io/InputStream;->read([B)I

    .line 373
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v4}, Ljava/lang/String;-><init>([B)V

    .line 374
    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 375
    new-array v1, p1, [Ljava/lang/String;

    iput-object v1, p0, Lcom/app/orsozoxi/Daily_bible;->books:[Ljava/lang/String;

    .line 376
    new-instance v1, Ljava/util/Hashtable;

    invoke-direct {v1}, Ljava/util/Hashtable;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/Daily_bible;->d:Ljava/util/Dictionary;

    move v1, v2

    .line 377
    :goto_2
    array-length v4, v0

    if-ge v1, v4, :cond_5

    if-ge v1, p1, :cond_4

    .line 381
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "beshooooooooooooooooooooooooo"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v0, v1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 383
    iget-object v4, p0, Lcom/app/orsozoxi/Daily_bible;->d:Ljava/util/Dictionary;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aget-object v6, v0, v1

    invoke-virtual {v4, v5, v6}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 384
    iget-object v4, p0, Lcom/app/orsozoxi/Daily_bible;->books:[Ljava/lang/String;

    aget-object v5, v0, v1

    aput-object v5, v4, v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :catch_1
    move-exception v0

    move-object p1, v0

    .line 389
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_5
    const p1, 0x7f09023a

    .line 392
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->listViewFootballLegend:Landroid/widget/ListView;

    .line 393
    invoke-virtual {p1, v2}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 394
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->listViewFootballLegend:Landroid/widget/ListView;

    invoke-virtual {p1, v2}, Landroid/widget/ListView;->setCacheColorHint(I)V

    .line 395
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->listViewFootballLegend:Landroid/widget/ListView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 396
    new-instance v4, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    iget-object v7, p0, Lcom/app/orsozoxi/Daily_bible;->legendList:Ljava/util/List;

    iget-object v8, p0, Lcom/app/orsozoxi/Daily_bible;->books:[Ljava/lang/String;

    const/4 v9, 0x0

    const/4 v10, -0x1

    const v6, 0x7f0c0165

    invoke-direct/range {v4 .. v10}, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;-><init>(Landroid/content/Context;ILjava/util/List;[Ljava/lang/String;Ljava/util/ArrayList;I)V

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;

    .line 397
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->listViewFootballLegend:Landroid/widget/ListView;

    invoke-virtual {p1, v4}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 399
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->listViewFootballLegend:Landroid/widget/ListView;

    new-instance v0, Lcom/app/orsozoxi/Daily_bible$6;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Daily_bible$6;-><init>(Lcom/app/orsozoxi/Daily_bible;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 410
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    .line 411
    new-instance v0, Ljava/sql/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/sql/Date;-><init>(J)V

    .line 412
    invoke-virtual {v0}, Ljava/sql/Date;->toGMTString()Ljava/lang/String;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    .line 414
    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v4, 0x2

    .line 415
    invoke-virtual {p1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    .line 416
    aget-object v0, v0, v3

    .line 420
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/2addr v5, v3

    invoke-virtual {p0, v5}, Lcom/app/orsozoxi/Daily_bible;->getmonth(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/app/orsozoxi/Daily_bible;->updateData(Ljava/lang/String;Ljava/lang/String;)V

    .line 421
    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Daily_bible;->yearr:I

    .line 422
    invoke-virtual {p1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Daily_bible;->monthh:I

    .line 423
    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    iput p1, p0, Lcom/app/orsozoxi/Daily_bible;->dayy:I

    .line 425
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible;->dailysearch:Landroid/widget/Button;

    new-instance v0, Lcom/app/orsozoxi/Daily_bible$7;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Daily_bible$7;-><init>(Lcom/app/orsozoxi/Daily_bible;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 7

    const/16 v0, 0x3e7

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 655
    :cond_0
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "monthhdialog"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/app/orsozoxi/Daily_bible;->monthh:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "++"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/app/orsozoxi/Daily_bible;->yearr:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "=="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/app/orsozoxi/Daily_bible;->dayy:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 656
    new-instance v1, Landroid/app/DatePickerDialog;

    iget-object v3, p0, Lcom/app/orsozoxi/Daily_bible;->datePickerListener:Landroid/app/DatePickerDialog$OnDateSetListener;

    iget v4, p0, Lcom/app/orsozoxi/Daily_bible;->yearr:I

    iget v5, p0, Lcom/app/orsozoxi/Daily_bible;->monthh:I

    iget v6, p0, Lcom/app/orsozoxi/Daily_bible;->dayy:I

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V

    return-object v1
.end method

.method protected onDestroy()V
    .locals 1

    .line 814
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 815
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 1592
    invoke-static {p0}, Lcom/app/orsozoxi/AppLeftSlider;->setCurrentActivity(Landroid/app/Activity;)V

    .line 1593
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onResume()V

    return-void
.end method

.method public playSong()V
    .locals 2

    .line 798
    :try_start_0
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible;->mp:Landroid/media/MediaPlayer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 799
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 800
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible;->playmusic:Landroid/widget/Button;

    const v1, 0x7f0800ad

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 804
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 802
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_0
    return-void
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

    .line 1262
    invoke-virtual/range {p0 .. p0}, Lcom/app/orsozoxi/Daily_bible;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    move-object/from16 v75, v2

    const/16 v76, 0x1

    add-int/lit8 v2, p2, 0x1

    const/16 v77, 0x0

    .line 1266
    :try_start_0
    const-string v78, ""
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v79, v3

    .line 1267
    const-string v3, ".txt"

    if-nez v0, :cond_0

    .line 1269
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

    .line 1273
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

    .line 1277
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

    .line 1281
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

    .line 1285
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

    .line 1289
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

    .line 1293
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

    .line 1297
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

    .line 1301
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

    .line 1305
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

    .line 1309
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

    .line 1313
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

    .line 1317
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

    .line 1321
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

    .line 1325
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

    .line 1329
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

    .line 1333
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

    .line 1337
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

    .line 1341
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

    .line 1345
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

    .line 1349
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

    .line 1353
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

    .line 1357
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

    .line 1361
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

    .line 1365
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

    .line 1369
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

    .line 1373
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

    .line 1377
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

    .line 1381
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

    .line 1385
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

    .line 1389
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

    .line 1393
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

    .line 1397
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

    .line 1401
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

    .line 1405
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

    .line 1409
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

    .line 1413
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

    .line 1417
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

    .line 1421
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

    .line 1425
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

    .line 1429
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

    .line 1433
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

    .line 1437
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

    .line 1441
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

    .line 1445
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

    .line 1449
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

    .line 1453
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

    .line 1457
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

    .line 1461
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

    .line 1465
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

    .line 1469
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

    .line 1473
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

    .line 1477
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

    .line 1481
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

    .line 1485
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

    .line 1489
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

    .line 1493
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

    .line 1497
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

    .line 1501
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

    .line 1505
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

    .line 1509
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

    .line 1513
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

    .line 1517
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

    .line 1521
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

    .line 1525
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

    .line 1529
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

    .line 1533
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

    .line 1537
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

    .line 1541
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

    .line 1545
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

    .line 1549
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

    .line 1553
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

    .line 1557
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v16

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    .line 1559
    :goto_2
    invoke-virtual {v1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v2, p0

    .line 1561
    :try_start_2
    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Daily_bible;->loadTextFile(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 1562
    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v1, :cond_49

    .line 1574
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

    .line 1570
    :goto_3
    :try_start_4
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v1, :cond_4a

    .line 1574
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

    .line 1578
    :catch_4
    :cond_4b
    throw v0
.end method
