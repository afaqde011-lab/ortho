.class public Lcom/app/orsozoxi/Daily_bible_twoyears;
.super Lcom/app/orsozoxi/BaseActivity;
.source "Daily_bible_twoyears.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/view/View$OnClickListener;


# static fields
.field static final DATE_DIALOG_ID:I = 0x3e7


# instance fields
.field private final CONTEXT_MENU_ID:I

.field private asksSpin:Landroid/widget/Spinner;

.field bibleAdapter:Lcom/app/orsozoxi/Adapters/daily_BibleListAdapter;

.field book:I

.field bookPath:Ljava/lang/String;

.field bookPathChapters:I

.field books:[Ljava/lang/String;

.field chapter:I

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

.field private gestureDetector:Landroid/view/GestureDetector;

.field info:Landroid/widget/AdapterView$AdapterContextMenuInfo;

.field private introSpin:Landroid/widget/Spinner;

.field private itemLongClickHandler:Landroid/widget/AdapterView$OnItemLongClickListener;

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

.field private listViewFootballLegend:Landroid/widget/ListView;

.field private mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

.field private monthh:I

.field mp:Landroid/media/MediaPlayer;

.field playmusic:Landroid/widget/Button;

.field pos:I

.field search:Landroid/widget/Button;

.field private sp1:Z

.field private sp2:Z

.field private yearr:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 64
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 80
    iput v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->book:I

    .line 81
    iput v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->chapter:I

    .line 84
    iput v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->pos:I

    const/4 v1, 0x1

    .line 87
    iput v1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->CONTEXT_MENU_ID:I

    .line 89
    iput-boolean v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->sp1:Z

    iput-boolean v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->sp2:Z

    .line 422
    new-instance v1, Lcom/app/orsozoxi/Daily_bible_twoyears$7;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Daily_bible_twoyears$7;-><init>(Lcom/app/orsozoxi/Daily_bible_twoyears;)V

    iput-object v1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->itemLongClickHandler:Landroid/widget/AdapterView$OnItemLongClickListener;

    .line 1032
    new-instance v1, Lcom/app/orsozoxi/Daily_bible_twoyears$8;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Daily_bible_twoyears$8;-><init>(Lcom/app/orsozoxi/Daily_bible_twoyears;)V

    iput-object v1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->datePickerListener:Landroid/app/DatePickerDialog$OnDateSetListener;

    .line 1462
    const-string v1, ""

    iput-object v1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->bookPath:Ljava/lang/String;

    .line 1463
    iput v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->bookPathChapters:I

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Daily_bible_twoyears;)Lcom/github/clans/fab/FloatingActionMenu;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Daily_bible_twoyears;)Z
    .locals 0

    .line 64
    iget-boolean p0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->sp1:Z

    return p0
.end method

.method static synthetic access$102(Lcom/app/orsozoxi/Daily_bible_twoyears;Z)Z
    .locals 0

    .line 64
    iput-boolean p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->sp1:Z

    return p1
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Daily_bible_twoyears;)Z
    .locals 0

    .line 64
    iget-boolean p0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->sp2:Z

    return p0
.end method

.method static synthetic access$202(Lcom/app/orsozoxi/Daily_bible_twoyears;Z)Z
    .locals 0

    .line 64
    iput-boolean p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->sp2:Z

    return p1
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/Daily_bible_twoyears;)I
    .locals 0

    .line 64
    iget p0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->yearr:I

    return p0
.end method

.method static synthetic access$302(Lcom/app/orsozoxi/Daily_bible_twoyears;I)I
    .locals 0

    .line 64
    iput p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->yearr:I

    return p1
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/Daily_bible_twoyears;)I
    .locals 0

    .line 64
    iget p0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->monthh:I

    return p0
.end method

.method static synthetic access$402(Lcom/app/orsozoxi/Daily_bible_twoyears;I)I
    .locals 0

    .line 64
    iput p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->monthh:I

    return p1
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/Daily_bible_twoyears;)I
    .locals 0

    .line 64
    iget p0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->dayy:I

    return p0
.end method

.method static synthetic access$502(Lcom/app/orsozoxi/Daily_bible_twoyears;I)I
    .locals 0

    .line 64
    iput p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->dayy:I

    return p1
.end method

.method static synthetic access$600(Lcom/app/orsozoxi/Daily_bible_twoyears;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2, p3}, Lcom/app/orsozoxi/Daily_bible_twoyears;->updateData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private addIntroAndAsks(Ljava/lang/String;Ljava/util/List;Z)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;Z)V"
        }
    .end annotation

    .line 909
    const-string v0, "\n"

    const-string v1, ""

    const-string v2, "+++"

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 912
    :try_start_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    const-string v6, "daily/intro.xml"

    invoke-virtual {v5, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    .line 913
    invoke-virtual {v5}, Ljava/io/InputStream;->available()I

    move-result v6

    .line 914
    new-array v6, v6, [B

    .line 915
    invoke-virtual {v5, v6}, Ljava/io/InputStream;->read([B)I

    .line 916
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/lang/String;-><init>([B)V

    .line 918
    invoke-virtual {v5, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    if-eqz p3, :cond_3

    move v6, v4

    move v7, v6

    .line 921
    :goto_0
    array-length v8, v5

    if-ge v6, v8, :cond_7

    .line 923
    aget-object v8, v5, v6

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 924
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    move v7, v3

    goto :goto_1

    :cond_0
    if-eqz v7, :cond_1

    .line 931
    new-instance v7, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "\u0645\u0642\u062f\u0645\u0629"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v1, v9}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v7, v4

    .line 933
    :cond_1
    :goto_1
    invoke-virtual {v8, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_2

    if-eqz v7, :cond_2

    goto :goto_4

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_3
    move v6, v4

    move v7, v6

    .line 941
    :goto_2
    array-length v8, v5

    if-ge v6, v8, :cond_7

    .line 943
    aget-object v8, v5, v6

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 944
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    move v7, v3

    goto :goto_3

    :cond_4
    if-eqz v7, :cond_5

    .line 951
    new-instance v9, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v9, v1, v8}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 953
    :cond_5
    :goto_3
    invoke-virtual {v8, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v8, :cond_6

    if-eqz v7, :cond_6

    goto :goto_4

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :catch_0
    move-exception v5

    .line 961
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    .line 965
    :cond_7
    :goto_4
    :try_start_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    const-string v6, "daily/asks.xml"

    invoke-virtual {v5, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    .line 966
    invoke-virtual {v5}, Ljava/io/InputStream;->available()I

    move-result v6

    .line 967
    new-array v6, v6, [B

    .line 968
    invoke-virtual {v5, v6}, Ljava/io/InputStream;->read([B)I

    .line 969
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/lang/String;-><init>([B)V

    .line 971
    invoke-virtual {v5, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 972
    const-string v5, "A"

    const-string v6, "M"

    if-eqz p3, :cond_b

    move p3, v4

    move v7, p3

    .line 974
    :goto_5
    :try_start_2
    array-length v8, v0

    if-ge p3, v8, :cond_f

    .line 976
    aget-object v8, v0, p3

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 977
    invoke-virtual {p1, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    move v7, v3

    goto :goto_6

    :cond_8
    if-eqz v7, :cond_9

    .line 984
    new-instance v7, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v7, v1, v8}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v7, v4

    .line 986
    :cond_9
    :goto_6
    invoke-virtual {v8, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_a

    if-eqz v7, :cond_a

    goto :goto_9

    :cond_a
    add-int/lit8 p3, p3, 0x1

    goto :goto_5

    :cond_b
    move p3, v4

    .line 995
    :goto_7
    array-length v7, v0

    if-ge v4, v7, :cond_f

    .line 997
    aget-object v7, v0, v4

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 998
    invoke-virtual {p1, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_c

    move p3, v3

    goto :goto_8

    :cond_c
    if-eqz p3, :cond_d

    .line 1005
    new-instance v8, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v8, v1, v7}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1007
    :cond_d
    :goto_8
    invoke-virtual {v7, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    if-eqz v7, :cond_e

    if-eqz p3, :cond_e

    goto :goto_9

    :cond_e
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :catch_1
    move-exception p1

    .line 1017
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_f
    :goto_9
    return-void
.end method

.method private initFloating()V
    .locals 2

    const v0, 0x7f0902a6

    .line 1891
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/clans/fab/FloatingActionMenu;

    iput-object v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x0

    .line 1892
    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setIconAnimated(Z)V

    .line 1893
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setClosedOnTouchOutside(Z)V

    .line 1894
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    new-instance v1, Lcom/app/orsozoxi/Daily_bible_twoyears$9;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Daily_bible_twoyears$9;-><init>(Lcom/app/orsozoxi/Daily_bible_twoyears;)V

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setOnMenuButtonClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09019d

    .line 1902
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a1

    .line 1903
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a6

    .line 1904
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09019c

    .line 1905
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a2

    .line 1906
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a8

    .line 1907
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private updateData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const v0, 0x7f09037d

    .line 1467
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1468
    new-instance v0, Lcom/app/orsozoxi/Daily_bible_twoyears$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/app/orsozoxi/Daily_bible_twoyears$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/Daily_bible_twoyears;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object p1

    .line 1471
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 1472
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcom/app/orsozoxi/Daily_bible_twoyears$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/app/orsozoxi/Daily_bible_twoyears$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/Daily_bible_twoyears;)V

    .line 1473
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method


# virtual methods
.method public choosebook(I)Ljava/lang/String;
    .locals 1

    if-nez p1, :cond_0

    .line 1144
    const-string p1, "arabbible0"

    return-object p1

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 1148
    const-string p1, "arabbible1"

    return-object p1

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 1152
    const-string p1, "arabbible2"

    return-object p1

    :cond_2
    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    .line 1156
    const-string p1, "arabbible3"

    return-object p1

    :cond_3
    const/4 v0, 0x4

    if-ne p1, v0, :cond_4

    .line 1160
    const-string p1, "arabbible4"

    return-object p1

    :cond_4
    const/4 v0, 0x5

    if-ne p1, v0, :cond_5

    .line 1164
    const-string p1, "arabbible5"

    return-object p1

    :cond_5
    const/4 v0, 0x6

    if-ne p1, v0, :cond_6

    .line 1169
    const-string p1, "arabbible6"

    return-object p1

    :cond_6
    const/4 v0, 0x7

    if-ne p1, v0, :cond_7

    .line 1173
    const-string p1, "arabbible7"

    return-object p1

    :cond_7
    const/16 v0, 0x8

    if-ne p1, v0, :cond_8

    .line 1177
    const-string p1, "arabbible8"

    return-object p1

    :cond_8
    const/16 v0, 0x9

    if-ne p1, v0, :cond_9

    .line 1181
    const-string p1, "arabbible9"

    return-object p1

    :cond_9
    const/16 v0, 0xa

    if-ne p1, v0, :cond_a

    .line 1185
    const-string p1, "arabbible10"

    return-object p1

    :cond_a
    const/16 v0, 0xb

    if-ne p1, v0, :cond_b

    .line 1189
    const-string p1, "arabbible11"

    return-object p1

    :cond_b
    const/16 v0, 0xc

    if-ne p1, v0, :cond_c

    .line 1193
    const-string p1, "arabbible12"

    return-object p1

    :cond_c
    const/16 v0, 0xd

    if-ne p1, v0, :cond_d

    .line 1197
    const-string p1, "arabbible13"

    return-object p1

    :cond_d
    const/16 v0, 0xe

    if-ne p1, v0, :cond_e

    .line 1201
    const-string p1, "arabbible14"

    return-object p1

    :cond_e
    const/16 v0, 0xf

    if-ne p1, v0, :cond_f

    .line 1205
    const-string p1, "arabbible15"

    return-object p1

    :cond_f
    const/16 v0, 0x10

    if-ne p1, v0, :cond_10

    .line 1210
    const-string p1, "arabbible16"

    return-object p1

    :cond_10
    const/16 v0, 0x11

    if-ne p1, v0, :cond_11

    .line 1214
    const-string p1, "arabbible17"

    return-object p1

    :cond_11
    const/16 v0, 0x12

    if-ne p1, v0, :cond_12

    .line 1218
    const-string p1, "arabbible18"

    return-object p1

    :cond_12
    const/16 v0, 0x13

    if-ne p1, v0, :cond_13

    .line 1222
    const-string p1, "arabbible19"

    return-object p1

    :cond_13
    const/16 v0, 0x14

    if-ne p1, v0, :cond_14

    .line 1226
    const-string p1, "arabbible20"

    return-object p1

    :cond_14
    const/16 v0, 0x15

    if-ne p1, v0, :cond_15

    .line 1230
    const-string p1, "arabbible21"

    return-object p1

    :cond_15
    const/16 v0, 0x16

    if-ne p1, v0, :cond_16

    .line 1234
    const-string p1, "arabbible22"

    return-object p1

    :cond_16
    const/16 v0, 0x17

    if-ne p1, v0, :cond_17

    .line 1238
    const-string p1, "arabbible23"

    return-object p1

    :cond_17
    const/16 v0, 0x18

    if-ne p1, v0, :cond_18

    .line 1242
    const-string p1, "arabbible24"

    return-object p1

    :cond_18
    const/16 v0, 0x19

    if-ne p1, v0, :cond_19

    .line 1246
    const-string p1, "arabbible25"

    return-object p1

    :cond_19
    const/16 v0, 0x1a

    if-ne p1, v0, :cond_1a

    .line 1251
    const-string p1, "arabbible26"

    return-object p1

    :cond_1a
    const/16 v0, 0x1b

    if-ne p1, v0, :cond_1b

    .line 1255
    const-string p1, "arabbible27"

    return-object p1

    :cond_1b
    const/16 v0, 0x1c

    if-ne p1, v0, :cond_1c

    .line 1259
    const-string p1, "arabbible28"

    return-object p1

    :cond_1c
    const/16 v0, 0x1d

    if-ne p1, v0, :cond_1d

    .line 1263
    const-string p1, "arabbible29"

    return-object p1

    :cond_1d
    const/16 v0, 0x1e

    if-ne p1, v0, :cond_1e

    .line 1267
    const-string p1, "arabbible30"

    return-object p1

    :cond_1e
    const/16 v0, 0x1f

    if-ne p1, v0, :cond_1f

    .line 1271
    const-string p1, "arabbible31"

    return-object p1

    :cond_1f
    const/16 v0, 0x20

    if-ne p1, v0, :cond_20

    .line 1275
    const-string p1, "arabbible32"

    return-object p1

    :cond_20
    const/16 v0, 0x21

    if-ne p1, v0, :cond_21

    .line 1279
    const-string p1, "arabbible33"

    return-object p1

    :cond_21
    const/16 v0, 0x22

    if-ne p1, v0, :cond_22

    .line 1283
    const-string p1, "arabbible34"

    return-object p1

    :cond_22
    const/16 v0, 0x23

    if-ne p1, v0, :cond_23

    .line 1287
    const-string p1, "arabbible35"

    return-object p1

    :cond_23
    const/16 v0, 0x24

    if-ne p1, v0, :cond_24

    .line 1291
    const-string p1, "arabbible36"

    return-object p1

    :cond_24
    const/16 v0, 0x25

    if-ne p1, v0, :cond_25

    .line 1295
    const-string p1, "arabbible37"

    return-object p1

    :cond_25
    const/16 v0, 0x26

    if-ne p1, v0, :cond_26

    .line 1299
    const-string p1, "arabbible38"

    return-object p1

    :cond_26
    const/16 v0, 0x27

    if-ne p1, v0, :cond_27

    .line 1303
    const-string p1, "arabbible39"

    return-object p1

    :cond_27
    const/16 v0, 0x28

    if-ne p1, v0, :cond_28

    .line 1307
    const-string p1, "arabbible40"

    return-object p1

    :cond_28
    const/16 v0, 0x29

    if-ne p1, v0, :cond_29

    .line 1311
    const-string p1, "arabbible41"

    return-object p1

    :cond_29
    const/16 v0, 0x2a

    if-ne p1, v0, :cond_2a

    .line 1315
    const-string p1, "arabbible42"

    return-object p1

    :cond_2a
    const/16 v0, 0x2b

    if-ne p1, v0, :cond_2b

    .line 1319
    const-string p1, "arabbible43"

    return-object p1

    :cond_2b
    const/16 v0, 0x2c

    if-ne p1, v0, :cond_2c

    .line 1323
    const-string p1, "arabbible44"

    return-object p1

    :cond_2c
    const/16 v0, 0x2d

    if-ne p1, v0, :cond_2d

    .line 1327
    const-string p1, "arabbible45"

    return-object p1

    :cond_2d
    const/16 v0, 0x2e

    if-ne p1, v0, :cond_2e

    .line 1332
    const-string p1, "arabbible46"

    return-object p1

    :cond_2e
    const/16 v0, 0x2f

    if-ne p1, v0, :cond_2f

    .line 1336
    const-string p1, "arabbible47"

    return-object p1

    :cond_2f
    const/16 v0, 0x30

    if-ne p1, v0, :cond_30

    .line 1340
    const-string p1, "arabbible48"

    return-object p1

    :cond_30
    const/16 v0, 0x31

    if-ne p1, v0, :cond_31

    .line 1344
    const-string p1, "arabbible49"

    return-object p1

    :cond_31
    const/16 v0, 0x32

    if-ne p1, v0, :cond_32

    .line 1348
    const-string p1, "arabbible50"

    return-object p1

    :cond_32
    const/16 v0, 0x33

    if-ne p1, v0, :cond_33

    .line 1352
    const-string p1, "arabbible51"

    return-object p1

    :cond_33
    const/16 v0, 0x34

    if-ne p1, v0, :cond_34

    .line 1356
    const-string p1, "arabbible52"

    return-object p1

    :cond_34
    const/16 v0, 0x35

    if-ne p1, v0, :cond_35

    .line 1360
    const-string p1, "arabbible53"

    return-object p1

    :cond_35
    const/16 v0, 0x36

    if-ne p1, v0, :cond_36

    .line 1364
    const-string p1, "arabbible54"

    return-object p1

    :cond_36
    const/16 v0, 0x37

    if-ne p1, v0, :cond_37

    .line 1368
    const-string p1, "arabbible55"

    return-object p1

    :cond_37
    const/16 v0, 0x38

    if-ne p1, v0, :cond_38

    .line 1373
    const-string p1, "arabbible56"

    return-object p1

    :cond_38
    const/16 v0, 0x39

    if-ne p1, v0, :cond_39

    .line 1377
    const-string p1, "arabbible57"

    return-object p1

    :cond_39
    const/16 v0, 0x3a

    if-ne p1, v0, :cond_3a

    .line 1381
    const-string p1, "arabbible58"

    return-object p1

    :cond_3a
    const/16 v0, 0x3b

    if-ne p1, v0, :cond_3b

    .line 1385
    const-string p1, "arabbible59"

    return-object p1

    :cond_3b
    const/16 v0, 0x3c

    if-ne p1, v0, :cond_3c

    .line 1389
    const-string p1, "arabbible60"

    return-object p1

    :cond_3c
    const/16 v0, 0x3d

    if-ne p1, v0, :cond_3d

    .line 1393
    const-string p1, "arabbible61"

    return-object p1

    :cond_3d
    const/16 v0, 0x3e

    if-ne p1, v0, :cond_3e

    .line 1397
    const-string p1, "arabbible62"

    return-object p1

    :cond_3e
    const/16 v0, 0x3f

    if-ne p1, v0, :cond_3f

    .line 1401
    const-string p1, "arabbible63"

    return-object p1

    :cond_3f
    const/16 v0, 0x40

    if-ne p1, v0, :cond_40

    .line 1405
    const-string p1, "arabbible64"

    return-object p1

    :cond_40
    const/16 v0, 0x41

    if-ne p1, v0, :cond_41

    .line 1409
    const-string p1, "arabbible65"

    return-object p1

    :cond_41
    const/16 v0, 0x42

    if-ne p1, v0, :cond_42

    .line 1414
    const-string p1, "arabbible66"

    return-object p1

    :cond_42
    const/16 v0, 0x43

    if-ne p1, v0, :cond_43

    .line 1418
    const-string p1, "arabbible67"

    return-object p1

    :cond_43
    const/16 v0, 0x44

    if-ne p1, v0, :cond_44

    .line 1422
    const-string p1, "arabbible68"

    return-object p1

    :cond_44
    const/16 v0, 0x45

    if-ne p1, v0, :cond_45

    .line 1426
    const-string p1, "arabbible69"

    return-object p1

    :cond_45
    const/16 v0, 0x46

    if-ne p1, v0, :cond_46

    .line 1430
    const-string p1, "arabbible70"

    return-object p1

    :cond_46
    const/16 v0, 0x47

    if-ne p1, v0, :cond_47

    .line 1434
    const-string p1, "arabbible71"

    return-object p1

    :cond_47
    const/16 v0, 0x48

    if-ne p1, v0, :cond_48

    .line 1438
    const-string p1, "arabbible72"

    return-object p1

    .line 1440
    :cond_48
    const-string p1, ""

    return-object p1
.end method

.method public getmonth(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 1064
    const-string p1, "jan"

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 1068
    const-string p1, "feb"

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 1072
    const-string p1, "mar"

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 1076
    const-string p1, "apr"

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    .line 1080
    const-string p1, "may"

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    .line 1084
    const-string p1, "jun"

    return-object p1

    :cond_5
    const/4 v0, 0x7

    if-ne p1, v0, :cond_6

    .line 1088
    const-string p1, "jul"

    return-object p1

    :cond_6
    const/16 v0, 0x8

    if-ne p1, v0, :cond_7

    .line 1092
    const-string p1, "aug"

    return-object p1

    :cond_7
    const/16 v0, 0x9

    if-ne p1, v0, :cond_8

    .line 1096
    const-string/jumbo p1, "sep"

    return-object p1

    :cond_8
    const/16 v0, 0xa

    if-ne p1, v0, :cond_9

    .line 1100
    const-string p1, "oct"

    return-object p1

    :cond_9
    const/16 v0, 0xb

    if-ne p1, v0, :cond_a

    .line 1104
    const-string p1, "nov"

    return-object p1

    :cond_a
    const/16 v0, 0xc

    if-ne p1, v0, :cond_b

    .line 1108
    const-string p1, "dec"

    return-object p1

    .line 1110
    :cond_b
    const-string p1, ""

    return-object p1
.end method

.method public highlight()V
    .locals 5

    .line 435
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->listViewFootballLegend:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    iget v1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->pos:I

    invoke-interface {v0, v1}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide v0

    long-to-int v0, v0

    .line 441
    iget-object v1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->legendList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v0

    .line 442
    new-instance v1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v1, p0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 443
    invoke-virtual {v1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Beans/highlightAyat;

    if-eqz v1, :cond_0

    .line 447
    invoke-virtual {v1}, Lcom/app/orsozoxi/Beans/highlightAyat;->getAyat()Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_0

    .line 451
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    const/4 v2, 0x0

    move v3, v2

    .line 454
    :goto_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_2

    .line 456
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 458
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    const/4 v3, 0x1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    if-nez v3, :cond_3

    .line 462
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 464
    :cond_3
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v0, p0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 465
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/highlightAyat;

    if-eqz v0, :cond_4

    .line 468
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v0, p0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 469
    new-instance v2, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v2}, Lcom/app/orsozoxi/Beans/highlightAyat;-><init>()V

    .line 470
    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Beans/highlightAyat;->setAyat(Ljava/util/ArrayList;)V

    .line 471
    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    goto :goto_2

    .line 475
    :cond_4
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v0, p0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 476
    new-instance v2, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v2}, Lcom/app/orsozoxi/Beans/highlightAyat;-><init>()V

    .line 477
    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Beans/highlightAyat;->setAyat(Ljava/util/ArrayList;)V

    .line 478
    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    .line 480
    :goto_2
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->bibleAdapter:Lcom/app/orsozoxi/Adapters/daily_BibleListAdapter;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/daily_BibleListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method synthetic lambda$updateData$0$com-app-orsozoxi-Daily_bible_twoyears(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1469
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/app/orsozoxi/Daily_bible_twoyears;->loading(ILjava/lang/String;I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$updateData$1$com-app-orsozoxi-Daily_bible_twoyears(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1476
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->legendList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const p1, 0x7f09037d

    .line 1477
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1478
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->bibleAdapter:Lcom/app/orsozoxi/Adapters/daily_BibleListAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/daily_BibleListAdapter;->notifyDataSetChanged()V

    .line 1479
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->listViewFootballLegend:Landroid/widget/ListView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    const p1, 0x7f0904df

    .line 1481
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    .line 1483
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 1484
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v1, 0x7f080091

    if-eqz v0, :cond_1

    .line 1487
    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1488
    invoke-virtual {p1, v1}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    return-void

    .line 1490
    :cond_0
    const-string v0, "#ffffff"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundColor(I)V

    return-void

    .line 1494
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

    .line 1872
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    .line 1873
    new-array v1, v1, [B

    .line 1875
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    .line 1876
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1877
    :cond_0
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF8"

    invoke-direct {p1, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p1
.end method

.method public loading(ILjava/lang/String;I)Ljava/util/List;
    .locals 45
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    move/from16 v0, p1

    move-object/from16 v2, p2

    const-string v3, "beshooooooooooooooooooooooooolrnght"

    .line 486
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x2

    .line 488
    rem-int/lit8 v6, p3, 0x2

    const-string v7, ""

    if-eqz v6, :cond_0

    const-string v8, "jan"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 490
    const-string v8, "daily/jan1.xml"

    goto/16 :goto_0

    :cond_0
    if-eqz v6, :cond_1

    .line 492
    const-string v8, "feb"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 494
    const-string v8, "daily/feb1.xml"

    goto/16 :goto_0

    :cond_1
    if-eqz v6, :cond_2

    .line 496
    const-string v8, "mar"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 498
    const-string v8, "daily/mar1.xml"

    goto/16 :goto_0

    :cond_2
    if-eqz v6, :cond_3

    .line 500
    const-string v8, "apr"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 502
    const-string v8, "daily/apr1.xml"

    goto/16 :goto_0

    :cond_3
    if-eqz v6, :cond_4

    .line 504
    const-string v8, "may"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 506
    const-string v8, "daily/may1.xml"

    goto :goto_0

    :cond_4
    if-eqz v6, :cond_5

    .line 508
    const-string v8, "jun"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 510
    const-string v8, "daily/june1.xml"

    goto :goto_0

    :cond_5
    if-eqz v6, :cond_6

    .line 512
    const-string v8, "jul"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 514
    const-string v8, "daily/july1.xml"

    goto :goto_0

    :cond_6
    if-eqz v6, :cond_7

    .line 516
    const-string v8, "aug"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 518
    const-string v8, "daily/aug1.xml"

    goto :goto_0

    :cond_7
    if-eqz v6, :cond_8

    .line 520
    const-string/jumbo v8, "sep"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 522
    const-string v8, "daily/sep1.xml"

    goto :goto_0

    :cond_8
    if-eqz v6, :cond_9

    .line 524
    const-string v8, "oct"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 526
    const-string v8, "daily/oct1.xml"

    goto :goto_0

    :cond_9
    if-eqz v6, :cond_a

    .line 528
    const-string v8, "nov"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    .line 530
    const-string v8, "daily/nov1.xml"

    goto :goto_0

    :cond_a
    if-eqz v6, :cond_b

    .line 532
    const-string v8, "dec"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_b

    .line 534
    const-string v8, "daily/dec1.xml"

    goto :goto_0

    :cond_b
    move-object v8, v7

    :goto_0
    if-nez v6, :cond_c

    .line 536
    const-string v9, "jan"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 538
    const-string v8, "daily/jan2.xml"

    goto/16 :goto_1

    :cond_c
    if-nez v6, :cond_d

    .line 540
    const-string v9, "feb"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_d

    .line 542
    const-string v8, "daily/feb2.xml"

    goto/16 :goto_1

    :cond_d
    if-nez v6, :cond_e

    .line 544
    const-string v9, "mar"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e

    .line 546
    const-string v8, "daily/mar2.xml"

    goto/16 :goto_1

    :cond_e
    if-nez v6, :cond_f

    .line 548
    const-string v9, "apr"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_f

    .line 550
    const-string v8, "daily/apr2.xml"

    goto/16 :goto_1

    :cond_f
    if-nez v6, :cond_10

    .line 552
    const-string v9, "may"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_10

    .line 554
    const-string v8, "daily/may2.xml"

    goto :goto_1

    :cond_10
    if-nez v6, :cond_11

    .line 556
    const-string v9, "jun"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_11

    .line 558
    const-string v8, "daily/june2.xml"

    goto :goto_1

    :cond_11
    if-nez v6, :cond_12

    .line 560
    const-string v9, "jul"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_12

    .line 562
    const-string v8, "daily/july2.xml"

    goto :goto_1

    :cond_12
    if-nez v6, :cond_13

    .line 564
    const-string v9, "aug"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_13

    .line 566
    const-string v8, "daily/aug2.xml"

    goto :goto_1

    :cond_13
    if-nez v6, :cond_14

    .line 568
    const-string/jumbo v9, "sep"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_14

    .line 570
    const-string v8, "daily/sep2.xml"

    goto :goto_1

    :cond_14
    if-nez v6, :cond_15

    .line 572
    const-string v9, "oct"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_15

    .line 574
    const-string v8, "daily/oct2.xml"

    goto :goto_1

    :cond_15
    if-nez v6, :cond_16

    .line 576
    const-string v9, "nov"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_16

    .line 578
    const-string v8, "daily/nov2.xml"

    goto :goto_1

    :cond_16
    if-nez v6, :cond_17

    .line 580
    const-string v6, "dec"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_17

    .line 582
    const-string v8, "daily/dec2.xml"

    .line 584
    :cond_17
    :goto_1
    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_18

    goto/16 :goto_1e

    .line 593
    :cond_18
    :try_start_0
    invoke-virtual {v1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    invoke-virtual {v6, v8}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v6

    .line 594
    invoke-virtual {v6}, Ljava/io/InputStream;->available()I

    move-result v8

    .line 595
    new-array v8, v8, [B

    .line 596
    invoke-virtual {v6, v8}, Ljava/io/InputStream;->read([B)I

    .line 597
    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v8}, Ljava/lang/String;-><init>([B)V

    .line 599
    const-string v8, "\n"

    invoke-virtual {v6, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 602
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v3, v6

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 604
    :goto_2
    array-length v15, v6
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move/from16 v16, v5

    const-string v5, "key"

    const/16 p3, 0x0

    const-string v3, ":"

    const-string v8, "naas"

    move/from16 v18, v10

    const-string v10, "dis:"

    move/from16 v19, v12

    const-string/jumbo v12, "to"

    move/from16 v20, v13

    const-string v13, "from:"

    move/from16 v21, v14

    const-string v14, "key1"

    move-object/from16 v22, v6

    const-string/jumbo v6, "sizeee"

    move-object/from16 v23, v3

    const/16 v24, 0x3

    const-string v3, "dd"

    move-object/from16 v25, v8

    const-string/jumbo v8, "yarab"

    move-object/from16 v26, v10

    const-string/jumbo v10, "yarabbb"

    move-object/from16 v27, v12

    const-string/jumbo v12, "\u0627\u0644\u0641\u062a\u0631\u0629 \u0627\u0644\u0635\u0628\u0627\u062d\u064a\u0629"

    move-object/from16 v28, v13

    const-string v13, "@b"

    move-object/from16 v29, v14

    const-string v14, "+"

    move-object/from16 v30, v5

    const-string v5, " "

    move-object/from16 v31, v3

    const-string v3, "+++"

    if-ge v9, v15, :cond_2d

    .line 606
    :try_start_1
    aget-object v15, v22, v9

    invoke-virtual {v15, v5, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    .line 607
    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v32

    if-eqz v32, :cond_19

    move/from16 v32, v9

    move/from16 v24, v11

    goto/16 :goto_a

    :cond_19
    move/from16 v32, v9

    .line 610
    const-string v9, "M"

    invoke-virtual {v15, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_1a

    const-string v9, "m"

    invoke-virtual {v15, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_1c

    :cond_1a
    if-ne v0, v11, :cond_1c

    if-nez v18, :cond_1b

    .line 618
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v3, v7, v12}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v10, 0x1

    goto :goto_3

    :cond_1b
    move/from16 v10, v18

    :goto_3
    const/4 v3, 0x1

    .line 620
    invoke-direct {v1, v15, v4, v3}, Lcom/app/orsozoxi/Daily_bible_twoyears;->addIntroAndAsks(Ljava/lang/String;Ljava/util/List;Z)V

    move/from16 v12, v19

    move/from16 v13, v20

    move/from16 v14, v21

    goto/16 :goto_d

    .line 622
    :cond_1c
    invoke-virtual {v15, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_1d

    invoke-virtual {v15, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_1d

    add-int/lit8 v12, v19, 0x1

    move/from16 v10, v18

    move/from16 v11, v19

    move/from16 v13, v20

    const/4 v14, 0x1

    goto/16 :goto_d

    .line 628
    :cond_1d
    invoke-virtual {v15, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_1e

    move/from16 v10, v18

    move/from16 v12, v19

    move/from16 v14, v21

    const/4 v13, 0x1

    goto/16 :goto_d

    .line 633
    :cond_1e
    invoke-virtual {v15, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_2a

    invoke-virtual {v15, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_2a

    .line 636
    const-string v3, "\\+"

    invoke-virtual {v15, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 637
    aget-object v9, v3, p3

    invoke-virtual {v9, v5, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/16 v17, 0x1

    .line 638
    aget-object v13, v3, v17

    invoke-virtual {v13, v5, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 639
    array-length v13, v3

    const/4 v15, 0x4

    if-ne v13, v15, :cond_1f

    .line 641
    aget-object v13, v3, v16

    sget-object v15, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v33, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v6, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v15, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 642
    aget-object v3, v3, v24

    goto :goto_4

    :cond_1f
    move-object/from16 v33, v5

    .line 644
    array-length v5, v3

    move/from16 v13, v24

    if-ne v5, v13, :cond_20

    .line 646
    aget-object v13, v3, v16

    .line 648
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v3, v3

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move-object v3, v7

    goto :goto_4

    :cond_20
    move-object v3, v7

    move-object v13, v3

    .line 650
    :goto_4
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v8, v31

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    if-ne v0, v11, :cond_28

    if-eqz v20, :cond_21

    .line 655
    new-instance v5, Lcom/app/orsozoxi/Beans/Bible;

    const-string/jumbo v6, "\u0627\u0644\u0641\u062a\u0631\u0629 \u0627\u0644\u0645\u0633\u0627\u0626\u064a\u0629"

    invoke-direct {v5, v7, v6}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v20, p3

    const/4 v10, 0x1

    goto :goto_5

    :cond_21
    move/from16 v10, v18

    :goto_5
    if-eqz v21, :cond_22

    if-nez v10, :cond_22

    .line 659
    new-instance v5, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v5, v7, v12}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v21, p3

    const/4 v10, 0x1

    .line 661
    :cond_22
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    const/16 v17, 0x1

    add-int/lit8 v5, v5, -0x1

    .line 662
    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    .line 663
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 664
    sget-object v9, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v15, v30

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 667
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_23

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_23

    .line 669
    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    const/16 v17, 0x1

    add-int/lit8 v9, v9, -0x1

    .line 670
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    add-int/lit8 v12, v12, -0x1

    .line 671
    sget-object v14, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v24, v11

    move-object/from16 v11, v29

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v11, v28

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v9, v27

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v14, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move/from16 v18, v10

    goto :goto_6

    :cond_23
    move/from16 v24, v11

    move-object/from16 v9, v27

    move-object/from16 v12, v28

    move-object/from16 v11, v29

    .line 673
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_24

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_24

    .line 675
    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    const/16 v17, 0x1

    add-int/lit8 v14, v14, -0x1

    .line 677
    sget-object v15, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 v18, v10

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v9, p3

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_6

    :cond_24
    move/from16 v18, v10

    .line 681
    sget-object v9, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "key2"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 684
    :goto_6
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 685
    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/Daily_bible_twoyears;->choosebook(I)Ljava/lang/String;

    move-result-object v9

    .line 686
    invoke-virtual {v1, v9, v5, v6}, Lcom/app/orsozoxi/Daily_bible_twoyears;->loadinmapp(Ljava/lang/String;II)V

    .line 687
    iget-object v6, v1, Lcom/app/orsozoxi/Daily_bible_twoyears;->levelsMap:Ljava/util/HashMap;

    invoke-virtual {v6}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_29

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .line 688
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 689
    sget-object v11, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v14, v26

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 690
    const-string v11, "0"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_27

    .line 692
    sget-object v10, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "found"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 693
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/ArrayList;

    .line 694
    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    .line 695
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_25

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_25

    .line 697
    sget-object v10, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v11, v25

    invoke-virtual {v10, v11}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 698
    new-instance v10, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v15, v1, Lcom/app/orsozoxi/Daily_bible_twoyears;->books:[Ljava/lang/String;

    aget-object v15, v15, v5

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "-"

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v15, v23

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v10, v7, v9}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_25
    move-object/from16 v15, v23

    move-object/from16 v11, v25

    .line 700
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_26

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_26

    .line 702
    sget-object v10, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v10, v11}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 703
    new-instance v10, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v23, v3

    iget-object v3, v1, Lcom/app/orsozoxi/Daily_bible_twoyears;->books:[Ljava/lang/String;

    aget-object v3, v3, v5

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v10, v7, v3}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_26
    move-object/from16 v23, v3

    .line 707
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v10, "kamel"

    invoke-virtual {v3, v10}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 708
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/app/orsozoxi/Daily_bible_twoyears;->books:[Ljava/lang/String;

    aget-object v12, v12, v5

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v7, v9}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_27
    move-object/from16 v15, v23

    move-object/from16 v11, v25

    :goto_8
    move-object/from16 v23, v3

    :goto_9
    move-object/from16 v25, v11

    move-object/from16 v26, v14

    move-object/from16 v3, v23

    move-object/from16 v23, v15

    goto/16 :goto_7

    :cond_28
    move/from16 v24, v11

    :cond_29
    move/from16 v10, v18

    move/from16 v13, v20

    move/from16 v14, v21

    move/from16 v12, v19

    goto :goto_b

    :cond_2a
    move/from16 v24, v11

    move-object/from16 v5, v31

    .line 716
    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2c

    invoke-virtual {v15, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2b

    goto :goto_c

    :cond_2b
    :goto_a
    move/from16 v10, v18

    move/from16 v12, v19

    move/from16 v13, v20

    move/from16 v14, v21

    :goto_b
    move/from16 v11, v24

    goto :goto_d

    .line 719
    :cond_2c
    :goto_c
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v5, v24

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 722
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "size"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move/from16 v10, v18

    move/from16 v12, v19

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_d
    add-int/lit8 v9, v32, 0x1

    move/from16 v5, v16

    move-object/from16 v6, v22

    goto/16 :goto_2

    :cond_2d
    move-object/from16 v34, v23

    move-object/from16 v35, v25

    move-object/from16 v36, v26

    move-object/from16 v15, v30

    move-object/from16 v9, v31

    .line 728
    new-instance v11, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v11, v7, v3}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v30, v15

    const/4 v11, 0x0

    const/4 v15, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x0

    :goto_e
    move-object/from16 v31, v9

    move-object/from16 v9, v22

    .line 733
    array-length v2, v9

    if-ge v11, v2, :cond_4a

    .line 735
    aget-object v2, v9, v11

    invoke-virtual {v2, v5, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 736
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v22

    if-eqz v22, :cond_2e

    move-object v1, v3

    move-object/from16 v25, v5

    move-object/from16 v32, v6

    move-object/from16 v22, v9

    move-object/from16 v40, v10

    move/from16 v33, v11

    move-object/from16 v23, v12

    move-object/from16 v37, v13

    move/from16 v38, v15

    move-object/from16 v41, v29

    move-object/from16 v13, v30

    move-object/from16 v39, v31

    move-object/from16 v10, v34

    move-object/from16 v34, v35

    const/16 v17, 0x1

    move-object/from16 v30, v8

    move-object/from16 v31, v14

    move-object/from16 v14, v27

    goto/16 :goto_1a

    :cond_2e
    move-object/from16 v22, v9

    .line 739
    const-string v9, "M"

    invoke-virtual {v2, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_2f

    const-string v9, "m"

    invoke-virtual {v2, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_31

    :cond_2f
    if-ne v0, v15, :cond_31

    if-nez v21, :cond_30

    .line 747
    new-instance v9, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v9, v7, v12}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v21, 0x1

    :cond_30
    const/4 v9, 0x0

    .line 749
    invoke-direct {v1, v2, v4, v9}, Lcom/app/orsozoxi/Daily_bible_twoyears;->addIntroAndAsks(Ljava/lang/String;Ljava/util/List;Z)V

    move-object v1, v3

    move-object/from16 v25, v5

    move-object/from16 v32, v6

    move-object v6, v8

    move-object v5, v10

    move/from16 v33, v11

    move-object/from16 v23, v12

    move-object/from16 v37, v13

    move-object/from16 v41, v29

    move-object/from16 v13, v30

    move-object/from16 v9, v31

    move-object/from16 v10, v34

    move-object/from16 v34, v35

    const/16 v17, 0x1

    :goto_f
    move-object/from16 v8, p2

    :goto_10
    move-object/from16 v31, v14

    move-object/from16 v14, v27

    goto/16 :goto_1d

    .line 751
    :cond_31
    invoke-virtual {v2, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_32

    invoke-virtual {v2, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_32

    add-int/lit8 v2, v20, 0x1

    move-object v1, v3

    move-object/from16 v25, v5

    move-object/from16 v32, v6

    move-object v6, v8

    move-object v5, v10

    move/from16 v33, v11

    move-object/from16 v23, v12

    move-object/from16 v37, v13

    move/from16 v15, v20

    move-object/from16 v41, v29

    move-object/from16 v13, v30

    move-object/from16 v9, v31

    move-object/from16 v10, v34

    move-object/from16 v34, v35

    const/16 v17, 0x1

    const/16 v19, 0x1

    move-object/from16 v8, p2

    move/from16 v20, v2

    goto :goto_10

    .line 757
    :cond_32
    invoke-virtual {v2, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_33

    move-object v1, v3

    move-object/from16 v25, v5

    move-object/from16 v32, v6

    move-object v6, v8

    move-object v5, v10

    move/from16 v33, v11

    move-object/from16 v23, v12

    move-object/from16 v37, v13

    move-object/from16 v41, v29

    move-object/from16 v13, v30

    move-object/from16 v9, v31

    move-object/from16 v10, v34

    move-object/from16 v34, v35

    const/16 v17, 0x1

    const/16 v18, 0x1

    goto :goto_f

    .line 762
    :cond_33
    invoke-virtual {v2, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_47

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_47

    .line 765
    const-string v9, "\\+"

    invoke-virtual {v2, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/16 p3, 0x0

    .line 766
    aget-object v9, v2, p3

    invoke-virtual {v9, v5, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v23, v9

    const/16 v17, 0x1

    .line 767
    aget-object v9, v2, v17

    invoke-virtual {v9, v5, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v25, v5

    .line 768
    array-length v5, v2

    move-object/from16 v26, v9

    const/4 v9, 0x4

    if-ne v5, v9, :cond_34

    .line 770
    aget-object v5, v2, v16

    sget-object v9, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v32, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v33, v11

    array-length v11, v2

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/16 v24, 0x3

    .line 771
    aget-object v5, v2, v24

    move-object v9, v5

    move-object/from16 v5, v32

    goto :goto_11

    :cond_34
    move/from16 v33, v11

    move-object v5, v7

    move-object v9, v5

    .line 773
    :goto_11
    array-length v11, v2

    move-object/from16 v32, v5

    const/4 v5, 0x3

    if-ne v11, v5, :cond_35

    .line 775
    aget-object v11, v2, v16

    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v32, v11

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_35
    move-object/from16 v5, v32

    .line 778
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v32, v6

    move-object/from16 v6, p2

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v37, v13

    move-object/from16 v13, v31

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    if-ne v0, v15, :cond_46

    if-eqz v18, :cond_36

    .line 783
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    const-string/jumbo v11, "\u0627\u0644\u0641\u062a\u0631\u0629 \u0627\u0644\u0645\u0633\u0627\u0626\u064a\u0629"

    invoke-direct {v2, v7, v11}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v18, 0x0

    const/16 v21, 0x1

    :cond_36
    if-eqz v19, :cond_37

    if-nez v21, :cond_37

    .line 787
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    invoke-direct {v2, v7, v12}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v19, 0x0

    const/16 v21, 0x1

    .line 789
    :cond_37
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/16 v17, 0x1

    add-int/lit8 v2, v2, -0x1

    .line 790
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    add-int/lit8 v11, v11, -0x1

    move-object/from16 v23, v12

    .line 791
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    move-object/from16 v31, v14

    .line 792
    sget-object v14, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 v38, v15

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v39, v13

    move-object/from16 v13, v30

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 795
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_38

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_38

    .line 797
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    const/16 v17, 0x1

    add-int/lit8 v14, v14, -0x1

    .line 798
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    add-int/lit8 v15, v15, -0x1

    .line 799
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v30, v8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v40, v10

    move-object/from16 v10, v29

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v29, v3

    move-object/from16 v3, v28

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move/from16 v28, v14

    move-object/from16 v14, v27

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move/from16 v6, v28

    const/16 v17, 0x1

    move-object/from16 v28, v3

    const/4 v3, 0x0

    goto :goto_12

    :cond_38
    move-object/from16 v30, v8

    move-object/from16 v40, v10

    move-object/from16 v14, v27

    move-object/from16 v10, v29

    move-object/from16 v29, v3

    move-object/from16 v3, v28

    .line 801
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_39

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_39

    .line 803
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/16 v17, 0x1

    add-int/lit8 v6, v6, -0x1

    .line 805
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v28, v3

    const/4 v3, 0x0

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v8, v15}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move v15, v3

    goto :goto_12

    :cond_39
    move-object/from16 v28, v3

    const/4 v3, 0x0

    const/16 v17, 0x1

    .line 809
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "key2"

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move v6, v3

    move v15, v6

    .line 812
    :goto_12
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 813
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Daily_bible_twoyears;->choosebook(I)Ljava/lang/String;

    move-result-object v8

    .line 814
    invoke-virtual {v1, v8, v2, v11}, Lcom/app/orsozoxi/Daily_bible_twoyears;->loadinmapp(Ljava/lang/String;II)V

    .line 815
    iget-object v8, v1, Lcom/app/orsozoxi/Daily_bible_twoyears;->levelsMap:Ljava/util/HashMap;

    invoke-virtual {v8}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v11, v6

    move-object/from16 v27, v7

    move/from16 v6, v17

    :goto_13
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v41

    if-eqz v41, :cond_45

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v41

    check-cast v41, Ljava/util/Map$Entry;

    .line 816
    invoke-interface/range {v41 .. v41}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v42

    move-object/from16 v3, v42

    check-cast v3, Ljava/lang/String;

    move/from16 v42, v2

    .line 817
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 v43, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v44, v8

    move-object/from16 v8, v36

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 818
    const-string v2, "0"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_44

    .line 820
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "found"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 821
    invoke-interface/range {v41 .. v41}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 822
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 823
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3a

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3a

    .line 825
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v36, v8

    move-object/from16 v8, v35

    invoke-virtual {v6, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 826
    new-instance v6, Lcom/app/orsozoxi/Beans/Bible;

    move-object/from16 v35, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v41, v10

    iget-object v10, v1, Lcom/app/orsozoxi/Daily_bible_twoyears;->books:[Ljava/lang/String;

    aget-object v10, v10, v42

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "-"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v10, v34

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v7, v2}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v34, v8

    goto :goto_14

    :cond_3a
    move-object/from16 v36, v8

    move-object/from16 v41, v10

    move-object/from16 v10, v34

    move-object/from16 v8, v35

    move-object/from16 v35, v2

    .line 828
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3b

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 830
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v2, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 831
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v34, v8

    iget-object v8, v1, Lcom/app/orsozoxi/Daily_bible_twoyears;->books:[Ljava/lang/String;

    aget-object v8, v8, v42

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v7, v3}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_3b
    move-object/from16 v34, v8

    .line 835
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v6, "kamel"

    invoke-virtual {v2, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 836
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v1, Lcom/app/orsozoxi/Daily_bible_twoyears;->books:[Ljava/lang/String;

    aget-object v8, v8, v42

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v7, v3}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 839
    :goto_14
    invoke-virtual/range {v35 .. v35}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object/from16 v8, v27

    move/from16 v6, v43

    const/4 v3, 0x0

    :goto_15
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v27

    if-eqz v27, :cond_43

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v27

    move-object/from16 v1, v27

    check-cast v1, Ljava/lang/String;

    .line 841
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    move-object/from16 v35, v2

    const-string v2, "<br>"

    if-nez v27, :cond_3f

    :try_start_2
    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-nez v27, :cond_3f

    if-lt v3, v11, :cond_3d

    move/from16 v27, v6

    .line 845
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    if-gt v11, v15, :cond_3c

    .line 848
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v43, v8

    const-string v8, "fromto"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v11, v11, 0x1

    .line 850
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v6, v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v8, v43

    goto :goto_16

    :cond_3c
    move-object/from16 v43, v8

    goto :goto_16

    :cond_3d
    move/from16 v27, v6

    :cond_3e
    :goto_16
    add-int/lit8 v3, v3, 0x1

    move/from16 v6, v27

    goto/16 :goto_17

    :cond_3f
    move/from16 v27, v6

    .line 856
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_42

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_42

    if-lt v3, v11, :cond_3e

    const/4 v6, -0x2

    if-eq v15, v6, :cond_40

    move v15, v11

    .line 862
    :cond_40
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    if-gt v11, v15, :cond_41

    .line 865
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "fromto"

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v11, v11, 0x1

    .line 867
    new-instance v2, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v6, v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_41
    const/4 v15, -0x2

    goto :goto_16

    .line 876
    :cond_42
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 v43, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 877
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 878
    new-instance v3, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static/range {v27 .. v27}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v6, v1}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v27, 0x1

    move-object v8, v2

    move/from16 v3, v43

    :goto_17
    move-object/from16 v1, p0

    move-object/from16 v2, v35

    goto/16 :goto_15

    :cond_43
    move/from16 v27, v6

    move-object/from16 v27, v8

    goto :goto_18

    :cond_44
    move-object/from16 v36, v8

    move-object/from16 v41, v10

    move-object/from16 v10, v34

    move-object/from16 v34, v35

    move/from16 v6, v43

    :goto_18
    move-object/from16 v1, p0

    move-object/from16 v35, v34

    move/from16 v2, v42

    move-object/from16 v8, v44

    const/4 v3, 0x0

    move-object/from16 v34, v10

    move-object/from16 v10, v41

    goto/16 :goto_13

    :cond_45
    move-object/from16 v41, v10

    goto :goto_19

    :cond_46
    move-object/from16 v40, v10

    move-object/from16 v23, v12

    move-object/from16 v39, v13

    move-object/from16 v31, v14

    move/from16 v38, v15

    move-object/from16 v14, v27

    move-object/from16 v41, v29

    move-object/from16 v13, v30

    const/16 v17, 0x1

    move-object/from16 v29, v3

    move-object/from16 v30, v8

    :goto_19
    move-object/from16 v10, v34

    move-object/from16 v34, v35

    move/from16 v3, v18

    move-object/from16 v8, p2

    move/from16 v18, v3

    move-object/from16 v1, v29

    goto :goto_1b

    :cond_47
    move-object/from16 v25, v5

    move-object/from16 v32, v6

    move-object/from16 v40, v10

    move/from16 v33, v11

    move-object/from16 v23, v12

    move-object/from16 v37, v13

    move/from16 v38, v15

    move-object/from16 v41, v29

    move-object/from16 v13, v30

    move-object/from16 v39, v31

    move-object/from16 v10, v34

    move-object/from16 v34, v35

    const/16 v17, 0x1

    move-object/from16 v30, v8

    move-object/from16 v31, v14

    move-object/from16 v14, v27

    move-object v1, v3

    .line 886
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_49

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_48

    goto :goto_1c

    :cond_48
    :goto_1a
    move-object/from16 v8, p2

    :goto_1b
    move-object/from16 v6, v30

    move/from16 v15, v38

    move-object/from16 v9, v39

    move-object/from16 v5, v40

    goto :goto_1d

    .line 889
    :cond_49
    :goto_1c
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v5, v40

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v6, v30

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v8, p2

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v9, v39

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v11, v38

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 892
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "size"

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v11

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    const/4 v15, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    :goto_1d
    add-int/lit8 v11, v33, 0x1

    move-object v3, v1

    move-object v8, v6

    move-object/from16 v30, v13

    move-object/from16 v27, v14

    move-object/from16 v12, v23

    move-object/from16 v14, v31

    move-object/from16 v6, v32

    move-object/from16 v35, v34

    move-object/from16 v13, v37

    move-object/from16 v29, v41

    move-object/from16 v1, p0

    move-object/from16 v34, v10

    move-object v10, v5

    move-object/from16 v5, v25

    goto/16 :goto_e

    :cond_4a
    :goto_1e
    return-object v4

    :catch_0
    move-exception v0

    .line 900
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    return-object v4
.end method

.method public loadinmapp(Ljava/lang/String;II)V
    .locals 3

    .line 1445
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "beshooooooooo"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1446
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->levelsMap:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 1447
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->levels:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 1448
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->levelsMap:Ljava/util/HashMap;

    .line 1449
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->levels:Ljava/util/ArrayList;

    .line 1452
    invoke-virtual {p0, p2, p3}, Lcom/app/orsozoxi/Daily_bible_twoyears;->updatelistOld(II)[Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 1453
    :goto_0
    array-length p3, p1

    if-ge p2, p3, :cond_0

    .line 1455
    iget-object p3, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->levels:Ljava/util/ArrayList;

    aget-object v0, p1, p2

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 1458
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->levelsMap:Ljava/util/HashMap;

    new-instance p2, Ljava/util/ArrayList;

    iget-object p3, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->levels:Ljava/util/ArrayList;

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string p3, "0"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1459
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->levels:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1914
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->listViewFootballLegend:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    iget v1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->pos:I

    invoke-interface {v0, v1}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide v0

    long-to-int v0, v0

    const v1, 0x7f0904df

    .line 1916
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    .line 1918
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v2, "\n"

    const/4 v3, 0x0

    sparse-switch p1, :sswitch_data_0

    return-void

    .line 1932
    :sswitch_0
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v3}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 1933
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/app/orsozoxi/ShowHighlightsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1934
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 1942
    :sswitch_1
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v3}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 1943
    const-string p1, ""

    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->legendList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_0

    .line 1945
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->legendList:Ljava/util/List;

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

    .line 1947
    :cond_0
    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->shareText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 1955
    :sswitch_2
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v3}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 1956
    invoke-virtual {v1, v3, v3}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    .line 1957
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->introSpin:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->performClick()Z

    return-void

    .line 1937
    :sswitch_3
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v3}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 1939
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f12035e

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 1921
    :sswitch_4
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v3}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 1923
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->legendList:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    .line 1924
    :goto_1
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->legendList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_1

    .line 1926
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->legendList:Ljava/util/List;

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

    .line 1928
    :cond_1
    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->copyText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 1950
    :sswitch_5
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v3}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 1951
    invoke-virtual {v1, v3, v3}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    .line 1952
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->asksSpin:Landroid/widget/Spinner;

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

    .line 1133
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->playSong()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 11

    .line 95
    const-string v0, "\n"

    const-string v1, "biblenames.xml"

    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0027

    .line 96
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->setContentView(I)V

    .line 98
    iput-object p0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->ctx:Landroid/content/Context;

    const p1, 0x7f0904be

    .line 99
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v2, 0x7f120459

    .line 100
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 102
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    new-instance v2, Lcom/app/orsozoxi/Daily_bible_twoyears$1;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Lcom/app/orsozoxi/Daily_bible_twoyears$1;-><init>(Lcom/app/orsozoxi/Daily_bible_twoyears;Z)V

    invoke-virtual {p1, p0, v2}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    const p1, 0x7f0904df

    .line 118
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const v2, 0x7f0903d5

    .line 120
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;

    .line 121
    invoke-static {v2, p1}, Lcom/hieupt/android/standalonescrollbar/ViewExtensionsKt;->attachTo(Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;)V

    .line 123
    new-instance v2, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v4, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v2, p0, v4}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 124
    invoke-virtual {v2}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v4, 0x7f080091

    if-eqz v2, :cond_0

    .line 127
    invoke-virtual {v2}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v2

    if-nez v2, :cond_1

    .line 128
    invoke-virtual {p1, v4}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    goto :goto_0

    .line 131
    :cond_0
    invoke-virtual {p1, v4}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    :cond_1
    :goto_0
    const p1, 0x7f090414

    .line 134
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->introSpin:Landroid/widget/Spinner;

    const p1, 0x7f09040e

    .line 135
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->asksSpin:Landroid/widget/Spinner;

    .line 137
    invoke-direct {p0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->initFloating()V

    const/16 p1, 0x49

    const/4 v2, 0x0

    .line 140
    :try_start_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    .line 141
    invoke-virtual {v4}, Ljava/io/InputStream;->available()I

    move-result v5

    .line 142
    new-array v5, v5, [B

    .line 143
    invoke-virtual {v4, v5}, Ljava/io/InputStream;->read([B)I

    .line 144
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([B)V

    .line 146
    invoke-virtual {v4, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 149
    new-array v5, p1, [Ljava/lang/String;

    iput-object v5, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->books:[Ljava/lang/String;

    .line 150
    new-instance v5, Ljava/util/Hashtable;

    invoke-direct {v5}, Ljava/util/Hashtable;-><init>()V

    iput-object v5, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->d:Ljava/util/Dictionary;

    move v5, v2

    .line 151
    :goto_1
    array-length v6, v4

    if-ge v5, v6, :cond_3

    if-ge v5, p1, :cond_2

    .line 153
    iget-object v6, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->d:Ljava/util/Dictionary;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aget-object v8, v4, v5

    invoke-virtual {v6, v7, v8}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    iget-object v6, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->books:[Ljava/lang/String;

    aget-object v7, v4, v5

    aput-object v7, v6, v5

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 157
    :cond_3
    new-instance v4, Landroid/widget/ArrayAdapter;

    iget-object v5, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->books:[Ljava/lang/String;

    const v6, 0x7f0c0174

    invoke-direct {v4, p0, v6, v5}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    const v5, 0x1090009

    .line 159
    invoke-virtual {v4, v5}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 160
    iget-object v5, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->introSpin:Landroid/widget/Spinner;

    invoke-virtual {v5, v4}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 161
    iget-object v5, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->introSpin:Landroid/widget/Spinner;

    const v6, 0x7f120058

    invoke-virtual {p0, v6}, Lcom/app/orsozoxi/Daily_bible_twoyears;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 163
    iget-object v5, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->asksSpin:Landroid/widget/Spinner;

    invoke-virtual {v5, v4}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 164
    iget-object v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->asksSpin:Landroid/widget/Spinner;

    const v5, 0x7f120059

    invoke-virtual {p0, v5}, Lcom/app/orsozoxi/Daily_bible_twoyears;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 166
    iget-object v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->asksSpin:Landroid/widget/Spinner;

    new-instance v5, Lcom/app/orsozoxi/Daily_bible_twoyears$2;

    invoke-direct {v5, p0}, Lcom/app/orsozoxi/Daily_bible_twoyears$2;-><init>(Lcom/app/orsozoxi/Daily_bible_twoyears;)V

    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 235
    iget-object v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->introSpin:Landroid/widget/Spinner;

    new-instance v5, Lcom/app/orsozoxi/Daily_bible_twoyears$3;

    invoke-direct {v5, p0}, Lcom/app/orsozoxi/Daily_bible_twoyears$3;-><init>(Lcom/app/orsozoxi/Daily_bible_twoyears;)V

    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const v4, 0x7f0900d4

    .line 303
    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 304
    new-instance v5, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v5, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v6, 0x7f0c00bd

    .line 305
    invoke-virtual {v5, v6}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    .line 306
    invoke-virtual {v4, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 307
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v6, 0x7f090245

    .line 308
    invoke-virtual {p0, v6}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ExpandableListView;

    .line 309
    new-instance v7, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v8, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v9, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v7, p0, p0, v8, v9}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 311
    invoke-virtual {v6, v7}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 312
    new-instance v6, Lcom/app/orsozoxi/Daily_bible_twoyears$4;

    invoke-direct {v6, p0, v5}, Lcom/app/orsozoxi/Daily_bible_twoyears$4;-><init>(Lcom/app/orsozoxi/Daily_bible_twoyears;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 320
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "dd-MM-yyyy"

    invoke-direct {v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 321
    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    .line 323
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f110005

    invoke-static {v4, v5}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v4

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->mp:Landroid/media/MediaPlayer;

    const v4, 0x7f0900cb

    .line 324
    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->playmusic:Landroid/widget/Button;

    .line 325
    invoke-virtual {v4, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 326
    iget-object v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->playmusic:Landroid/widget/Button;

    const v5, 0x7f0800ad

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 327
    iget-object v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->playmusic:Landroid/widget/Button;

    new-instance v5, Lcom/app/orsozoxi/Daily_bible_twoyears$5;

    invoke-direct {v5, p0}, Lcom/app/orsozoxi/Daily_bible_twoyears$5;-><init>(Lcom/app/orsozoxi/Daily_bible_twoyears;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 346
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->getWindow()Landroid/view/Window;

    move-result-object v4

    const/16 v5, 0x80

    invoke-virtual {v4, v5}, Landroid/view/Window;->addFlags(I)V

    .line 347
    new-instance v4, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v4}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 351
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->getResources()Landroid/content/res/Resources;

    .line 352
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->legendList:Ljava/util/List;

    const v4, 0x7f090134

    .line 355
    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->dailysearch:Landroid/widget/Button;

    .line 356
    new-instance v4, Ljava/util/Hashtable;

    invoke-direct {v4}, Ljava/util/Hashtable;-><init>()V

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->d:Ljava/util/Dictionary;

    .line 357
    new-array v4, p1, [Ljava/lang/String;

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->books:[Ljava/lang/String;

    .line 358
    iput v2, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->book:I

    .line 359
    iput v2, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->chapter:I

    .line 360
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->levelsMap:Ljava/util/HashMap;

    .line 361
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->levels:Ljava/util/ArrayList;

    .line 364
    :try_start_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 365
    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result v4

    .line 366
    new-array v4, v4, [B

    .line 367
    invoke-virtual {v1, v4}, Ljava/io/InputStream;->read([B)I

    .line 368
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v4}, Ljava/lang/String;-><init>([B)V

    .line 369
    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 370
    new-array v1, p1, [Ljava/lang/String;

    iput-object v1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->books:[Ljava/lang/String;

    .line 371
    new-instance v1, Ljava/util/Hashtable;

    invoke-direct {v1}, Ljava/util/Hashtable;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->d:Ljava/util/Dictionary;

    move v1, v2

    .line 372
    :goto_2
    array-length v4, v0

    if-ge v1, v4, :cond_5

    if-ge v1, p1, :cond_4

    .line 376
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

    .line 378
    iget-object v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->d:Ljava/util/Dictionary;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aget-object v6, v0, v1

    invoke-virtual {v4, v5, v6}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 379
    iget-object v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->books:[Ljava/lang/String;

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

    .line 384
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_5
    const p1, 0x7f09023a

    .line 387
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->listViewFootballLegend:Landroid/widget/ListView;

    .line 388
    invoke-virtual {p1, v2}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 389
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->listViewFootballLegend:Landroid/widget/ListView;

    invoke-virtual {p1, v2}, Landroid/widget/ListView;->setCacheColorHint(I)V

    .line 390
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->listViewFootballLegend:Landroid/widget/ListView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 391
    new-instance v4, Lcom/app/orsozoxi/Adapters/daily_BibleListAdapter;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    iget-object v7, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->legendList:Ljava/util/List;

    iget-object v8, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->books:[Ljava/lang/String;

    const/4 v9, 0x0

    const/4 v10, -0x1

    const v6, 0x7f0c0165

    invoke-direct/range {v4 .. v10}, Lcom/app/orsozoxi/Adapters/daily_BibleListAdapter;-><init>(Landroid/content/Context;ILjava/util/List;[Ljava/lang/String;Ljava/util/ArrayList;I)V

    iput-object v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->bibleAdapter:Lcom/app/orsozoxi/Adapters/daily_BibleListAdapter;

    .line 392
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->listViewFootballLegend:Landroid/widget/ListView;

    invoke-virtual {p1, v4}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 393
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->listViewFootballLegend:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->itemLongClickHandler:Landroid/widget/AdapterView$OnItemLongClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 395
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    .line 396
    new-instance v0, Ljava/sql/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/sql/Date;-><init>(J)V

    .line 397
    invoke-virtual {v0}, Ljava/sql/Date;->toGMTString()Ljava/lang/String;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    .line 399
    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v4, 0x2

    .line 400
    invoke-virtual {p1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    .line 401
    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v6

    .line 402
    aget-object v0, v0, v3

    .line 406
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/2addr v5, v3

    invoke-virtual {p0, v5}, Lcom/app/orsozoxi/Daily_bible_twoyears;->getmonth(I)Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v5, v2}, Lcom/app/orsozoxi/Daily_bible_twoyears;->updateData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 407
    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->yearr:I

    .line 408
    invoke-virtual {p1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->monthh:I

    .line 409
    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    iput p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->dayy:I

    .line 411
    iget-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->dailysearch:Landroid/widget/Button;

    new-instance v0, Lcom/app/orsozoxi/Daily_bible_twoyears$6;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Daily_bible_twoyears$6;-><init>(Lcom/app/orsozoxi/Daily_bible_twoyears;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 7

    const/16 v0, 0x3e7

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1026
    :cond_0
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "monthhdialog"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->monthh:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "++"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->yearr:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "=="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->dayy:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1027
    new-instance v1, Landroid/app/DatePickerDialog;

    iget-object v3, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->datePickerListener:Landroid/app/DatePickerDialog$OnDateSetListener;

    iget v4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->yearr:I

    iget v5, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->monthh:I

    iget v6, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->dayy:I

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V

    return-object v1
.end method

.method protected onDestroy()V
    .locals 1

    .line 1138
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 1139
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 1886
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onResume()V

    return-void
.end method

.method public playSong()V
    .locals 2

    .line 1122
    :try_start_0
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->mp:Landroid/media/MediaPlayer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 1123
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 1124
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears;->playmusic:Landroid/widget/Button;

    const v1, 0x7f0800ad

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 1128
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 1126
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

    .line 1552
    invoke-virtual/range {p0 .. p0}, Lcom/app/orsozoxi/Daily_bible_twoyears;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    move-object/from16 v75, v2

    const/16 v76, 0x1

    add-int/lit8 v2, p2, 0x1

    const/16 v77, 0x0

    .line 1556
    :try_start_0
    const-string v78, ""
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v79, v3

    .line 1557
    const-string v3, ".txt"

    if-nez v0, :cond_0

    .line 1559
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

    .line 1563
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

    .line 1567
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

    .line 1571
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

    .line 1575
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

    .line 1579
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

    .line 1583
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

    .line 1587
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

    .line 1591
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

    .line 1595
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

    .line 1599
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

    .line 1603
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

    .line 1607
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

    .line 1611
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

    .line 1615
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

    .line 1619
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

    .line 1623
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

    .line 1627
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

    .line 1631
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

    .line 1635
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

    .line 1639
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

    .line 1643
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

    .line 1647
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

    .line 1651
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

    .line 1655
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

    .line 1659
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

    .line 1663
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

    .line 1667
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

    .line 1671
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

    .line 1675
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

    .line 1679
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

    .line 1683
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

    .line 1687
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

    .line 1691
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

    .line 1695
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

    .line 1699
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

    .line 1703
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

    .line 1707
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

    .line 1711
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

    .line 1715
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

    .line 1719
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

    .line 1723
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

    .line 1727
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

    .line 1731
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

    .line 1735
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

    .line 1739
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

    .line 1743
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

    .line 1747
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

    .line 1751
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

    .line 1755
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

    .line 1759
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

    .line 1763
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

    .line 1767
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

    .line 1771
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

    .line 1775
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

    .line 1779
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

    .line 1783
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

    .line 1787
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

    .line 1791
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

    .line 1795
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

    .line 1799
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

    .line 1803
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

    .line 1807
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

    .line 1811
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

    .line 1815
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

    .line 1819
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

    .line 1823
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

    .line 1827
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

    .line 1831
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

    .line 1835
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

    .line 1839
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

    .line 1843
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

    .line 1847
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v16

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v78

    goto/16 :goto_1

    .line 1849
    :goto_2
    invoke-virtual {v1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v2, p0

    .line 1851
    :try_start_2
    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->loadTextFile(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 1852
    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v1, :cond_49

    .line 1864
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

    .line 1860
    :goto_3
    :try_start_4
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v1, :cond_4a

    .line 1864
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

    .line 1868
    :catch_4
    :cond_4b
    throw v0
.end method
