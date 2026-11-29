.class public Lcom/app/orsozoxi/Others/RateThisApp;
.super Ljava/lang/Object;
.source "RateThisApp.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Others/RateThisApp$Config;,
        Lcom/app/orsozoxi/Others/RateThisApp$Callback;
    }
.end annotation


# static fields
.field public static final DEBUG:Z = false

.field private static final KEY_ASK_LATER_DATE:Ljava/lang/String; = "rta_ask_later_date"

.field private static final KEY_INSTALL_DATE:Ljava/lang/String; = "rta_install_date"

.field private static final KEY_LAUNCH_TIMES:Ljava/lang/String; = "rta_launch_times"

.field private static final KEY_OPT_OUT:Ljava/lang/String; = "rta_opt_out"

.field private static final PREF_NAME:Ljava/lang/String; = "RateThisApp"

.field private static final TAG:Ljava/lang/String; = "RateThisApp"

.field private static mAskLaterDate:Ljava/util/Date;

.field private static mInstallDate:Ljava/util/Date;

.field private static mLaunchTimes:I

.field private static mOptOut:Z

.field private static sCallback:Lcom/app/orsozoxi/Others/RateThisApp$Callback;

.field private static sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

.field private static sDialogRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/appcompat/app/AlertDialog;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    sput-object v0, Lcom/app/orsozoxi/Others/RateThisApp;->mInstallDate:Ljava/util/Date;

    const/4 v0, 0x0

    .line 45
    sput v0, Lcom/app/orsozoxi/Others/RateThisApp;->mLaunchTimes:I

    .line 46
    sput-boolean v0, Lcom/app/orsozoxi/Others/RateThisApp;->mOptOut:Z

    .line 47
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    sput-object v0, Lcom/app/orsozoxi/Others/RateThisApp;->mAskLaterDate:Ljava/util/Date;

    .line 49
    new-instance v0, Lcom/app/orsozoxi/Others/RateThisApp$Config;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/RateThisApp$Config;-><init>()V

    sput-object v0, Lcom/app/orsozoxi/Others/RateThisApp;->sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

    const/4 v0, 0x0

    .line 50
    sput-object v0, Lcom/app/orsozoxi/Others/RateThisApp;->sCallback:Lcom/app/orsozoxi/Others/RateThisApp$Callback;

    .line 52
    sput-object v0, Lcom/app/orsozoxi/Others/RateThisApp;->sDialogRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$1100(Landroid/content/Context;Z)V
    .locals 0

    .line 34
    invoke-static {p0, p1}, Lcom/app/orsozoxi/Others/RateThisApp;->setOptOut(Landroid/content/Context;Z)V

    return-void
.end method

.method static synthetic access$1200(Landroid/content/Context;)V
    .locals 0

    .line 34
    invoke-static {p0}, Lcom/app/orsozoxi/Others/RateThisApp;->clearSharedPreferences(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1300(Landroid/content/Context;)V
    .locals 0

    .line 34
    invoke-static {p0}, Lcom/app/orsozoxi/Others/RateThisApp;->storeAskLaterDate(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1400()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 34
    sget-object v0, Lcom/app/orsozoxi/Others/RateThisApp;->sDialogRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$800()Lcom/app/orsozoxi/Others/RateThisApp$Callback;
    .locals 1

    .line 34
    sget-object v0, Lcom/app/orsozoxi/Others/RateThisApp;->sCallback:Lcom/app/orsozoxi/Others/RateThisApp$Callback;

    return-object v0
.end method

.method static synthetic access$900()Lcom/app/orsozoxi/Others/RateThisApp$Config;
    .locals 1

    .line 34
    sget-object v0, Lcom/app/orsozoxi/Others/RateThisApp;->sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

    return-object v0
.end method

.method private static clearSharedPreferences(Landroid/content/Context;)V
    .locals 2

    .line 299
    const-string v0, "RateThisApp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 300
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 301
    const-string v0, "rta_install_date"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 302
    const-string v0, "rta_launch_times"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 303
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static getLaunchCount(Landroid/content/Context;)I
    .locals 2

    .line 197
    const-string v0, "RateThisApp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 198
    const-string v0, "rta_launch_times"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static init(Lcom/app/orsozoxi/Others/RateThisApp$Config;)V
    .locals 0

    .line 64
    sput-object p0, Lcom/app/orsozoxi/Others/RateThisApp;->sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

    return-void
.end method

.method private static log(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static onCreate(Landroid/content/Context;)V
    .locals 10

    .line 82
    const-string v0, "RateThisApp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 83
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 85
    const-string v3, "rta_install_date"

    const-wide/16 v4, 0x0

    invoke-interface {v0, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    cmp-long v6, v6, v4

    if-nez v6, :cond_0

    .line 86
    invoke-static {p0, v2}, Lcom/app/orsozoxi/Others/RateThisApp;->storeInstallDate(Landroid/content/Context;Landroid/content/SharedPreferences$Editor;)V

    .line 89
    :cond_0
    const-string v6, "rta_launch_times"

    invoke-interface {v0, v6, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    add-int/lit8 v7, v7, 0x1

    .line 91
    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 92
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Launch times; "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/app/orsozoxi/Others/RateThisApp;->log(Ljava/lang/String;)V

    .line 94
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 96
    new-instance v2, Ljava/util/Date;

    invoke-interface {v0, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    invoke-direct {v2, v7, v8}, Ljava/util/Date;-><init>(J)V

    sput-object v2, Lcom/app/orsozoxi/Others/RateThisApp;->mInstallDate:Ljava/util/Date;

    .line 97
    invoke-interface {v0, v6, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    sput v2, Lcom/app/orsozoxi/Others/RateThisApp;->mLaunchTimes:I

    .line 98
    const-string v2, "rta_opt_out"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/app/orsozoxi/Others/RateThisApp;->mOptOut:Z

    .line 99
    new-instance v1, Ljava/util/Date;

    const-string v2, "rta_ask_later_date"

    invoke-interface {v0, v2, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    sput-object v1, Lcom/app/orsozoxi/Others/RateThisApp;->mAskLaterDate:Ljava/util/Date;

    .line 101
    invoke-static {p0}, Lcom/app/orsozoxi/Others/RateThisApp;->printStatus(Landroid/content/Context;)V

    return-void
.end method

.method public static onStart(Landroid/content/Context;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 111
    invoke-static {p0}, Lcom/app/orsozoxi/Others/RateThisApp;->onCreate(Landroid/content/Context;)V

    return-void
.end method

.method private static printStatus(Landroid/content/Context;)V
    .locals 6

    .line 358
    const-string v0, "RateThisApp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 359
    const-string v0, "*** RateThisApp Status ***"

    invoke-static {v0}, Lcom/app/orsozoxi/Others/RateThisApp;->log(Ljava/lang/String;)V

    .line 360
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Install Date: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/util/Date;

    const-string v3, "rta_install_date"

    const-wide/16 v4, 0x0

    invoke-interface {p0, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/app/orsozoxi/Others/RateThisApp;->log(Ljava/lang/String;)V

    .line 361
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Launch Times: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "rta_launch_times"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/app/orsozoxi/Others/RateThisApp;->log(Ljava/lang/String;)V

    .line 362
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Opt out: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "rta_opt_out"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/app/orsozoxi/Others/RateThisApp;->log(Ljava/lang/String;)V

    return-void
.end method

.method public static setCallback(Lcom/app/orsozoxi/Others/RateThisApp$Callback;)V
    .locals 0

    .line 73
    sput-object p0, Lcom/app/orsozoxi/Others/RateThisApp;->sCallback:Lcom/app/orsozoxi/Others/RateThisApp$Callback;

    return-void
.end method

.method private static setOptOut(Landroid/content/Context;Z)V
    .locals 2

    .line 314
    const-string v0, "RateThisApp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 315
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 316
    const-string v0, "rta_opt_out"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 317
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 318
    sput-boolean p1, Lcom/app/orsozoxi/Others/RateThisApp;->mOptOut:Z

    return-void
.end method

.method public static shouldShowRateDialog()Z
    .locals 10

    .line 150
    sget-boolean v0, Lcom/app/orsozoxi/Others/RateThisApp;->mOptOut:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 153
    :cond_0
    sget v0, Lcom/app/orsozoxi/Others/RateThisApp;->mLaunchTimes:I

    sget-object v2, Lcom/app/orsozoxi/Others/RateThisApp;->sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

    invoke-static {v2}, Lcom/app/orsozoxi/Others/RateThisApp$Config;->access$000(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I

    move-result v2

    const/4 v3, 0x1

    if-lt v0, v2, :cond_1

    return v3

    .line 156
    :cond_1
    sget-object v0, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    sget-object v2, Lcom/app/orsozoxi/Others/RateThisApp;->sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

    invoke-static {v2}, Lcom/app/orsozoxi/Others/RateThisApp$Config;->access$100(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I

    move-result v2

    int-to-long v4, v2

    invoke-virtual {v0, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v4

    .line 157
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    sget-object v0, Lcom/app/orsozoxi/Others/RateThisApp;->mInstallDate:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v8

    sub-long/2addr v6, v8

    cmp-long v0, v6, v4

    if-ltz v0, :cond_2

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 158
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    sget-object v0, Lcom/app/orsozoxi/Others/RateThisApp;->mAskLaterDate:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v8

    sub-long/2addr v6, v8

    cmp-long v0, v6, v4

    if-ltz v0, :cond_2

    return v3

    :cond_2
    return v1
.end method

.method public static showRateDialog(Landroid/content/Context;)V
    .locals 1

    .line 170
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 171
    invoke-static {p0, v0}, Lcom/app/orsozoxi/Others/RateThisApp;->showRateDialog(Landroid/content/Context;Landroidx/appcompat/app/AlertDialog$Builder;)V

    return-void
.end method

.method public static showRateDialog(Landroid/content/Context;I)V
    .locals 1

    .line 180
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 181
    invoke-static {p0, v0}, Lcom/app/orsozoxi/Others/RateThisApp;->showRateDialog(Landroid/content/Context;Landroidx/appcompat/app/AlertDialog$Builder;)V

    return-void
.end method

.method private static showRateDialog(Landroid/content/Context;Landroidx/appcompat/app/AlertDialog$Builder;)V
    .locals 6

    .line 202
    sget-object v0, Lcom/app/orsozoxi/Others/RateThisApp;->sDialogRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    .line 207
    :cond_0
    sget-object v0, Lcom/app/orsozoxi/Others/RateThisApp;->sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

    invoke-static {v0}, Lcom/app/orsozoxi/Others/RateThisApp$Config;->access$200(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/app/orsozoxi/Others/RateThisApp;->sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

    invoke-static {v0}, Lcom/app/orsozoxi/Others/RateThisApp$Config;->access$200(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I

    move-result v0

    goto :goto_0

    :cond_1
    const v0, 0x7f120390

    .line 208
    :goto_0
    sget-object v1, Lcom/app/orsozoxi/Others/RateThisApp;->sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

    invoke-static {v1}, Lcom/app/orsozoxi/Others/RateThisApp$Config;->access$300(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lcom/app/orsozoxi/Others/RateThisApp;->sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

    invoke-static {v1}, Lcom/app/orsozoxi/Others/RateThisApp$Config;->access$300(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I

    move-result v1

    goto :goto_1

    :cond_2
    const v1, 0x7f12038d

    .line 209
    :goto_1
    sget-object v2, Lcom/app/orsozoxi/Others/RateThisApp;->sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

    invoke-static {v2}, Lcom/app/orsozoxi/Others/RateThisApp$Config;->access$400(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I

    move-result v2

    if-eqz v2, :cond_3

    sget-object v2, Lcom/app/orsozoxi/Others/RateThisApp;->sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

    invoke-static {v2}, Lcom/app/orsozoxi/Others/RateThisApp$Config;->access$400(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I

    move-result v2

    goto :goto_2

    :cond_3
    const v2, 0x7f12038c

    .line 210
    :goto_2
    sget-object v3, Lcom/app/orsozoxi/Others/RateThisApp;->sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

    invoke-static {v3}, Lcom/app/orsozoxi/Others/RateThisApp$Config;->access$500(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I

    move-result v3

    if-eqz v3, :cond_4

    sget-object v3, Lcom/app/orsozoxi/Others/RateThisApp;->sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

    invoke-static {v3}, Lcom/app/orsozoxi/Others/RateThisApp$Config;->access$500(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I

    move-result v3

    goto :goto_3

    :cond_4
    const v3, 0x7f12038e

    .line 211
    :goto_3
    sget-object v4, Lcom/app/orsozoxi/Others/RateThisApp;->sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

    invoke-static {v4}, Lcom/app/orsozoxi/Others/RateThisApp$Config;->access$600(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I

    move-result v4

    if-eqz v4, :cond_5

    sget-object v4, Lcom/app/orsozoxi/Others/RateThisApp;->sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

    invoke-static {v4}, Lcom/app/orsozoxi/Others/RateThisApp$Config;->access$600(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I

    move-result v4

    goto :goto_4

    :cond_5
    const v4, 0x7f12038f

    .line 212
    :goto_4
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 213
    invoke-virtual {p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 214
    sget-object v0, Lcom/app/orsozoxi/Others/RateThisApp;->sConfig:Lcom/app/orsozoxi/Others/RateThisApp$Config;

    invoke-static {v0}, Lcom/app/orsozoxi/Others/RateThisApp$Config;->access$700(Lcom/app/orsozoxi/Others/RateThisApp$Config;)I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    const/4 v5, 0x0

    if-eq v0, v1, :cond_7

    const/4 v1, 0x2

    if-eq v0, v1, :cond_6

    goto :goto_5

    .line 233
    :cond_6
    invoke-virtual {p1, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    goto :goto_5

    .line 219
    :cond_7
    invoke-virtual {p1, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 220
    new-instance v0, Lcom/app/orsozoxi/Others/RateThisApp$1;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/RateThisApp$1;-><init>()V

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    goto :goto_5

    .line 216
    :cond_8
    invoke-virtual {p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 236
    :goto_5
    new-instance v0, Lcom/app/orsozoxi/Others/RateThisApp$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Others/RateThisApp$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v4, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 255
    new-instance v0, Lcom/app/orsozoxi/Others/RateThisApp$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Others/RateThisApp$3;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 265
    new-instance v0, Lcom/app/orsozoxi/Others/RateThisApp$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Others/RateThisApp$4;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v3, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 274
    new-instance v0, Lcom/app/orsozoxi/Others/RateThisApp$5;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Others/RateThisApp$5;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 284
    new-instance p0, Lcom/app/orsozoxi/Others/RateThisApp$6;

    invoke-direct {p0}, Lcom/app/orsozoxi/Others/RateThisApp$6;-><init>()V

    invoke-virtual {p1, p0}, Landroidx/appcompat/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 290
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/app/orsozoxi/Others/RateThisApp;->sDialogRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static showRateDialogIfNeeded(Landroid/content/Context;)Z
    .locals 1

    .line 120
    invoke-static {}, Lcom/app/orsozoxi/Others/RateThisApp;->shouldShowRateDialog()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 121
    invoke-static {p0}, Lcom/app/orsozoxi/Others/RateThisApp;->showRateDialog(Landroid/content/Context;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static showRateDialogIfNeeded(Landroid/content/Context;I)Z
    .locals 1

    .line 135
    invoke-static {}, Lcom/app/orsozoxi/Others/RateThisApp;->shouldShowRateDialog()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 136
    invoke-static {p0, p1}, Lcom/app/orsozoxi/Others/RateThisApp;->showRateDialog(Landroid/content/Context;I)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static stopRateDialog(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x1

    .line 189
    invoke-static {p0, v0}, Lcom/app/orsozoxi/Others/RateThisApp;->setOptOut(Landroid/content/Context;Z)V

    return-void
.end method

.method private static storeAskLaterDate(Landroid/content/Context;)V
    .locals 3

    .line 347
    const-string v0, "RateThisApp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 348
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 349
    const-string v0, "rta_ask_later_date"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 350
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static storeInstallDate(Landroid/content/Context;Landroid/content/SharedPreferences$Editor;)V
    .locals 4

    .line 328
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 330
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 332
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 333
    new-instance v1, Ljava/util/Date;

    iget-wide v2, p0, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    move-exception p0

    .line 335
    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    .line 338
    :goto_0
    const-string p0, "rta_install_date"

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    invoke-interface {p1, p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 339
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "First install: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/app/orsozoxi/Others/RateThisApp;->log(Ljava/lang/String;)V

    return-void
.end method
