.class public Lcom/app/orsozoxi/DallalSettingsActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "DallalSettingsActivity.java"


# instance fields
.field private alamSettings:Lcom/app/orsozoxi/Beans/AlamSettings;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/app/orsozoxi/DallalSettingsActivity;->alamSettings:Lcom/app/orsozoxi/Beans/AlamSettings;

    return-object p0
.end method


# virtual methods
.method public cancelButtonAction(Landroid/view/View;)V
    .locals 0

    .line 296
    invoke-virtual {p0}, Lcom/app/orsozoxi/DallalSettingsActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 20
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0095

    .line 22
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->setContentView(I)V

    .line 24
    new-instance p1, Lcom/app/orsozoxi/Beans/AlamSettings;

    invoke-direct {p1}, Lcom/app/orsozoxi/Beans/AlamSettings;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity;->alamSettings:Lcom/app/orsozoxi/Beans/AlamSettings;

    .line 26
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const v0, 0x7f120075

    .line 27
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/DallalSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f120072

    .line 28
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/DallalSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f120076

    .line 29
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/DallalSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f120077

    .line 30
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/DallalSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f120073

    .line 31
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/DallalSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f120071

    .line 32
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/DallalSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v0, 0x7f120074

    .line 33
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/DallalSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 34
    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x7f0c0069

    invoke-direct {v0, p0, v1, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 37
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 38
    const-string v2, "15px"

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 39
    const-string v2, "20px"

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    const-string v2, "25px"

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 41
    const-string v2, "30px"

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 42
    const-string v2, "35px"

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 43
    const-string v2, "40px"

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 44
    const-string v2, "45px"

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 45
    const-string v2, "50px"

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 46
    new-instance v2, Landroid/widget/ArrayAdapter;

    invoke-direct {v2, p0, v1, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    const p1, 0x1090009

    .line 49
    invoke-virtual {v2, p1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 50
    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    const p1, 0x7f090411

    .line 51
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    const v1, 0x7f090412

    .line 52
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/DallalSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    const v3, 0x7f09040c

    .line 53
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/DallalSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Spinner;

    const v4, 0x7f09040d

    .line 54
    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/DallalSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Spinner;

    .line 56
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 57
    invoke-virtual {v3, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 58
    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 59
    invoke-virtual {v4, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 61
    new-instance v0, Lcom/app/orsozoxi/DallalSettingsActivity$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/DallalSettingsActivity$1;-><init>(Lcom/app/orsozoxi/DallalSettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 110
    new-instance v0, Lcom/app/orsozoxi/DallalSettingsActivity$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/DallalSettingsActivity$2;-><init>(Lcom/app/orsozoxi/DallalSettingsActivity;)V

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 163
    new-instance v0, Lcom/app/orsozoxi/DallalSettingsActivity$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/DallalSettingsActivity$3;-><init>(Lcom/app/orsozoxi/DallalSettingsActivity;)V

    invoke-virtual {v4, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 218
    new-instance v0, Lcom/app/orsozoxi/DallalSettingsActivity$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/DallalSettingsActivity$4;-><init>(Lcom/app/orsozoxi/DallalSettingsActivity;)V

    invoke-virtual {v3, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 268
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/Beans/AlamSettings;

    invoke-direct {v0, p0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 270
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/AlamSettings;

    if-eqz v0, :cond_0

    .line 273
    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/AlamSettings;->getSpcopcol()I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 274
    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/AlamSettings;->getSpcopfon()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 275
    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/AlamSettings;->getSparacol()I

    move-result p1

    invoke-virtual {v3, p1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 276
    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/AlamSettings;->getSparafon()I

    move-result p1

    invoke-virtual {v4, p1}, Landroid/widget/Spinner;->setSelection(I)V

    return-void

    :cond_0
    const/4 v0, 0x6

    .line 281
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    const/4 p1, 0x2

    .line 282
    invoke-virtual {v1, p1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 283
    invoke-virtual {v3, p1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 284
    invoke-virtual {v4, p1}, Landroid/widget/Spinner;->setSelection(I)V

    return-void
.end method

.method public saveButtonAction(Landroid/view/View;)V
    .locals 1

    .line 289
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v0, Lcom/app/orsozoxi/Beans/AlamSettings;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 291
    iget-object v0, p0, Lcom/app/orsozoxi/DallalSettingsActivity;->alamSettings:Lcom/app/orsozoxi/Beans/AlamSettings;

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    .line 292
    invoke-virtual {p0}, Lcom/app/orsozoxi/DallalSettingsActivity;->finish()V

    return-void
.end method
