.class public Lcom/app/orsozoxi/MainActivity_kholagy_baker;
.super Lcom/app/orsozoxi/BaseActivity;
.source "MainActivity_kholagy_baker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/MainActivity_kholagy_baker$SwipeDetector;
    }
.end annotation


# static fields
.field static final DATE_DIALOG_ID:I = 0x3e7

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

.field private datePickerListener:Landroid/app/DatePickerDialog$OnDateSetListener;

.field private dayy:I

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

.field private kat:Lcom/app/orsozoxi/katamarsReaders;

.field private katamarasExcelSpecialData:Z

.field private kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

.field private kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

.field private listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

.field private loadingDialog:Landroid/app/ProgressDialog;

.field private mBakerAshyaReaders:Lcom/app/orsozoxi/BakeAshyarReaders;

.field private mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;

.field private monthh:I

.field private saintSavedList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/Saints;",
            ">;"
        }
    .end annotation
.end field

.field private salwatSarya:Landroid/widget/CheckBox;

.field private specialData:Z

.field spinner:Landroid/widget/Spinner;

.field private subTitleColumn:I

.field private subTitleSaryColumn:I

.field private titleColumn:I

.field private type:Ljava/lang/String;

.field private typePath:Ljava/lang/String;

.field xmlString:Ljava/lang/String;

.field private yearr:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 70
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 73
    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->itemsNum:[I

    const/4 v0, 0x0

    .line 75
    iput v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->idAndFontColumn:I

    const/4 v1, 0x1

    .line 76
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->titleColumn:I

    const/4 v1, 0x2

    .line 77
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->subTitleColumn:I

    const/4 v1, 0x3

    .line 78
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicColumn:I

    const/4 v1, 0x4

    .line 79
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicCopticColumn:I

    const/4 v1, 0x5

    .line 80
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->coptiColumn:I

    const/4 v1, 0x6

    .line 81
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->subTitleSaryColumn:I

    const/4 v1, 0x7

    .line 82
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicSaryColumn:I

    const/16 v1, 0x8

    .line 83
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicCopticSaryColumn:I

    const/16 v1, 0x9

    .line 84
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->coptiSaryColumn:I

    const/16 v1, 0xb

    .line 85
    iput v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->englishColumn:I

    .line 88
    const-string v1, ""

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->type:Ljava/lang/String;

    .line 90
    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->typePath:Ljava/lang/String;

    .line 308
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->specialData:Z

    .line 309
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->isSanaksar:Z

    .line 311
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->katamarasExcelSpecialData:Z

    .line 501
    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->xmlString:Ljava/lang/String;

    .line 1381
    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$9;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->datePickerListener:Landroid/app/DatePickerDialog$OnDateSetListener;

    return-void
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Lcom/app/orsozoxi/KholgayBeans/kholagyItem;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    return-object p0
.end method

.method static synthetic access$1000()Z
    .locals 1

    .line 70
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicAva:Z

    return v0
.end method

.method static synthetic access$1002(Z)Z
    .locals 0

    .line 70
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicAva:Z

    return p0
.end method

.method static synthetic access$1100(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->update()V

    return-void
.end method

.method static synthetic access$1200(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Landroid/widget/CheckBox;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$1300()Z
    .locals 1

    .line 70
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->copAva:Z

    return v0
.end method

.method static synthetic access$1302(Z)Z
    .locals 0

    .line 70
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->copAva:Z

    return p0
.end method

.method static synthetic access$1400()Z
    .locals 1

    .line 70
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->araCopAva:Z

    return v0
.end method

.method static synthetic access$1402(Z)Z
    .locals 0

    .line 70
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->araCopAva:Z

    return p0
.end method

.method static synthetic access$1500()Z
    .locals 1

    .line 70
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->english:Z

    return v0
.end method

.method static synthetic access$1502(Z)Z
    .locals 0

    .line 70
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->english:Z

    return p0
.end method

.method static synthetic access$1602(Z)Z
    .locals 0

    .line 70
    sput-boolean p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->salwatSary:Z

    return p0
.end method

.method static synthetic access$1700(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)I
    .locals 0

    .line 70
    iget p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->yearr:I

    return p0
.end method

.method static synthetic access$1702(Lcom/app/orsozoxi/MainActivity_kholagy_baker;I)I
    .locals 0

    .line 70
    iput p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->yearr:I

    return p1
.end method

.method static synthetic access$1800(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)I
    .locals 0

    .line 70
    iget p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->monthh:I

    return p0
.end method

.method static synthetic access$1802(Lcom/app/orsozoxi/MainActivity_kholagy_baker;I)I
    .locals 0

    .line 70
    iput p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->monthh:I

    return p1
.end method

.method static synthetic access$1900(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)I
    .locals 0

    .line 70
    iget p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->dayy:I

    return p0
.end method

.method static synthetic access$1902(Lcom/app/orsozoxi/MainActivity_kholagy_baker;I)I
    .locals 0

    .line 70
    iput p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->dayy:I

    return p1
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Lcom/app/orsozoxi/Views/NonScrollListView;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Landroid/app/ProgressDialog;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->loadingDialog:Landroid/app/ProgressDialog;

    return-object p0
.end method

.method static synthetic access$2002(Lcom/app/orsozoxi/MainActivity_kholagy_baker;Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->loadingDialog:Landroid/app/ProgressDialog;

    return-object p1
.end method

.method static synthetic access$2102(Lcom/app/orsozoxi/MainActivity_kholagy_baker;Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;)Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    return-object p1
.end method

.method static synthetic access$2200(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Lcom/app/orsozoxi/katamarsReaders;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/app/orsozoxi/MainActivity_kholagy_baker;I)Ljava/lang/String;
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->dayOfWeek(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2400(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Lcom/app/orsozoxi/BakeAshyarReaders;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->mBakerAshyaReaders:Lcom/app/orsozoxi/BakeAshyarReaders;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/app/orsozoxi/MainActivity_kholagy_baker;Z)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getCalendarForCurrentDay(Z)V

    return-void
.end method

.method static synthetic access$2600(Lcom/app/orsozoxi/MainActivity_kholagy_baker;Landroid/content/Context;)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getSelectedPsalmodyForDay(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$2702(Lcom/app/orsozoxi/MainActivity_kholagy_baker;Lcom/ibm/icu/util/CopticCalendar;)Lcom/ibm/icu/util/CopticCalendar;
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    return-object p1
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->loadLa7n()V

    return-void
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Z
    .locals 0

    .line 70
    iget-boolean p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->foundArabicCoptic:Z

    return p0
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Z
    .locals 0

    .line 70
    iget-boolean p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->foundCoptic:Z

    return p0
.end method

.method static synthetic access$600(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Z
    .locals 0

    .line 70
    iget-boolean p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->foundEnglish:Z

    return p0
.end method

.method static synthetic access$700(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Landroid/widget/CheckBox;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->copticBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$800(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Landroid/widget/CheckBox;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicCopticBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$900(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Landroid/widget/CheckBox;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->englishBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method private dayOfWeek(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 1503
    const-string p1, "Sun"

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 1507
    const-string p1, "Mon"

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 1511
    const-string p1, "Tue"

    return-object p1

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 1515
    const-string p1, "Wed"

    return-object p1

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    .line 1519
    const-string p1, "Thu"

    return-object p1

    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    .line 1523
    const-string p1, "Fri"

    return-object p1

    .line 1527
    :cond_5
    const-string p1, "Sat"

    return-object p1
.end method

.method private getCalendarForCurrentDay(Z)V
    .locals 4

    .line 966
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xb

    .line 967
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 968
    new-instance v2, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v2}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    if-eqz p1, :cond_0

    .line 970
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    const/16 v3, 0x11

    if-lt p1, v3, :cond_0

    .line 972
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    .line 973
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    .line 974
    new-instance v0, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v0}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    const/4 v1, 0x6

    .line 977
    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 976
    invoke-virtual {p1, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 980
    invoke-virtual {v0, v1}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    .line 979
    invoke-virtual {v0, v1, p1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 983
    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    return-void

    .line 988
    :cond_0
    iput-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    return-void
.end method

.method private getIdFromFloatCell(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 953
    const-string v0, ""

    if-eqz p1, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 956
    :cond_0
    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    float-to-int p1, p1

    .line 959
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

.method private getSelectedPsalmodyForDay(Landroid/content/Context;)V
    .locals 12

    .line 775
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->typePath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 777
    new-instance v0, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v0, p1}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 780
    new-instance p1, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {p1, v0}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 v0, 0x0

    .line 783
    invoke-virtual {p1, v0}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object p1

    .line 785
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    .line 786
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 787
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;-><init>()V

    .line 789
    invoke-virtual {p1}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object p1

    .line 790
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v1, :cond_0

    .line 791
    :try_start_1
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p1, v0

    move-object v2, p0

    goto/16 :goto_7

    :cond_0
    :goto_0
    move v1, v0

    move v2, v1

    .line 795
    :cond_1
    :goto_1
    :try_start_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    const/4 v10, 0x1

    if-eqz v3, :cond_6

    .line 797
    const-string v3, "orsozoxi"

    if-nez v1, :cond_4

    .line 801
    :try_start_3
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 802
    invoke-virtual {v1}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object v1

    .line 804
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 805
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 806
    const-string/jumbo v6, "tag"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Columnndex"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "Cell Value: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 807
    invoke-virtual {v5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 806
    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 809
    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    .line 810
    invoke-virtual {v5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v7

    .line 809
    invoke-static {p0, v6, v7}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 812
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->mBakerAshyaReaders:Lcom/app/orsozoxi/BakeAshyarReaders;

    iget-object v7, v7, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 814
    invoke-virtual {v5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v2

    :cond_3
    move v1, v10

    goto :goto_1

    .line 821
    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 824
    invoke-virtual {v5, v2}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v6

    if-eqz v6, :cond_1

    invoke-virtual {v5, v2}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v6

    invoke-virtual {v6}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 826
    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    .line 827
    invoke-virtual {v5, v2}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v7

    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v7

    .line 826
    invoke-static {p0, v6, v7}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 828
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, "1"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 830
    new-instance v6, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-direct {v6}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;-><init>()V

    .line 832
    invoke-virtual {v5, v0}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v7

    if-eqz v7, :cond_1

    invoke-virtual {v5, v0}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v7

    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 834
    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v7

    .line 835
    invoke-virtual {v5, v0}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v8

    invoke-virtual {v8}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v8

    .line 834
    invoke-static {p0, v7, v8}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_5

    .line 836
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_5

    .line 838
    invoke-direct {p0, v7}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getIdFromFloatCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setId(Ljava/lang/String;)V

    .line 841
    :cond_5
    invoke-virtual {v5, v10}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v7

    if-eqz v7, :cond_1

    invoke-virtual {v5, v10}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v7

    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 843
    invoke-virtual {v5, v10}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v5

    .line 844
    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    .line 845
    invoke-virtual {v5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v5

    .line 844
    invoke-static {p0, v3, v5}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 846
    invoke-virtual {v6, v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setTitle(Ljava/lang/String;)V

    .line 848
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto/16 :goto_1

    .line 859
    :cond_6
    :try_start_4
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    sget v5, Lcom/app/orsozoxi/saints/SaintsHelper;->ZOXOLOGY:I

    const-string v6, "444444"

    const-string v7, "psalmodySanawy/Saints_Doxology.xls"

    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->mBakerAshyaReaders:Lcom/app/orsozoxi/BakeAshyarReaders;

    iget-object v8, p1, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    sget v9, Lcom/app/orsozoxi/saints/SaintsHelper;->ZOXOLOGY_SUB_BAKER:I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    move-object v2, p0

    :try_start_5
    invoke-static/range {v2 .. v9}, Lcom/app/orsozoxi/saints/SaintsHelper;->addSaintsToIndexes(Landroid/app/Activity;Lcom/ibm/icu/util/CopticCalendar;Ljava/util/ArrayList;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/util/ArrayList;

    move-result-object p1

    .line 865
    iget-object v1, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v1, p1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->setKholagyIndexs(Ljava/util/ArrayList;)V

    move p1, v0

    .line 867
    :goto_2
    iget-object v1, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_d

    .line 869
    iget-object v1, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    const-string/jumbo v3, "\u0627\u0648\u0634\u064a\u0629 \u0627\u0644\u0627\u0647\u0648\u064a\u0629 \u0648\u0627\u0644\u062b\u0645\u0627\u0631"

    const-string/jumbo v4, "\u0627\u0648\u0634\u064a\u0629 \u0627\u0644\u0632\u0631\u0648\u0639"

    const/16 v5, 0x9

    const-string/jumbo v6, "\u0627\u0648\u0634\u064a\u0629 \u0627\u0644\u0645\u064a\u0627\u0647"

    const/16 v7, 0xb

    const/4 v8, 0x4

    const/16 v9, 0xa

    if-eqz v1, :cond_9

    :try_start_6
    iget-object v1, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v1

    const-string v11, "666666"

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 872
    iput-boolean v0, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->specialData:Z

    .line 873
    iput-boolean v0, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->katamarasExcelSpecialData:Z

    .line 876
    iget-object v1, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v1, v6}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setTitle(Ljava/lang/String;)V

    .line 878
    new-instance v1, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v1}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    .line 879
    invoke-virtual {v1, v10}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    .line 881
    new-instance v6, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v6}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    .line 882
    invoke-virtual {v6, v1, v10, v9}, Lcom/ibm/icu/util/CopticCalendar;->set(III)V

    .line 884
    new-instance v11, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v11}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    .line 885
    invoke-virtual {v11, v1, v8, v9}, Lcom/ibm/icu/util/CopticCalendar;->set(III)V

    .line 888
    new-instance v9, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v9}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    .line 889
    invoke-virtual {v9, v1, v8, v7}, Lcom/ibm/icu/util/CopticCalendar;->set(III)V

    .line 891
    new-instance v8, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v8}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    .line 892
    invoke-virtual {v8, v1, v5, v7}, Lcom/ibm/icu/util/CopticCalendar;->set(III)V

    .line 894
    iget-object v1, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {p0, v1, v6, v11}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->isBetweenInclusive(Lcom/ibm/icu/util/CopticCalendar;Lcom/ibm/icu/util/CopticCalendar;Lcom/ibm/icu/util/CopticCalendar;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 897
    iget-object v1, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v1, v4}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setTitle(Ljava/lang/String;)V

    const/16 v1, 0x3fc

    goto :goto_3

    .line 899
    :cond_7
    iget-object v1, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {p0, v1, v9, v8}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->isBetweenInclusive(Lcom/ibm/icu/util/CopticCalendar;Lcom/ibm/icu/util/CopticCalendar;Lcom/ibm/icu/util/CopticCalendar;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 902
    iget-object v1, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setTitle(Ljava/lang/String;)V

    const/16 v1, 0x3fd

    goto :goto_3

    :cond_8
    const/16 v1, 0x3fb

    .line 904
    :goto_3
    iget-object v3, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setId(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 906
    :cond_9
    iget-object v1, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_c

    iget-object v1, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v1

    const-string v11, "777777"

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 909
    iput-boolean v0, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->specialData:Z

    .line 910
    iput-boolean v0, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->katamarasExcelSpecialData:Z

    .line 913
    iget-object v1, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v1, v6}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setTitle(Ljava/lang/String;)V

    .line 915
    new-instance v1, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v1}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    .line 916
    invoke-virtual {v1, v10}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v1

    .line 918
    new-instance v6, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v6}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    .line 919
    invoke-virtual {v6, v1, v10, v9}, Lcom/ibm/icu/util/CopticCalendar;->set(III)V

    .line 921
    new-instance v11, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v11}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    .line 922
    invoke-virtual {v11, v1, v8, v9}, Lcom/ibm/icu/util/CopticCalendar;->set(III)V

    .line 925
    new-instance v9, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v9}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    .line 926
    invoke-virtual {v9, v1, v8, v7}, Lcom/ibm/icu/util/CopticCalendar;->set(III)V

    .line 928
    new-instance v8, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v8}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    .line 929
    invoke-virtual {v8, v1, v5, v7}, Lcom/ibm/icu/util/CopticCalendar;->set(III)V

    .line 931
    iget-object v1, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {p0, v1, v6, v11}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->isBetweenInclusive(Lcom/ibm/icu/util/CopticCalendar;Lcom/ibm/icu/util/CopticCalendar;Lcom/ibm/icu/util/CopticCalendar;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 934
    iget-object v1, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v1, v4}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setTitle(Ljava/lang/String;)V

    const/16 v1, 0x28ab

    goto :goto_4

    .line 936
    :cond_a
    iget-object v1, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {p0, v1, v9, v8}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->isBetweenInclusive(Lcom/ibm/icu/util/CopticCalendar;Lcom/ibm/icu/util/CopticCalendar;Lcom/ibm/icu/util/CopticCalendar;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 939
    iget-object v1, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setTitle(Ljava/lang/String;)V

    const v1, 0x196af

    goto :goto_4

    :cond_b
    const/16 v1, 0x411

    .line 941
    :goto_4
    iget-object v3, v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->setId(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    :cond_c
    :goto_5
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_2

    :cond_d
    return-void

    :catch_1
    move-exception v0

    goto :goto_6

    :catch_2
    move-exception v0

    move-object v2, p0

    :goto_6
    move-object p1, v0

    .line 946
    :goto_7
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private init()V
    .locals 2

    const v0, 0x7f12035f

    .line 508
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 507
    invoke-static {p0, v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->showLoadingDialog(Landroid/app/Activity;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->loadingDialog:Landroid/app/ProgressDialog;

    .line 510
    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 531
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 532
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_kholagy_baker$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V

    .line 533
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private loadLa7n()V
    .locals 2

    const v0, 0x7f12035f

    .line 545
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 544
    invoke-static {p0, v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->showLoadingDialog(Landroid/app/Activity;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->loadingDialog:Landroid/app/ProgressDialog;

    .line 547
    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$$ExternalSyntheticLambda2;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 551
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 552
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_kholagy_baker$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$$ExternalSyntheticLambda3;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V

    .line 553
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private readExcelFile(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;ZZ)V
    .locals 6

    const-string p1, "psalmodySanawy/"

    const-string p4, "kholagy/baker/"

    .line 1002
    :try_start_0
    new-instance v0, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 1003
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1004
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    if-eqz p5, :cond_0

    .line 1008
    invoke-virtual {p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    goto :goto_0

    .line 1010
    :cond_0
    invoke-virtual {p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 1013
    :goto_0
    new-instance p2, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {p2, p1}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 1016
    new-instance p1, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {p1, p2}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 p2, 0x0

    .line 1019
    invoke-virtual {p1, p2}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object p1

    .line 1021
    iput-boolean p2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->foundCoptic:Z

    iput-boolean p2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->foundArabicCoptic:Z

    iput-boolean p2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->foundArabic:Z

    iput-boolean p2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->foundEnglish:Z

    .line 1023
    invoke-virtual {p1}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object p1

    .line 1024
    :cond_1
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_12

    .line 1026
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 1027
    invoke-virtual {p3}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object p3

    move p4, p2

    .line 1028
    :cond_2
    :goto_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_11

    .line 1029
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 1033
    const-string v2, "orsozoxi"

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    .line 1034
    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1033
    invoke-static {p0, v2, v3}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1036
    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v3

    iget v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->idAndFontColumn:I

    const/4 v5, 0x1

    if-ne v3, v4, :cond_3

    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getRowIndex()I

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v5, :cond_3

    .line 1037
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p5, v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setNumber(Ljava/lang/String;)V

    goto :goto_2

    .line 1039
    :cond_3
    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v3

    iget v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->idAndFontColumn:I

    if-ne v3, v4, :cond_6

    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getRowIndex()I

    move-result v3

    if-ne v3, v5, :cond_6

    .line 1041
    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p5

    const/4 v2, 0x0

    .line 1042
    invoke-virtual {p5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, ""

    if-nez v2, :cond_5

    :try_start_1
    invoke-virtual {p5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_3

    .line 1047
    :cond_4
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v2, p5}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    goto :goto_2

    .line 1044
    :cond_5
    :goto_3
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {p5, v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    goto :goto_2

    .line 1049
    :cond_6
    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v3

    iget v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->titleColumn:I

    if-ne v3, v4, :cond_7

    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getRowIndex()I

    move-result v3

    if-nez v3, :cond_7

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v5, :cond_7

    .line 1050
    iget-object p5, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p5, v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setTitle(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 1052
    :cond_7
    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v3

    iget v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->subTitleColumn:I

    if-ne v3, v4, :cond_8

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v5, :cond_8

    .line 1053
    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1054
    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {v1, p5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 1055
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1056
    new-instance p5, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {p5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    :goto_4
    move-object v1, p5

    goto/16 :goto_2

    .line 1058
    :cond_8
    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v3

    iget v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->subTitleColumn:I

    if-ne v3, v4, :cond_9

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v5, :cond_9

    .line 1059
    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1060
    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {v1, p5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 1061
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1062
    new-instance p5, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {p5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    goto :goto_4

    .line 1064
    :cond_9
    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v3

    iget v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->subTitleSaryColumn:I

    if-ne v3, v4, :cond_a

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v5, :cond_a

    .line 1065
    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1066
    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {v1, p5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 1067
    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1068
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1069
    new-instance p5, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {p5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    goto :goto_4

    .line 1071
    :cond_a
    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v3

    iget v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicColumn:I

    if-ne v3, v4, :cond_b

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v5, :cond_b

    .line 1073
    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicFound(Z)V

    .line 1074
    invoke-virtual {v1, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1075
    invoke-virtual {v1, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1076
    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicText(Ljava/lang/String;)V

    :goto_5
    move p4, v5

    goto/16 :goto_2

    .line 1078
    :cond_b
    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v3

    iget v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicCopticColumn:I

    if-ne v3, v4, :cond_c

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v5, :cond_c

    .line 1080
    const-string p4, "orso"

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "path:-"

    invoke-virtual {p5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p4, p5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1081
    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticFound(Z)V

    .line 1082
    invoke-virtual {v1, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1083
    invoke-virtual {v1, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1084
    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticText(Ljava/lang/String;)V

    goto :goto_5

    .line 1086
    :cond_c
    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v3

    iget v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->coptiColumn:I

    if-ne v3, v4, :cond_d

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v5, :cond_d

    .line 1088
    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticFound(Z)V

    .line 1089
    invoke-virtual {v1, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1090
    invoke-virtual {v1, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1091
    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticText(Ljava/lang/String;)V

    goto :goto_5

    .line 1093
    :cond_d
    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v3

    iget v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicSaryColumn:I

    if-ne v3, v4, :cond_e

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v5, :cond_e

    .line 1095
    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicFound(Z)V

    .line 1096
    invoke-virtual {v1, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1097
    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1098
    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicText(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1100
    :cond_e
    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v3

    iget v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicCopticSaryColumn:I

    if-ne v3, v4, :cond_f

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v5, :cond_f

    .line 1102
    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticFound(Z)V

    .line 1103
    invoke-virtual {v1, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1104
    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1105
    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticText(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1107
    :cond_f
    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v3

    iget v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->coptiSaryColumn:I

    if-ne v3, v4, :cond_10

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v5, :cond_10

    .line 1109
    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticFound(Z)V

    .line 1110
    invoke-virtual {v1, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1111
    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1112
    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticText(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1114
    :cond_10
    invoke-virtual {p5}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result p5

    iget v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->englishColumn:I

    if-ne p5, v3, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p5

    if-le p5, v5, :cond_2

    .line 1116
    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setEnglishFound(Z)V

    .line 1117
    invoke-virtual {v1, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1118
    invoke-virtual {v1, p2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1119
    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setEnglishText(Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_11
    if-eqz p4, :cond_1

    .line 1125
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1126
    new-instance p3, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {p3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    move-object v1, p3

    goto/16 :goto_1

    .line 1132
    :cond_12
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1134
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private readExcelGroupOfFiles(Landroid/content/Context;Ljava/util/ArrayList;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;",
            ">;)V"
        }
    .end annotation

    .line 1142
    :try_start_0
    new-instance v0, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 1143
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1144
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    .line 1146
    :goto_0
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_f

    .line 1148
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v4

    .line 1150
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "kholagy/baker/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".xls"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    .line 1154
    new-instance v5, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v5, v4}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 1157
    new-instance v4, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {v4, v5}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    .line 1160
    invoke-virtual {v4, v2}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object v4

    .line 1162
    iput-boolean v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->foundCoptic:Z

    iput-boolean v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->foundArabicCoptic:Z

    iput-boolean v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->foundArabic:Z

    iput-boolean v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->foundEnglish:Z

    .line 1164
    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object v4

    .line 1165
    :cond_0
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e

    .line 1167
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    .line 1168
    invoke-virtual {v5}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->cellIterator()Ljava/util/Iterator;

    move-result-object v5

    move v6, v2

    .line 1169
    :cond_1
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d

    .line 1170
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/apache/poi/hssf/usermodel/HSSFCell;

    .line 1174
    const-string v8, "orsozoxi"

    invoke-virtual {v8}, Ljava/lang/String;->getBytes()[B

    move-result-object v8

    .line 1175
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v9

    .line 1174
    invoke-static {p0, v8, v9}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1177
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v9

    iget v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->idAndFontColumn:I

    const/4 v11, 0x1

    if-ne v9, v10, :cond_2

    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getRowIndex()I

    move-result v9

    if-nez v9, :cond_2

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v11, :cond_2

    .line 1178
    iget-object v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setNumber(Ljava/lang/String;)V

    .line 1191
    :cond_2
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v9

    iget v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->titleColumn:I

    if-ne v9, v10, :cond_3

    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getRowIndex()I

    move-result v9

    if-nez v9, :cond_3

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v11, :cond_3

    .line 1192
    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setTitle(Ljava/lang/String;)V

    goto :goto_2

    .line 1194
    :cond_3
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v9

    iget v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->subTitleColumn:I

    if-ne v9, v10, :cond_4

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v11, :cond_4

    .line 1195
    invoke-virtual {v1, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1196
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 1197
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1198
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    goto/16 :goto_2

    .line 1200
    :cond_4
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v9

    iget v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->subTitleColumn:I

    if-ne v9, v10, :cond_5

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v11, :cond_5

    .line 1201
    invoke-virtual {v1, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1202
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 1203
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1204
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    goto/16 :goto_2

    .line 1206
    :cond_5
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v9

    iget v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->subTitleSaryColumn:I

    if-ne v9, v10, :cond_6

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v11, :cond_6

    .line 1207
    invoke-virtual {v1, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1208
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 1209
    invoke-virtual {v1, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1210
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1211
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    goto/16 :goto_2

    .line 1213
    :cond_6
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v9

    iget v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicColumn:I

    if-ne v9, v10, :cond_7

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v11, :cond_7

    .line 1215
    invoke-virtual {v1, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicFound(Z)V

    .line 1216
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1217
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1218
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicText(Ljava/lang/String;)V

    :goto_3
    move v6, v11

    goto/16 :goto_2

    .line 1220
    :cond_7
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v9

    iget v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicCopticColumn:I

    if-ne v9, v10, :cond_8

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v11, :cond_8

    .line 1222
    const-string v6, "orso"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "path:-"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1223
    invoke-virtual {v1, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticFound(Z)V

    .line 1224
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1225
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1226
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticText(Ljava/lang/String;)V

    goto :goto_3

    .line 1228
    :cond_8
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v9

    iget v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->coptiColumn:I

    if-ne v9, v10, :cond_9

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v11, :cond_9

    .line 1230
    invoke-virtual {v1, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticFound(Z)V

    .line 1231
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1232
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1233
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticText(Ljava/lang/String;)V

    goto :goto_3

    .line 1235
    :cond_9
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v9

    iget v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicSaryColumn:I

    if-ne v9, v10, :cond_a

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v11, :cond_a

    .line 1237
    invoke-virtual {v1, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicFound(Z)V

    .line 1238
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1239
    invoke-virtual {v1, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1240
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicText(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 1242
    :cond_a
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v9

    iget v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicCopticSaryColumn:I

    if-ne v9, v10, :cond_b

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v11, :cond_b

    .line 1244
    invoke-virtual {v1, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticFound(Z)V

    .line 1245
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1246
    invoke-virtual {v1, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1247
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setArabicCopticText(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 1249
    :cond_b
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v9

    iget v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->coptiSaryColumn:I

    if-ne v9, v10, :cond_c

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v11, :cond_c

    .line 1251
    invoke-virtual {v1, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticFound(Z)V

    .line 1252
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1253
    invoke-virtual {v1, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1254
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setCopticText(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 1256
    :cond_c
    invoke-virtual {v7}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->getColumnIndex()I

    move-result v7

    iget v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->englishColumn:I

    if-ne v7, v9, :cond_1

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-le v7, v11, :cond_1

    .line 1258
    invoke-virtual {v1, v11}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setEnglishFound(Z)V

    .line 1259
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 1260
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setSary(Z)V

    .line 1261
    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setEnglishText(Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_d
    if-eqz v6, :cond_0

    .line 1267
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1268
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    goto/16 :goto_1

    :cond_e
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 1276
    :cond_f
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1278
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private update()V
    .locals 12

    .line 688
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    .line 690
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    if-eqz v2, :cond_0

    .line 691
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    .line 692
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 694
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v0

    .line 695
    const-string v2, "108"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string v2, "100"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_5

    .line 703
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicCopticBox:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 705
    sput-boolean v2, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->araCopAva:Z

    const/4 v0, 0x1

    move v11, v0

    goto :goto_0

    :cond_1
    move v11, v2

    .line 708
    :goto_0
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->salwatSary:Z

    if-nez v0, :cond_6

    .line 710
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 712
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 714
    :goto_1
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_3

    .line 716
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isSary()Z

    move-result v0

    if-nez v0, :cond_2

    .line 717
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 721
    :cond_3
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_2

    .line 726
    :cond_4
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 727
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    sget-boolean v4, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicAva:Z

    sget-boolean v5, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->copAva:Z

    sget-boolean v6, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->araCopAva:Z

    sget-boolean v7, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->english:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    goto :goto_3

    .line 722
    :cond_5
    :goto_2
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    sget-boolean v4, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicAva:Z

    sget-boolean v5, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->copAva:Z

    sget-boolean v6, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->araCopAva:Z

    sget-boolean v7, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->english:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v2, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 729
    :goto_3
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_4

    .line 731
    :cond_6
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 733
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 734
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 735
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    sget-boolean v4, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicAva:Z

    sget-boolean v5, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->copAva:Z

    sget-boolean v6, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->araCopAva:Z

    sget-boolean v7, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->english:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 736
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    :cond_7
    :goto_4
    if-eqz v11, :cond_8

    .line 740
    sput-boolean v11, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->araCopAva:Z

    :cond_8
    :goto_5
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 1291
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->gestureDetector2:Landroid/view/GestureDetector;

    if-eqz v0, :cond_0

    .line 1292
    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 1297
    :cond_0
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public isBetweenInclusive(Lcom/ibm/icu/util/CopticCalendar;Lcom/ibm/icu/util/CopticCalendar;Lcom/ibm/icu/util/CopticCalendar;)Z
    .locals 8

    .line 471
    invoke-virtual {p1}, Lcom/ibm/icu/util/CopticCalendar;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/util/CopticCalendar;

    .line 472
    invoke-virtual {p2}, Lcom/ibm/icu/util/CopticCalendar;->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/ibm/icu/util/CopticCalendar;

    .line 473
    invoke-virtual {p3}, Lcom/ibm/icu/util/CopticCalendar;->clone()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/ibm/icu/util/CopticCalendar;

    const/16 v0, 0xb

    const/4 v1, 0x0

    .line 475
    invoke-virtual {p1, v0, v1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    const/16 v2, 0xc

    .line 476
    invoke-virtual {p1, v2, v1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    const/16 v3, 0xd

    .line 477
    invoke-virtual {p1, v3, v1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    const/16 v4, 0xe

    .line 478
    invoke-virtual {p1, v4, v1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 480
    invoke-virtual {p2, v0, v1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 481
    invoke-virtual {p2, v2, v1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 482
    invoke-virtual {p2, v3, v1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 483
    invoke-virtual {p2, v4, v1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 485
    invoke-virtual {p3, v0, v1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 486
    invoke-virtual {p3, v2, v1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 487
    invoke-virtual {p3, v3, v1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 488
    invoke-virtual {p3, v4, v1}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 490
    invoke-virtual {p1}, Lcom/ibm/icu/util/CopticCalendar;->getTimeInMillis()J

    move-result-wide v2

    .line 491
    invoke-virtual {p2}, Lcom/ibm/icu/util/CopticCalendar;->getTimeInMillis()J

    move-result-wide p1

    .line 492
    invoke-virtual {p3}, Lcom/ibm/icu/util/CopticCalendar;->getTimeInMillis()J

    move-result-wide v4

    .line 494
    invoke-static {p1, p2, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    .line 495
    invoke-static {p1, p2, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    cmp-long p3, v2, v6

    if-ltz p3, :cond_0

    cmp-long p1, v2, p1

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method synthetic lambda$init$0$com-app-orsozoxi-MainActivity_kholagy_baker()Ljava/lang/Boolean;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 512
    new-instance v0, Lcom/app/orsozoxi/katamarsReaders;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/katamarsReaders;-><init>(Landroid/app/Activity;Z)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    .line 516
    new-instance v0, Lcom/app/orsozoxi/BakeAshyarReaders;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/BakeAshyarReaders;-><init>(Landroid/app/Activity;Z)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->mBakerAshyaReaders:Lcom/app/orsozoxi/BakeAshyarReaders;

    .line 520
    invoke-direct {p0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getCalendarForCurrentDay(Z)V

    .line 522
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Eiiiiiiiiiiid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->mBakerAshyaReaders:Lcom/app/orsozoxi/BakeAshyarReaders;

    iget-object v1, v1, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "orso"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getSelectedPsalmodyForDay(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 529
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$init$1$com-app-orsozoxi-MainActivity_kholagy_baker(Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 535
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {p1}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    .line 536
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->setSpinner(Lcom/app/orsozoxi/KholgayBeans/kholagyItem;)V

    return-void
.end method

.method synthetic lambda$loadLa7n$2$com-app-orsozoxi-MainActivity_kholagy_baker()Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 548
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->readData()V

    const/4 v0, 0x0

    .line 549
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$loadLa7n$3$com-app-orsozoxi-MainActivity_kholagy_baker(Ljava/lang/Boolean;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    const v0, 0x7f0904df

    .line 555
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const/4 v2, 0x0

    .line 556
    invoke-virtual {v0, v2, v2}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    .line 557
    iget-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->katamarasExcelSpecialData:Z

    if-eqz v0, :cond_1

    .line 559
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    if-nez v0, :cond_0

    .line 561
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 563
    :cond_0
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 564
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 565
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    iget-boolean v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->specialData:Z

    iget-boolean v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->isSanaksar:Z

    iget-boolean v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->katamarasExcelSpecialData:Z

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 566
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 567
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    return-void

    .line 569
    :cond_1
    iget-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->specialData:Z

    const-string v3, ""

    const/4 v4, 0x1

    if-eqz v0, :cond_3

    .line 571
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 573
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 574
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 575
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    iget-boolean v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->specialData:Z

    iget-boolean v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->isSanaksar:Z

    const/4 v10, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 576
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_0

    .line 580
    :cond_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 581
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 582
    invoke-virtual {v2, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 583
    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 584
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 585
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 586
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 587
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 588
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    iget-boolean v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->specialData:Z

    iget-boolean v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->isSanaksar:Z

    const/4 v10, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 589
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 592
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    return-void

    .line 596
    :cond_3
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    .line 598
    sget-boolean v5, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->copAva:Z

    move v0, v4

    .line 600
    sget-boolean v4, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicAva:Z

    .line 602
    sget-boolean v6, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->araCopAva:Z

    .line 604
    sget-boolean v7, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->english:Z

    .line 606
    iget-object v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    if-eqz v8, :cond_7

    invoke-virtual {v8}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v8

    if-eqz v8, :cond_7

    iget-object v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v8}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-lez v8, :cond_7

    .line 619
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->salwatSary:Z

    if-nez v0, :cond_6

    .line 621
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 622
    :goto_1
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_5

    .line 624
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isSary()Z

    move-result v0

    if-nez v0, :cond_4

    .line 625
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 627
    :cond_5
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 628
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    sget-boolean v4, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicAva:Z

    sget-boolean v5, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->copAva:Z

    sget-boolean v6, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->araCopAva:Z

    sget-boolean v7, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->english:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    goto :goto_2

    .line 633
    :cond_6
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 634
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 635
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    iget-boolean v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->specialData:Z

    iget-boolean v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->isSanaksar:Z

    const/4 v10, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 638
    :goto_2
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto/16 :goto_5

    .line 642
    :cond_7
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 643
    new-instance v5, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 644
    invoke-virtual {v5, v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 645
    invoke-virtual {v5, v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 646
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 647
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0, v4}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 659
    sget-boolean v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->salwatSary:Z

    if-nez v0, :cond_a

    .line 661
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 662
    :goto_3
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_9

    .line 664
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isSary()Z

    move-result v0

    if-nez v0, :cond_8

    .line 665
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 667
    :cond_9
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 668
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    sget-boolean v4, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicAva:Z

    sget-boolean v5, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->copAva:Z

    sget-boolean v6, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->araCopAva:Z

    sget-boolean v7, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->english:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    goto :goto_4

    .line 673
    :cond_a
    new-instance v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 674
    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getFontID()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 675
    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->getContent()Ljava/util/ArrayList;

    move-result-object v3

    iget-boolean v8, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->specialData:Z

    iget-boolean v9, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->isSanaksar:Z

    iget-boolean v10, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->katamarasExcelSpecialData:Z

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Lcom/app/orsozoxi/Adapters/KholagAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    .line 678
    :goto_4
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagAdapter:Lcom/app/orsozoxi/Adapters/KholagAdapter;

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 680
    :goto_5
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->loadingDialog:Landroid/app/ProgressDialog;

    invoke-static {v0}, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->dismissLoadingDialog(Landroid/app/ProgressDialog;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 105
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 106
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f0c0036

    .line 108
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->setContentView(I)V

    .line 110
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string/jumbo v0, "type"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->type:Ljava/lang/String;

    const p1, 0x7f09049c

    .line 112
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    const v0, 0x7f120052

    .line 113
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    .line 115
    new-instance p1, Landroid/view/GestureDetector;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$SwipeDetector;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$SwipeDetector;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;Lcom/app/orsozoxi/MainActivity_kholagy_baker$1;)V

    invoke-direct {p1, v0}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->gestureDetector2:Landroid/view/GestureDetector;

    const p1, 0x7f0904df

    .line 117
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const v0, 0x7f0903d5

    .line 119
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;

    .line 120
    invoke-static {v0, p1}, Lcom/hieupt/android/standalonescrollbar/ViewExtensionsKt;->attachTo(Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;)V

    const p1, 0x7f0900d4

    .line 122
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 123
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v2, 0x7f0c00bd

    .line 124
    invoke-virtual {v0, v2}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v2, 0x0

    .line 125
    invoke-virtual {p1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 126
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v3, 0x7f090245

    .line 127
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ExpandableListView;

    .line 128
    new-instance v4, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v5, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v6, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v4, p0, p0, v5, v6}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 130
    invoke-virtual {v3, v4}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 131
    new-instance v3, Lcom/app/orsozoxi/MainActivity_kholagy_baker$1;

    invoke-direct {v3, p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$1;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    const/4 v0, 0x1

    .line 144
    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result v3

    iput v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->yearr:I

    const/4 v3, 0x2

    .line 145
    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    iput v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->monthh:I

    const/4 v3, 0x5

    .line 146
    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result p1

    iput p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->dayy:I

    const p1, 0x7f0900c7

    .line 147
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 148
    new-instance v3, Lcom/app/orsozoxi/MainActivity_kholagy_baker$2;

    invoke-direct {v3, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$2;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 157
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v3, Lcom/app/orsozoxi/Beans/SaintPrefs;

    invoke-direct {p1, p0, v3}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 158
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/SaintPrefs;

    if-eqz p1, :cond_0

    .line 159
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/SaintPrefs;->getSaintsList()Ljava/util/ArrayList;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 160
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/SaintPrefs;->getSaintsList()Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->saintSavedList:Ljava/util/ArrayList;

    .line 164
    :cond_0
    const-string p1, "baker"

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->type:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 165
    const-string p1, "kholagy/baker/the_year_all_index.xls"

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->typePath:Ljava/lang/String;

    .line 170
    :cond_1
    invoke-static {v0}, Lcom/app/orsozoxi/KholgayBeans/KholagyAllow;->setAllowSary(Z)V

    const p1, 0x7f090421

    .line 171
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->spinner:Landroid/widget/Spinner;

    const p1, 0x7f09023a

    .line 172
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Views/NonScrollListView;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    .line 173
    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/Views/NonScrollListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 174
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->listViewFootballLegend:Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-virtual {p1, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setClickable(Z)V

    .line 175
    new-instance p1, Landroid/view/GestureDetector;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$SwipeDetector;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$SwipeDetector;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;Lcom/app/orsozoxi/MainActivity_kholagy_baker$1;)V

    invoke-direct {p1, v0}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->gestureDetector2:Landroid/view/GestureDetector;

    .line 176
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->init()V

    .line 178
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->spinner:Landroid/widget/Spinner;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$3;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    const p1, 0x7f09039c

    .line 198
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicBox:Landroid/widget/CheckBox;

    const p1, 0x7f09039e

    .line 199
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->copticBox:Landroid/widget/CheckBox;

    const p1, 0x7f09039a

    .line 200
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicCopticBox:Landroid/widget/CheckBox;

    const p1, 0x7f09039f

    .line 201
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->englishBox:Landroid/widget/CheckBox;

    const p1, 0x7f0903a0

    .line 202
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->salwatSarya:Landroid/widget/CheckBox;

    .line 203
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicBox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$4;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 234
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->copticBox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$5;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$5;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 256
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->arabicCopticBox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$6;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$6;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V

    .line 257
    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 274
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->englishBox:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$7;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$7;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V

    .line 275
    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 293
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->salwatSarya:Landroid/widget/CheckBox;

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$8;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker$8;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 7

    const/16 v0, 0x3e7

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1373
    :cond_0
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "monthhdialog"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->monthh:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "++"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->yearr:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "=="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->dayy:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1374
    new-instance v1, Landroid/app/DatePickerDialog;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->datePickerListener:Landroid/app/DatePickerDialog$OnDateSetListener;

    iget v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->yearr:I

    iget v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->monthh:I

    iget v6, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->dayy:I

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V

    return-object v1
.end method

.method public readData()V
    .locals 9

    const/4 v0, 0x0

    .line 315
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->isSanaksar:Z

    .line 316
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    .line 317
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->specialData:Z

    .line 318
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v4

    .line 320
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v6, "937"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 323
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 324
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 328
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isNewKatamarasFromExcel:Z

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isReadSoomKeber:Z

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    if-eqz v2, :cond_2

    .line 330
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->katamarasExcelSpecialData:Z

    .line 331
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getFontID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    .line 334
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getBakerBibleInto()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 337
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 338
    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 339
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 343
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getBakerMzmor()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 346
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 347
    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 348
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 351
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    return-void

    :cond_2
    move v2, v0

    .line 355
    :goto_0
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v3, v3, Lcom/app/orsozoxi/katamarsReaders;->mzmorBaker:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_9

    .line 357
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 358
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 359
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v4, v4, Lcom/app/orsozoxi/katamarsReaders;->mzmorBaker:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 360
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 361
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 362
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->specialData:Z

    .line 363
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->katamarasExcelSpecialData:Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 368
    :cond_3
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "940"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 371
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 372
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 376
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isNewKatamarasFromExcel:Z

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isReadSoomKeber:Z

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    if-eqz v2, :cond_4

    .line 378
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->katamarasExcelSpecialData:Z

    .line 379
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getFontID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    .line 380
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getBakerBible()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 383
    new-instance v2, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 384
    invoke-virtual {v2, v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 385
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 386
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    return-void

    :cond_4
    move v2, v0

    .line 390
    :goto_1
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v3, v3, Lcom/app/orsozoxi/katamarsReaders;->engelBaker:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_9

    .line 391
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 392
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 393
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v4, v4, Lcom/app/orsozoxi/katamarsReaders;->engelBaker:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 394
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 395
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 396
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->specialData:Z

    .line 397
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->katamarasExcelSpecialData:Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 402
    :cond_5
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_a

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "222222"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 405
    new-instance v1, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-direct {v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    .line 406
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 410
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isNewKatamarasFromExcel:Z

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-boolean v2, v2, Lcom/app/orsozoxi/katamarsReaders;->isReadSoomKeber:Z

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    if-eqz v2, :cond_8

    .line 412
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->katamarasExcelSpecialData:Z

    .line 413
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v3, v3, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v3}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getFontID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setFontID(Ljava/lang/String;)V

    .line 414
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/katamarsReaders;->katamarasDay:Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/KatamarasDay;->getNbwat()Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_9

    .line 415
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_9

    move v3, v0

    .line 417
    :goto_2
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_7

    .line 419
    new-instance v4, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    if-nez v3, :cond_6

    .line 422
    invoke-virtual {v4, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setNbwat(Z)V

    .line 423
    invoke-virtual {v4, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setFirstNbwah(Z)V

    goto :goto_3

    .line 427
    :cond_6
    invoke-virtual {v4, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setNbwat(Z)V

    .line 428
    invoke-virtual {v4, v0}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setFirstNbwah(Z)V

    .line 430
    :goto_3
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    invoke-virtual {v4, v6}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V

    .line 431
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 433
    :cond_7
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    return-void

    :cond_8
    move v2, v0

    .line 437
    :goto_4
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v3, v3, Lcom/app/orsozoxi/katamarsReaders;->nabwoatData:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_9

    .line 438
    new-instance v3, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    invoke-direct {v3}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;-><init>()V

    .line 439
    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Z)V

    .line 440
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kat:Lcom/app/orsozoxi/katamarsReaders;

    iget-object v4, v4, Lcom/app/orsozoxi/katamarsReaders;->nabwoatData:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->setTitleOrComment(Ljava/lang/String;)V

    .line 441
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 442
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->kholagyContentLa7n:Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;

    invoke-virtual {v3, v1}, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->setContent(Ljava/util/ArrayList;)V

    .line 443
    iput-boolean v5, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->specialData:Z

    .line 444
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->katamarasExcelSpecialData:Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_9
    return-void

    .line 448
    :cond_a
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_b

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v2}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "333333"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 451
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->specialData:Z

    .line 452
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->katamarasExcelSpecialData:Z

    .line 453
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->mTodayCopticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->mBakerAshyaReaders:Lcom/app/orsozoxi/BakeAshyarReaders;

    iget-object v2, v2, Lcom/app/orsozoxi/BakeAshyarReaders;->eidName:Ljava/lang/String;

    const-string v3, "psalmodySanawy/Saints_Doxology.xls"

    invoke-static {p0, v1, v3, v2}, Lcom/app/orsozoxi/saints/SaintsHelper;->getArbaNaqosList(Landroid/app/Activity;Lcom/ibm/icu/util/CopticCalendar;Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->readExcelGroupOfFiles(Landroid/content/Context;Ljava/util/ArrayList;)V

    return-void

    .line 458
    :cond_b
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->specialData:Z

    .line 459
    iput-boolean v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->katamarasExcelSpecialData:Z

    .line 460
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".xls"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->items:Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {v0}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->isReadFromZoksologyOfApsalmodySanawy()Z

    move-result v8

    const/4 v7, 0x0

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->readExcelFile(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public setSpinner(Lcom/app/orsozoxi/KholgayBeans/kholagyItem;)V
    .locals 3

    if-eqz p1, :cond_2

    .line 745
    invoke-virtual {p1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 747
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 748
    :goto_0
    invoke-virtual {p1}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 749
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

    .line 751
    :cond_0
    new-instance p1, Landroid/widget/ArrayAdapter;

    const v1, 0x7f0c0174

    invoke-direct {p1, p0, v1, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->adapterglav:Landroid/widget/ArrayAdapter;

    const v0, 0x7f0c0173

    .line 754
    invoke-virtual {p1, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 756
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->spinner:Landroid/widget/Spinner;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->adapterglav:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 759
    const-string/jumbo p1, "zoxlogies"

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->type:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "apsalies"

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->type:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 761
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->performClick()Z

    :cond_2
    return-void
.end method
