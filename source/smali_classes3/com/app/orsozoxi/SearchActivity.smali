.class public Lcom/app/orsozoxi/SearchActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "SearchActivity.java"


# instance fields
.field private adapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private books:[Ljava/lang/String;

.field private firstTime:Z

.field private id:I

.field private searchButton:Landroid/widget/Button;

.field private searchButton2:Landroid/widget/Button;

.field private searchEditText:Landroid/widget/EditText;

.field private spinner:Landroid/widget/Spinner;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput v0, p0, Lcom/app/orsozoxi/SearchActivity;->id:I

    const/4 v0, 0x1

    .line 28
    iput-boolean v0, p0, Lcom/app/orsozoxi/SearchActivity;->firstTime:Z

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/SearchActivity;)I
    .locals 0

    .line 21
    iget p0, p0, Lcom/app/orsozoxi/SearchActivity;->id:I

    return p0
.end method

.method static synthetic access$002(Lcom/app/orsozoxi/SearchActivity;I)I
    .locals 0

    .line 21
    iput p1, p0, Lcom/app/orsozoxi/SearchActivity;->id:I

    return p1
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/SearchActivity;)Z
    .locals 0

    .line 21
    iget-boolean p0, p0, Lcom/app/orsozoxi/SearchActivity;->firstTime:Z

    return p0
.end method

.method static synthetic access$102(Lcom/app/orsozoxi/SearchActivity;Z)Z
    .locals 0

    .line 21
    iput-boolean p1, p0, Lcom/app/orsozoxi/SearchActivity;->firstTime:Z

    return p1
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/SearchActivity;)Landroid/widget/EditText;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/app/orsozoxi/SearchActivity;->searchEditText:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/SearchActivity;)Landroid/widget/Spinner;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/app/orsozoxi/SearchActivity;->spinner:Landroid/widget/Spinner;

    return-object p0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 32
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0023

    .line 33
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SearchActivity;->setContentView(I)V

    const p1, 0x7f0900ce

    .line 34
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/app/orsozoxi/SearchActivity;->searchButton:Landroid/widget/Button;

    const p1, 0x7f090188

    .line 36
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/app/orsozoxi/SearchActivity;->searchEditText:Landroid/widget/EditText;

    const p1, 0x7f090398

    .line 37
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioGroup;

    const v0, 0x7f090421

    .line 38
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/app/orsozoxi/SearchActivity;->spinner:Landroid/widget/Spinner;

    const v1, 0x7f120057

    .line 39
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/SearchActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 40
    new-instance v0, Lcom/app/orsozoxi/SearchActivity$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/SearchActivity$1;-><init>(Lcom/app/orsozoxi/SearchActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 65
    :try_start_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/SearchActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "biblenames.xml"

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 66
    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    move-result v0

    .line 67
    new-array v0, v0, [B

    .line 68
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    .line 69
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([B)V

    .line 71
    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x49

    .line 74
    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/app/orsozoxi/SearchActivity;->books:[Ljava/lang/String;

    const/4 v1, 0x0

    .line 75
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    if-ge v1, v0, :cond_0

    .line 77
    iget-object v2, p0, Lcom/app/orsozoxi/SearchActivity;->books:[Ljava/lang/String;

    aget-object v3, p1, v1

    aput-object v3, v2, v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 80
    :cond_1
    new-instance p1, Landroid/widget/ArrayAdapter;

    iget-object v0, p0, Lcom/app/orsozoxi/SearchActivity;->books:[Ljava/lang/String;

    const v1, 0x7f0c0174

    invoke-direct {p1, p0, v1, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/app/orsozoxi/SearchActivity;->adapter:Landroid/widget/ArrayAdapter;

    const v0, 0x1090009

    .line 82
    invoke-virtual {p1, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 83
    iget-object p1, p0, Lcom/app/orsozoxi/SearchActivity;->spinner:Landroid/widget/Spinner;

    iget-object v0, p0, Lcom/app/orsozoxi/SearchActivity;->adapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 88
    :catch_0
    iget-object p1, p0, Lcom/app/orsozoxi/SearchActivity;->spinner:Landroid/widget/Spinner;

    new-instance v0, Lcom/app/orsozoxi/SearchActivity$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/SearchActivity$2;-><init>(Lcom/app/orsozoxi/SearchActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 109
    iget-object p1, p0, Lcom/app/orsozoxi/SearchActivity;->searchButton:Landroid/widget/Button;

    new-instance v0, Lcom/app/orsozoxi/SearchActivity$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/SearchActivity$3;-><init>(Lcom/app/orsozoxi/SearchActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
