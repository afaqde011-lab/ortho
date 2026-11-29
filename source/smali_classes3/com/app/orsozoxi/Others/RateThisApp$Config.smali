.class public Lcom/app/orsozoxi/Others/RateThisApp$Config;
.super Ljava/lang/Object;
.source "RateThisApp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Others/RateThisApp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Config"
.end annotation


# static fields
.field public static final CANCEL_MODE_BACK_KEY:I = 0x1

.field public static final CANCEL_MODE_BACK_KEY_OR_TOUCH_OUTSIDE:I = 0x0

.field public static final CANCEL_MODE_NONE:I = 0x2


# instance fields
.field private mCancelButton:I

.field private mCancelMode:I

.field private mCriteriaInstallDays:I

.field private mCriteriaLaunchTimes:I

.field private mMessageId:I

.field private mNoButtonId:I

.field private mTitleId:I

.field private mUrl:Ljava/lang/String;

.field private mYesButtonId:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x7

    const/16 v1, 0xa

    .line 397
    invoke-direct {p0, v0, v1}, Lcom/app/orsozoxi/Others/RateThisApp$Config;-><init>(II)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1

    .line 405
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 383
    iput-object v0, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mUrl:Ljava/lang/String;

    const/4 v0, 0x0

    .line 386
    iput v0, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mTitleId:I

    .line 387
    iput v0, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mMessageId:I

    .line 388
    iput v0, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mYesButtonId:I

    .line 389
    iput v0, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mNoButtonId:I

    .line 390
    iput v0, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mCancelButton:I

    .line 391
    iput v0, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mCancelMode:I

    .line 406
    iput p1, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mCriteriaInstallDays:I

    .line 407
    iput p2, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mCriteriaLaunchTimes:I

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I
    .locals 0

    .line 378
    iget p0, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mCriteriaLaunchTimes:I

    return p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I
    .locals 0

    .line 378
    iget p0, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mCriteriaInstallDays:I

    return p0
.end method

.method static synthetic access$1000(Lcom/app/orsozoxi/Others/RateThisApp$Config;)Ljava/lang/String;
    .locals 0

    .line 378
    iget-object p0, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I
    .locals 0

    .line 378
    iget p0, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mTitleId:I

    return p0
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I
    .locals 0

    .line 378
    iget p0, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mMessageId:I

    return p0
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I
    .locals 0

    .line 378
    iget p0, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mCancelButton:I

    return p0
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I
    .locals 0

    .line 378
    iget p0, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mNoButtonId:I

    return p0
.end method

.method static synthetic access$600(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I
    .locals 0

    .line 378
    iget p0, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mYesButtonId:I

    return p0
.end method

.method static synthetic access$700(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I
    .locals 0

    .line 378
    iget p0, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mCancelMode:I

    return p0
.end method


# virtual methods
.method public setCancelButtonText(I)V
    .locals 0

    .line 447
    iput p1, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mCancelButton:I

    return-void
.end method

.method public setCancelMode(I)V
    .locals 0

    .line 464
    iput p1, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mCancelMode:I

    return-void
.end method

.method public setMessage(I)V
    .locals 0

    .line 423
    iput p1, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mMessageId:I

    return-void
.end method

.method public setNoButtonText(I)V
    .locals 0

    .line 439
    iput p1, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mNoButtonId:I

    return-void
.end method

.method public setTitle(I)V
    .locals 0

    .line 415
    iput p1, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mTitleId:I

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    .line 456
    iput-object p1, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mUrl:Ljava/lang/String;

    return-void
.end method

.method public setYesButtonText(I)V
    .locals 0

    .line 431
    iput p1, p0, Lcom/app/orsozoxi/Others/RateThisApp$Config;->mYesButtonId:I

    return-void
.end method
