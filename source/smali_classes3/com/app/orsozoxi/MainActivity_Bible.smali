.class public Lcom/app/orsozoxi/MainActivity_Bible;
.super Lcom/app/orsozoxi/BaseActivity;
.source "MainActivity_Bible.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;
    }
.end annotation


# static fields
.field private static final SWIPE_MAX_OFF_PATH:I = 0xfa

.field private static final SWIPE_MIN_DISTANCE:I = 0xfa

.field private static final SWIPE_THRESHOLD_VELOCITY:I = 0x1f4


# instance fields
.field private final CONTEXT_MENU_ID:I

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

.field arabibleglaves:[Ljava/lang/String;

.field asksSpin:Landroid/widget/Spinner;

.field private ayat:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/Ayat;",
            ">;"
        }
    .end annotation
.end field

.field backPressed:Z

.field bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

.field private bookIndex:I

.field private bookName:Ljava/lang/String;

.field bookPath:Ljava/lang/String;

.field bookPathChapters:I

.field private bookmarkAdapterNew:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

.field private bookmarkAdapterOld:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

.field bookmarked:Z

.field books:[Ljava/lang/String;

.field private cd:Lcom/app/orsozoxi/Others/ConnectionDetector;

.field private chapterIndex:I

.field chaptersnumbers:I

.field private content:Landroid/view/View;

.field counterr:I

.field private ctx:Landroid/content/Context;

.field current:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field currentayah:I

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

.field private downloadPath:Ljava/lang/String;

.field private faceltr:Landroid/graphics/Typeface;

.field fileWithinMyDirHTML:Ljava/io/File;

.field private first:I

.field private firsttime:I

.field private gestureDetector2:Landroid/view/GestureDetector;

.field info:Landroid/widget/AdapterView$AdapterContextMenuInfo;

.field introSpin:Landroid/widget/Spinner;

.field isOld:Z

.field isShareFace:Z

.field private isShawahed:Z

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

.field private listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

.field private loadingDialog:Landroid/app/ProgressDialog;

.field private mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

.field private mHomeFloatingActionMenu2:Lcom/github/clans/fab/FloatingActionMenu;

.field private mHwAudioConfigManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioConfigManager;

.field private mHwAudioPlayerManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;

.field private mHwAudioQueueManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioQueueManager;

.field private mProgressDialog:Landroid/app/ProgressDialog;

.field private mediaPlayer:Landroid/media/MediaPlayer;

.field private menuDateView:Lcom/app/orsozoxi/Views/MenuDateView;

.field private mp:Landroid/media/MediaPlayer;

.field numOfChapters:I

.field playmusic:Landroid/widget/Button;

.field pos:I

.field private safr:Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

.field private selectedBookIDSH:I

.field private shawahedCheckBox:Landroid/widget/CheckBox;

.field slide_me:Lcom/navdrawer/SimpleSideDrawer;

.field private sp1:Z

.field private sp2:Z

.field private specialSafrs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;",
            ">;"
        }
    .end annotation
.end field

.field spinner:Landroid/widget/Spinner;

.field spinner2:Landroid/widget/Spinner;

.field t:Landroid/widget/TextView;

.field private tafserBookId:I

.field we:Landroid/webkit/WebView;

.field xmlString:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 125
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 136
    iput v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->first:I

    .line 138
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->sp1:Z

    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->sp2:Z

    .line 157
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarked:Z

    .line 158
    iput v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->firsttime:I

    .line 159
    iput v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->pos:I

    const/4 v1, 0x1

    .line 162
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->CONTEXT_MENU_ID:I

    const/4 v2, -0x1

    .line 165
    iput v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->currentayah:I

    .line 174
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    .line 183
    iput v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookIndex:I

    .line 184
    iput v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->chapterIndex:I

    .line 189
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->selectedBookIDSH:I

    .line 190
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->isShawahed:Z

    .line 899
    new-instance v2, Lcom/app/orsozoxi/MainActivity_Bible$5;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivity_Bible$5;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;)V

    iput-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->itemLongClickHandler:Landroid/widget/AdapterView$OnItemLongClickListener;

    .line 2106
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->numOfChapters:I

    .line 2182
    const-string v1, "https://www.orsozoxi.net/app_update/bible_tafsir/"

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->downloadPath:Ljava/lang/String;

    .line 2390
    const-string v1, ""

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookPath:Ljava/lang/String;

    .line 2391
    iput v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookPathChapters:I

    .line 2874
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->isShareFace:Z

    .line 2877
    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->xmlString:Ljava/lang/String;

    .line 3609
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->backPressed:Z

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/github/clans/fab/FloatingActionMenu;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/github/clans/fab/FloatingActionMenu;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu2:Lcom/github/clans/fab/FloatingActionMenu;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->safr:Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/app/orsozoxi/MainActivity_Bible;)Z
    .locals 0

    .line 125
    iget-boolean p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->isShawahed:Z

    return p0
.end method

.method static synthetic access$1102(Lcom/app/orsozoxi/MainActivity_Bible;Z)Z
    .locals 0

    .line 125
    iput-boolean p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->isShawahed:Z

    return p1
.end method

.method static synthetic access$1200(Lcom/app/orsozoxi/MainActivity_Bible;)I
    .locals 0

    .line 125
    iget p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->chapterIndex:I

    return p0
.end method

.method static synthetic access$1202(Lcom/app/orsozoxi/MainActivity_Bible;I)I
    .locals 0

    .line 125
    iput p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->chapterIndex:I

    return p1
.end method

.method static synthetic access$1300(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/widget/CheckBox;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->shawahedCheckBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/app/orsozoxi/MainActivity_Bible;)I
    .locals 0

    .line 125
    iget p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookIndex:I

    return p0
.end method

.method static synthetic access$1402(Lcom/app/orsozoxi/MainActivity_Bible;I)I
    .locals 0

    .line 125
    iput p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookIndex:I

    return p1
.end method

.method static synthetic access$1502(Lcom/app/orsozoxi/MainActivity_Bible;I)I
    .locals 0

    .line 125
    iput p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->selectedBookIDSH:I

    return p1
.end method

.method static synthetic access$1600(Lcom/app/orsozoxi/MainActivity_Bible;)V
    .locals 0

    .line 125
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->init()V

    return-void
.end method

.method static synthetic access$1700(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/media/MediaPlayer;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/app/orsozoxi/MainActivity_Bible;)Ljava/util/ArrayList;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$1802(Lcom/app/orsozoxi/MainActivity_Bible;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    return-object p1
.end method

.method static synthetic access$1900(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/widget/AdapterView$OnItemLongClickListener;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->itemLongClickHandler:Landroid/widget/AdapterView$OnItemLongClickListener;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/app/orsozoxi/MainActivity_Bible;)Z
    .locals 0

    .line 125
    iget-boolean p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->sp1:Z

    return p0
.end method

.method static synthetic access$2002(Lcom/app/orsozoxi/MainActivity_Bible;Z)Z
    .locals 0

    .line 125
    iput-boolean p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->sp1:Z

    return p1
.end method

.method static synthetic access$2100(Lcom/app/orsozoxi/MainActivity_Bible;)Z
    .locals 0

    .line 125
    iget-boolean p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->sp2:Z

    return p0
.end method

.method static synthetic access$2102(Lcom/app/orsozoxi/MainActivity_Bible;Z)Z
    .locals 0

    .line 125
    iput-boolean p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->sp2:Z

    return p1
.end method

.method static synthetic access$2202(Lcom/app/orsozoxi/MainActivity_Bible;Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;)Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHwAudioPlayerManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;

    return-object p1
.end method

.method static synthetic access$2300(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/huawei/hms/audiokit/player/manager/HwAudioConfigManager;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHwAudioConfigManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioConfigManager;

    return-object p0
.end method

.method static synthetic access$2302(Lcom/app/orsozoxi/MainActivity_Bible;Lcom/huawei/hms/audiokit/player/manager/HwAudioConfigManager;)Lcom/huawei/hms/audiokit/player/manager/HwAudioConfigManager;
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHwAudioConfigManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioConfigManager;

    return-object p1
.end method

.method static synthetic access$2402(Lcom/app/orsozoxi/MainActivity_Bible;Lcom/huawei/hms/audiokit/player/manager/HwAudioQueueManager;)Lcom/huawei/hms/audiokit/player/manager/HwAudioQueueManager;
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHwAudioQueueManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioQueueManager;

    return-object p1
.end method

.method static synthetic access$2500(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/app/ProgressDialog;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mProgressDialog:Landroid/app/ProgressDialog;

    return-object p0
.end method

.method static synthetic access$2502(Lcom/app/orsozoxi/MainActivity_Bible;Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mProgressDialog:Landroid/app/ProgressDialog;

    return-object p1
.end method

.method static synthetic access$2600(Lcom/app/orsozoxi/MainActivity_Bible;)V
    .locals 0

    .line 125
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->downloadHTMLFileAsync()V

    return-void
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/media/MediaPlayer;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mp:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$302(Lcom/app/orsozoxi/MainActivity_Bible;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mp:Landroid/media/MediaPlayer;

    return-object p1
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/MainActivity_Bible;)V
    .locals 0

    .line 125
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->initFloating()V

    return-void
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterNew:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    return-object p0
.end method

.method static synthetic access$502(Lcom/app/orsozoxi/MainActivity_Bible;Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;)Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterNew:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    return-object p1
.end method

.method static synthetic access$600(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/content/Context;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$700(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterOld:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

    return-object p0
.end method

.method static synthetic access$702(Lcom/app/orsozoxi/MainActivity_Bible;Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;)Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterOld:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

    return-object p1
.end method

.method static synthetic access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    return-object p0
.end method

.method static synthetic access$802(Lcom/app/orsozoxi/MainActivity_Bible;Lcom/app/orsozoxi/Views/NonScrollListView;)Lcom/app/orsozoxi/Views/NonScrollListView;
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    return-object p1
.end method

.method static synthetic access$902(Lcom/app/orsozoxi/MainActivity_Bible;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    return-object p1
.end method

.method private copyAll()V
    .locals 5

    .line 927
    const-string v0, ""

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->legendList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 929
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->legendList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 931
    :cond_0
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 932
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    iget v4, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookIndex:I

    aget-object v0, v0, v4

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v0, 0x7f120097

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 935
    const-string v1, "clipboard"

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_Bible;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/text/ClipboardManager;

    .line 936
    invoke-virtual {v1, v0}, Landroid/text/ClipboardManager;->setText(Ljava/lang/CharSequence;)V

    .line 938
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f1200e5

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private downloadHTMLFileAsync()V
    .locals 2

    .line 2188
    new-instance v0, Lcom/app/orsozoxi/MainActivity_Bible$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_Bible$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 2265
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 2266
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_Bible$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_Bible$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;)V

    .line 2267
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private englishBible()V
    .locals 9

    .line 3821
    const-string v0, "+++"

    iget-boolean v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    const/16 v3, 0x2d

    if-eq v1, v3, :cond_0

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 3822
    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    const/16 v3, 0x2c

    if-eq v1, v3, :cond_0

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 3823
    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    const/16 v3, 0x10

    if-eq v1, v3, :cond_0

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 3824
    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    const/16 v3, 0x11

    if-eq v1, v3, :cond_0

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 3825
    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    const/16 v3, 0x18

    if-eq v1, v3, :cond_0

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 3826
    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    const/16 v3, 0x19

    if-eq v1, v3, :cond_0

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 3827
    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    const/16 v3, 0x1d

    if-ne v1, v3, :cond_1

    .line 3829
    :cond_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f12004a

    .line 3828
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    .line 3831
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 3834
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3835
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3838
    :try_start_0
    iget-boolean v3, p0, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, ".xml"

    const-string v5, "bible/"

    if-eqz v3, :cond_2

    .line 3839
    :try_start_1
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    .line 3841
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 3844
    invoke-virtual {v5}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v5

    .line 3843
    invoke-virtual {p0, v5}, Lcom/app/orsozoxi/MainActivity_Bible;->chooseEngBibleCahp(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3842
    invoke-virtual {v7, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v6, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    goto :goto_0

    .line 3848
    :cond_2
    const-string v3, "orso"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 3852
    invoke-virtual {v7}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v7

    add-int/lit8 v7, v7, 0x2e

    .line 3851
    invoke-virtual {p0, v7}, Lcom/app/orsozoxi/MainActivity_Bible;->chooseEngBibleCahp(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 3848
    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3854
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    .line 3856
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 3859
    invoke-virtual {v5}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v5

    add-int/lit8 v5, v5, 0x2e

    .line 3858
    invoke-virtual {p0, v5}, Lcom/app/orsozoxi/MainActivity_Bible;->chooseEngBibleCahp(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3857
    invoke-virtual {v7, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v6, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 3867
    :goto_0
    const-string v4, ""

    :goto_1
    move-object v5, v4

    .line 3868
    :goto_2
    :try_start_2
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_5

    .line 3870
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    .line 3871
    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_4

    const-string v7, "++"

    .line 3872
    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_3

    .line 3876
    :cond_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\n"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    .line 3873
    :cond_4
    :goto_3
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 3880
    :cond_5
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 3885
    :catch_0
    new-instance v0, Landroid/content/Intent;

    const-class v3, Lcom/app/orsozoxi/TafserActivity;

    invoke-direct {v0, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 3888
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 3890
    invoke-virtual {v3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v3

    .line 3889
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 3888
    const-string/jumbo v3, "tafser"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3891
    const-string/jumbo v1, "tafserList"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 3893
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    add-int/2addr v1, v2

    .line 3894
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getEngBibleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " chapter "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "title"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3896
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private getEngBibleName()Ljava/lang/String;
    .locals 4

    .line 1607
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    add-int/lit8 v1, v0, 0x1

    .line 1608
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    .line 1610
    iget-boolean v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    const/16 v3, 0x2f

    if-nez v2, :cond_0

    add-int/lit8 v1, v0, 0x2f

    :cond_0
    const/4 v0, 0x1

    if-ne v1, v0, :cond_1

    .line 1621
    const-string v0, "Genesis"

    return-object v0

    :cond_1
    const/4 v0, 0x2

    if-ne v1, v0, :cond_2

    .line 1623
    const-string v0, "Eexodus"

    return-object v0

    :cond_2
    const/4 v0, 0x3

    if-ne v1, v0, :cond_3

    .line 1625
    const-string v0, "Leviticus"

    return-object v0

    :cond_3
    const/4 v0, 0x4

    if-ne v1, v0, :cond_4

    .line 1627
    const-string v0, "Numbers"

    return-object v0

    :cond_4
    const/4 v0, 0x5

    if-ne v1, v0, :cond_5

    .line 1629
    const-string v0, "Deuteronomy"

    return-object v0

    :cond_5
    const/4 v0, 0x6

    if-ne v1, v0, :cond_6

    .line 1631
    const-string v0, "Joshua"

    return-object v0

    :cond_6
    const/4 v0, 0x7

    if-ne v1, v0, :cond_7

    .line 1633
    const-string v0, "Judges"

    return-object v0

    :cond_7
    const/16 v0, 0x8

    if-ne v1, v0, :cond_8

    .line 1635
    const-string v0, "Ruth"

    return-object v0

    :cond_8
    const/16 v0, 0x9

    if-ne v1, v0, :cond_9

    .line 1637
    const-string v0, "Samuel1"

    return-object v0

    :cond_9
    const/16 v0, 0xa

    if-ne v1, v0, :cond_a

    .line 1639
    const-string v0, "Samuel2"

    return-object v0

    :cond_a
    const/16 v0, 0xb

    if-ne v1, v0, :cond_b

    .line 1641
    const-string v0, "Kings1"

    return-object v0

    :cond_b
    const/16 v0, 0xc

    if-ne v1, v0, :cond_c

    .line 1643
    const-string v0, "Kings2"

    return-object v0

    :cond_c
    const/16 v0, 0xd

    if-ne v1, v0, :cond_d

    .line 1645
    const-string v0, "Chronicles1"

    return-object v0

    :cond_d
    const/16 v0, 0xe

    if-ne v1, v0, :cond_e

    .line 1647
    const-string v0, "Chronicles2"

    return-object v0

    :cond_e
    const/16 v0, 0xf

    if-ne v1, v0, :cond_f

    .line 1649
    const-string v0, "Ezra"

    return-object v0

    :cond_f
    const/16 v0, 0x10

    if-ne v1, v0, :cond_10

    .line 1651
    const-string v0, "Nehemiah"

    return-object v0

    :cond_10
    const/16 v0, 0x13

    if-ne v1, v0, :cond_11

    .line 1653
    const-string v0, "Esther"

    return-object v0

    :cond_11
    const/16 v0, 0x14

    if-ne v1, v0, :cond_12

    .line 1655
    const-string v0, "Job"

    return-object v0

    :cond_12
    const/16 v0, 0x15

    if-ne v1, v0, :cond_13

    .line 1657
    const-string v0, "Psalms"

    return-object v0

    :cond_13
    const/16 v0, 0x16

    if-ne v1, v0, :cond_14

    .line 1659
    const-string v0, "Proverbs"

    return-object v0

    :cond_14
    const/16 v0, 0x17

    if-ne v1, v0, :cond_15

    .line 1661
    const-string v0, "Ecclesiastes"

    return-object v0

    :cond_15
    const/16 v0, 0x18

    if-ne v1, v0, :cond_16

    .line 1663
    const-string v0, "Song of songs"

    return-object v0

    :cond_16
    const/16 v0, 0x1b

    if-ne v1, v0, :cond_17

    .line 1665
    const-string v0, "Isaiah"

    return-object v0

    :cond_17
    const/16 v0, 0x1c

    if-ne v1, v0, :cond_18

    .line 1667
    const-string v0, "Jeremiah"

    return-object v0

    :cond_18
    const/16 v0, 0x1d

    if-ne v1, v0, :cond_19

    .line 1669
    const-string v0, "Lamentations"

    return-object v0

    :cond_19
    const/16 v0, 0x21

    if-ne v1, v0, :cond_1a

    .line 1671
    const-string v0, "Hosea"

    return-object v0

    :cond_1a
    const/16 v0, 0x20

    if-ne v1, v0, :cond_1b

    .line 1673
    const-string v0, "Daniel"

    return-object v0

    :cond_1b
    const/16 v0, 0x1f

    if-ne v1, v0, :cond_1c

    .line 1677
    const-string v0, "Ezekiel"

    return-object v0

    :cond_1c
    const/16 v0, 0x22

    if-ne v1, v0, :cond_1d

    .line 1679
    const-string v0, "Joel"

    return-object v0

    :cond_1d
    const/16 v0, 0x23

    if-ne v1, v0, :cond_1e

    .line 1681
    const-string v0, "Amos"

    return-object v0

    :cond_1e
    const/16 v0, 0x24

    if-ne v1, v0, :cond_1f

    .line 1683
    const-string v0, "Obadiah"

    return-object v0

    :cond_1f
    const/16 v0, 0x25

    if-ne v1, v0, :cond_20

    .line 1685
    const-string v0, "Jonah"

    return-object v0

    :cond_20
    const/16 v0, 0x26

    if-ne v1, v0, :cond_21

    .line 1687
    const-string v0, "Micah"

    return-object v0

    :cond_21
    const/16 v0, 0x27

    if-ne v1, v0, :cond_22

    .line 1689
    const-string v0, "Nahum"

    return-object v0

    :cond_22
    const/16 v0, 0x28

    if-ne v1, v0, :cond_23

    .line 1691
    const-string v0, "Habakkuk"

    return-object v0

    :cond_23
    const/16 v0, 0x29

    if-ne v1, v0, :cond_24

    .line 1693
    const-string v0, "Zephaniah"

    return-object v0

    :cond_24
    const/16 v0, 0x2a

    if-ne v1, v0, :cond_25

    .line 1695
    const-string v0, "Haggai"

    return-object v0

    :cond_25
    const/16 v0, 0x2b

    if-ne v1, v0, :cond_26

    .line 1697
    const-string v0, "Zechariah"

    return-object v0

    :cond_26
    const/16 v0, 0x2c

    if-ne v1, v0, :cond_27

    .line 1699
    const-string v0, "Malachi"

    return-object v0

    :cond_27
    if-ne v1, v3, :cond_28

    .line 1701
    const-string v0, "Matthew"

    return-object v0

    :cond_28
    const/16 v0, 0x30

    if-ne v1, v0, :cond_29

    .line 1703
    const-string v0, "Mark"

    return-object v0

    :cond_29
    const/16 v0, 0x31

    if-ne v1, v0, :cond_2a

    .line 1705
    const-string v0, "Luke"

    return-object v0

    :cond_2a
    const/16 v0, 0x32

    if-ne v1, v0, :cond_2b

    .line 1707
    const-string v0, "John"

    return-object v0

    :cond_2b
    const/16 v0, 0x33

    if-ne v1, v0, :cond_2c

    .line 1709
    const-string v0, "Acts"

    return-object v0

    :cond_2c
    const/16 v0, 0x34

    if-ne v1, v0, :cond_2d

    .line 1711
    const-string v0, "Romans"

    return-object v0

    :cond_2d
    const/16 v0, 0x35

    if-ne v1, v0, :cond_2e

    .line 1713
    const-string v0, "Corinthians1"

    return-object v0

    :cond_2e
    const/16 v0, 0x36

    if-ne v1, v0, :cond_2f

    .line 1715
    const-string v0, "Corinthians2"

    return-object v0

    :cond_2f
    const/16 v0, 0x37

    if-ne v1, v0, :cond_30

    .line 1717
    const-string v0, "Galatians"

    return-object v0

    :cond_30
    const/16 v0, 0x38

    if-ne v1, v0, :cond_31

    .line 1719
    const-string v0, "Ephesians"

    return-object v0

    :cond_31
    const/16 v0, 0x39

    if-ne v1, v0, :cond_32

    .line 1721
    const-string v0, "Philippians"

    return-object v0

    :cond_32
    const/16 v0, 0x3a

    if-ne v1, v0, :cond_33

    .line 1723
    const-string v0, "Colossians"

    return-object v0

    :cond_33
    const/16 v0, 0x3b

    if-ne v1, v0, :cond_34

    .line 1725
    const-string v0, "Thessalonians1"

    return-object v0

    :cond_34
    const/16 v0, 0x3c

    if-ne v1, v0, :cond_35

    .line 1727
    const-string v0, "Thessalonians2"

    return-object v0

    :cond_35
    const/16 v0, 0x3d

    if-ne v1, v0, :cond_36

    .line 1729
    const-string v0, "Timothy1"

    return-object v0

    :cond_36
    const/16 v0, 0x3e

    if-ne v1, v0, :cond_37

    .line 1731
    const-string v0, "Timothy2"

    return-object v0

    :cond_37
    const/16 v0, 0x3f

    if-ne v1, v0, :cond_38

    .line 1733
    const-string v0, "Titus"

    return-object v0

    :cond_38
    const/16 v0, 0x40

    if-ne v1, v0, :cond_39

    .line 1735
    const-string v0, "Philemon"

    return-object v0

    :cond_39
    const/16 v0, 0x41

    if-ne v1, v0, :cond_3a

    .line 1737
    const-string v0, "Hebrews"

    return-object v0

    :cond_3a
    const/16 v0, 0x42

    if-ne v1, v0, :cond_3b

    .line 1739
    const-string v0, "James"

    return-object v0

    :cond_3b
    const/16 v0, 0x43

    if-ne v1, v0, :cond_3c

    .line 1741
    const-string v0, "Peter1"

    return-object v0

    :cond_3c
    const/16 v0, 0x44

    if-ne v1, v0, :cond_3d

    .line 1743
    const-string v0, "Peter2"

    return-object v0

    :cond_3d
    const/16 v0, 0x45

    if-ne v1, v0, :cond_3e

    .line 1745
    const-string v0, "John1"

    return-object v0

    :cond_3e
    const/16 v0, 0x46

    if-ne v1, v0, :cond_3f

    .line 1747
    const-string v0, "John2"

    return-object v0

    :cond_3f
    const/16 v0, 0x47

    if-ne v1, v0, :cond_40

    .line 1749
    const-string v0, "John3"

    return-object v0

    :cond_40
    const/16 v0, 0x48

    if-ne v1, v0, :cond_41

    .line 1751
    const-string v0, "Jude"

    return-object v0

    :cond_41
    const/16 v0, 0x49

    if-ne v1, v0, :cond_42

    .line 1753
    const-string v0, "Revelation"

    return-object v0

    .line 1755
    :cond_42
    const-string v0, ""

    return-object v0
.end method

.method private getLink()V
    .locals 8

    .line 1759
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    add-int/lit8 v1, v0, 0x1

    .line 1760
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    .line 1762
    iget-boolean v4, p0, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    const/16 v5, 0x2f

    if-nez v4, :cond_0

    add-int/lit8 v1, v0, 0x2f

    :cond_0
    const/16 v0, 0xa

    if-ge v2, v0, :cond_1

    .line 1766
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "0"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 1770
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, ""

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    const/4 v4, 0x3

    .line 1773
    const-string v6, ".mp3"

    if-ne v1, v3, :cond_2

    .line 1774
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/01_genesis/genesis"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_2
    const/4 v7, 0x2

    if-ne v1, v7, :cond_3

    .line 1776
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/02_exodus/exodus"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_3
    if-ne v1, v4, :cond_4

    .line 1778
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/03_leviticus/leviticus"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_4
    const/4 v7, 0x4

    if-ne v1, v7, :cond_5

    .line 1780
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/04_numbers/numbers"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_5
    const/4 v7, 0x5

    if-ne v1, v7, :cond_6

    .line 1782
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/05_deuteronomy/deuteronomy"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_6
    const/4 v7, 0x6

    if-ne v1, v7, :cond_7

    .line 1784
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/06_joshua/joshua"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_7
    const/4 v7, 0x7

    if-ne v1, v7, :cond_8

    .line 1786
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/07_judges/judges"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_8
    const/16 v7, 0x8

    if-ne v1, v7, :cond_9

    .line 1788
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/08_ruth/ruth"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_9
    const/16 v7, 0x9

    if-ne v1, v7, :cond_a

    .line 1790
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/09_samuel1/1samuel"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_a
    if-ne v1, v0, :cond_b

    .line 1792
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/10_samuel2/2samuel"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_b
    const/16 v0, 0xb

    if-ne v1, v0, :cond_c

    .line 1794
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/11_kings1/1kings"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_c
    const/16 v0, 0xc

    if-ne v1, v0, :cond_d

    .line 1796
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/12_kings2/2kings"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_d
    const/16 v0, 0xd

    if-ne v1, v0, :cond_e

    .line 1798
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/13_chronicles1/1chronicles"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_e
    const/16 v0, 0xe

    if-ne v1, v0, :cond_f

    .line 1800
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/14_chronicles2/2chronicles"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_f
    const/16 v0, 0xf

    if-ne v1, v0, :cond_10

    .line 1802
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/15_ezra/ezra"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_10
    const/16 v0, 0x10

    if-ne v1, v0, :cond_11

    .line 1804
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/16_nehemiah/nehemiah"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_11
    const/16 v0, 0x13

    if-ne v1, v0, :cond_12

    .line 1806
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/19_esther/esther"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_12
    const/16 v0, 0x14

    if-ne v1, v0, :cond_13

    .line 1808
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/20_job/job"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_13
    const/16 v0, 0x15

    if-ne v1, v0, :cond_14

    .line 1810
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/21_psalms/psalms"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_14
    const/16 v0, 0x16

    if-ne v1, v0, :cond_15

    .line 1812
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/22_proverbs/proverbs"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_15
    const/16 v0, 0x17

    if-ne v1, v0, :cond_16

    .line 1814
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/23_ecclesiastes/ecclesiastes"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_16
    const/16 v0, 0x18

    if-ne v1, v0, :cond_17

    .line 1816
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/24_song_of_songs/song_of_songs"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_17
    const/16 v0, 0x1b

    if-ne v1, v0, :cond_18

    .line 1818
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/27_isaiah/isaiah"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_18
    const/16 v0, 0x1c

    if-ne v1, v0, :cond_19

    .line 1820
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/28_jeremiah/jeremiah"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_19
    const/16 v0, 0x1d

    if-ne v1, v0, :cond_1a

    .line 1822
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/29_lamentations/lamentations"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_1a
    const/16 v0, 0x1f

    if-ne v1, v0, :cond_1b

    .line 1824
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/31_ezekiel/ezekiel"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_1b
    const/16 v0, 0x20

    if-ne v1, v0, :cond_1c

    .line 1826
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/32_daniel/daniel"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_1c
    const/16 v0, 0x21

    if-ne v1, v0, :cond_1d

    .line 1829
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/33_hosea/hosea"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_1d
    const/16 v0, 0x22

    if-ne v1, v0, :cond_1e

    .line 1832
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/34_joel/joel"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_1e
    const/16 v0, 0x23

    if-ne v1, v0, :cond_1f

    .line 1834
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/35_amos/amos"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_1f
    const/16 v0, 0x24

    if-ne v1, v0, :cond_20

    .line 1836
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/36_obadiah/obadiah"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_20
    const/16 v0, 0x25

    if-ne v1, v0, :cond_21

    .line 1838
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/37_jonah/jonah"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_21
    const/16 v0, 0x26

    if-ne v1, v0, :cond_22

    .line 1840
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/38_micah/micah"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_22
    const/16 v0, 0x27

    if-ne v1, v0, :cond_23

    .line 1842
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/39_nahum/nahum"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_23
    const/16 v0, 0x28

    if-ne v1, v0, :cond_24

    .line 1844
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/40_habakkuk/habakkuk"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_24
    const/16 v0, 0x29

    if-ne v1, v0, :cond_25

    .line 1846
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/41_zephaniah/zephaniah"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_25
    const/16 v0, 0x2a

    if-ne v1, v0, :cond_26

    .line 1848
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/42_haggai/haggai"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_26
    const/16 v0, 0x2b

    if-ne v1, v0, :cond_27

    .line 1850
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/43_zechariah/zechariah"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_27
    const/16 v0, 0x2c

    if-ne v1, v0, :cond_28

    .line 1852
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/44_malachi/malachi"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_28
    if-ne v1, v5, :cond_29

    .line 1854
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/47_matthew/matthew"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_29
    const/16 v0, 0x30

    if-ne v1, v0, :cond_2a

    .line 1856
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/48_mark/mark"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_2a
    const/16 v0, 0x31

    if-ne v1, v0, :cond_2b

    .line 1858
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/49_luke/luke"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_2b
    const/16 v0, 0x32

    if-ne v1, v0, :cond_2c

    .line 1860
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/50_john/john"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_2c
    const/16 v0, 0x33

    if-ne v1, v0, :cond_2d

    .line 1862
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/51_acts/acts"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_2d
    const/16 v0, 0x34

    if-ne v1, v0, :cond_2e

    .line 1864
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/52_romans/romans"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_2e
    const/16 v0, 0x35

    if-ne v1, v0, :cond_2f

    .line 1866
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/53_corinthians1/1corinthians"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_2f
    const/16 v0, 0x36

    if-ne v1, v0, :cond_30

    .line 1868
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/54_corinthians2/2corinthians"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_30
    const/16 v0, 0x37

    if-ne v1, v0, :cond_31

    .line 1870
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/55_galatians/galatians"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_31
    const/16 v0, 0x38

    if-ne v1, v0, :cond_32

    .line 1872
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/56_ephesians/ephesians"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_32
    const/16 v0, 0x39

    if-ne v1, v0, :cond_33

    .line 1874
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/57_philippians/philippians"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_33
    const/16 v0, 0x3a

    if-ne v1, v0, :cond_34

    .line 1876
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/58_colossians/colossians"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_34
    const/16 v0, 0x3b

    if-ne v1, v0, :cond_35

    .line 1878
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/59_thessalonians1/1thessalonians"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_35
    const/16 v0, 0x3c

    if-ne v1, v0, :cond_36

    .line 1880
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/60_thessalonians2/2thessalonians"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_36
    const/16 v0, 0x3d

    if-ne v1, v0, :cond_37

    .line 1882
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/61_timothy1/1timothy"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_37
    const/16 v0, 0x3e

    if-ne v1, v0, :cond_38

    .line 1884
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/62_timothy2/2timothy"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_38
    const/16 v0, 0x3f

    if-ne v1, v0, :cond_39

    .line 1886
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/63_titus/titus"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_39
    const/16 v0, 0x40

    if-ne v1, v0, :cond_3a

    .line 1888
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/64_philemon/philemon"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_3a
    const/16 v0, 0x41

    if-ne v1, v0, :cond_3b

    .line 1890
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/65_hebrews/hebrews"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_3b
    const/16 v0, 0x42

    if-ne v1, v0, :cond_3c

    .line 1892
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/66_james/james"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_3c
    const/16 v0, 0x43

    if-ne v1, v0, :cond_3d

    .line 1894
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/67_peter1/1peter"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_3d
    const/16 v0, 0x44

    if-ne v1, v0, :cond_3e

    .line 1896
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/68_peter2/2peter"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_3e
    const/16 v0, 0x45

    if-ne v1, v0, :cond_3f

    .line 1898
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/69_john1/1john"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3f
    const/16 v0, 0x46

    if-ne v1, v0, :cond_40

    .line 1900
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/70_john2/2john"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_40
    const/16 v0, 0x47

    if-ne v1, v0, :cond_41

    .line 1902
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/71_john3/3john"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_41
    const/16 v0, 0x48

    if-ne v1, v0, :cond_42

    .line 1904
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/72_jude/jude"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_42
    const/16 v0, 0x49

    if-ne v1, v0, :cond_43

    .line 1906
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://www.orsozoxi.net/bible_voice/73_revelation/revelation"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 1905
    :cond_43
    const-string v0, "https://www.orsozoxi.net/bible_voice/"

    :goto_1
    const/16 v2, 0x11

    if-eq v1, v2, :cond_4c

    const/16 v2, 0x12

    if-eq v1, v2, :cond_4c

    const/16 v2, 0x19

    if-eq v1, v2, :cond_4c

    const/16 v2, 0x1a

    if-eq v1, v2, :cond_4c

    const/16 v2, 0x1e

    if-eq v1, v2, :cond_4c

    const/16 v2, 0x2d

    if-eq v1, v2, :cond_4c

    const/16 v2, 0x2e

    if-ne v1, v2, :cond_44

    goto/16 :goto_3

    .line 1916
    :cond_44
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->checkinternet()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4b

    .line 1917
    const-string v1, "orso"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1919
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mp:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_45

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_45

    .line 1920
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->stop()V

    .line 1921
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->reset()V

    .line 1922
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->playmusic:Landroid/widget/Button;

    const v5, 0x7f0800ad

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 1925
    :cond_45
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->isPlay_Store()Z

    move-result v1

    const v5, 0x7f0800b0

    const v6, 0x7f0800ac

    const v7, 0x7f0900c5

    if-eqz v1, :cond_48

    .line 1927
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    const v3, 0x7f09037d

    if-eqz v1, :cond_47

    .line 1928
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_46

    .line 1929
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 1930
    invoke-virtual {p0, v7}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/View;->setBackgroundResource(I)V

    return-void

    .line 1933
    :cond_46
    invoke-virtual {p0, v7}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/view/View;->setBackgroundResource(I)V

    .line 1935
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1936
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 1938
    :try_start_0
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 1940
    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 1941
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 1942
    invoke-virtual {v0, v4}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 1945
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 1946
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/app/orsozoxi/MainActivity_Bible$6;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_Bible$6;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 1967
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_2

    :catch_1
    move-exception v0

    .line 1964
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto/16 :goto_2

    :catch_2
    move-exception v0

    .line 1961
    invoke-virtual {v0}, Ljava/lang/SecurityException;->printStackTrace()V

    goto/16 :goto_2

    :catch_3
    move-exception v0

    .line 1958
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto/16 :goto_2

    :cond_47
    if-nez v1, :cond_4a

    .line 1971
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 1973
    :try_start_1
    invoke-virtual {p0, v7}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/view/View;->setBackgroundResource(I)V

    .line 1975
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1976
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 1977
    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 1978
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, v4}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 1981
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 1982
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/app/orsozoxi/MainActivity_Bible$7;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_Bible$7;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_7
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_6
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4

    return-void

    :catch_4
    move-exception v0

    .line 2004
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_2

    :catch_5
    move-exception v0

    .line 2001
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto/16 :goto_2

    :catch_6
    move-exception v0

    .line 1998
    invoke-virtual {v0}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_2

    :catch_7
    move-exception v0

    .line 1995
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_2

    .line 2011
    :cond_48
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->createHwAudioManager()V

    .line 2013
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHwAudioPlayerManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;

    if-eqz v1, :cond_4a

    .line 2015
    invoke-virtual {v1}, Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_49

    .line 2017
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHwAudioPlayerManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;

    invoke-virtual {v0}, Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;->stop()V

    .line 2018
    invoke-virtual {p0, v7}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/View;->setBackgroundResource(I)V

    return-void

    .line 2025
    :cond_49
    new-instance v1, Lcom/huawei/hms/api/bean/HwAudioPlayItem;

    invoke-direct {v1}, Lcom/huawei/hms/api/bean/HwAudioPlayItem;-><init>()V

    .line 2026
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v5}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 2029
    invoke-virtual {v5}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v5

    .line 2030
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2026
    invoke-virtual {v1, v4}, Lcom/huawei/hms/api/bean/HwAudioPlayItem;->setAudioTitle(Ljava/lang/String;)V

    .line 2031
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/huawei/hms/api/bean/HwAudioPlayItem;->setAudioId(Ljava/lang/String;)V

    .line 2032
    invoke-virtual {v1, v3}, Lcom/huawei/hms/api/bean/HwAudioPlayItem;->setOnline(I)V

    .line 2033
    invoke-virtual {v1, v0}, Lcom/huawei/hms/api/bean/HwAudioPlayItem;->setOnlinePath(Ljava/lang/String;)V

    .line 2034
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2035
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2037
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHwAudioPlayerManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;

    invoke-virtual {v1, v0, v2, v2}, Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;->playList(Ljava/util/List;II)V

    .line 2038
    invoke-virtual {p0, v7}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_4a
    :goto_2
    return-void

    .line 2046
    :cond_4b
    new-instance v0, Lcom/app/orsozoxi/Others/AlertDialogManager;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/AlertDialogManager;-><init>()V

    const v1, 0x7f12030a

    .line 2049
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 2047
    const-string v3, "No Internet Connection"

    invoke-virtual {v0, p0, v3, v1, v2}, Lcom/app/orsozoxi/Others/AlertDialogManager;->showAlertDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void

    .line 1910
    :cond_4c
    :goto_3
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f120049

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    .line 1912
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private init()V
    .locals 2

    const v0, 0x7f12035f

    .line 2883
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 2882
    invoke-static {p0, v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->showLoadingDialog(Landroid/app/Activity;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->loadingDialog:Landroid/app/ProgressDialog;

    .line 2884
    new-instance v0, Lcom/app/orsozoxi/MainActivity_Bible$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_Bible$$ExternalSyntheticLambda2;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 2889
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 2890
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_Bible$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_Bible$$ExternalSyntheticLambda3;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;)V

    .line 2891
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private initFloating()V
    .locals 4

    const v0, 0x7f0902a6

    .line 3572
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/clans/fab/FloatingActionMenu;

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x0

    .line 3573
    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setIconAnimated(Z)V

    .line 3574
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/github/clans/fab/FloatingActionMenu;->setClosedOnTouchOutside(Z)V

    .line 3575
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    new-instance v3, Lcom/app/orsozoxi/MainActivity_Bible$11;

    invoke-direct {v3, p0}, Lcom/app/orsozoxi/MainActivity_Bible$11;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;)V

    invoke-virtual {v0, v3}, Lcom/github/clans/fab/FloatingActionMenu;->setOnMenuButtonClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0902a7

    .line 3583
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/clans/fab/FloatingActionMenu;

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu2:Lcom/github/clans/fab/FloatingActionMenu;

    .line 3584
    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setIconAnimated(Z)V

    .line 3585
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu2:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {v0, v2}, Lcom/github/clans/fab/FloatingActionMenu;->setClosedOnTouchOutside(Z)V

    .line 3586
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu2:Lcom/github/clans/fab/FloatingActionMenu;

    new-instance v1, Lcom/app/orsozoxi/MainActivity_Bible$12;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_Bible$12;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;)V

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setOnMenuButtonClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09019d

    .line 3594
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a1

    .line 3595
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09019e

    .line 3596
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09019c

    .line 3597
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a2

    .line 3598
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a4

    .line 3599
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a8

    .line 3600
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a9

    .line 3601
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09019f

    .line 3602
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a5

    .line 3603
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a6

    .line 3604
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0900c5

    .line 3606
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private manageData()V
    .locals 3

    .line 2146
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->tafserBookId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "tag"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2149
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f12047c

    .line 2151
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f120120

    .line 2153
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12032c

    .line 2154
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/MainActivity_Bible$9;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivity_Bible$9;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f120080

    .line 2172
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/MainActivity_Bible$10;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivity_Bible$10;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2178
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private readExcelFileType(Landroid/content/Context;I)V
    .locals 26

    move-object/from16 v1, p0

    .line 2948
    const-string v0, ":"

    const-string v2, "-"

    .line 0
    const-string/jumbo v3, "shawahed/"

    .line 2948
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v3, p2

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ".xls"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    .line 2950
    new-instance v4, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v4, v3}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 2953
    new-instance v3, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {v3, v4}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 v4, 0x0

    .line 2956
    invoke-virtual {v3, v4}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object v3

    .line 2962
    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object v3

    .line 2964
    new-instance v5, Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    invoke-direct {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;-><init>()V

    iput-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->safr:Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    .line 2966
    new-instance v5, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;

    invoke-direct {v5}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;-><init>()V

    .line 2968
    new-instance v6, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;

    invoke-direct {v6}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;-><init>()V

    .line 2970
    new-instance v7, Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-direct {v7}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;-><init>()V

    .line 2972
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 2974
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 2976
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 2981
    const-string v11, ""

    move v15, v4

    move-object v14, v11

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/16 v16, -0x1

    .line 2982
    :goto_0
    :try_start_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_1b

    .line 2984
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 2985
    invoke-virtual/range {v17 .. v17}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object v17

    move/from16 v4, v16

    .line 2987
    :goto_1
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_1a

    .line 2988
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 2990
    const-string v18, "orsozoxi"

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->getBytes()[B

    move-result-object v10

    move-object/from16 v18, v3

    .line 2991
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2990
    invoke-static {v1, v10, v3}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2992
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v10

    move-object/from16 v19, v3

    if-nez v10, :cond_2

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v3, 0x0

    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 2994
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    const/4 v3, -0x1

    if-ne v13, v3, :cond_0

    .line 2998
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/app/orsozoxi/MainActivity_Bible;->returnInt(Ljava/lang/String;)I

    move-result v13

    .line 2999
    new-instance v6, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;

    invoke-direct {v6}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;-><init>()V

    .line 3001
    invoke-virtual {v6, v13}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;->setAs7a7Id(I)V

    goto/16 :goto_2

    .line 3004
    :cond_0
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/app/orsozoxi/MainActivity_Bible;->returnInt(Ljava/lang/String;)I

    move-result v3

    if-ne v13, v3, :cond_1

    goto/16 :goto_2

    .line 3013
    :cond_1
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/app/orsozoxi/MainActivity_Bible;->returnInt(Ljava/lang/String;)I

    move-result v4

    const/4 v15, 0x1

    goto/16 :goto_2

    .line 3017
    :cond_2
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v3

    const/4 v10, 0x1

    if-ne v3, v10, :cond_6

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v10, 0x0

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    const/4 v3, -0x1

    if-ne v12, v3, :cond_3

    .line 3022
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5}, Lcom/app/orsozoxi/MainActivity_Bible;->returnInt(Ljava/lang/String;)I

    move-result v5

    .line 3024
    new-instance v9, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;

    invoke-direct {v9}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;-><init>()V

    .line 3026
    invoke-virtual {v9, v13}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->setAs7a7Id(I)V

    .line 3027
    invoke-virtual {v9, v5}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->setAyahId(I)V

    .line 3029
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    move v12, v5

    move-object v5, v9

    move-object v9, v10

    goto :goto_2

    .line 3033
    :cond_3
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v10}, Lcom/app/orsozoxi/MainActivity_Bible;->returnInt(Ljava/lang/String;)I

    move-result v10

    if-ne v12, v10, :cond_4

    goto/16 :goto_a

    .line 3040
    :cond_4
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v10}, Lcom/app/orsozoxi/MainActivity_Bible;->returnInt(Ljava/lang/String;)I

    move-result v10

    .line 3042
    invoke-virtual {v5, v9}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->setShwahed(Ljava/util/ArrayList;)V

    .line 3044
    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3046
    new-instance v5, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;

    invoke-direct {v5}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;-><init>()V

    .line 3048
    invoke-virtual {v5, v13}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->setAs7a7Id(I)V

    .line 3049
    invoke-virtual {v5, v10}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->setAyahId(I)V

    .line 3052
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    if-eqz v15, :cond_5

    .line 3058
    invoke-virtual {v6, v7}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;->setAyat(Ljava/util/ArrayList;)V

    .line 3060
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 3062
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3064
    new-instance v6, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;

    invoke-direct {v6}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;-><init>()V

    .line 3066
    invoke-virtual {v6, v4}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;->setAs7a7Id(I)V

    move v13, v4

    move v12, v10

    move-object/from16 v25, v11

    const/4 v11, 0x0

    const/4 v15, 0x0

    goto/16 :goto_d

    :cond_5
    move v12, v10

    goto :goto_2

    :cond_6
    const/4 v3, -0x1

    .line 3072
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v10

    const/4 v3, 0x2

    if-ne v10, v3, :cond_7

    .line 3074
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v14, v3

    :goto_2
    move-object/from16 v25, v11

    const/4 v11, 0x0

    goto/16 :goto_d

    .line 3076
    :cond_7
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v3, 0x0

    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_18

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_18

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_18

    .line 3080
    new-instance v3, Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-direct {v3}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;-><init>()V

    .line 3081
    invoke-virtual {v3, v14}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setWord(Ljava/lang/String;)V

    .line 3082
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setFillShahed(Ljava/lang/String;)V

    .line 3086
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    move/from16 v19, v4

    const-string v4, " "

    invoke-virtual {v10, v4, v11}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v10, "("

    invoke-virtual {v4, v10, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    const-string v10, ")"

    invoke-virtual {v4, v10, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v22, v5

    const/4 v10, 0x0

    .line 3089
    :goto_3
    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    move-object/from16 v23, v6

    const-string v6, "newbible"

    if-ge v10, v5, :cond_e

    if-eqz v4, :cond_c

    const/4 v5, 0x0

    .line 3091
    :try_start_2
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_8

    goto/16 :goto_5

    :cond_8
    if-eqz v4, :cond_9

    .line 3094
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    move-object/from16 v24, v7

    iget-object v7, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v7}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lt v5, v7, :cond_a

    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial()Ljava/lang/String;

    move-result-object v5

    iget-object v7, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v7}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    move-object/from16 v25, v11

    const/4 v11, 0x0

    invoke-virtual {v4, v11, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 3096
    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSafrId()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setSafrId(I)V

    .line 3099
    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3100
    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v11, 0x0

    invoke-virtual {v4, v11, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 3101
    iget-object v7, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v7}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    :goto_4
    move-object v7, v5

    move-object v5, v4

    const/4 v4, 0x1

    goto/16 :goto_6

    :cond_9
    move-object/from16 v24, v7

    :cond_a
    move-object/from16 v25, v11

    :cond_b
    if-eqz v4, :cond_d

    .line 3106
    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial2()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_d

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    iget-object v7, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v7}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial2()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lt v5, v7, :cond_d

    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial2()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_d

    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial2()Ljava/lang/String;

    move-result-object v5

    iget-object v7, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v7}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial2()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v11, 0x0

    invoke-virtual {v4, v11, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    .line 3108
    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSafrId()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setSafrId(I)V

    .line 3111
    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3112
    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial2()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v11, 0x0

    invoke-virtual {v4, v11, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 3113
    iget-object v7, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v7}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial2()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_4

    :cond_c
    :goto_5
    move-object/from16 v24, v7

    move-object/from16 v25, v11

    :cond_d
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v6, v23

    move-object/from16 v7, v24

    move-object/from16 v11, v25

    goto/16 :goto_3

    :cond_e
    move-object/from16 v24, v7

    move-object/from16 v25, v11

    move-object v5, v4

    move-object/from16 v7, v25

    const/4 v4, 0x0

    :goto_6
    if-eqz v4, :cond_19

    .line 3122
    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3124
    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_17

    .line 3126
    invoke-virtual {v5, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 3130
    array-length v5, v4

    const/4 v10, 0x1

    if-eq v5, v10, :cond_19

    array-length v5, v4

    const/4 v6, 0x2

    if-le v5, v6, :cond_f

    goto/16 :goto_b

    .line 3136
    :cond_f
    aget-object v5, v4, v10

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    const-string/jumbo v6, "\u060c"

    const-string/jumbo v11, "\u0648"

    if-eqz v5, :cond_11

    :try_start_3
    aget-object v5, v4, v10

    invoke-virtual {v5, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_19

    aget-object v5, v4, v10

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_10

    goto/16 :goto_b

    :cond_10
    const/16 v21, 0x1

    goto :goto_7

    :cond_11
    move/from16 v21, v10

    .line 3140
    :goto_7
    aget-object v5, v4, v21

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    if-eqz v5, :cond_12

    const/4 v5, 0x0

    .line 3143
    :try_start_4
    aget-object v6, v4, v5

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAs7a7Id(I)V

    .line 3145
    aget-object v5, v4, v21

    invoke-virtual {v5, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 3147
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v11, 0x0

    .line 3148
    aget-object v10, v5, v11

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3149
    array-length v10, v5

    const/4 v11, 0x1

    if-le v10, v11, :cond_19

    .line 3150
    aget-object v10, v5, v11

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3152
    invoke-virtual {v3, v6}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAyat(Ljava/util/ArrayList;)V

    .line 3153
    invoke-virtual {v3, v11}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setStatus(I)V

    .line 3156
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v11, 0x0

    aget-object v4, v4, v11

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " :"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v5, v11

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " - "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v21, 0x1

    aget-object v4, v5, v21

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setFillShahed(Ljava/lang/String;)V

    .line 3157
    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto/16 :goto_b

    .line 3162
    :cond_12
    :try_start_5
    aget-object v5, v4, v21

    invoke-virtual {v5, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    if-eqz v5, :cond_14

    const/4 v5, 0x0

    .line 3166
    :try_start_6
    aget-object v6, v4, v5

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAs7a7Id(I)V

    .line 3168
    aget-object v4, v4, v21

    invoke-virtual {v4, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 3170
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    .line 3171
    :goto_8
    array-length v7, v4

    if-ge v6, v7, :cond_13

    .line 3173
    aget-object v7, v4, v6

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    .line 3176
    :cond_13
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAyat(Ljava/util/ArrayList;)V

    const/4 v6, 0x2

    .line 3177
    invoke-virtual {v3, v6}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setStatus(I)V

    .line 3179
    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_6
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    goto/16 :goto_b

    .line 3183
    :cond_14
    :try_start_7
    aget-object v5, v4, v21

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    if-eqz v5, :cond_16

    const/4 v11, 0x0

    .line 3186
    :try_start_8
    aget-object v5, v4, v11

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAs7a7Id(I)V

    .line 3188
    aget-object v4, v4, v21

    invoke-virtual {v4, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 3190
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    .line 3191
    :goto_9
    array-length v7, v4

    if-ge v6, v7, :cond_15

    .line 3193
    aget-object v7, v4, v6

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    .line 3196
    :cond_15
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAyat(Ljava/util/ArrayList;)V

    const/4 v6, 0x2

    .line 3197
    invoke-virtual {v3, v6}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setStatus(I)V

    .line 3199
    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_8
    .catch Ljava/lang/NumberFormatException; {:try_start_8 .. :try_end_8} :catch_0
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    goto :goto_b

    :cond_16
    const/4 v11, 0x0

    .line 3207
    :try_start_9
    aget-object v5, v4, v11
    :try_end_9
    .catch Ljava/lang/NumberFormatException; {:try_start_9 .. :try_end_9} :catch_1
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2

    :try_start_a
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAs7a7Id(I)V

    .line 3209
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/16 v21, 0x1

    .line 3210
    aget-object v4, v4, v21

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3212
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAyat(Ljava/util/ArrayList;)V
    :try_end_a
    .catch Ljava/lang/NumberFormatException; {:try_start_a .. :try_end_a} :catch_0
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2

    const/4 v11, 0x0

    .line 3213
    :try_start_b
    invoke-virtual {v3, v11}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setStatus(I)V

    .line 3215
    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_17
    const/4 v11, 0x0

    .line 3227
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAs7a7Id(I)V

    const/4 v4, 0x3

    .line 3229
    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setStatus(I)V
    :try_end_b
    .catch Ljava/lang/NumberFormatException; {:try_start_b .. :try_end_b} :catch_1
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_2

    goto :goto_c

    :cond_18
    :goto_a
    move/from16 v19, v4

    move-object/from16 v22, v5

    move-object/from16 v23, v6

    move-object/from16 v24, v7

    move-object/from16 v25, v11

    :catch_0
    :cond_19
    :goto_b
    const/4 v11, 0x0

    :catch_1
    :goto_c
    move/from16 v4, v19

    move-object/from16 v5, v22

    move-object/from16 v6, v23

    move-object/from16 v7, v24

    :goto_d
    move-object/from16 v3, v18

    move-object/from16 v11, v25

    goto/16 :goto_1

    :cond_1a
    move/from16 v19, v4

    move-object/from16 v22, v5

    move-object/from16 v23, v6

    move-object/from16 v24, v7

    move/from16 v16, v19

    const/4 v4, 0x0

    goto/16 :goto_0

    .line 3239
    :cond_1b
    :try_start_c
    invoke-virtual {v5, v9}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->setShwahed(Ljava/util/ArrayList;)V

    .line 3240
    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3243
    invoke-virtual {v6, v7}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;->setAyat(Ljava/util/ArrayList;)V

    .line 3244
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3245
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3246
    new-instance v0, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;

    invoke-direct {v0}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;-><init>()V

    .line 3249
    iget-object v0, v1, Lcom/app/orsozoxi/MainActivity_Bible;->safr:Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    invoke-virtual {v0, v8}, Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;->setAs7a7at(Ljava/util/ArrayList;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2

    goto :goto_e

    :catch_2
    move-exception v0

    .line 3255
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_e
    return-void
.end method

.method private readExcelFileTypeExcelBeforeEncryption(Landroid/content/Context;I)V
    .locals 24

    move-object/from16 v1, p0

    .line 3263
    const-string v0, ":"

    const-string v2, "-"

    .line 0
    const-string/jumbo v3, "shawahed/"

    .line 3263
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v3, p2

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ".xls"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    .line 3265
    new-instance v4, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v4, v3}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 3268
    new-instance v3, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {v3, v4}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 v4, 0x0

    .line 3271
    invoke-virtual {v3, v4}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object v3

    .line 3277
    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object v3

    .line 3279
    new-instance v5, Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    invoke-direct {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;-><init>()V

    iput-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->safr:Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    .line 3281
    new-instance v5, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;

    invoke-direct {v5}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;-><init>()V

    .line 3283
    new-instance v6, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;

    invoke-direct {v6}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;-><init>()V

    .line 3285
    new-instance v7, Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-direct {v7}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;-><init>()V

    .line 3287
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 3289
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 3291
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 3296
    const-string v11, ""

    move v15, v4

    move-object v14, v11

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/16 v16, -0x1

    .line 3297
    :goto_0
    :try_start_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_18

    .line 3299
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 3300
    invoke-virtual/range {v17 .. v17}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object v17

    move/from16 v4, v16

    .line 3302
    :goto_1
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_17

    .line 3303
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 3307
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v18

    if-nez v18, :cond_2

    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v20, v3

    const/4 v3, 0x0

    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3

    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 3309
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    const/4 v3, -0x1

    if-ne v13, v3, :cond_0

    .line 3313
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/app/orsozoxi/MainActivity_Bible;->returnInt(Ljava/lang/String;)I

    move-result v13

    .line 3314
    new-instance v6, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;

    invoke-direct {v6}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;-><init>()V

    .line 3316
    invoke-virtual {v6, v13}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;->setAs7a7Id(I)V

    goto/16 :goto_2

    .line 3319
    :cond_0
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/app/orsozoxi/MainActivity_Bible;->returnInt(Ljava/lang/String;)I

    move-result v3

    if-ne v13, v3, :cond_1

    goto/16 :goto_2

    .line 3328
    :cond_1
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/app/orsozoxi/MainActivity_Bible;->returnInt(Ljava/lang/String;)I

    move-result v4

    const/4 v15, 0x1

    goto/16 :goto_2

    :cond_2
    move-object/from16 v20, v3

    .line 3332
    :cond_3
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v3

    const/4 v10, 0x1

    if-ne v3, v10, :cond_7

    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v10, 0x0

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    const/4 v3, -0x1

    if-ne v12, v3, :cond_4

    .line 3337
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5}, Lcom/app/orsozoxi/MainActivity_Bible;->returnInt(Ljava/lang/String;)I

    move-result v5

    .line 3339
    new-instance v9, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;

    invoke-direct {v9}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;-><init>()V

    .line 3341
    invoke-virtual {v9, v13}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->setAs7a7Id(I)V

    .line 3342
    invoke-virtual {v9, v5}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->setAyahId(I)V

    .line 3344
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    move v12, v5

    move-object v5, v9

    move-object v9, v10

    goto :goto_2

    .line 3348
    :cond_4
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v10}, Lcom/app/orsozoxi/MainActivity_Bible;->returnInt(Ljava/lang/String;)I

    move-result v10

    if-ne v12, v10, :cond_5

    goto/16 :goto_9

    .line 3355
    :cond_5
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v10}, Lcom/app/orsozoxi/MainActivity_Bible;->returnInt(Ljava/lang/String;)I

    move-result v10

    .line 3357
    invoke-virtual {v5, v9}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->setShwahed(Ljava/util/ArrayList;)V

    .line 3359
    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3361
    new-instance v5, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;

    invoke-direct {v5}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;-><init>()V

    .line 3363
    invoke-virtual {v5, v13}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->setAs7a7Id(I)V

    .line 3364
    invoke-virtual {v5, v10}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->setAyahId(I)V

    .line 3367
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    if-eqz v15, :cond_6

    .line 3373
    invoke-virtual {v6, v7}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;->setAyat(Ljava/util/ArrayList;)V

    .line 3375
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 3377
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3379
    new-instance v6, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;

    invoke-direct {v6}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;-><init>()V

    .line 3381
    invoke-virtual {v6, v4}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;->setAs7a7Id(I)V

    move v13, v4

    move v12, v10

    move-object/from16 v23, v11

    const/4 v11, 0x0

    const/4 v15, 0x0

    goto/16 :goto_c

    :cond_6
    move v12, v10

    goto :goto_2

    :cond_7
    const/4 v3, -0x1

    .line 3387
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v10

    const/4 v3, 0x2

    if-ne v10, v3, :cond_8

    .line 3389
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v14, v3

    :goto_2
    move-object/from16 v23, v11

    const/4 v11, 0x0

    goto/16 :goto_c

    .line 3391
    :cond_8
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v3, 0x0

    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_15

    .line 3395
    new-instance v3, Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-direct {v3}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;-><init>()V

    .line 3396
    invoke-virtual {v3, v14}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setWord(Ljava/lang/String;)V

    .line 3397
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setFillShahed(Ljava/lang/String;)V

    .line 3401
    invoke-virtual/range {v16 .. v16}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    move/from16 v16, v4

    const-string v4, " "

    invoke-virtual {v10, v4, v11}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v10, "("

    invoke-virtual {v4, v10, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    const-string v10, ")"

    invoke-virtual {v4, v10, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v19, v5

    const/4 v10, 0x0

    .line 3404
    :goto_3
    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object/from16 v21, v6

    const-string v6, "newbible"

    if-ge v10, v5, :cond_b

    .line 3406
    :try_start_2
    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v22, v7

    iget-object v7, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v7}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    move-object/from16 v23, v11

    const/4 v11, 0x0

    invoke-virtual {v4, v11, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 3408
    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSafrId()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setSafrId(I)V

    .line 3411
    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3412
    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v11, 0x0

    invoke-virtual {v4, v11, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 3413
    iget-object v7, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v7}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    :goto_4
    move-object v7, v5

    move-object v5, v4

    const/4 v4, 0x1

    goto/16 :goto_5

    .line 3418
    :cond_9
    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial2()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_a

    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial2()Ljava/lang/String;

    move-result-object v5

    iget-object v7, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v7}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial2()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v11, 0x0

    invoke-virtual {v4, v11, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 3420
    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSafrId()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setSafrId(I)V

    .line 3423
    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3424
    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial2()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v11, 0x0

    invoke-virtual {v4, v11, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 3425
    iget-object v7, v1, Lcom/app/orsozoxi/MainActivity_Bible;->specialSafrs:Ljava/util/ArrayList;

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-virtual {v7}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->getSpecial2()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_4

    :cond_a
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v6, v21

    move-object/from16 v7, v22

    move-object/from16 v11, v23

    goto/16 :goto_3

    :cond_b
    move-object/from16 v22, v7

    move-object/from16 v23, v11

    move-object v5, v4

    move-object/from16 v7, v23

    const/4 v4, 0x0

    :goto_5
    if-eqz v4, :cond_16

    .line 3434
    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3436
    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_14

    .line 3438
    invoke-virtual {v5, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 3442
    array-length v5, v4

    const/4 v10, 0x1

    if-eq v5, v10, :cond_16

    array-length v5, v4

    const/4 v6, 0x2

    if-le v5, v6, :cond_c

    goto/16 :goto_a

    .line 3448
    :cond_c
    aget-object v5, v4, v10

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const-string/jumbo v6, "\u060c"

    const-string/jumbo v11, "\u0648"

    if-eqz v5, :cond_e

    :try_start_3
    aget-object v5, v4, v10

    invoke-virtual {v5, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_16

    aget-object v5, v4, v10

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_d

    goto/16 :goto_a

    :cond_d
    const/16 v18, 0x1

    goto :goto_6

    :cond_e
    move/from16 v18, v10

    .line 3452
    :goto_6
    aget-object v5, v4, v18

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_f

    const/4 v5, 0x0

    .line 3454
    aget-object v6, v4, v5

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAs7a7Id(I)V

    .line 3456
    aget-object v5, v4, v18

    invoke-virtual {v5, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 3458
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v11, 0x0

    .line 3459
    aget-object v10, v5, v11

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v10, 0x1

    .line 3460
    aget-object v11, v5, v10

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3462
    invoke-virtual {v3, v6}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAyat(Ljava/util/ArrayList;)V

    .line 3463
    invoke-virtual {v3, v10}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setStatus(I)V

    .line 3466
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, v5, v10

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v11, 0x0

    aget-object v5, v5, v11

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v4, v11

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setFillShahed(Ljava/lang/String;)V

    .line 3469
    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_a

    .line 3471
    :cond_f
    aget-object v5, v4, v18

    invoke-virtual {v5, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_11

    const/4 v5, 0x0

    .line 3474
    aget-object v6, v4, v5

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAs7a7Id(I)V

    .line 3476
    aget-object v4, v4, v18

    invoke-virtual {v4, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 3478
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    .line 3479
    :goto_7
    array-length v7, v4

    if-ge v6, v7, :cond_10

    .line 3481
    aget-object v7, v4, v6

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    .line 3484
    :cond_10
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAyat(Ljava/util/ArrayList;)V

    const/4 v6, 0x2

    .line 3485
    invoke-virtual {v3, v6}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setStatus(I)V

    .line 3487
    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_a

    .line 3489
    :cond_11
    aget-object v5, v4, v18

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_13

    const/4 v11, 0x0

    .line 3492
    aget-object v5, v4, v11

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAs7a7Id(I)V

    .line 3494
    aget-object v4, v4, v18

    invoke-virtual {v4, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 3496
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    .line 3497
    :goto_8
    array-length v7, v4

    if-ge v6, v7, :cond_12

    .line 3499
    aget-object v7, v4, v6

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    .line 3502
    :cond_12
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAyat(Ljava/util/ArrayList;)V

    const/4 v6, 0x2

    .line 3503
    invoke-virtual {v3, v6}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setStatus(I)V

    .line 3505
    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_13
    const/4 v11, 0x0

    .line 3509
    aget-object v5, v4, v11

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAs7a7Id(I)V

    .line 3511
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/16 v18, 0x1

    .line 3512
    aget-object v4, v4, v18

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3514
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAyat(Ljava/util/ArrayList;)V

    const/4 v11, 0x0

    .line 3515
    invoke-virtual {v3, v11}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setStatus(I)V

    .line 3517
    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_14
    const/4 v11, 0x0

    .line 3524
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setAs7a7Id(I)V

    const/4 v4, 0x3

    .line 3526
    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->setStatus(I)V

    goto :goto_b

    :cond_15
    :goto_9
    move/from16 v16, v4

    move-object/from16 v19, v5

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    move-object/from16 v23, v11

    :cond_16
    :goto_a
    const/4 v11, 0x0

    :goto_b
    move/from16 v4, v16

    move-object/from16 v5, v19

    move-object/from16 v6, v21

    move-object/from16 v7, v22

    :goto_c
    move-object/from16 v3, v20

    move-object/from16 v11, v23

    goto/16 :goto_1

    :cond_17
    move/from16 v16, v4

    move-object/from16 v19, v5

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    const/4 v4, 0x0

    goto/16 :goto_0

    .line 3535
    :cond_18
    invoke-virtual {v5, v9}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->setShwahed(Ljava/util/ArrayList;)V

    .line 3536
    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3539
    invoke-virtual {v6, v7}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;->setAyat(Ljava/util/ArrayList;)V

    .line 3540
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3541
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3542
    new-instance v0, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;

    invoke-direct {v0}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;-><init>()V

    .line 3545
    iget-object v0, v1, Lcom/app/orsozoxi/MainActivity_Bible;->safr:Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    invoke-virtual {v0, v8}, Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;->setAs7a7at(Ljava/util/ArrayList;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 3551
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private returnInt(Ljava/lang/String;)I
    .locals 3

    .line 3559
    const-string v0, "/"

    const-string v1, "."

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, " "

    const-string v2, ""

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3560
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 3562
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 3565
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private tafserForBible()V
    .locals 11

    .line 3693
    const-string v0, "\n"

    const-string v1, ""

    .line 3694
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_0

    .line 3696
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f120215

    .line 3695
    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    .line 3698
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 3700
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 3701
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v4}, Lcom/app/orsozoxi/Beans/Ayat;->getBookId()I

    move-result v4

    add-int/2addr v4, v3

    .line 3704
    iget-boolean v6, p0, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    const-string v7, ".xml"

    const-string v8, "/"

    if-eqz v6, :cond_1

    .line 3705
    new-instance v6, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/app/orsozoxi/Others/CommonUtilities;->getStoragePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "/Orsozoxi/tafser/old/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    .line 3710
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v4}, Lcom/app/orsozoxi/Beans/Ayat;->getBookNum()I

    move-result v4

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v6, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    .line 3713
    :cond_1
    new-instance v6, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/app/orsozoxi/Others/CommonUtilities;->getStoragePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "/Orsozoxi/tafser/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    .line 3717
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v4}, Lcom/app/orsozoxi/Beans/Ayat;->getBookNum()I

    move-result v4

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v6, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3720
    :goto_0
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_d

    .line 3726
    :try_start_0
    new-instance v4, Ljava/io/InputStreamReader;

    new-instance v7, Ljava/io/FileInputStream;

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v6}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const-string/jumbo v6, "utf-8"

    invoke-direct {v4, v7, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 3728
    new-instance v6, Ljava/io/BufferedReader;

    invoke-direct {v6, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v4, v1

    .line 3731
    :goto_1
    :try_start_1
    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 3735
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 3737
    :cond_2
    const-string v6, "orso3"

    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    move-exception v6

    goto :goto_2

    :catch_1
    move-exception v6

    move-object v4, v1

    .line 3740
    :goto_2
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    .line 3745
    :goto_3
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c

    .line 3747
    invoke-virtual {v4, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_b

    .line 3750
    array-length v6, v4

    if-lez v6, :cond_b

    .line 3751
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "len="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v7, v4

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "orso"

    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v8, v1

    move v6, v5

    .line 3752
    :goto_4
    array-length v9, v4

    if-ge v6, v9, :cond_5

    .line 3753
    new-instance v9, Ljava/lang/StringBuilder;

    const-string/jumbo v10, "xml="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v10, v4, v6

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3754
    aget-object v9, v4, v6

    const-string v10, "+"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4

    aget-object v9, v4, v6

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_3

    aget-object v9, v4, v6

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v10, 0x3

    if-ge v9, v10, :cond_3

    goto :goto_5

    .line 3758
    :cond_3
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v8, v4, v6

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_6

    .line 3755
    :cond_4
    :goto_5
    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v8, v1

    :goto_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 3761
    :cond_5
    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "taf="

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3762
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move v6, v5

    .line 3763
    :goto_7
    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_9

    move v7, v5

    move v8, v7

    .line 3766
    :goto_8
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v7, v9, :cond_7

    .line 3768
    iget-object v9, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v9}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v9

    sub-int/2addr v9, v3

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v9, v10, :cond_6

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    iget-object v10, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v10, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v10}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v10

    sub-int/2addr v10, v3

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    move v8, v3

    :cond_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_8

    :cond_7
    if-nez v8, :cond_8

    .line 3772
    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v7

    sub-int/2addr v7, v3

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_8

    .line 3773
    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v7

    sub-int/2addr v7, v3

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    .line 3777
    :cond_9
    :goto_9
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v5, v2, :cond_a

    .line 3778
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    .line 3781
    :cond_a
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/app/orsozoxi/TafserActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 3784
    const-string/jumbo v2, "tafser"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3785
    const-string/jumbo v1, "tafserList"

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 3787
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f12047c

    .line 3789
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 3791
    invoke-virtual {v3}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 3796
    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v2

    .line 3797
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3787
    const-string/jumbo v2, "title"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3798
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->startActivity(Landroid/content/Intent;)V

    goto :goto_a

    .line 3801
    :cond_b
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Ayat;->getBookId()I

    move-result v0

    add-int/2addr v0, v3

    iput v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->tafserBookId:I

    .line 3802
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->isStoragePermissionGranted()Z

    goto :goto_a

    .line 3807
    :cond_c
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Ayat;->getBookId()I

    move-result v0

    add-int/2addr v0, v3

    iput v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->tafserBookId:I

    .line 3808
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->isStoragePermissionGranted()Z

    :goto_a
    return-void

    .line 3813
    :cond_d
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/Ayat;->getBookId()I

    move-result v0

    add-int/2addr v0, v3

    iput v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->tafserBookId:I

    .line 3814
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->isStoragePermissionGranted()Z

    return-void
.end method


# virtual methods
.method public checkinternet()Z
    .locals 2

    .line 2097
    new-instance v0, Lcom/app/orsozoxi/Others/ConnectionDetector;

    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Others/ConnectionDetector;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->cd:Lcom/app/orsozoxi/Others/ConnectionDetector;

    .line 2099
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/ConnectionDetector;->isConnectingToInternet()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public chooseEngBibleCahp(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    add-int/2addr p1, v0

    if-ne p1, v0, :cond_0

    .line 1125
    const-string p1, "engbible1"

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 1127
    const-string p1, "engbible2"

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 1129
    const-string p1, "engbible3"

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 1131
    const-string p1, "engbible4"

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    .line 1133
    const-string p1, "engbible5"

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    .line 1135
    const-string p1, "engbible6"

    return-object p1

    :cond_5
    const/4 v0, 0x7

    if-ne p1, v0, :cond_6

    .line 1137
    const-string p1, "engbible7"

    return-object p1

    :cond_6
    const/16 v0, 0x8

    if-ne p1, v0, :cond_7

    .line 1139
    const-string p1, "engbible8"

    return-object p1

    :cond_7
    const/16 v0, 0x9

    if-ne p1, v0, :cond_8

    .line 1141
    const-string p1, "engbible9"

    return-object p1

    :cond_8
    const/16 v0, 0xa

    if-ne p1, v0, :cond_9

    .line 1143
    const-string p1, "engbible10"

    return-object p1

    :cond_9
    const/16 v0, 0xb

    if-ne p1, v0, :cond_a

    .line 1145
    const-string p1, "engbible11"

    return-object p1

    :cond_a
    const/16 v0, 0xc

    if-ne p1, v0, :cond_b

    .line 1147
    const-string p1, "engbible12"

    return-object p1

    :cond_b
    const/16 v0, 0xd

    if-ne p1, v0, :cond_c

    .line 1149
    const-string p1, "engbible13"

    return-object p1

    :cond_c
    const/16 v0, 0xe

    if-ne p1, v0, :cond_d

    .line 1151
    const-string p1, "engbible14"

    return-object p1

    :cond_d
    const/16 v0, 0xf

    if-ne p1, v0, :cond_e

    .line 1153
    const-string p1, "engbible15"

    return-object p1

    :cond_e
    const/16 v0, 0x10

    if-ne p1, v0, :cond_f

    .line 1155
    const-string p1, "engbible16"

    return-object p1

    :cond_f
    const/16 v0, 0x11

    if-ne p1, v0, :cond_10

    .line 1157
    const-string p1, "engbible17"

    return-object p1

    :cond_10
    const/16 v0, 0x12

    if-ne p1, v0, :cond_11

    .line 1159
    const-string p1, "engbible18"

    return-object p1

    :cond_11
    const/16 v0, 0x13

    if-ne p1, v0, :cond_12

    .line 1161
    const-string p1, "engbible19"

    return-object p1

    :cond_12
    const/16 v0, 0x14

    if-ne p1, v0, :cond_13

    .line 1163
    const-string p1, "engbible20"

    return-object p1

    :cond_13
    const/16 v0, 0x15

    if-ne p1, v0, :cond_14

    .line 1165
    const-string p1, "engbible21"

    return-object p1

    :cond_14
    const/16 v0, 0x16

    if-ne p1, v0, :cond_15

    .line 1167
    const-string p1, "engbible22"

    return-object p1

    :cond_15
    const/16 v0, 0x17

    if-ne p1, v0, :cond_16

    .line 1169
    const-string p1, "engbible23"

    return-object p1

    :cond_16
    const/16 v0, 0x18

    if-ne p1, v0, :cond_17

    .line 1171
    const-string p1, "engbible24"

    return-object p1

    :cond_17
    const/16 v0, 0x19

    if-ne p1, v0, :cond_18

    .line 1173
    const-string p1, "engbible25"

    return-object p1

    :cond_18
    const/16 v0, 0x1a

    if-ne p1, v0, :cond_19

    .line 1175
    const-string p1, "engbible26"

    return-object p1

    :cond_19
    const/16 v0, 0x1b

    if-ne p1, v0, :cond_1a

    .line 1177
    const-string p1, "engbible27"

    return-object p1

    :cond_1a
    const/16 v0, 0x1c

    if-ne p1, v0, :cond_1b

    .line 1179
    const-string p1, "engbible28"

    return-object p1

    :cond_1b
    const/16 v0, 0x1d

    if-ne p1, v0, :cond_1c

    .line 1181
    const-string p1, "engbible29"

    return-object p1

    :cond_1c
    const/16 v0, 0x1e

    if-ne p1, v0, :cond_1d

    .line 1183
    const-string p1, "engbible30"

    return-object p1

    :cond_1d
    const/16 v0, 0x1f

    if-ne p1, v0, :cond_1e

    .line 1185
    const-string p1, "engbible31"

    return-object p1

    :cond_1e
    const/16 v0, 0x20

    if-ne p1, v0, :cond_1f

    .line 1187
    const-string p1, "engbible32"

    return-object p1

    :cond_1f
    const/16 v0, 0x21

    if-ne p1, v0, :cond_20

    .line 1189
    const-string p1, "engbible33"

    return-object p1

    :cond_20
    const/16 v0, 0x22

    if-ne p1, v0, :cond_21

    .line 1191
    const-string p1, "engbible34"

    return-object p1

    :cond_21
    const/16 v0, 0x23

    if-ne p1, v0, :cond_22

    .line 1193
    const-string p1, "engbible35"

    return-object p1

    :cond_22
    const/16 v0, 0x24

    if-ne p1, v0, :cond_23

    .line 1195
    const-string p1, "engbible36"

    return-object p1

    :cond_23
    const/16 v0, 0x25

    if-ne p1, v0, :cond_24

    .line 1197
    const-string p1, "engbible37"

    return-object p1

    :cond_24
    const/16 v0, 0x26

    if-ne p1, v0, :cond_25

    .line 1199
    const-string p1, "engbible38"

    return-object p1

    :cond_25
    const/16 v0, 0x27

    if-ne p1, v0, :cond_26

    .line 1201
    const-string p1, "engbible39"

    return-object p1

    :cond_26
    const/16 v0, 0x28

    if-ne p1, v0, :cond_27

    .line 1203
    const-string p1, "engbible40"

    return-object p1

    :cond_27
    const/16 v0, 0x29

    if-ne p1, v0, :cond_28

    .line 1205
    const-string p1, "engbible41"

    return-object p1

    :cond_28
    const/16 v0, 0x2a

    if-ne p1, v0, :cond_29

    .line 1207
    const-string p1, "engbible42"

    return-object p1

    :cond_29
    const/16 v0, 0x2b

    if-ne p1, v0, :cond_2a

    .line 1209
    const-string p1, "engbible43"

    return-object p1

    :cond_2a
    const/16 v0, 0x2c

    if-ne p1, v0, :cond_2b

    .line 1211
    const-string p1, "engbible44"

    return-object p1

    :cond_2b
    const/16 v0, 0x2d

    if-ne p1, v0, :cond_2c

    .line 1213
    const-string p1, "engbible45"

    return-object p1

    :cond_2c
    const/16 v0, 0x2e

    if-ne p1, v0, :cond_2d

    .line 1215
    const-string p1, "engbible46"

    return-object p1

    :cond_2d
    const/16 v0, 0x2f

    if-ne p1, v0, :cond_2e

    .line 1217
    const-string p1, "engbible47"

    return-object p1

    :cond_2e
    const/16 v0, 0x30

    if-ne p1, v0, :cond_2f

    .line 1219
    const-string p1, "engbible48"

    return-object p1

    :cond_2f
    const/16 v0, 0x31

    if-ne p1, v0, :cond_30

    .line 1221
    const-string p1, "engbible49"

    return-object p1

    :cond_30
    const/16 v0, 0x32

    if-ne p1, v0, :cond_31

    .line 1223
    const-string p1, "engbible50"

    return-object p1

    :cond_31
    const/16 v0, 0x33

    if-ne p1, v0, :cond_32

    .line 1225
    const-string p1, "engbible51"

    return-object p1

    :cond_32
    const/16 v0, 0x34

    if-ne p1, v0, :cond_33

    .line 1227
    const-string p1, "engbible52"

    return-object p1

    :cond_33
    const/16 v0, 0x35

    if-ne p1, v0, :cond_34

    .line 1229
    const-string p1, "engbible53"

    return-object p1

    :cond_34
    const/16 v0, 0x36

    if-ne p1, v0, :cond_35

    .line 1231
    const-string p1, "engbible54"

    return-object p1

    :cond_35
    const/16 v0, 0x37

    if-ne p1, v0, :cond_36

    .line 1233
    const-string p1, "engbible55"

    return-object p1

    :cond_36
    const/16 v0, 0x38

    if-ne p1, v0, :cond_37

    .line 1235
    const-string p1, "engbible56"

    return-object p1

    :cond_37
    const/16 v0, 0x39

    if-ne p1, v0, :cond_38

    .line 1237
    const-string p1, "engbible57"

    return-object p1

    :cond_38
    const/16 v0, 0x3a

    if-ne p1, v0, :cond_39

    .line 1239
    const-string p1, "engbible58"

    return-object p1

    :cond_39
    const/16 v0, 0x3b

    if-ne p1, v0, :cond_3a

    .line 1241
    const-string p1, "engbible59"

    return-object p1

    :cond_3a
    const/16 v0, 0x3c

    if-ne p1, v0, :cond_3b

    .line 1243
    const-string p1, "engbible60"

    return-object p1

    :cond_3b
    const/16 v0, 0x3d

    if-ne p1, v0, :cond_3c

    .line 1245
    const-string p1, "engbible61"

    return-object p1

    :cond_3c
    const/16 v0, 0x3e

    if-ne p1, v0, :cond_3d

    .line 1247
    const-string p1, "engbible62"

    return-object p1

    :cond_3d
    const/16 v0, 0x3f

    if-ne p1, v0, :cond_3e

    .line 1249
    const-string p1, "engbible63"

    return-object p1

    :cond_3e
    const/16 v0, 0x40

    if-ne p1, v0, :cond_3f

    .line 1251
    const-string p1, "engbible64"

    return-object p1

    :cond_3f
    const/16 v0, 0x41

    if-ne p1, v0, :cond_40

    .line 1253
    const-string p1, "engbible65"

    return-object p1

    :cond_40
    const/16 v0, 0x42

    if-ne p1, v0, :cond_41

    .line 1255
    const-string p1, "engbible66"

    return-object p1

    :cond_41
    const/16 v0, 0x43

    if-ne p1, v0, :cond_42

    .line 1257
    const-string p1, "engbible67"

    return-object p1

    :cond_42
    const/16 v0, 0x44

    if-ne p1, v0, :cond_43

    .line 1259
    const-string p1, "engbible68"

    return-object p1

    :cond_43
    const/16 v0, 0x45

    if-ne p1, v0, :cond_44

    .line 1261
    const-string p1, "engbible69"

    return-object p1

    :cond_44
    const/16 v0, 0x46

    if-ne p1, v0, :cond_45

    .line 1263
    const-string p1, "engbible70"

    return-object p1

    :cond_45
    const/16 v0, 0x47

    if-ne p1, v0, :cond_46

    .line 1265
    const-string p1, "engbible71"

    return-object p1

    :cond_46
    const/16 v0, 0x48

    if-ne p1, v0, :cond_47

    .line 1267
    const-string p1, "engbible72"

    return-object p1

    :cond_47
    const/16 v0, 0x49

    if-ne p1, v0, :cond_48

    .line 1269
    const-string p1, "engbible73"

    return-object p1

    .line 1271
    :cond_48
    const-string p1, ""

    return-object p1
.end method

.method public chooseTafserFolder(I)Ljava/lang/String;
    .locals 1

    if-nez p1, :cond_0

    .line 1276
    const-string p1, "arabbible0"

    return-object p1

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 1278
    const-string p1, "arabbible1"

    return-object p1

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 1280
    const-string p1, "arabbible2"

    return-object p1

    :cond_2
    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    .line 1282
    const-string p1, "arabbible3"

    return-object p1

    :cond_3
    const/4 v0, 0x4

    if-ne p1, v0, :cond_4

    .line 1284
    const-string p1, "arabbible4"

    return-object p1

    :cond_4
    const/4 v0, 0x5

    if-ne p1, v0, :cond_5

    .line 1286
    const-string p1, "arabbible5"

    return-object p1

    :cond_5
    const/4 v0, 0x6

    if-ne p1, v0, :cond_6

    .line 1290
    const-string p1, "arabbible6"

    return-object p1

    :cond_6
    const/4 v0, 0x7

    if-ne p1, v0, :cond_7

    .line 1292
    const-string p1, "arabbible7"

    return-object p1

    :cond_7
    const/16 v0, 0x8

    if-ne p1, v0, :cond_8

    .line 1294
    const-string p1, "arabbible8"

    return-object p1

    :cond_8
    const/16 v0, 0x9

    if-ne p1, v0, :cond_9

    .line 1296
    const-string p1, "arabbible9"

    return-object p1

    :cond_9
    const/16 v0, 0xa

    if-ne p1, v0, :cond_a

    .line 1298
    const-string p1, "arabbible10"

    return-object p1

    :cond_a
    const/16 v0, 0xb

    if-ne p1, v0, :cond_b

    .line 1300
    const-string p1, "arabbible11"

    return-object p1

    :cond_b
    const/16 v0, 0xc

    if-ne p1, v0, :cond_c

    .line 1302
    const-string p1, "arabbible12"

    return-object p1

    :cond_c
    const/16 v0, 0xd

    if-ne p1, v0, :cond_d

    .line 1304
    const-string p1, "arabbible13"

    return-object p1

    :cond_d
    const/16 v0, 0xe

    if-ne p1, v0, :cond_e

    .line 1306
    const-string p1, "arabbible14"

    return-object p1

    :cond_e
    const/16 v0, 0xf

    if-ne p1, v0, :cond_f

    .line 1308
    const-string p1, "arabbible15"

    return-object p1

    :cond_f
    const/16 v0, 0x10

    if-ne p1, v0, :cond_10

    .line 1312
    const-string p1, "arabbible16"

    return-object p1

    :cond_10
    const/16 v0, 0x11

    if-ne p1, v0, :cond_11

    .line 1314
    const-string p1, "arabbible17"

    return-object p1

    :cond_11
    const/16 v0, 0x12

    if-ne p1, v0, :cond_12

    .line 1316
    const-string p1, "arabbible18"

    return-object p1

    :cond_12
    const/16 v0, 0x13

    if-ne p1, v0, :cond_13

    .line 1318
    const-string p1, "arabbible19"

    return-object p1

    :cond_13
    const/16 v0, 0x14

    if-ne p1, v0, :cond_14

    .line 1320
    const-string p1, "arabbible20"

    return-object p1

    :cond_14
    const/16 v0, 0x15

    if-ne p1, v0, :cond_15

    .line 1322
    const-string p1, "arabbible21"

    return-object p1

    :cond_15
    const/16 v0, 0x16

    if-ne p1, v0, :cond_16

    .line 1324
    const-string p1, "arabbible22"

    return-object p1

    :cond_16
    const/16 v0, 0x17

    if-ne p1, v0, :cond_17

    .line 1326
    const-string p1, "arabbible23"

    return-object p1

    :cond_17
    const/16 v0, 0x18

    if-ne p1, v0, :cond_18

    .line 1328
    const-string p1, "arabbible24"

    return-object p1

    :cond_18
    const/16 v0, 0x19

    if-ne p1, v0, :cond_19

    .line 1330
    const-string p1, "arabbible25"

    return-object p1

    :cond_19
    const/16 v0, 0x1a

    if-ne p1, v0, :cond_1a

    .line 1334
    const-string p1, "arabbible26"

    return-object p1

    :cond_1a
    const/16 v0, 0x1b

    if-ne p1, v0, :cond_1b

    .line 1336
    const-string p1, "arabbible27"

    return-object p1

    :cond_1b
    const/16 v0, 0x1c

    if-ne p1, v0, :cond_1c

    .line 1338
    const-string p1, "arabbible28"

    return-object p1

    :cond_1c
    const/16 v0, 0x1d

    if-ne p1, v0, :cond_1d

    .line 1340
    const-string p1, "arabbible29"

    return-object p1

    :cond_1d
    const/16 v0, 0x1e

    if-ne p1, v0, :cond_1e

    .line 1342
    const-string p1, "arabbible30"

    return-object p1

    :cond_1e
    const/16 v0, 0x1f

    if-ne p1, v0, :cond_1f

    .line 1344
    const-string p1, "arabbible31"

    return-object p1

    :cond_1f
    const/16 v0, 0x20

    if-ne p1, v0, :cond_20

    .line 1346
    const-string p1, "arabbible32"

    return-object p1

    :cond_20
    const/16 v0, 0x21

    if-ne p1, v0, :cond_21

    .line 1348
    const-string p1, "arabbible33"

    return-object p1

    :cond_21
    const/16 v0, 0x22

    if-ne p1, v0, :cond_22

    .line 1350
    const-string p1, "arabbible34"

    return-object p1

    :cond_22
    const/16 v0, 0x23

    if-ne p1, v0, :cond_23

    .line 1352
    const-string p1, "arabbible35"

    return-object p1

    :cond_23
    const/16 v0, 0x24

    if-ne p1, v0, :cond_24

    .line 1354
    const-string p1, "arabbible36"

    return-object p1

    :cond_24
    const/16 v0, 0x25

    if-ne p1, v0, :cond_25

    .line 1356
    const-string p1, "arabbible37"

    return-object p1

    :cond_25
    const/16 v0, 0x26

    if-ne p1, v0, :cond_26

    .line 1358
    const-string p1, "arabbible38"

    return-object p1

    :cond_26
    const/16 v0, 0x27

    if-ne p1, v0, :cond_27

    .line 1360
    const-string p1, "arabbible39"

    return-object p1

    :cond_27
    const/16 v0, 0x28

    if-ne p1, v0, :cond_28

    .line 1362
    const-string p1, "arabbible40"

    return-object p1

    :cond_28
    const/16 v0, 0x29

    if-ne p1, v0, :cond_29

    .line 1364
    const-string p1, "arabbible41"

    return-object p1

    :cond_29
    const/16 v0, 0x2a

    if-ne p1, v0, :cond_2a

    .line 1366
    const-string p1, "arabbible42"

    return-object p1

    :cond_2a
    const/16 v0, 0x2b

    if-ne p1, v0, :cond_2b

    .line 1368
    const-string p1, "arabbible43"

    return-object p1

    :cond_2b
    const/16 v0, 0x2c

    if-ne p1, v0, :cond_2c

    .line 1370
    const-string p1, "arabbible44"

    return-object p1

    :cond_2c
    const/16 v0, 0x2d

    if-ne p1, v0, :cond_2d

    .line 1372
    const-string p1, "arabbible45"

    return-object p1

    :cond_2d
    const/16 v0, 0x2e

    if-ne p1, v0, :cond_2e

    .line 1376
    const-string p1, "arabbible46"

    return-object p1

    :cond_2e
    const/16 v0, 0x2f

    if-ne p1, v0, :cond_2f

    .line 1378
    const-string p1, "arabbible47"

    return-object p1

    :cond_2f
    const/16 v0, 0x30

    if-ne p1, v0, :cond_30

    .line 1380
    const-string p1, "arabbible48"

    return-object p1

    :cond_30
    const/16 v0, 0x31

    if-ne p1, v0, :cond_31

    .line 1382
    const-string p1, "arabbible49"

    return-object p1

    :cond_31
    const/16 v0, 0x32

    if-ne p1, v0, :cond_32

    .line 1384
    const-string p1, "arabbible50"

    return-object p1

    :cond_32
    const/16 v0, 0x33

    if-ne p1, v0, :cond_33

    .line 1386
    const-string p1, "arabbible51"

    return-object p1

    :cond_33
    const/16 v0, 0x34

    if-ne p1, v0, :cond_34

    .line 1388
    const-string p1, "arabbible52"

    return-object p1

    :cond_34
    const/16 v0, 0x35

    if-ne p1, v0, :cond_35

    .line 1390
    const-string p1, "arabbible53"

    return-object p1

    :cond_35
    const/16 v0, 0x36

    if-ne p1, v0, :cond_36

    .line 1392
    const-string p1, "arabbible54"

    return-object p1

    :cond_36
    const/16 v0, 0x37

    if-ne p1, v0, :cond_37

    .line 1394
    const-string p1, "arabbible55"

    return-object p1

    :cond_37
    const/16 v0, 0x38

    if-ne p1, v0, :cond_38

    .line 1398
    const-string p1, "arabbible56"

    return-object p1

    :cond_38
    const/16 v0, 0x39

    if-ne p1, v0, :cond_39

    .line 1400
    const-string p1, "arabbible57"

    return-object p1

    :cond_39
    const/16 v0, 0x3a

    if-ne p1, v0, :cond_3a

    .line 1402
    const-string p1, "arabbible58"

    return-object p1

    :cond_3a
    const/16 v0, 0x3b

    if-ne p1, v0, :cond_3b

    .line 1404
    const-string p1, "arabbible59"

    return-object p1

    :cond_3b
    const/16 v0, 0x3c

    if-ne p1, v0, :cond_3c

    .line 1406
    const-string p1, "arabbible60"

    return-object p1

    :cond_3c
    const/16 v0, 0x3d

    if-ne p1, v0, :cond_3d

    .line 1408
    const-string p1, "arabbible61"

    return-object p1

    :cond_3d
    const/16 v0, 0x3e

    if-ne p1, v0, :cond_3e

    .line 1410
    const-string p1, "arabbible62"

    return-object p1

    :cond_3e
    const/16 v0, 0x3f

    if-ne p1, v0, :cond_3f

    .line 1412
    const-string p1, "arabbible63"

    return-object p1

    :cond_3f
    const/16 v0, 0x40

    if-ne p1, v0, :cond_40

    .line 1414
    const-string p1, "arabbible64"

    return-object p1

    :cond_40
    const/16 v0, 0x41

    if-ne p1, v0, :cond_41

    .line 1416
    const-string p1, "arabbible65"

    return-object p1

    :cond_41
    const/16 v0, 0x42

    if-ne p1, v0, :cond_42

    .line 1420
    const-string p1, "arabbible66"

    return-object p1

    :cond_42
    const/16 v0, 0x43

    if-ne p1, v0, :cond_43

    .line 1422
    const-string p1, "arabbible67"

    return-object p1

    :cond_43
    const/16 v0, 0x44

    if-ne p1, v0, :cond_44

    .line 1424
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

    .line 1428
    const-string p1, "arabbible70"

    return-object p1

    :cond_46
    const/16 v0, 0x47

    if-ne p1, v0, :cond_47

    .line 1430
    const-string p1, "arabbible71"

    return-object p1

    :cond_47
    const/16 v0, 0x48

    if-ne p1, v0, :cond_48

    .line 1432
    const-string p1, "arabbible72"

    return-object p1

    .line 1434
    :cond_48
    const-string p1, ""

    return-object p1
.end method

.method public createHwAudioManager()V
    .locals 2

    .line 2058
    new-instance v0, Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerConfig;

    invoke-direct {v0, p0}, Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerConfig;-><init>(Landroid/content/Context;)V

    .line 2060
    new-instance v1, Lcom/app/orsozoxi/MainActivity_Bible$8;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_Bible$8;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;)V

    invoke-static {v0, v1}, Lcom/huawei/hms/audiokit/player/manager/HwAudioManagerFactory;->createHwAudioManager(Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerConfig;Lcom/huawei/hms/audiokit/player/callback/HwAudioConfigCallBack;)V

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 1472
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->gestureDetector2:Landroid/view/GestureDetector;

    if-eqz v0, :cond_0

    .line 1473
    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 1478
    :cond_0
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public getBookChapters(I)V
    .locals 5

    .line 2397
    :try_start_0
    iget-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    if-eqz v0, :cond_0

    .line 2398
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "mybible/old/OldAsfarName.txt"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    goto :goto_0

    .line 2400
    :cond_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "mybible/new/NewAsfarName.txt"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 2401
    :goto_0
    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v1

    .line 2402
    new-array v1, v1, [B

    .line 2403
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    .line 2404
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([B)V

    .line 2406
    const-string v1, "\n"

    invoke-virtual {v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 2407
    :goto_1
    array-length v3, v1

    if-ge v2, v3, :cond_2

    if-ne v2, p1, :cond_1

    .line 2410
    aget-object v3, v1, v2

    const-string v4, "\\s{2,}"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    .line 2411
    aget-object v4, v3, v4

    iput-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookPath:Ljava/lang/String;

    const/4 v4, 0x1

    .line 2412
    aget-object v3, v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookPathChapters:I

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 2416
    :cond_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public isStoragePermissionGranted()Z
    .locals 4

    .line 2109
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/4 v2, 0x1

    if-lt v0, v1, :cond_0

    .line 2111
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->manageData()V

    return v2

    .line 2115
    :cond_0
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    const-string v3, "Orso"

    if-nez v1, :cond_1

    .line 2117
    const-string v0, "Permission is granted"

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2118
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->manageData()V

    return v2

    .line 2122
    :cond_1
    const-string v1, "Permission is revoked"

    invoke-static {v3, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2123
    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$downloadHTMLFileAsync$0$com-app-orsozoxi-MainActivity_Bible()Ljava/lang/Boolean;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2191
    const-string v0, "/Orsozoxi/tafser/"

    const-string v1, "/"

    const-string v2, ".xml"

    .line 0
    const-string v3, "/Orsozoxi/tafser/old/"

    const/4 v4, 0x0

    .line 2191
    :try_start_0
    const-string/jumbo v5, "test"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible;->downloadPath:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Lcom/app/orsozoxi/MainActivity_Bible;->tafserBookId:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Lcom/app/orsozoxi/MainActivity_Bible;->numOfChapters:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2192
    new-instance v5, Ljava/net/URL;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible;->downloadPath:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Lcom/app/orsozoxi/MainActivity_Bible;->tafserBookId:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->numOfChapters:I

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v5, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 2195
    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    .line 2196
    const-string v5, "Content-Type"

    const-string/jumbo v6, "text/plain; charset=utf-8"

    invoke-virtual {v1, v5, v6}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 2197
    const-string v5, "Expect"

    const-string v6, "100-continue"

    invoke-virtual {v1, v5, v6}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x1

    .line 2200
    invoke-virtual {v1, v5}, Ljava/net/URLConnection;->setDoOutput(Z)V

    .line 2203
    invoke-virtual {v1}, Ljava/net/URLConnection;->connect()V

    .line 2204
    const-string v5, "orso"

    const-string v6, "HTML download"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2205
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/app/orsozoxi/Others/CommonUtilities;->getStoragePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "/Orsozoxi/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2207
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_0

    .line 2208
    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    .line 2210
    :cond_0
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/app/orsozoxi/Others/CommonUtilities;->getStoragePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2212
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_1

    .line 2213
    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    .line 2217
    :cond_1
    iget-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    if-eqz v5, :cond_3

    .line 2219
    new-instance v0, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/app/orsozoxi/Others/CommonUtilities;->getStoragePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2221
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_2

    .line 2222
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 2224
    :cond_2
    new-instance v0, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/app/orsozoxi/Others/CommonUtilities;->getStoragePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/app/orsozoxi/MainActivity_Bible;->tafserBookId:I

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    .line 2228
    :cond_3
    new-instance v3, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/app/orsozoxi/Others/CommonUtilities;->getStoragePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->tafserBookId:I

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v0, v3

    .line 2231
    :goto_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_4

    .line 2232
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 2234
    :cond_4
    new-instance v3, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, p0, Lcom/app/orsozoxi/MainActivity_Bible;->numOfChapters:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible;->fileWithinMyDirHTML:Ljava/io/File;

    .line 2236
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 2237
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible;->fileWithinMyDirHTML:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 2238
    new-instance v3, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, p0, Lcom/app/orsozoxi/MainActivity_Bible;->numOfChapters:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible;->fileWithinMyDirHTML:Ljava/io/File;

    .line 2243
    :cond_5
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->fileWithinMyDirHTML:Ljava/io/File;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 2246
    invoke-virtual {v1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const/16 v2, 0x400

    .line 2248
    new-array v2, v2, [B

    .line 2254
    :goto_1
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_6

    .line 2257
    invoke-virtual {v0, v2, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_1

    .line 2259
    :cond_6
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 2261
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 2263
    :goto_2
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$downloadHTMLFileAsync$1$com-app-orsozoxi-MainActivity_Bible(Ljava/lang/Boolean;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2270
    const-string p1, "\n"

    const-string v0, ""

    iget v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->numOfChapters:I

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getCount()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_0

    .line 2272
    iget p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->numOfChapters:I

    add-int/2addr p1, v3

    iput p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->numOfChapters:I

    .line 2274
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->downloadHTMLFileAsync()V

    return-void

    .line 2277
    :cond_0
    iput v3, p0, Lcom/app/orsozoxi/MainActivity_Bible;->numOfChapters:I

    .line 2278
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V

    .line 2280
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2281
    iget-boolean v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    const-string v4, ".xml"

    const-string v5, "/"

    const/4 v6, 0x0

    if-eqz v2, :cond_1

    .line 2282
    new-instance v2, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/app/orsozoxi/Others/CommonUtilities;->getStoragePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "/Orsozoxi/tafser/old/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, p0, Lcom/app/orsozoxi/MainActivity_Bible;->tafserBookId:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    .line 2285
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v5}, Lcom/app/orsozoxi/Beans/Ayat;->getBookNum()I

    move-result v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    .line 2287
    :cond_1
    new-instance v2, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/app/orsozoxi/Others/CommonUtilities;->getStoragePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "/Orsozoxi/tafser/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, p0, Lcom/app/orsozoxi/MainActivity_Bible;->tafserBookId:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    .line 2290
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v5}, Lcom/app/orsozoxi/Beans/Ayat;->getBookNum()I

    move-result v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2292
    :goto_0
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_a

    .line 2296
    :try_start_0
    new-instance v4, Ljava/io/InputStreamReader;

    new-instance v5, Ljava/io/FileInputStream;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const-string/jumbo v2, "utf-8"

    invoke-direct {v4, v5, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 2298
    new-instance v2, Ljava/io/BufferedReader;

    invoke-direct {v2, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v4, v0

    .line 2301
    :goto_1
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 2303
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 2305
    :cond_2
    const-string v2, "orso3"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    move-exception v2

    goto :goto_2

    :catch_1
    move-exception v2

    move-object v4, v0

    .line 2308
    :goto_2
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 2310
    :goto_3
    invoke-virtual {v4, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_a

    .line 2311
    array-length v4, v2

    if-lez v4, :cond_a

    move-object v5, v0

    move v4, v6

    .line 2316
    :goto_4
    array-length v7, v2

    if-ge v4, v7, :cond_4

    .line 2317
    aget-object v7, v2, v4

    const-string v8, "+"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 2318
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v5, v0

    goto :goto_5

    .line 2321
    :cond_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v5, v2, v4

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 2324
    :cond_4
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move v4, v6

    .line 2325
    :goto_6
    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_8

    move v5, v6

    move v7, v5

    .line 2327
    :goto_7
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v5, v8, :cond_6

    .line 2328
    iget-object v8, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v8}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v8

    sub-int/2addr v8, v3

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v8, v9, :cond_5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    iget-object v9, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    .line 2329
    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v9}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v9

    sub-int/2addr v9, v3

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    .line 2328
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    move v7, v3

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    :cond_6
    if-nez v7, :cond_7

    .line 2333
    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v5}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v5

    sub-int/2addr v5, v3

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v5, v7, :cond_7

    .line 2334
    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    .line 2335
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v5}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v5

    sub-int/2addr v5, v3

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 2334
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 2339
    :cond_8
    :goto_8
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v6, v1, :cond_9

    .line 2340
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    .line 2342
    :cond_9
    new-instance p1, Landroid/content/Intent;

    const-class v1, Lcom/app/orsozoxi/TafserActivity;

    invoke-direct {p1, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2344
    const-string/jumbo v1, "tafser"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2345
    const-string/jumbo v0, "tafserList"

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 2346
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0x7f12047c

    .line 2348
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 2350
    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 2353
    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v1

    .line 2354
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2346
    const-string/jumbo v1, "title"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2355
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->startActivity(Landroid/content/Intent;)V

    :cond_a
    return-void
.end method

.method synthetic lambda$init$2$com-app-orsozoxi-MainActivity_Bible()Ljava/lang/Boolean;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    const/4 v0, 0x0

    .line 2885
    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->safr:Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    .line 2886
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->selectedBookIDSH:I

    invoke-direct {p0, v0, v1}, Lcom/app/orsozoxi/MainActivity_Bible;->readExcelFileType(Landroid/content/Context;I)V

    const/4 v0, 0x0

    .line 2887
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$init$3$com-app-orsozoxi-MainActivity_Bible(Ljava/lang/Boolean;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2893
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {p1}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    .line 2896
    new-instance v0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible;->legendList:Ljava/util/List;

    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    iget v6, p0, Lcom/app/orsozoxi/MainActivity_Bible;->currentayah:I

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible;->safr:Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    iget-boolean v8, p0, Lcom/app/orsozoxi/MainActivity_Bible;->isShawahed:Z

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 2898
    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v9

    const v2, 0x7f0c0165

    move-object v1, p0

    invoke-direct/range {v0 .. v9}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;-><init>(Landroid/app/Activity;ILjava/util/List;[Ljava/lang/String;Ljava/util/ArrayList;ILcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;ZI)V

    iput-object v0, v1, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    .line 2899
    iget-object p1, v1, Lcom/app/orsozoxi/MainActivity_Bible;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 2900
    iget-object p1, v1, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->notifyDataSetChanged()V

    const p1, 0x7f0904df

    .line 2903
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const/4 v0, 0x0

    .line 2904
    invoke-virtual {p1, v0, v0}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    return-void
.end method

.method public loadTextFile(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2866
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    .line 2867
    new-array v1, v1, [B

    .line 2869
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    .line 2870
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 2871
    :cond_0
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF8"

    invoke-direct {p1, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 3615
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    sparse-switch p1, :sswitch_data_0

    return-void

    .line 3663
    :sswitch_0
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 3664
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->tafserForBible()V

    return-void

    .line 3667
    :sswitch_1
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu2:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 3668
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/app/orsozoxi/ShowHighlightsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 3669
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 3640
    :sswitch_2
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu2:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 3642
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/16 p1, 0xa

    .line 3648
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->share(I)V

    return-void

    .line 3644
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f120214

    .line 3643
    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 3646
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 3680
    :sswitch_3
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 3681
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/app/orsozoxi/SearchActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 3683
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 3672
    :sswitch_4
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    const/4 p1, 0x3

    .line 3673
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->share(I)V

    return-void

    .line 3655
    :sswitch_5
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 3656
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->introSpin:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->performClick()Z

    return-void

    .line 3630
    :sswitch_6
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu2:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 3631
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 p1, 0x2

    .line 3637
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->share(I)V

    return-void

    .line 3633
    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f120213

    .line 3632
    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 3635
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 3659
    :sswitch_7
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 3660
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->englishBible()V

    return-void

    .line 3676
    :sswitch_8
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu2:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 3677
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->copyAll()V

    return-void

    .line 3618
    :sswitch_9
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu2:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 3620
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_4

    goto :goto_2

    :cond_4
    const/4 p1, 0x7

    .line 3626
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->share(I)V

    return-void

    .line 3622
    :cond_5
    :goto_2
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f120212

    .line 3621
    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 3624
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 3651
    :sswitch_a
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 3652
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->asksSpin:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->performClick()Z

    return-void

    .line 3686
    :sswitch_b
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getLink()V

    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f0900c5 -> :sswitch_b
        0x7f09019c -> :sswitch_a
        0x7f09019d -> :sswitch_9
        0x7f09019e -> :sswitch_8
        0x7f09019f -> :sswitch_7
        0x7f0901a1 -> :sswitch_6
        0x7f0901a2 -> :sswitch_5
        0x7f0901a4 -> :sswitch_4
        0x7f0901a5 -> :sswitch_3
        0x7f0901a6 -> :sswitch_2
        0x7f0901a8 -> :sswitch_1
        0x7f0901a9 -> :sswitch_0
    .end sparse-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 196
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0021

    .line 197
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->setContentView(I)V

    .line 200
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/MainActivity_Bible$1;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/MainActivity_Bible$1;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;Z)V

    invoke-virtual {p1, p0, v0}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    const p1, 0x7f0903a1

    .line 226
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->shawahedCheckBox:Landroid/widget/CheckBox;

    .line 228
    new-instance p1, Landroid/view/GestureDetector;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/app/orsozoxi/MainActivity_Bible$SwipeDetector;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;Lcom/app/orsozoxi/MainActivity_Bible$1;)V

    invoke-direct {p1, v0}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->gestureDetector2:Landroid/view/GestureDetector;

    const p1, 0x7f0904df

    .line 231
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const v0, 0x7f0903d5

    .line 233
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;

    .line 234
    invoke-static {v0, p1}, Lcom/hieupt/android/standalonescrollbar/ViewExtensionsKt;->attachTo(Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;)V

    .line 237
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v0, p0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 238
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v2, 0x7f080091

    if-eqz v0, :cond_1

    .line 241
    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v0

    if-nez v0, :cond_0

    .line 242
    invoke-virtual {p1, v2}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    goto :goto_0

    .line 244
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->shawahedCheckBox:Landroid/widget/CheckBox;

    const-string v0, "#000000"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setTextColor(I)V

    goto :goto_0

    .line 247
    :cond_1
    invoke-virtual {p1, v2}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    :goto_0
    const p1, 0x7f0900cb

    .line 249
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->playmusic:Landroid/widget/Button;

    const/4 v0, 0x0

    .line 250
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 251
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v2, 0x7f110005

    invoke-static {p1, v2}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mp:Landroid/media/MediaPlayer;

    .line 252
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->playmusic:Landroid/widget/Button;

    const v2, 0x7f0800ad

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 253
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->playmusic:Landroid/widget/Button;

    new-instance v2, Lcom/app/orsozoxi/MainActivity_Bible$2;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivity_Bible$2;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;)V

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900d4

    .line 272
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 275
    new-instance v2, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v2, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    iput-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->slide_me:Lcom/navdrawer/SimpleSideDrawer;

    const v3, 0x7f0c00bd

    .line 276
    invoke-virtual {v2, v3}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    .line 278
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 280
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v2, 0x7f0904be

    .line 282
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f0900c1

    .line 286
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 287
    invoke-virtual {v3, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 289
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 290
    const-string v4, "isOld"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    if-eqz v1, :cond_2

    const v1, 0x7f12046a

    .line 295
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f120469

    .line 296
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_2
    const v1, 0x7f120468

    .line 300
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f12046b

    .line 301
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    const v1, 0x7f090245

    .line 306
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 307
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v5, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v4, v5}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 310
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 311
    new-instance v1, Lcom/app/orsozoxi/MainActivity_Bible$3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_Bible$3;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 319
    iput-object p0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ctx:Landroid/content/Context;

    .line 320
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/app/orsozoxi/MainActivity_Bible$4;

    invoke-direct {v1, p0, v3, v0}, Lcom/app/orsozoxi/MainActivity_Bible$4;-><init>(Lcom/app/orsozoxi/MainActivity_Bible;Landroid/widget/Button;Landroid/content/Intent;)V

    const-wide/16 v2, 0xc8

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 1099
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 1100
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1101
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 1102
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 1104
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHwAudioPlayerManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;

    if-eqz v0, :cond_1

    .line 1105
    invoke-virtual {v0}, Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;->stop()V

    .line 1106
    :cond_1
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 2090
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2

    .line 2136
    invoke-super {p0, p1, p2, p3}, Lcom/app/orsozoxi/BaseActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/4 p1, 0x0

    .line 2137
    aget v0, p3, p1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    aget v0, p3, v0

    if-nez v0, :cond_0

    .line 2138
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

    .line 2140
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_Bible;->manageData()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 1450
    invoke-static {p0}, Lcom/app/orsozoxi/AppLeftSlider;->setCurrentActivity(Landroid/app/Activity;)V

    .line 1451
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onResume()V

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 1111
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onStop()V

    .line 1112
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 1113
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1114
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 1115
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 1118
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHwAudioPlayerManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;

    if-eqz v0, :cond_1

    .line 1119
    invoke-virtual {v0}, Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;->stop()V

    :cond_1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 1483
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->gestureDetector2:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public playSong()V
    .locals 3

    .line 2365
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    const v1, 0x7f0800b0

    const v2, 0x7f0900c5

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2366
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 2367
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 2368
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 2369
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 2372
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHwAudioPlayerManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2373
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mHwAudioPlayerManager:Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;

    invoke-virtual {v0}, Lcom/huawei/hms/audiokit/player/manager/HwAudioPlayerManager;->stop()V

    .line 2374
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 2375
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 2380
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mp:Landroid/media/MediaPlayer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 2381
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 2382
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->playmusic:Landroid/widget/Button;

    const v1, 0x7f0800ad

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 2386
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 2384
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public setspinnn([Ljava/lang/String;)V
    .locals 2

    .line 911
    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x7f0c0069

    invoke-direct {v0, p0, v1, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->adapterglav:Landroid/widget/ArrayAdapter;

    const p1, 0x7f0c0173

    .line 914
    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 915
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->adapterglav:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 916
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    const v0, 0x7f12005a

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public share(I)V
    .locals 10

    .line 946
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    iget v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->pos:I

    invoke-interface {v0, v1}, Landroid/widget/ListAdapter;->getItemId(I)J

    .line 949
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    const-string v1, ":"

    const-string v2, " "

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string v5, ""

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ne v0, v4, :cond_0

    .line 951
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v5}, Lcom/app/orsozoxi/Beans/Ayat;->getAyah()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v5}, Lcom/app/orsozoxi/Beans/Ayat;->getBookId()I

    move-result v5

    aget-object v2, v2, v5

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v2}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    .line 952
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Beans/Ayat;->getBookNum()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_6

    .line 954
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, v4, :cond_8

    move v0, v3

    move-object v6, v5

    .line 955
    :goto_0
    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v0, v7, :cond_1

    .line 956
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v6}, Lcom/app/orsozoxi/Beans/Ayat;->getAyah()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 960
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v4

    :goto_1
    if-ltz v0, :cond_6

    .line 961
    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    add-int/lit8 v8, v0, 0x1

    if-le v7, v8, :cond_5

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v7

    add-int/2addr v7, v4

    iget-object v9, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v8}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v8

    if-eq v7, v8, :cond_5

    .line 972
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v7, ","

    if-le v0, v4, :cond_3

    .line 974
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v4

    :goto_2
    if-ltz v0, :cond_7

    if-nez v0, :cond_2

    .line 976
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v5}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_3

    .line 978
    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v5}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_3
    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    .line 983
    :cond_3
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v4

    :goto_4
    if-ltz v0, :cond_7

    if-nez v0, :cond_4

    .line 985
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v5}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_5

    .line 987
    :cond_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v5}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_5
    add-int/lit8 v0, v0, -0x1

    goto :goto_4

    :cond_5
    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_1

    .line 970
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    sub-int/2addr v7, v4

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v5}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "-"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v5}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 990
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    iget-object v6, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v6}, Lcom/app/orsozoxi/Beans/Ayat;->getBookId()I

    move-result v6

    aget-object v2, v2, v6

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    .line 991
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Beans/Ayat;->getBookNum()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_8
    :goto_6
    const/4 v0, 0x2

    if-ne p1, v0, :cond_10

    .line 1001
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_f

    .line 1003
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v0, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 1004
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/highlightAyat;

    if-eqz p1, :cond_9

    .line 1007
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/highlightAyat;->getAyat()Ljava/util/ArrayList;

    move-result-object p1

    goto :goto_7

    .line 1011
    :cond_9
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :goto_7
    move v0, v3

    .line 1013
    :goto_8
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_d

    .line 1014
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->legendList:Ljava/util/List;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible;->ayat:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/Beans/Ayat;

    invoke-virtual {v2}, Lcom/app/orsozoxi/Beans/Ayat;->getAyahNum()I

    move-result v2

    sub-int/2addr v2, v4

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Beans/Bible;

    .line 1015
    invoke-virtual {v1}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v1

    move v2, v3

    move v5, v2

    .line 1018
    :goto_9
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v2, v6, :cond_b

    .line 1020
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 1022
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move v5, v4

    :cond_a
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_b
    if-nez v5, :cond_c

    .line 1027
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 1030
    :cond_d
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 1031
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/highlightAyat;

    if-eqz v0, :cond_e

    .line 1034
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 1035
    new-instance v1, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/highlightAyat;-><init>()V

    .line 1036
    invoke-virtual {v1, p1}, Lcom/app/orsozoxi/Beans/highlightAyat;->setAyat(Ljava/util/ArrayList;)V

    .line 1037
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    goto :goto_a

    .line 1041
    :cond_e
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 1042
    new-instance v1, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v1}, Lcom/app/orsozoxi/Beans/highlightAyat;-><init>()V

    .line 1043
    invoke-virtual {v1, p1}, Lcom/app/orsozoxi/Beans/highlightAyat;->setAyat(Ljava/util/ArrayList;)V

    .line 1044
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    .line 1047
    :cond_f
    :goto_a
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->notifyDataSetChanged()V

    return-void

    :cond_10
    const/4 v0, 0x3

    if-ne p1, v0, :cond_14

    .line 1050
    iget-boolean p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    const-string/jumbo v0, "spliter_empty"

    const-string/jumbo v1, "spliter_hasone"

    const-string v2, "+"

    if-nez p1, :cond_12

    .line 1051
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterNew:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;->open()Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    .line 1052
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    add-int/lit8 p1, p1, 0x2e

    .line 1053
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterNew:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    invoke-virtual {v3}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;->fetchcount()I

    move-result v3

    if-nez v3, :cond_11

    .line 1054
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 1055
    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1054
    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1056
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterNew:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 1057
    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1056
    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;->insert(Ljava/lang/String;)J

    .line 1058
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterNew:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;->close()V

    return-void

    .line 1060
    :cond_11
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 1061
    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1060
    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1062
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterNew:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;->deleteall()V

    .line 1063
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterNew:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 1064
    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1063
    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;->insert(Ljava/lang/String;)J

    .line 1065
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterNew:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;->close()V

    return-void

    .line 1068
    :cond_12
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterOld:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->open()Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

    .line 1069
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterOld:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->fetchcount()I

    move-result p1

    if-nez p1, :cond_13

    .line 1070
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 1071
    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 1072
    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1070
    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1073
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterOld:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 1074
    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1073
    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->insert(Ljava/lang/String;)J

    .line 1075
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterOld:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->close()V

    return-void

    .line 1077
    :cond_13
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 1078
    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 1079
    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1077
    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1080
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterOld:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->deleteall()V

    .line 1081
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterOld:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 1082
    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1081
    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->insert(Ljava/lang/String;)J

    .line 1083
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarkAdapterOld:Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->close()V

    return-void

    :cond_14
    const/4 v0, 0x7

    if-ne p1, v0, :cond_15

    .line 1087
    invoke-static {p0, v5}, Lcom/app/orsozoxi/app;->copyText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :cond_15
    const/16 v0, 0xa

    if-ne p1, v0, :cond_16

    .line 1091
    invoke-static {p0, v5}, Lcom/app/orsozoxi/app;->shareText(Landroid/app/Activity;Ljava/lang/String;)V

    :cond_16
    return-void
.end method

.method public updatelistOld(II)V
    .locals 83

    move-object/from16 v1, p0

    move/from16 v0, p1

    const-string v2, "mybible/old/46-Makabyeen2/"

    const-string v3, "mybible/old/45-Makabyeen1/"

    const-string v4, "mybible/old/44-Malakhy/"

    const-string v5, "mybible/old/43-Zakaria/"

    const-string v6, "mybible/old/42-Heggi/"

    const-string v7, "mybible/old/41-Saphnia/"

    const-string v8, "mybible/old/40-Habakouk/"

    const-string v9, "mybible/old/39-Na7oum/"

    const-string v10, "mybible/old/38-Mikha/"

    const-string v11, "mybible/old/37-Younan/"

    const-string v12, "mybible/old/36-Obadiah/"

    const-string v13, "mybible/old/35-Amous/"

    const-string v14, "mybible/new/73-RoyaYou7ana/"

    const-string v15, "mybible/old/34-Uoyel/"

    move-object/from16 v16, v14

    const-string v14, "mybible/new/72-Yahouza/"

    move-object/from16 v17, v14

    const-string v14, "mybible/old/33-Hosa3/"

    move-object/from16 v18, v2

    const-string v2, "mybible/new/71-You7ana3/"

    move-object/from16 v19, v2

    const-string v2, "mybible/old/32-Daniel/"

    move-object/from16 v20, v3

    const-string v3, "mybible/new/70-You7ana2/"

    move-object/from16 v21, v3

    const-string v3, "mybible/old/31-Ezkial/"

    move-object/from16 v22, v4

    const-string v4, "mybible/new/69-You7ana1/"

    move-object/from16 v23, v4

    const-string v4, "mybible/old/30-Baroo5/"

    move-object/from16 v24, v5

    const-string v5, "mybible/new/68-Botros2/"

    move-object/from16 v25, v5

    const-string v5, "mybible/old/29-MarasyArmya/"

    move-object/from16 v26, v6

    const-string v6, "mybible/new/67-Botros1/"

    move-object/from16 v27, v6

    const-string v6, "mybible/old/28-Armya/"

    move-object/from16 v28, v7

    const-string v7, "mybible/new/66-Yaquob/"

    move-object/from16 v29, v7

    const-string v7, "mybible/old/27-Ash3ya/"

    move-object/from16 v30, v8

    const-string v8, "mybible/new/65-Abranyen/"

    move-object/from16 v31, v8

    const-string v8, "mybible/old/26-Yasho3EbnSira5/"

    move-object/from16 v32, v9

    const-string v9, "mybible/new/64-Philimon/"

    move-object/from16 v33, v9

    const-string v9, "mybible/old/25-7ekma/"

    move-object/from16 v34, v10

    const-string v10, "mybible/new/63-Titues/"

    move-object/from16 v35, v10

    const-string v10, "mybible/old/24-NashedElAnshad/"

    move-object/from16 v36, v11

    const-string v11, "mybible/new/62-Timosawes2/"

    move-object/from16 v37, v11

    const-string v11, "mybible/old/23-Gam3a/"

    move-object/from16 v38, v12

    const-string v12, "mybible/new/61-Timosawes1/"

    move-object/from16 v39, v12

    const-string v12, "mybible/old/22-Amsal/"

    move-object/from16 v40, v13

    const-string v13, "mybible/new/60-Tsaloneky2/"

    move-object/from16 v41, v13

    const-string v13, "mybible/old/21-Psalms/"

    move-object/from16 v42, v15

    const-string v15, "mybible/new/59-Tsaloneky1/"

    move-object/from16 v43, v15

    const-string v15, "mybible/old/20-Ayob/"

    move-object/from16 v44, v14

    const-string v14, "mybible/new/58-Kolosy/"

    move-object/from16 v45, v14

    const-string v14, "mybible/old/19-Aster/"

    move-object/from16 v46, v2

    const-string v2, "mybible/new/57-Philipy/"

    move-object/from16 v47, v2

    const-string v2, "mybible/old/18-Yahodet/"

    move-object/from16 v48, v3

    const-string v3, "mybible/new/56-Afasos/"

    move-object/from16 v49, v3

    const-string v3, "mybible/old/17-Tobya/"

    move-object/from16 v50, v4

    const-string v4, "mybible/new/55-Ghalatia/"

    move-object/from16 v51, v4

    const-string v4, "mybible/old/16-Na7amya/"

    move-object/from16 v52, v5

    const-string v5, "mybible/new/54-Koronsos2/"

    move-object/from16 v53, v5

    const-string v5, "mybible/old/15-Ezra/"

    move-object/from16 v54, v6

    const-string v6, "mybible/new/53-Koronsos1/"

    move-object/from16 v55, v6

    const-string v6, "mybible/old/14-AkhbarAyam2/"

    move-object/from16 v56, v7

    const-string v7, "mybible/new/52-Romia/"

    move-object/from16 v57, v7

    const-string v7, "mybible/old/13-AkhbarAyam1/"

    move-object/from16 v58, v8

    const-string v8, "mybible/new/51-A3mal/"

    move-object/from16 v59, v8

    const-string v8, "mybible/old/12-Mlokk2/"

    move-object/from16 v60, v9

    const-string v9, "mybible/new/50-Yo7ana/"

    move-object/from16 v61, v9

    const-string v9, "mybible/old/11-Mlokk1/"

    move-object/from16 v62, v10

    const-string v10, "mybible/new/49-Loka/"

    move-object/from16 v63, v10

    const-string v10, "mybible/old/10-Samuel2/"

    move-object/from16 v64, v11

    const-string v11, "mybible/new/48-Morkos/"

    move-object/from16 v65, v11

    const-string v11, "mybible/old/09-Samuel1/"

    move-object/from16 v66, v12

    const-string v12, "mybible/new/47-Matta/"

    move-object/from16 v67, v12

    const-string v12, "mybible/old/08-Ra3os/"

    move-object/from16 v68, v13

    const-string v13, "mybible/old/07-Kodah/"

    move-object/from16 v69, v15

    const-string v15, "mybible/old/06-Yasho3/"

    move-object/from16 v70, v14

    const-string v14, "mybible/old/05-Tasnya/"

    move-object/from16 v71, v2

    const-string v2, "mybible/old/04-Addad/"

    move-object/from16 v72, v3

    const-string v3, "mybible/old/03-Laween/"

    move-object/from16 v73, v4

    const-string v4, "mybible/old/02-Khrog/"

    move-object/from16 v74, v5

    const-string v5, "mybible/old/01-Takwen/"

    move-object/from16 v75, v6

    const-string v6, "boo="

    move-object/from16 v76, v6

    .line 2507
    iget v6, v1, Lcom/app/orsozoxi/MainActivity_Bible;->counterr:I

    move/from16 v77, v6

    if-nez v77, :cond_0

    const/16 v78, 0x1

    add-int/lit8 v6, v77, 0x1

    .line 2508
    iput v6, v1, Lcom/app/orsozoxi/MainActivity_Bible;->counterr:I

    goto :goto_0

    :cond_0
    const/16 v78, 0x1

    .line 2511
    iget-object v6, v1, Lcom/app/orsozoxi/MainActivity_Bible;->legendList:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->clear()V

    .line 2513
    :goto_0
    invoke-virtual {v1}, Lcom/app/orsozoxi/MainActivity_Bible;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    move-object/from16 v77, v6

    add-int/lit8 v6, p2, 0x1

    move-object/from16 v79, v7

    const/16 v80, 0x0

    .line 2517
    :try_start_0
    iget-boolean v7, v1, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v81, ""

    move/from16 v82, v7

    const-string v7, ".txt"

    if-eqz v82, :cond_2f

    if-nez v0, :cond_2

    .line 2522
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    :cond_1
    :goto_1
    move-object/from16 v2, v77

    move-object/from16 v0, v81

    goto/16 :goto_2

    :cond_2
    move/from16 v5, v78

    if-ne v0, v5, :cond_3

    .line 2526
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto :goto_1

    :cond_3
    const/4 v4, 0x2

    if-ne v0, v4, :cond_4

    .line 2530
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto :goto_1

    :cond_4
    const/4 v3, 0x3

    if-ne v0, v3, :cond_5

    .line 2534
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto :goto_1

    :cond_5
    const/4 v2, 0x4

    if-ne v0, v2, :cond_6

    .line 2538
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto :goto_1

    :cond_6
    const/4 v2, 0x5

    if-ne v0, v2, :cond_7

    .line 2542
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto :goto_1

    :cond_7
    const/4 v2, 0x6

    if-ne v0, v2, :cond_8

    .line 2546
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto :goto_1

    :cond_8
    const/4 v2, 0x7

    if-ne v0, v2, :cond_9

    .line 2550
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_9
    const/16 v2, 0x8

    if-ne v0, v2, :cond_a

    .line 2554
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_a
    const/16 v2, 0x9

    if-ne v0, v2, :cond_b

    .line 2558
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_b
    const/16 v2, 0xa

    if-ne v0, v2, :cond_c

    .line 2562
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_c
    const/16 v2, 0xb

    if-ne v0, v2, :cond_d

    .line 2566
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_d
    const/16 v2, 0xc

    if-ne v0, v2, :cond_e

    .line 2570
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v79

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_e
    const/16 v2, 0xd

    if-ne v0, v2, :cond_f

    .line 2574
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v75

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_f
    const/16 v2, 0xe

    if-ne v0, v2, :cond_10

    .line 2578
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v74

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_10
    const/16 v2, 0xf

    if-ne v0, v2, :cond_11

    .line 2582
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v73

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_11
    const/16 v2, 0x10

    if-ne v0, v2, :cond_12

    .line 2586
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v72

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_12
    const/16 v2, 0x11

    if-ne v0, v2, :cond_13

    .line 2590
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v71

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_13
    const/16 v2, 0x12

    if-ne v0, v2, :cond_14

    .line 2594
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v70

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_14
    const/16 v2, 0x13

    if-ne v0, v2, :cond_15

    .line 2598
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v69

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_15
    const/16 v2, 0x14

    if-ne v0, v2, :cond_16

    .line 2602
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v68

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_16
    const/16 v2, 0x15

    if-ne v0, v2, :cond_17

    .line 2606
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v66

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_17
    const/16 v2, 0x16

    if-ne v0, v2, :cond_18

    .line 2610
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v64

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_18
    const/16 v2, 0x17

    if-ne v0, v2, :cond_19

    .line 2614
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v62

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_19
    const/16 v2, 0x18

    if-ne v0, v2, :cond_1a

    .line 2618
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v60

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_1a
    const/16 v2, 0x19

    if-ne v0, v2, :cond_1b

    .line 2622
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v58

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_1b
    const/16 v2, 0x1a

    if-ne v0, v2, :cond_1c

    .line 2626
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v56

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_1c
    const/16 v2, 0x1b

    if-ne v0, v2, :cond_1d

    .line 2630
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v54

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_1d
    const/16 v2, 0x1c

    if-ne v0, v2, :cond_1e

    .line 2634
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v52

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_1e
    const/16 v2, 0x1d

    if-ne v0, v2, :cond_1f

    .line 2638
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v50

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_1f
    const/16 v2, 0x1e

    if-ne v0, v2, :cond_20

    .line 2642
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v48

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_20
    const/16 v2, 0x1f

    if-ne v0, v2, :cond_21

    .line 2646
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v46

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_21
    const/16 v2, 0x20

    if-ne v0, v2, :cond_22

    .line 2650
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v44

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_22
    const/16 v2, 0x21

    if-ne v0, v2, :cond_23

    .line 2654
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v42

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_23
    const/16 v2, 0x22

    if-ne v0, v2, :cond_24

    .line 2658
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v40

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_24
    const/16 v2, 0x23

    if-ne v0, v2, :cond_25

    .line 2662
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v38

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_25
    const/16 v2, 0x24

    if-ne v0, v2, :cond_26

    .line 2666
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v36

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_26
    const/16 v2, 0x25

    if-ne v0, v2, :cond_27

    .line 2670
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v34

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_27
    const/16 v2, 0x26

    if-ne v0, v2, :cond_28

    .line 2674
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v32

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_28
    const/16 v2, 0x27

    if-ne v0, v2, :cond_29

    .line 2678
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v30

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_29
    const/16 v2, 0x28

    if-ne v0, v2, :cond_2a

    .line 2682
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v28

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_2a
    const/16 v2, 0x29

    if-ne v0, v2, :cond_2b

    .line 2686
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v26

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_2b
    const/16 v2, 0x2a

    if-ne v0, v2, :cond_2c

    .line 2690
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v24

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_2c
    const/16 v2, 0x2b

    if-ne v0, v2, :cond_2d

    .line 2694
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v22

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_2d
    const/16 v2, 0x2c

    if-ne v0, v2, :cond_2e

    .line 2698
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v20

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    :cond_2e
    const/16 v2, 0x2d

    if-ne v0, v2, :cond_1

    .line 2702
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v18

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_1

    .line 2704
    :goto_2
    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    :goto_3
    move-object v2, v0

    goto/16 :goto_6

    :cond_2f
    move-object/from16 v2, v77

    .line 2708
    const-string v3, "bookind="

    new-instance v4, Ljava/lang/StringBuilder;

    move-object/from16 v5, v76

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v3, 0x2e

    if-ne v0, v3, :cond_31

    .line 2712
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v67

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    :cond_30
    :goto_4
    move-object/from16 v0, v81

    goto/16 :goto_5

    :cond_31
    const/16 v3, 0x2f

    if-ne v0, v3, :cond_32

    .line 2716
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v65

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto :goto_4

    :cond_32
    const/16 v3, 0x30

    if-ne v0, v3, :cond_33

    .line 2720
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v63

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto :goto_4

    :cond_33
    const/16 v3, 0x31

    if-ne v0, v3, :cond_34

    .line 2724
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v61

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto :goto_4

    :cond_34
    const/16 v3, 0x32

    if-ne v0, v3, :cond_35

    .line 2728
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v59

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto :goto_4

    :cond_35
    const/16 v3, 0x33

    if-ne v0, v3, :cond_36

    .line 2732
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v57

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto :goto_4

    :cond_36
    const/16 v3, 0x34

    if-ne v0, v3, :cond_37

    .line 2736
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v55

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_37
    const/16 v3, 0x35

    if-ne v0, v3, :cond_38

    .line 2740
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v53

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_38
    const/16 v3, 0x36

    if-ne v0, v3, :cond_39

    .line 2744
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v51

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_39
    const/16 v3, 0x37

    if-ne v0, v3, :cond_3a

    .line 2748
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v49

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_3a
    const/16 v3, 0x38

    if-ne v0, v3, :cond_3b

    .line 2752
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v47

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_3b
    const/16 v3, 0x39

    if-ne v0, v3, :cond_3c

    .line 2756
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v45

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_3c
    const/16 v3, 0x3a

    if-ne v0, v3, :cond_3d

    .line 2760
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v43

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_3d
    const/16 v3, 0x3b

    if-ne v0, v3, :cond_3e

    .line 2764
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v41

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_3e
    const/16 v3, 0x3c

    if-ne v0, v3, :cond_3f

    .line 2768
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v39

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_3f
    const/16 v3, 0x3d

    if-ne v0, v3, :cond_40

    .line 2772
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v37

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_40
    const/16 v3, 0x3e

    if-ne v0, v3, :cond_41

    .line 2776
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v35

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_41
    const/16 v3, 0x3f

    if-ne v0, v3, :cond_42

    .line 2780
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v33

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_42
    const/16 v3, 0x40

    if-ne v0, v3, :cond_43

    .line 2784
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v31

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_43
    const/16 v3, 0x41

    if-ne v0, v3, :cond_44

    .line 2788
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v29

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_44
    const/16 v3, 0x42

    if-ne v0, v3, :cond_45

    .line 2792
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v27

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_45
    const/16 v3, 0x43

    if-ne v0, v3, :cond_46

    .line 2796
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v25

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_46
    const/16 v3, 0x44

    if-ne v0, v3, :cond_47

    .line 2800
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v23

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_47
    const/16 v3, 0x45

    if-ne v0, v3, :cond_48

    .line 2804
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v21

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_48
    const/16 v3, 0x46

    if-ne v0, v3, :cond_49

    .line 2808
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v19

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_49
    const/16 v3, 0x47

    if-ne v0, v3, :cond_4a

    .line 2812
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v17

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    :cond_4a
    const/16 v3, 0x48

    if-ne v0, v3, :cond_30

    .line 2816
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v16

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v81

    goto/16 :goto_4

    .line 2818
    :goto_5
    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto/16 :goto_3

    .line 2821
    :goto_6
    :try_start_2
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->loadTextFile(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 2822
    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    .line 2823
    :goto_7
    array-length v4, v0

    if-ge v3, v4, :cond_4b

    .line 2824
    const-string v4, "orso"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ayah="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v0, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2825
    iget-object v4, v1, Lcom/app/orsozoxi/MainActivity_Bible;->legendList:Ljava/util/List;

    new-instance v5, Lcom/app/orsozoxi/Beans/Bible;

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aget-object v7, v0, v3

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Lcom/app/orsozoxi/Beans/Bible;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_4b
    if-eqz v2, :cond_4c

    .line 2833
    :try_start_3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_9

    :catchall_0
    move-exception v0

    move-object/from16 v80, v2

    goto/16 :goto_b

    :catch_0
    move-exception v0

    move-object/from16 v80, v2

    goto :goto_8

    :catchall_1
    move-exception v0

    goto/16 :goto_b

    :catch_1
    move-exception v0

    .line 2829
    :goto_8
    :try_start_4
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v80, :cond_4c

    .line 2833
    :try_start_5
    invoke-virtual/range {v80 .. v80}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    .line 2839
    :catch_2
    :cond_4c
    :goto_9
    new-instance v0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    iget-object v3, v1, Lcom/app/orsozoxi/MainActivity_Bible;->legendList:Ljava/util/List;

    iget-object v4, v1, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    iget-object v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    iget v6, v1, Lcom/app/orsozoxi/MainActivity_Bible;->currentayah:I

    iget-object v7, v1, Lcom/app/orsozoxi/MainActivity_Bible;->safr:Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    iget-boolean v8, v1, Lcom/app/orsozoxi/MainActivity_Bible;->isShawahed:Z

    iget-object v2, v1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 2841
    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v9

    const v2, 0x7f0c001d

    const/4 v10, 0x0

    invoke-direct/range {v0 .. v9}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;-><init>(Landroid/app/Activity;ILjava/util/List;[Ljava/lang/String;Ljava/util/ArrayList;ILcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;ZI)V

    iput-object v0, v1, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    .line 2842
    iget-object v2, v1, Lcom/app/orsozoxi/MainActivity_Bible;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 2843
    iget-object v0, v1, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->notifyDataSetChanged()V

    .line 2845
    iget-object v0, v1, Lcom/app/orsozoxi/MainActivity_Bible;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v0, v10}, Lcom/app/orsozoxi/Views/NonScrollListView;->setSelection(I)V

    const v0, 0x7f0904df

    .line 2848
    invoke-virtual {v1, v0}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    .line 2849
    invoke-virtual {v0, v10, v10}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    .line 2851
    new-instance v2, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v3, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v2, v1, v3}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 2852
    invoke-virtual {v2}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v3, 0x7f080091

    if-eqz v2, :cond_4e

    .line 2855
    invoke-virtual {v2}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v2

    if-nez v2, :cond_4d

    .line 2856
    invoke-virtual {v0, v3}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    goto :goto_a

    .line 2858
    :cond_4d
    iget-object v2, v1, Lcom/app/orsozoxi/MainActivity_Bible;->shawahedCheckBox:Landroid/widget/CheckBox;

    const-string v3, "#000000"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 2859
    const-string v2, "#ffffff"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundColor(I)V

    goto :goto_a

    .line 2863
    :cond_4e
    invoke-virtual {v0, v3}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->setBackgroundResource(I)V

    :goto_a
    return-void

    :goto_b
    if-eqz v80, :cond_4f

    .line 2833
    :try_start_6
    invoke-virtual/range {v80 .. v80}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    .line 2837
    :catch_3
    :cond_4f
    throw v0
.end method
