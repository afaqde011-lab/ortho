.class public Lcom/app/orsozoxi/SplashScreen;
.super Lcom/app/orsozoxi/BaseActivity;
.source "SplashScreen.java"


# instance fields
.field private counter:I

.field private fifthNavImageView:Landroid/widget/ImageView;

.field private firstNavImageView:Landroid/widget/ImageView;

.field private firstTime:Z

.field private fourthNavImageView:Landroid/widget/ImageView;

.field private isFinish:Z

.field isInternetPresent:Ljava/lang/Boolean;

.field private secondNavImageView:Landroid/widget/ImageView;

.field private showbuzz:Z

.field protected splashTime:I

.field private thirdNavImageView:Landroid/widget/ImageView;

.field private waited:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 32
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 36
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/app/orsozoxi/SplashScreen;->isInternetPresent:Ljava/lang/Boolean;

    .line 38
    iput-boolean v0, p0, Lcom/app/orsozoxi/SplashScreen;->showbuzz:Z

    .line 39
    iput-boolean v0, p0, Lcom/app/orsozoxi/SplashScreen;->firstTime:Z

    const/16 v1, 0xbb9

    .line 40
    iput v1, p0, Lcom/app/orsozoxi/SplashScreen;->splashTime:I

    .line 41
    iput-boolean v0, p0, Lcom/app/orsozoxi/SplashScreen;->isFinish:Z

    .line 42
    iput v0, p0, Lcom/app/orsozoxi/SplashScreen;->counter:I

    .line 43
    iput v0, p0, Lcom/app/orsozoxi/SplashScreen;->waited:I

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/SplashScreen;)Z
    .locals 0

    .line 32
    iget-boolean p0, p0, Lcom/app/orsozoxi/SplashScreen;->isFinish:Z

    return p0
.end method

.method static synthetic access$002(Lcom/app/orsozoxi/SplashScreen;Z)Z
    .locals 0

    .line 32
    iput-boolean p1, p0, Lcom/app/orsozoxi/SplashScreen;->isFinish:Z

    return p1
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/SplashScreen;)I
    .locals 0

    .line 32
    iget p0, p0, Lcom/app/orsozoxi/SplashScreen;->waited:I

    return p0
.end method

.method static synthetic access$112(Lcom/app/orsozoxi/SplashScreen;I)I
    .locals 1

    .line 32
    iget v0, p0, Lcom/app/orsozoxi/SplashScreen;->waited:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/app/orsozoxi/SplashScreen;->waited:I

    return v0
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/SplashScreen;)I
    .locals 0

    .line 32
    iget p0, p0, Lcom/app/orsozoxi/SplashScreen;->counter:I

    return p0
.end method

.method static synthetic access$208(Lcom/app/orsozoxi/SplashScreen;)I
    .locals 2

    .line 32
    iget v0, p0, Lcom/app/orsozoxi/SplashScreen;->counter:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/app/orsozoxi/SplashScreen;->counter:I

    return v0
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/SplashScreen;)Landroid/widget/ImageView;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/app/orsozoxi/SplashScreen;->firstNavImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/SplashScreen;)Landroid/widget/ImageView;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/app/orsozoxi/SplashScreen;->secondNavImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/SplashScreen;)Landroid/widget/ImageView;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/app/orsozoxi/SplashScreen;->thirdNavImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$600(Lcom/app/orsozoxi/SplashScreen;)Landroid/widget/ImageView;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/app/orsozoxi/SplashScreen;->fourthNavImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$700(Lcom/app/orsozoxi/SplashScreen;)Landroid/widget/ImageView;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/app/orsozoxi/SplashScreen;->fifthNavImageView:Landroid/widget/ImageView;

    return-object p0
.end method


# virtual methods
.method public getHashCode()V
    .locals 7

    .line 111
    const-string v0, "KeyHash:"

    :try_start_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/SplashScreen;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    invoke-virtual {p0}, Lcom/app/orsozoxi/SplashScreen;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 113
    invoke-virtual {p0}, Lcom/app/orsozoxi/SplashScreen;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x40

    .line 112
    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 114
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    aget-object v5, v1, v4

    .line 115
    const-string v6, "SHA"

    invoke-static {v6}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v6

    .line 116
    invoke-virtual {v5}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/security/MessageDigest;->update([B)V

    .line 118
    invoke-virtual {v6}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v5

    invoke-static {v5, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v5

    .line 117
    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 123
    invoke-virtual {v0}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    goto :goto_1

    :catch_1
    move-exception v0

    .line 121
    invoke-virtual {v0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    :cond_0
    :goto_1
    return-void
.end method

.method public initNavBuzz()V
    .locals 1

    const v0, 0x7f09020b

    .line 129
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SplashScreen;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/app/orsozoxi/SplashScreen;->firstNavImageView:Landroid/widget/ImageView;

    const v0, 0x7f09020c

    .line 130
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SplashScreen;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/app/orsozoxi/SplashScreen;->secondNavImageView:Landroid/widget/ImageView;

    const v0, 0x7f09020d

    .line 131
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SplashScreen;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/app/orsozoxi/SplashScreen;->thirdNavImageView:Landroid/widget/ImageView;

    const v0, 0x7f09020e

    .line 132
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SplashScreen;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/app/orsozoxi/SplashScreen;->fourthNavImageView:Landroid/widget/ImageView;

    const v0, 0x7f09020f

    .line 133
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SplashScreen;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/app/orsozoxi/SplashScreen;->fifthNavImageView:Landroid/widget/ImageView;

    return-void
.end method

.method public isGooglePlayServicesAvailable(Landroid/app/Activity;)Z
    .locals 1

    .line 98
    invoke-static {}, Lcom/google/android/gms/common/GoogleApiAvailability;->getInstance()Lcom/google/android/gms/common/GoogleApiAvailability;

    move-result-object v0

    .line 99
    invoke-virtual {v0, p1}, Lcom/google/android/gms/common/GoogleApiAvailability;->isGooglePlayServicesAvailable(Landroid/content/Context;)I

    move-result p1

    if-eqz p1, :cond_0

    .line 101
    invoke-virtual {v0, p1}, Lcom/google/android/gms/common/GoogleApiAvailability;->isUserResolvableError(I)Z

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public jump()V
    .locals 2

    .line 193
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/app/orsozoxi/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 194
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SplashScreen;->startActivity(Landroid/content/Intent;)V

    .line 195
    invoke-virtual {p0}, Lcom/app/orsozoxi/SplashScreen;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 50
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0056

    .line 51
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SplashScreen;->setContentView(I)V

    .line 52
    invoke-virtual {p0}, Lcom/app/orsozoxi/SplashScreen;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 55
    invoke-virtual {p0}, Lcom/app/orsozoxi/SplashScreen;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/SplashScreen$1;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/SplashScreen$1;-><init>(Lcom/app/orsozoxi/SplashScreen;Z)V

    invoke-virtual {p1, p0, v0}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    .line 66
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->isPlay_Store()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0, p0}, Lcom/app/orsozoxi/SplashScreen;->isGooglePlayServicesAvailable(Landroid/app/Activity;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 68
    invoke-static {p0}, Lcom/app/orsozoxi/Orsozoxi;->activateFireBase(Landroid/content/Context;)V

    .line 71
    :cond_0
    new-instance p1, Lcom/app/orsozoxi/katamarsReaders;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/katamarsReaders;-><init>(Landroid/app/Activity;Z)V

    .line 72
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 73
    iget-object v1, p1, Lcom/app/orsozoxi/katamarsReaders;->splashEid:Ljava/lang/String;

    const-string v2, "kyama"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v2, 0x7f090238

    if-eqz v1, :cond_1

    .line 75
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/SplashScreen;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f08027f

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_0

    .line 77
    :cond_1
    iget-object v1, p1, Lcom/app/orsozoxi/katamarsReaders;->splashEid:Ljava/lang/String;

    const-string v3, "alam"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v3, 0x7f080087

    if-eqz v1, :cond_2

    .line 79
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/SplashScreen;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_0

    .line 81
    :cond_2
    iget-object v1, p1, Lcom/app/orsozoxi/katamarsReaders;->splashEid:Ljava/lang/String;

    const-string v4, "a7d_shaaneen"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const/16 v1, 0xd

    if-lt v0, v1, :cond_3

    .line 83
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/SplashScreen;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_0

    .line 85
    :cond_3
    iget-object v0, p1, Lcom/app/orsozoxi/katamarsReaders;->splashEid:Ljava/lang/String;

    const-string v1, "gotas"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 87
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/SplashScreen;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f080330

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_0

    .line 89
    :cond_4
    iget-object p1, p1, Lcom/app/orsozoxi/katamarsReaders;->splashEid:Ljava/lang/String;

    const-string v0, "melad"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 91
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/SplashScreen;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f080331

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 93
    :cond_5
    :goto_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/SplashScreen;->initNavBuzz()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 138
    new-instance v0, Lcom/app/orsozoxi/SplashScreen$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/SplashScreen$2;-><init>(Lcom/app/orsozoxi/SplashScreen;)V

    .line 186
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 187
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onResume()V

    return-void
.end method
