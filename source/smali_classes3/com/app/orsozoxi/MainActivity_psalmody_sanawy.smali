.class public Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;
.super Lcom/app/orsozoxi/BaseActivity;
.source "MainActivity_psalmody_sanawy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$SwipeDetector;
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

.field private gestureDetector2:Landroid/view/GestureDetector;

.field private idAndFontColumn:I

.field private isSanaksar:Z

.field private items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

.field itemsNum:[I

.field private kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

.field private kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

.field private listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

.field private loadingDialog:Landroid/app/ProgressDialog;

.field private mPsalmodySanawyReaders:Lcom/app/orsozoxi/PsalmodySanawyReaders;

.field private mTodayCalendar:Ljava/util/Calendar;

.field private mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;

.field private saintSavedList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/Saints;",
            ">;"
        }
    .end annotation
.end field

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

    .line 66
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 69
    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->itemsNum:[I

    const/4 v0, 0x0

    .line 71
    iput v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->idAndFontColumn:I

    const/4 v1, 0x1

    .line 72
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->titleColumn:I

    const/4 v1, 0x2

    .line 73
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->subTitleColumn:I

    const/4 v1, 0x3

    .line 74
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicColumn:I

    const/4 v1, 0x4

    .line 75
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicCopticColumn:I

    const/4 v1, 0x5

    .line 76
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->coptiColumn:I

    const/4 v1, 0x6

    .line 77
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->subTitleSaryColumn:I

    const/4 v1, 0x7

    .line 78
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicSaryColumn:I

    const/16 v1, 0x8

    .line 79
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicCopticSaryColumn:I

    const/16 v1, 0x9

    .line 80
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->coptiSaryColumn:I

    const/16 v1, 0xb

    .line 81
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->englishColumn:I

    .line 84
    const-string v1, ""

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->type:Ljava/lang/String;

    .line 86
    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->typePath:Ljava/lang/String;

    .line 320
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->specialData:Z

    .line 321
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->isSanaksar:Z

    .line 332
    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->xmlString:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)Lcom/app/orsozoxi/KholgayBeans/kholagyItem;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    return-object p0
.end method

.method static synthetic access$1000()Z
    .locals 1

    .line 66
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicAva:Z

    return v0
.end method

.method static synthetic access$1002(Z)Z
    .locals 0

    .line 66
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicAva:Z

    return p0
.end method

.method static synthetic access$1100(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->update()V

    return-void
.end method

.method static synthetic access$1200(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)Landroid/widget/CheckBox;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$1300()Z
    .locals 1

    .line 66
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->copAva:Z

    return v0
.end method

.method static synthetic access$1302(Z)Z
    .locals 0

    .line 66
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->copAva:Z

    return p0
.end method

.method static synthetic access$1400()Z
    .locals 1

    .line 66
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->araCopAva:Z

    return v0
.end method

.method static synthetic access$1402(Z)Z
    .locals 0

    .line 66
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->araCopAva:Z

    return p0
.end method

.method static synthetic access$1500()Z
    .locals 1

    .line 66
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->english:Z

    return v0
.end method

.method static synthetic access$1502(Z)Z
    .locals 0

    .line 66
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->english:Z

    return p0
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)Lcom/app/orsozoxi/Views/NonScrollListView;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->loadLa7n()V

    return-void
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)Z
    .locals 0

    .line 66
    iget-boolean p0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->foundArabicCoptic:Z

    return p0
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)Z
    .locals 0

    .line 66
    iget-boolean p0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->foundCoptic:Z

    return p0
.end method

.method static synthetic access$600(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)Z
    .locals 0

    .line 66
    iget-boolean p0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->foundEnglish:Z

    return p0
.end method

.method static synthetic access$700(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)Landroid/widget/CheckBox;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->copticBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$800(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)Landroid/widget/CheckBox;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicCopticBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$900(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)Landroid/widget/CheckBox;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->englishBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method private getCalendarForCurrentDay(Z)V
    .locals 4

    .line 859
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xb

    .line 860
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 861
    new-instance v2, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v2}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    if-eqz p1, :cond_0

    .line 863
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    const/16 v3, 0x11

    if-lt p1, v3, :cond_0

    .line 865
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    .line 866
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    .line 867
    new-instance v0, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v0}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    const/4 v1, 0x6

    .line 870
    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 869
    invoke-virtual {p1, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 873
    invoke-virtual {v0, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 872
    invoke-virtual {v0, v1, v2}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 875
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->mTodayCalendar:Ljava/util/Calendar;

    .line 876
    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    return-void

    .line 880
    :cond_0
    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->mTodayCalendar:Ljava/util/Calendar;

    .line 881
    iput-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    return-void
.end method

.method private getIdFromFloatCell(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 846
    const-string v0, ""

    if-eqz p1, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 849
    :cond_0
    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    float-to-int p1, p1

    .line 852
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    return-object v0
.end method

.method private getPsalmodyForAllEids(Landroid/content/Context;)V
    .locals 8

    .line 1041
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->typePath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 1043
    new-instance v0, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v0, p1}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 1046
    new-instance p1, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {p1, v0}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 v0, 0x0

    .line 1049
    invoke-virtual {p1, v0}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object p1

    .line 1051
    new-instance v0, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-direct {v0}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    .line 1052
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1053
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;-><init>()V

    .line 1055
    invoke-virtual {p1}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object p1

    .line 1056
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1057
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;-><init>()V

    .line 1058
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 1059
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object v2

    .line 1061
    :cond_0
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1062
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 1063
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

    .line 1064
    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1063
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1066
    const-string v4, "orsozoxi"

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    .line 1067
    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1066
    invoke-static {p0, v4, v5}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1069
    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v5

    iget v6, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->idAndFontColumn:I

    const/4 v7, 0x1

    if-ne v5, v6, :cond_1

    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-le v5, v7, :cond_1

    .line 1070
    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getIdFromFloatCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setId(Ljava/lang/String;)V

    goto :goto_1

    .line 1071
    :cond_1
    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v3

    iget v5, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->titleColumn:I

    if-ne v3, v5, :cond_0

    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v7, :cond_0

    .line 1072
    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setTitle(Ljava/lang/String;)V

    goto :goto_1

    .line 1076
    :cond_2
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 1078
    :cond_3
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->setKholagyIndexs(Ljava/util/ArrayList;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1080
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private getSelectedIndex(Landroid/content/Context;)V
    .locals 7

    .line 782
    const-string v0, "orsozoxi"

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->typePath:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 784
    new-instance v1, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v1, p1}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 787
    new-instance p1, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {p1, v1}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 v1, 0x0

    .line 790
    invoke-virtual {p1, v1}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object p1

    .line 792
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;-><init>()V

    iput-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    .line 793
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 794
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;-><init>()V

    .line 796
    invoke-virtual {p1}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object p1

    .line 802
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 804
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 807
    invoke-virtual {v3, v1}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v3, v1}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v4

    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 812
    new-instance v4, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-direct {v4}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;-><init>()V

    .line 814
    invoke-virtual {v3, v1}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-virtual {v3, v1}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v5

    invoke-virtual {v5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 816
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    .line 817
    invoke-virtual {v3, v1}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v6

    invoke-virtual {v6}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v6

    .line 816
    invoke-static {p0, v5, v6}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 818
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 820
    invoke-direct {p0, v5}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getIdFromFloatCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setId(Ljava/lang/String;)V

    :cond_1
    const/4 v5, 0x1

    .line 823
    invoke-virtual {v3, v5}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v3

    .line 824
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    .line 825
    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v3

    .line 824
    invoke-static {p0, v5, v3}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 826
    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setTitle(Ljava/lang/String;)V

    .line 828
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 836
    :cond_2
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {p1, v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->setKholagyIndexs(Ljava/util/ArrayList;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 839
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private getSelectedPsalmodyForDay(Landroid/content/Context;)V
    .locals 10

    .line 688
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->typePath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 690
    new-instance v0, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v0, p1}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 693
    new-instance p1, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {p1, v0}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 v0, 0x0

    .line 696
    invoke-virtual {p1, v0}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object p1

    .line 698
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    .line 699
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 700
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;-><init>()V

    .line 702
    invoke-virtual {p1}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object p1

    .line 703
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v1, :cond_0

    .line 704
    :try_start_1
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p1, v0

    move-object v2, p0

    goto/16 :goto_3

    :cond_0
    :goto_0
    move v1, v0

    move v2, v1

    .line 708
    :cond_1
    :goto_1
    :try_start_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    if-eqz v3, :cond_6

    const/4 v3, 0x1

    .line 710
    const-string v5, "orsozoxi"

    if-nez v1, :cond_4

    .line 714
    :try_start_3
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 715
    invoke-virtual {v1}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object v1

    .line 717
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 718
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 719
    const-string/jumbo v7, "tag"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Columnndex"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "Cell Value: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 720
    invoke-virtual {v6}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 719
    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 722
    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v7

    .line 723
    invoke-virtual {v6}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v8

    .line 722
    invoke-static {p0, v7, v8}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 725
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_2

    iget-object v8, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->mPsalmodySanawyReaders:Lcom/app/orsozoxi/PsalmodySanawyReaders;

    iget-object v8, v8, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 727
    invoke-virtual {v6}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v2

    :cond_3
    move v1, v3

    goto :goto_1

    .line 734
    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 737
    invoke-virtual {v6, v2}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v7

    if-eqz v7, :cond_1

    invoke-virtual {v6, v2}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v7

    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 739
    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v7

    .line 740
    invoke-virtual {v6, v2}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v8

    invoke-virtual {v8}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v8

    .line 739
    invoke-static {p0, v7, v8}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 741
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_1

    const-string v8, "1"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 743
    new-instance v7, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-direct {v7}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;-><init>()V

    .line 745
    invoke-virtual {v6, v0}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v8

    if-eqz v8, :cond_5

    invoke-virtual {v6, v0}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v8

    invoke-virtual {v8}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_5

    .line 747
    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v8

    .line 748
    invoke-virtual {v6, v0}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v9

    invoke-virtual {v9}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v9

    .line 747
    invoke-static {p0, v8, v9}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_5

    .line 749
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_5

    .line 751
    invoke-direct {p0, v8}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getIdFromFloatCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setId(Ljava/lang/String;)V

    .line 755
    :cond_5
    invoke-virtual {v6, v3}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v3

    .line 756
    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    .line 757
    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v3

    .line 756
    invoke-static {p0, v5, v3}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 758
    invoke-virtual {v7, v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setTitle(Ljava/lang/String;)V

    .line 760
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto/16 :goto_1

    .line 768
    :cond_6
    :try_start_4
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    sget v5, Lcom/app/orsozoxi/saints/SaintsHelper;->ZOXOLOGY:I

    const-string v6, "222"

    const-string v7, "psalmodySanawy/Saints_Doxology.xls"

    const-string v8, ""

    sget v9, Lcom/app/orsozoxi/saints/SaintsHelper;->ZOXOLOGY_SUB_APSALMODY_SANAWY:I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    move-object v2, p0

    :try_start_5
    invoke-static/range {v2 .. v9}, Lcom/app/orsozoxi/saints/SaintsHelper;->addSaintsToIndexes(Landroid/app/Activity;Lcom/ibm/icu/util/CopticCalendar;Ljava/util/ArrayList;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/util/ArrayList;

    move-result-object p1

    .line 770
    iget-object v0, v2, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->setKholagyIndexs(Ljava/util/ArrayList;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    return-void

    :catch_1
    move-exception v0

    goto :goto_2

    :catch_2
    move-exception v0

    move-object v2, p0

    :goto_2
    move-object p1, v0

    .line 774
    :goto_3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private init()V
    .locals 2

    const v0, 0x7f12035f

    .line 339
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 338
    invoke-static {p0, v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->showLoadingDialog(Landroid/app/Activity;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->loadingDialog:Landroid/app/ProgressDialog;

    .line 341
    new-instance v0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 372
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 373
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)V

    .line 374
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private listAssetFiles(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    .line 1225
    :try_start_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1226
    array-length v1, p1

    if-lez v1, :cond_2

    .line 1228
    array-length v1, p1

    move v2, v0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, p1, v2

    .line 1229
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

.method private loadLa7n()V
    .locals 2

    const v0, 0x7f12035f

    .line 427
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 426
    invoke-static {p0, v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->showLoadingDialog(Landroid/app/Activity;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->loadingDialog:Landroid/app/ProgressDialog;

    .line 429
    new-instance v0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$$ExternalSyntheticLambda2;-><init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 433
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 434
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$$ExternalSyntheticLambda3;-><init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)V

    .line 435
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private readExcelFile(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 7

    const-string p1, "psalmodySanawy/"

    .line 1088
    :try_start_0
    new-instance p4, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {p4}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object p4, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 1089
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    .line 1090
    new-instance v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 1092
    invoke-virtual {p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 1094
    new-instance p2, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {p2, p1}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 1097
    new-instance p1, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {p1, p2}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 p2, 0x0

    .line 1100
    invoke-virtual {p1, p2}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object p1

    .line 1102
    iput-boolean p2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->foundCoptic:Z

    iput-boolean p2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->foundArabicCoptic:Z

    iput-boolean p2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->foundArabic:Z

    iput-boolean p2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->foundEnglish:Z

    .line 1104
    invoke-virtual {p1}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object p1

    .line 1105
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_11

    .line 1107
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 1108
    invoke-virtual {p3}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object p3

    move v1, p2

    .line 1109
    :cond_1
    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10

    .line 1110
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 1114
    const-string v3, "orsozoxi"

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    .line 1115
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1114
    invoke-static {p0, v3, v4}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1117
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->idAndFontColumn:I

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

    .line 1118
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setNumber(Ljava/lang/String;)V

    goto :goto_1

    .line 1120
    :cond_2
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->idAndFontColumn:I

    if-ne v4, v5, :cond_5

    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getRowIndex()I

    move-result v4

    if-ne v4, v6, :cond_5

    .line 1122
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 1123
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

    .line 1128
    :cond_3
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3, v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    goto :goto_1

    .line 1125
    :cond_4
    :goto_2
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    goto :goto_1

    .line 1130
    :cond_5
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->titleColumn:I

    if-ne v4, v5, :cond_6

    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getRowIndex()I

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_6

    .line 1131
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setTitle(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 1133
    :cond_6
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->subTitleColumn:I

    if-ne v4, v5, :cond_7

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_7

    .line 1134
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1135
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 1136
    invoke-virtual {p4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1137
    new-instance v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    goto/16 :goto_1

    .line 1139
    :cond_7
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->subTitleColumn:I

    if-ne v4, v5, :cond_8

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_8

    .line 1140
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1141
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 1142
    invoke-virtual {p4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1143
    new-instance v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    goto/16 :goto_1

    .line 1145
    :cond_8
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->subTitleSaryColumn:I

    if-ne v4, v5, :cond_9

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_9

    .line 1146
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1147
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 1148
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1149
    invoke-virtual {p4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1150
    new-instance v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    goto/16 :goto_1

    .line 1152
    :cond_9
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicColumn:I

    if-ne v4, v5, :cond_a

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_a

    .line 1154
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicFound(Z)V

    .line 1155
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1156
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1157
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicText(Ljava/lang/String;)V

    :goto_3
    move v1, v6

    goto/16 :goto_1

    .line 1159
    :cond_a
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicCopticColumn:I

    if-ne v4, v5, :cond_b

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_b

    .line 1161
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

    .line 1162
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticFound(Z)V

    .line 1163
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1164
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1165
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticText(Ljava/lang/String;)V

    goto :goto_3

    .line 1167
    :cond_b
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->coptiColumn:I

    if-ne v4, v5, :cond_c

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_c

    .line 1169
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticFound(Z)V

    .line 1170
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1171
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1172
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticText(Ljava/lang/String;)V

    goto :goto_3

    .line 1174
    :cond_c
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicSaryColumn:I

    if-ne v4, v5, :cond_d

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_d

    .line 1176
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicFound(Z)V

    .line 1177
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1178
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1179
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicText(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 1181
    :cond_d
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicCopticSaryColumn:I

    if-ne v4, v5, :cond_e

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_e

    .line 1183
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticFound(Z)V

    .line 1184
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1185
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1186
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticText(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 1188
    :cond_e
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v4

    iget v5, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->coptiSaryColumn:I

    if-ne v4, v5, :cond_f

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v6, :cond_f

    .line 1190
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticFound(Z)V

    .line 1191
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1192
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1193
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticText(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 1195
    :cond_f
    invoke-virtual {v2}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v2

    iget v4, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->englishColumn:I

    if-ne v2, v4, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v6, :cond_1

    .line 1197
    invoke-virtual {v0, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setEnglishFound(Z)V

    .line 1198
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1199
    invoke-virtual {v0, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1200
    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setEnglishText(Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_10
    if-eqz v1, :cond_0

    .line 1206
    invoke-virtual {p4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1207
    new-instance p3, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {p3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    move-object v0, p3

    goto/16 :goto_0

    .line 1213
    :cond_11
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {p1, p4}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1215
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private update()V
    .locals 13

    .line 616
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    .line 618
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 623
    :cond_0
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v0

    .line 624
    const-string v1, "108"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "100"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_2

    .line 630
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicCopticBox:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 632
    sput-boolean v1, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->araCopAva:Z

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    move v0, v1

    .line 635
    :goto_0
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 637
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 639
    :goto_1
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 641
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isSary()Z

    move-result v2

    if-nez v2, :cond_3

    .line 642
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 646
    :cond_4
    new-instance v2, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 647
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v4

    sget-boolean v6, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicAva:Z

    sget-boolean v7, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->copAva:Z

    sget-boolean v8, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->araCopAva:Z

    sget-boolean v9, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->english:Z

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v10, 0x0

    move-object v3, p0

    invoke-direct/range {v2 .. v12}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v2, v3, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 649
    iget-object v1, v3, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    if-eqz v0, :cond_6

    .line 653
    sput-boolean v0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->araCopAva:Z

    return-void

    :cond_5
    :goto_2
    move-object v3, p0

    :cond_6
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 1249
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->gestureDetector2:Landroid/view/GestureDetector;

    if-eqz v0, :cond_0

    .line 1250
    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 1255
    :cond_0
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$init$0$com-app-orsozoxi-MainActivity_psalmody_sanawy()Ljava/lang/Boolean;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 342
    new-instance v0, Lcom/app/orsozoxi/PsalmodySanawyReaders;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/PsalmodySanawyReaders;-><init>(Landroid/app/Activity;Z)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->mPsalmodySanawyReaders:Lcom/app/orsozoxi/PsalmodySanawyReaders;

    .line 343
    invoke-direct {p0, v1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getCalendarForCurrentDay(Z)V

    .line 345
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Eiiiiiiiiiiid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->mPsalmodySanawyReaders:Lcom/app/orsozoxi/PsalmodySanawyReaders;

    iget-object v1, v1, Lcom/app/orsozoxi/PsalmodySanawyReaders;->eidName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "orso"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    const-string v0, "all"

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 348
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "psalmodySanawy/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "eid_index_file_name"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->typePath:Ljava/lang/String;

    .line 350
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getPsalmodyForAllEids(Landroid/content/Context;)V

    goto :goto_0

    .line 356
    :cond_0
    const-string/jumbo v0, "today"

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 358
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getSelectedPsalmodyForDay(Landroid/content/Context;)V

    goto :goto_0

    .line 360
    :cond_1
    const-string/jumbo v0, "zoxlogies"

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 361
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getSelectedIndex(Landroid/content/Context;)V

    goto :goto_0

    .line 363
    :cond_2
    const-string v0, "apsalies"

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 364
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getSelectedIndex(Landroid/content/Context;)V

    :cond_3
    :goto_0
    const/4 v0, 0x0

    .line 370
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$init$1$com-app-orsozoxi-MainActivity_psalmody_sanawy(Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 376
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {p1}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    .line 377
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->setSpinner(Lcom/app/orsozoxi/KholgayBeans/kholagyItem;)V

    return-void
.end method

.method synthetic lambda$loadLa7n$2$com-app-orsozoxi-MainActivity_psalmody_sanawy()Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 430
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->readData()V

    const/4 v0, 0x0

    .line 431
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$loadLa7n$3$com-app-orsozoxi-MainActivity_psalmody_sanawy(Ljava/lang/Boolean;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    const v0, 0x7f0904df

    .line 437
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const/4 v2, 0x0

    .line 438
    invoke-virtual {v0, v2, v2}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    .line 439
    iget-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->specialData:Z

    const-string v3, ""

    const/4 v4, 0x1

    if-eqz v0, :cond_1

    .line 441
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 443
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 444
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 445
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    iget-boolean v8, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->specialData:Z

    iget-boolean v9, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->isSanaksar:Z

    const/4 v10, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 446
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_0

    .line 450
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 451
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 452
    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 453
    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 454
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 455
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 456
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 457
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 458
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    iget-boolean v8, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->specialData:Z

    iget-boolean v9, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->isSanaksar:Z

    const/4 v10, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 459
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 462
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    return-void

    .line 466
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    .line 476
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_4

    .line 478
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 479
    :goto_1
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_3

    .line 481
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isSary()Z

    move-result v0

    if-nez v0, :cond_2

    .line 482
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 484
    :cond_3
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 485
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    sget-boolean v4, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicAva:Z

    sget-boolean v5, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->copAva:Z

    sget-boolean v6, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->araCopAva:Z

    sget-boolean v7, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->english:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 487
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_3

    .line 491
    :cond_4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 492
    new-instance v5, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 493
    invoke-virtual {v5, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 494
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 495
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 496
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3, v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 498
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 499
    :goto_2
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_6

    .line 501
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isSary()Z

    move-result v0

    if-nez v0, :cond_5

    .line 502
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 504
    :cond_6
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 505
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    sget-boolean v4, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicAva:Z

    sget-boolean v5, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->copAva:Z

    sget-boolean v6, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->araCopAva:Z

    sget-boolean v7, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->english:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 508
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 510
    :goto_3
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8

    .line 97
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 98
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f0c004d

    .line 100
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->setContentView(I)V

    .line 102
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string/jumbo v0, "type"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->type:Ljava/lang/String;

    const p1, 0x7f09049c

    .line 104
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    const v0, 0x7f120456

    .line 105
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    .line 107
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$SwipeDetector;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$SwipeDetector;-><init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$1;)V

    invoke-direct {v0, v1}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->gestureDetector2:Landroid/view/GestureDetector;

    const v0, 0x7f0904df

    .line 109
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const v1, 0x7f0903d5

    .line 111
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;

    .line 112
    invoke-static {v1, v0}, Lcom/hieupt/android/standalonescrollbar/ViewExtensionsKt;->attachTo(Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;)V

    const v0, 0x7f0900d4

    .line 114
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 115
    new-instance v1, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v1, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v3, 0x7f0c00bd

    .line 116
    invoke-virtual {v1, v3}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v3, 0x0

    .line 117
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 118
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v4, 0x7f090245

    .line 119
    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ExpandableListView;

    .line 120
    new-instance v5, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v6, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v7, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v5, p0, p0, v6, v7}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 122
    invoke-virtual {v4, v5}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 123
    new-instance v4, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$1;

    invoke-direct {v4, p0, v1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$1;-><init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/Beans/SaintPrefs;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 133
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/SaintPrefs;

    if-eqz v0, :cond_0

    .line 134
    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/SaintPrefs;->getSaintsList()Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 135
    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/SaintPrefs;->getSaintsList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->saintSavedList:Ljava/util/ArrayList;

    .line 139
    :cond_0
    const-string/jumbo v0, "today"

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 140
    const-string p1, "psalmodySanawy/the_year_all_index.xls"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->typePath:Ljava/lang/String;

    goto :goto_0

    .line 143
    :cond_1
    const-string/jumbo v0, "zoxlogies"

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 144
    const-string v0, "psalmodySanawy/all_zoxology_index.xls"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->typePath:Ljava/lang/String;

    const v0, 0x7f120477

    .line 145
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 148
    :cond_2
    const-string v0, "apsalies"

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 149
    const-string v0, "psalmodySanawy/all_ebsalya_index.xls"

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->typePath:Ljava/lang/String;

    const v0, 0x7f120454

    .line 150
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 153
    :cond_3
    const-string p1, "all"

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->type:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 155
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "psalmodySanawy/"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "eid_index_file_name"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->typePath:Ljava/lang/String;

    :cond_4
    :goto_0
    const/4 p1, 0x1

    .line 158
    invoke-static {p1}, Lcom/app/orsozoxi/KholgayBeans/KholagyAllow;->setAllowSary(Z)V

    const p1, 0x7f090421

    .line 159
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->spinner:Landroid/widget/Spinner;

    const p1, 0x7f09023a

    .line 160
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Views/NonScrollListView;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    .line 161
    invoke-virtual {p1, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 162
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {p1, v3}, Lcom/app/orsozoxi/Views/NonScrollListView;->setClickable(Z)V

    .line 163
    new-instance p1, Landroid/view/GestureDetector;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$SwipeDetector;

    invoke-direct {v0, p0, v2}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$SwipeDetector;-><init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$1;)V

    invoke-direct {p1, v0}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->gestureDetector2:Landroid/view/GestureDetector;

    .line 165
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->init()V

    const p1, 0x7f0900c0

    .line 167
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 168
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->spinner:Landroid/widget/Spinner;

    new-instance v1, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;

    invoke-direct {v1, p0, p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;-><init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;Landroid/widget/Button;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    const p1, 0x7f09039c

    .line 224
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicBox:Landroid/widget/CheckBox;

    const p1, 0x7f09039e

    .line 225
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->copticBox:Landroid/widget/CheckBox;

    const p1, 0x7f09039a

    .line 226
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicCopticBox:Landroid/widget/CheckBox;

    const p1, 0x7f09039f

    .line 227
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->englishBox:Landroid/widget/CheckBox;

    .line 228
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicBox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$3;-><init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)V

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 259
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->copticBox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$4;-><init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)V

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 281
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->arabicCopticBox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$5;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$5;-><init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)V

    .line 282
    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 299
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->englishBox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$6;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$6;-><init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)V

    .line 300
    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method public readData()V
    .locals 5

    const/4 v0, 0x0

    .line 324
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->isSanaksar:Z

    .line 325
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    .line 326
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->specialData:Z

    .line 328
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v1

    .line 329
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".xls"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->readExcelFile(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method public setSpinner(Lcom/app/orsozoxi/KholgayBeans/kholagyItem;)V
    .locals 3

    if-eqz p1, :cond_2

    .line 658
    invoke-virtual {p1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 660
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 661
    :goto_0
    invoke-virtual {p1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 662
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

    .line 664
    :cond_0
    new-instance p1, Landroid/widget/ArrayAdapter;

    const v1, 0x7f0c0174

    invoke-direct {p1, p0, v1, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->adapterglav:Landroid/widget/ArrayAdapter;

    const v0, 0x7f0c0173

    .line 667
    invoke-virtual {p1, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 669
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->spinner:Landroid/widget/Spinner;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->adapterglav:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 672
    const-string/jumbo p1, "zoxlogies"

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->type:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "apsalies"

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->type:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 674
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->performClick()Z

    :cond_2
    return-void
.end method
