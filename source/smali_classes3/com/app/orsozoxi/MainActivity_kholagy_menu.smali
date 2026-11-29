.class public Lcom/app/orsozoxi/MainActivity_kholagy_menu;
.super Lcom/app/orsozoxi/BaseActivity;
.source "MainActivity_kholagy_menu.java"


# instance fields
.field private cd:Lcom/app/orsozoxi/Others/ConnectionDetector;

.field fileWithinMyDirHTML:Ljava/io/File;

.field private mProgressDialog:Landroid/app/ProgressDialog;

.field signFilePath:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    return-void
.end method

.method private ShowAfter5Message()V
    .locals 3

    .line 137
    new-instance v0, Lcom/app/orsozoxi/katamarsReaders;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/katamarsReaders;-><init>(Landroid/app/Activity;Z)V

    .line 138
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    const/16 v2, 0xb

    .line 140
    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/16 v2, 0x11

    if-lt v1, v2, :cond_0

    iget-object v1, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v2, "kyama"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v2, "gomaa_azema"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v2, "sabt_farah"

    .line 141
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v2, "barmoon_gotas_lastday"

    .line 142
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v2, "barmoon_gotas_lastday_sun"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v2, "eid_gotas"

    .line 143
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v2, "barmoon_melad_lastday"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v0, v0, Lcom/app/orsozoxi/katamarsReaders;->eidName:Ljava/lang/String;

    const-string v1, "eid_melad"

    .line 144
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 148
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f080287

    .line 149
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f120039

    .line 150
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f12003a

    .line 151
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_kholagy_menu$8;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu$8;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V

    const v2, 0x7f12032c

    .line 152
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 158
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->signLanguageReader()V

    return-void
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)Landroid/app/ProgressDialog;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->mProgressDialog:Landroid/app/ProgressDialog;

    return-object p0
.end method

.method static synthetic access$102(Lcom/app/orsozoxi/MainActivity_kholagy_menu;Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->mProgressDialog:Landroid/app/ProgressDialog;

    return-object p1
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->downloadHTMLFileAsync()V

    return-void
.end method

.method private downloadHTMLFileAsync()V
    .locals 2

    .line 275
    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 323
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 324
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_kholagy_menu$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V

    .line 325
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private manageData()V
    .locals 3

    .line 234
    const-string/jumbo v0, "tag"

    const-string v1, "id="

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f120462

    .line 239
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12011e

    .line 241
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12032c

    .line 242
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/MainActivity_kholagy_menu$9;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu$9;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f120080

    .line 260
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/MainActivity_kholagy_menu$10;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu$10;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 266
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private signLanguageReader()V
    .locals 2

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/app/orsozoxi/Others/CommonUtilities;->getInternalPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "kholagy.pdf"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->signFilePath:Ljava/lang/String;

    .line 172
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->signFilePath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 173
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 178
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->signFilePath:Ljava/lang/String;

    const v1, 0x7f120462

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/app/orsozoxi/PdfHelper;->openPdf(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 181
    :cond_0
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->manageData()V

    return-void
.end method


# virtual methods
.method public checkinternet()Z
    .locals 2

    .line 223
    new-instance v0, Lcom/app/orsozoxi/Others/ConnectionDetector;

    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Others/ConnectionDetector;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->cd:Lcom/app/orsozoxi/Others/ConnectionDetector;

    .line 225
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/ConnectionDetector;->isConnectingToInternet()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isStoragePermissionGranted()Z
    .locals 4

    .line 186
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/4 v2, 0x1

    if-lt v0, v1, :cond_0

    .line 188
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->manageData()V

    return v2

    .line 192
    :cond_0
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    const-string v3, "Orso"

    if-nez v1, :cond_1

    .line 194
    const-string v0, "Permission is granted"

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->manageData()V

    return v2

    .line 199
    :cond_1
    const-string v1, "Permission is revoked"

    invoke-static {v3, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$downloadHTMLFileAsync$0$com-app-orsozoxi-MainActivity_kholagy_menu()Ljava/lang/Boolean;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    const/4 v0, 0x0

    .line 278
    :try_start_0
    const-string/jumbo v1, "test"

    const-string v2, "download"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    new-instance v1, Ljava/net/URL;

    const-string v2, "https://www.orsozoxi.net/app_update/dd/kholagy.pdf"

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 282
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    .line 283
    const-string v2, "Content-Type"

    const-string/jumbo v3, "text/plain; charset=utf-8"

    invoke-virtual {v1, v2, v3}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 284
    const-string v2, "Expect"

    const-string v3, "100-continue"

    invoke-virtual {v1, v2, v3}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 287
    invoke-virtual {v1, v2}, Ljava/net/URLConnection;->setDoOutput(Z)V

    .line 290
    invoke-virtual {v1}, Ljava/net/URLConnection;->connect()V

    .line 292
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->signFilePath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->fileWithinMyDirHTML:Ljava/io/File;

    .line 294
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 295
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->fileWithinMyDirHTML:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 296
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->signFilePath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->fileWithinMyDirHTML:Ljava/io/File;

    .line 301
    :cond_0
    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->fileWithinMyDirHTML:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 304
    invoke-virtual {v1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const/16 v3, 0x400

    .line 306
    new-array v3, v3, [B

    .line 312
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_1

    .line 315
    invoke-virtual {v2, v3, v0, v4}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 317
    :cond_1
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 319
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 321
    :goto_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$downloadHTMLFileAsync$1$com-app-orsozoxi-MainActivity_kholagy_menu(Ljava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 327
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V

    .line 331
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->signFilePath:Ljava/lang/String;

    const v0, 0x7f120462

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/app/orsozoxi/PdfHelper;->openPdf(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 44
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 45
    invoke-virtual {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f0c0037

    .line 47
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->setContentView(I)V

    const p1, 0x7f0904be

    .line 49
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f120462

    .line 50
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    const p1, 0x7f0900d4

    .line 52
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 53
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 54
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 55
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 56
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v1, 0x7f090245

    .line 57
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 58
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 60
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 61
    new-instance v1, Lcom/app/orsozoxi/MainActivity_kholagy_menu$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu$1;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_menu;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 70
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->ShowAfter5Message()V

    const p1, 0x7f0900b4

    .line 72
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu$2;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900b5

    .line 83
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu$3;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900c2

    .line 94
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu$4;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900bd

    .line 105
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$5;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu$5;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900d2

    .line 116
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$6;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu$6;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900af

    .line 125
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$7;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu$7;-><init>(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2

    .line 213
    invoke-super {p0, p1, p2, p3}, Lcom/app/orsozoxi/BaseActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/4 p1, 0x0

    .line 214
    aget v0, p3, p1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    aget v0, p3, v0

    if-nez v0, :cond_0

    .line 215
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

    .line 217
    invoke-direct {p0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->manageData()V

    :cond_0
    return-void
.end method

.method protected onStart()V
    .locals 0

    .line 164
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onStart()V

    return-void
.end method
