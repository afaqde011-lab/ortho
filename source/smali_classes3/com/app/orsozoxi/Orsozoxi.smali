.class public Lcom/app/orsozoxi/Orsozoxi;
.super Lit/orsozoxi/android/orsonotes/OrsoNotes;
.source "Orsozoxi.java"


# annotations
.annotation runtime Lorg/acra/annotation/AcraCore;
    buildConfigClass = Lit/orsozoxi/android/orsonotes/BuildConfig;
.end annotation

.annotation runtime Lorg/acra/annotation/AcraToast;
    resText = 0x7f1200e6
.end annotation


# static fields
.field private static mFirebaseAnalytics:Lcom/google/firebase/analytics/FirebaseAnalytics;

.field private static selectedPlaylistItem:Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Lit/orsozoxi/android/orsonotes/OrsoNotes;-><init>()V

    return-void
.end method

.method public static activateFireBase(Landroid/content/Context;)V
    .locals 1

    .line 197
    invoke-static {p0}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;)Lcom/google/firebase/FirebaseApp;

    .line 198
    invoke-static {p0}, Lcom/google/firebase/analytics/FirebaseAnalytics;->getInstance(Landroid/content/Context;)Lcom/google/firebase/analytics/FirebaseAnalytics;

    move-result-object p0

    sput-object p0, Lcom/app/orsozoxi/Orsozoxi;->mFirebaseAnalytics:Lcom/google/firebase/analytics/FirebaseAnalytics;

    const/4 v0, 0x1

    .line 199
    invoke-virtual {p0, v0}, Lcom/google/firebase/analytics/FirebaseAnalytics;->setAnalyticsCollectionEnabled(Z)V

    return-void
.end method

.method private enableStrictMode()V
    .locals 1

    .line 54
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->isDebugBuild()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    invoke-static {}, Landroid/os/StrictMode;->enableDefaults()V

    :cond_0
    return-void
.end method

.method public static getSelectedPlaylistItem()Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;
    .locals 1

    .line 193
    sget-object v0, Lcom/app/orsozoxi/Orsozoxi;->selectedPlaylistItem:Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    return-object v0
.end method

.method public static initImageLoader(Landroid/content/Context;)V
    .locals 1

    .line 180
    new-instance v0, Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration$Builder;

    invoke-direct {v0, p0}, Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration$Builder;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x3

    .line 181
    invoke-virtual {v0, p0}, Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration$Builder;->threadPriority(I)Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration$Builder;

    move-result-object p0

    .line 182
    invoke-virtual {p0}, Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration$Builder;->denyCacheImageMultipleSizesInMemory()Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration$Builder;

    move-result-object p0

    new-instance v0, Lcom/nostra13/universalimageloader/cache/disc/naming/Md5FileNameGenerator;

    invoke-direct {v0}, Lcom/nostra13/universalimageloader/cache/disc/naming/Md5FileNameGenerator;-><init>()V

    .line 183
    invoke-virtual {p0, v0}, Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration$Builder;->diskCacheFileNameGenerator(Lcom/nostra13/universalimageloader/cache/disc/naming/FileNameGenerator;)Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration$Builder;

    move-result-object p0

    const/high16 v0, 0x3200000

    .line 184
    invoke-virtual {p0, v0}, Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration$Builder;->diskCacheSize(I)Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration$Builder;

    move-result-object p0

    sget-object v0, Lcom/nostra13/universalimageloader/core/assist/QueueProcessingType;->LIFO:Lcom/nostra13/universalimageloader/core/assist/QueueProcessingType;

    .line 185
    invoke-virtual {p0, v0}, Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration$Builder;->tasksProcessingOrder(Lcom/nostra13/universalimageloader/core/assist/QueueProcessingType;)Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration$Builder;

    move-result-object p0

    .line 186
    invoke-virtual {p0}, Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration$Builder;->writeDebugLogs()Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration$Builder;

    move-result-object p0

    .line 187
    invoke-virtual {p0}, Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration$Builder;->build()Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration;

    move-result-object p0

    .line 189
    invoke-static {}, Lcom/nostra13/universalimageloader/core/ImageLoader;->getInstance()Lcom/nostra13/universalimageloader/core/ImageLoader;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/nostra13/universalimageloader/core/ImageLoader;->init(Lcom/nostra13/universalimageloader/core/ImageLoaderConfiguration;)V

    return-void
.end method

.method public static isPlay_Store()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static setSelectedPlaylistItem(Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;)V
    .locals 0

    .line 203
    sput-object p0, Lcom/app/orsozoxi/Orsozoxi;->selectedPlaylistItem:Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 47
    invoke-super {p0, p1}, Lit/orsozoxi/android/orsonotes/OrsoNotes;->attachBaseContext(Landroid/content/Context;)V

    .line 48
    invoke-static {p0}, Landroidx/multidex/MultiDex;->install(Landroid/content/Context;)V

    return-void
.end method

.method public isGooglePlayServicesAvailable(Landroid/content/Context;)Z
    .locals 1

    .line 164
    invoke-static {}, Lcom/google/android/gms/common/GoogleApiAvailability;->getInstance()Lcom/google/android/gms/common/GoogleApiAvailability;

    move-result-object v0

    .line 165
    invoke-virtual {v0, p1}, Lcom/google/android/gms/common/GoogleApiAvailability;->isGooglePlayServicesAvailable(Landroid/content/Context;)I

    move-result p1

    if-eqz p1, :cond_0

    .line 167
    invoke-virtual {v0, p1}, Lcom/google/android/gms/common/GoogleApiAvailability;->isUserResolvableError(I)Z

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onCreate()V
    .locals 4

    .line 61
    invoke-super {p0}, Lit/orsozoxi/android/orsonotes/OrsoNotes;->onCreate()V

    .line 62
    invoke-virtual {p0}, Lcom/app/orsozoxi/Orsozoxi;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/app/orsozoxi/Orsozoxi;->initImageLoader(Landroid/content/Context;)V

    .line 64
    new-instance v0, Lcom/app/orsozoxi/Orsozoxi$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Orsozoxi$1;-><init>(Lcom/app/orsozoxi/Orsozoxi;)V

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Orsozoxi;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 125
    invoke-static {p0}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;)Lcom/google/firebase/FirebaseApp;

    .line 126
    invoke-static {p0}, Lcom/app/orsozoxi/Orsozoxi;->activateFireBase(Landroid/content/Context;)V

    .line 128
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->isPlay_Store()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 130
    invoke-static {}, Lcat/ereza/customactivityoncrash/config/CaocConfig$Builder;->create()Lcat/ereza/customactivityoncrash/config/CaocConfig$Builder;

    move-result-object v0

    .line 131
    invoke-virtual {v0, v1}, Lcat/ereza/customactivityoncrash/config/CaocConfig$Builder;->backgroundMode(I)Lcat/ereza/customactivityoncrash/config/CaocConfig$Builder;

    move-result-object v0

    .line 132
    invoke-virtual {v0, v1}, Lcat/ereza/customactivityoncrash/config/CaocConfig$Builder;->showErrorDetails(Z)Lcat/ereza/customactivityoncrash/config/CaocConfig$Builder;

    move-result-object v0

    .line 133
    invoke-virtual {v0, v2}, Lcat/ereza/customactivityoncrash/config/CaocConfig$Builder;->showRestartButton(Z)Lcat/ereza/customactivityoncrash/config/CaocConfig$Builder;

    move-result-object v0

    .line 134
    invoke-virtual {v0, v1}, Lcat/ereza/customactivityoncrash/config/CaocConfig$Builder;->trackActivities(Z)Lcat/ereza/customactivityoncrash/config/CaocConfig$Builder;

    move-result-object v0

    .line 135
    invoke-virtual {v0, v2}, Lcat/ereza/customactivityoncrash/config/CaocConfig$Builder;->logErrorOnRestart(Z)Lcat/ereza/customactivityoncrash/config/CaocConfig$Builder;

    move-result-object v0

    const/high16 v3, 0x7f0f0000

    .line 136
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcat/ereza/customactivityoncrash/config/CaocConfig$Builder;->errorDrawable(Ljava/lang/Integer;)Lcat/ereza/customactivityoncrash/config/CaocConfig$Builder;

    move-result-object v0

    .line 137
    invoke-virtual {v0}, Lcat/ereza/customactivityoncrash/config/CaocConfig$Builder;->apply()V

    .line 138
    invoke-static {}, Lcom/google/firebase/messaging/FirebaseMessaging;->getInstance()Lcom/google/firebase/messaging/FirebaseMessaging;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/google/firebase/messaging/FirebaseMessaging;->setAutoInitEnabled(Z)V

    .line 140
    :cond_0
    const-string v0, "en"

    invoke-static {p0, v0}, Lcom/app/orsozoxi/app;->updateLanguage(Landroid/content/Context;Ljava/lang/String;)V

    .line 143
    invoke-static {}, Lcom/google/firebase/crashlytics/FirebaseCrashlytics;->getInstance()Lcom/google/firebase/crashlytics/FirebaseCrashlytics;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/google/firebase/crashlytics/FirebaseCrashlytics;->setCrashlyticsCollectionEnabled(Z)V

    .line 147
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->isPlay_Store()Z

    move-result v0

    if-nez v0, :cond_2

    .line 150
    invoke-virtual {p0, p0}, Lcom/app/orsozoxi/Orsozoxi;->isGooglePlayServicesAvailable(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 152
    invoke-static {p0}, Lcom/huawei/hms/push/HmsMessaging;->getInstance(Landroid/content/Context;)Lcom/huawei/hms/push/HmsMessaging;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/huawei/hms/push/HmsMessaging;->setAutoInitEnabled(Z)V

    .line 153
    invoke-static {p0}, Lcom/huawei/hms/push/HmsMessaging;->getInstance(Landroid/content/Context;)Lcom/huawei/hms/push/HmsMessaging;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/push/HmsMessaging;->turnOnPush()Lcom/huawei/hmf/tasks/Task;

    return-void

    .line 157
    :cond_1
    invoke-static {p0}, Lcom/huawei/hms/push/HmsMessaging;->getInstance(Landroid/content/Context;)Lcom/huawei/hms/push/HmsMessaging;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/huawei/hms/push/HmsMessaging;->setAutoInitEnabled(Z)V

    .line 158
    invoke-static {p0}, Lcom/huawei/hms/push/HmsMessaging;->getInstance(Landroid/content/Context;)Lcom/huawei/hms/push/HmsMessaging;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/push/HmsMessaging;->turnOffPush()Lcom/huawei/hmf/tasks/Task;

    :cond_2
    return-void
.end method
