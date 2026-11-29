.class public Lcom/app/orsozoxi/AkwalDetailsActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "AkwalDetailsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final CONTEXT_MENU_ID:I

.field private content:Landroid/view/View;

.field desc:Ljava/lang/String;

.field feedburner:Landroid/widget/TextView;

.field private gestureDetector:Landroid/view/GestureDetector;

.field gui:Ljava/lang/String;

.field private isWhite:Z

.field link:Landroid/widget/TextView;

.field link2:Ljava/lang/String;

.field private mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

.field private menuDateView:Lcom/app/orsozoxi/Views/MenuDateView;

.field pubDate:Landroid/widget/TextView;

.field pubda:Ljava/lang/String;

.field tit:Ljava/lang/String;

.field title:Landroid/widget/TextView;

.field url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 63
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    .line 65
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->tit:Ljava/lang/String;

    .line 66
    iput-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->desc:Ljava/lang/String;

    .line 67
    iput-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->pubda:Ljava/lang/String;

    .line 68
    iput-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->gui:Ljava/lang/String;

    .line 69
    iput-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->url:Ljava/lang/String;

    .line 70
    iput-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->link2:Ljava/lang/String;

    const/4 v0, 0x1

    .line 79
    iput v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->CONTEXT_MENU_ID:I

    const/4 v0, 0x0

    .line 81
    iput-boolean v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->isWhite:Z

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/AkwalDetailsActivity;)Lcom/github/clans/fab/FloatingActionMenu;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    return-object p0
.end method

.method private initFloating()V
    .locals 2

    const v0, 0x7f0902a6

    .line 380
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/clans/fab/FloatingActionMenu;

    iput-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x0

    .line 381
    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setIconAnimated(Z)V

    .line 382
    iget-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setClosedOnTouchOutside(Z)V

    .line 383
    iget-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    new-instance v1, Lcom/app/orsozoxi/AkwalDetailsActivity$5;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/AkwalDetailsActivity$5;-><init>(Lcom/app/orsozoxi/AkwalDetailsActivity;)V

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setOnMenuButtonClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09019d

    .line 391
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a7

    .line 392
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a6

    .line 393
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public isStoragePermissionGranted()Z
    .locals 4

    .line 397
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/4 v2, 0x1

    if-lt v0, v1, :cond_0

    .line 399
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->shareImage()V

    return v2

    .line 403
    :cond_0
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    const-string v3, "Orso"

    if-nez v1, :cond_1

    .line 405
    const-string v0, "Permission is granted"

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->shareImage()V

    return v2

    .line 410
    :cond_1
    const-string v1, "Permission is revoked"

    invoke-static {v3, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$shareImage$0$com-app-orsozoxi-AkwalDetailsActivity()Ljava/io/File;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    const-string v0, ""

    const v1, 0x7f0903d3

    .line 293
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 294
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 293
    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 296
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 300
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/app/orsozoxi/Others/CommonUtilities;->getStoragePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/Orsozoxi"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 301
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 302
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 303
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 304
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ".png"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 306
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 308
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x64

    invoke-virtual {v2, v3, v4, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 309
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 310
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method synthetic lambda$shareImage$1$com-app-orsozoxi-AkwalDetailsActivity(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    if-nez p1, :cond_0

    return-void

    .line 334
    :cond_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 344
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 345
    const-string v1, "android.intent.extra.TEXT"

    iget-object v2, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->tit:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 346
    const-string v1, "image/png"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x1

    .line 347
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 349
    const-string v1, "android.intent.extra.STREAM"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const p1, 0x7f120043

    .line 350
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 437
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v0, "\n"

    const/4 v1, 0x0

    sparse-switch p1, :sswitch_data_0

    return-void

    .line 447
    :sswitch_0
    iget-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 448
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->isStoragePermissionGranted()Z

    return-void

    .line 452
    :sswitch_1
    iget-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 453
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->title:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->feedburner:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 454
    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->shareText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 440
    :sswitch_2
    iget-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 442
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->title:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->feedburner:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 443
    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->copyText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f09019d -> :sswitch_2
        0x7f0901a6 -> :sswitch_1
        0x7f0901a7 -> :sswitch_0
    .end sparse-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 10

    .line 85
    const-string v0, "EEE, dd MMM yyyy"

    const-string v1, "<<------------- Before SetAdapter11-------------->>"

    const-string v2, "BEFORE"

    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0029

    .line 86
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->setContentView(I)V

    .line 88
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    new-instance v3, Lcom/app/orsozoxi/AkwalDetailsActivity$1;

    const/4 v4, 0x1

    invoke-direct {v3, p0, v4}, Lcom/app/orsozoxi/AkwalDetailsActivity$1;-><init>(Lcom/app/orsozoxi/AkwalDetailsActivity;Z)V

    invoke-virtual {p1, p0, v3}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    .line 105
    :try_start_0
    const-string p1, "<<------------- Before SetAdapter-------------->>"

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const p1, 0x7f090499

    .line 110
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->title:Landroid/widget/TextView;

    const p1, 0x7f09013a

    .line 113
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->pubDate:Landroid/widget/TextView;

    .line 115
    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const p1, 0x7f090121

    .line 116
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->feedburner:Landroid/widget/TextView;

    const p1, 0x7f09001d

    .line 118
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->link:Landroid/widget/TextView;

    .line 120
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v3, 0x80

    invoke-virtual {p1, v3}, Landroid/view/Window;->addFlags(I)V

    .line 121
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 123
    new-instance v3, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v5, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v3, p0, v5}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 124
    invoke-virtual {v3}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 125
    const-string v5, "#FF6600"

    const/4 v6, -0x1

    const v7, 0x7f080091

    const/16 v8, -0x100

    if-eqz v3, :cond_1

    .line 127
    :try_start_1
    invoke-virtual {v3}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v3

    if-nez v3, :cond_0

    .line 129
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 130
    iget-object v3, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->feedburner:Landroid/widget/TextView;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 131
    iget-object v3, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->title:Landroid/widget/TextView;

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 132
    iget-object v3, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 133
    iget-object v3, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->link:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 138
    :cond_0
    iput-boolean v4, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->isWhite:Z

    .line 139
    iget-object v3, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->feedburner:Landroid/widget/TextView;

    const/high16 v4, -0x1000000

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 140
    iget-object v3, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->title:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 141
    iget-object v3, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->pubDate:Landroid/widget/TextView;

    const v4, -0xffff01

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 142
    iget-object v3, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->link:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 148
    :cond_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 149
    iget-object v3, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->feedburner:Landroid/widget/TextView;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 150
    iget-object v3, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->title:Landroid/widget/TextView;

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 151
    iget-object v3, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 152
    iget-object v3, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->link:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 156
    :goto_0
    invoke-direct {p0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->initFloating()V

    const v3, 0x7f0900d4

    .line 158
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/AkwalDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 159
    new-instance v4, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v4, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v5, 0x7f0c00bd

    .line 160
    invoke-virtual {v4, v5}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v5, 0x0

    .line 161
    invoke-virtual {v3, v5}, Landroid/widget/Button;->setVisibility(I)V

    .line 162
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v6, 0x7f090245

    .line 163
    invoke-virtual {p0, v6}, Lcom/app/orsozoxi/AkwalDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ExpandableListView;

    .line 164
    new-instance v7, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v8, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v9, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v7, p0, p0, v8, v9}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 166
    invoke-virtual {v6, v7}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 167
    new-instance v6, Lcom/app/orsozoxi/AkwalDetailsActivity$2;

    invoke-direct {v6, p0, v4}, Lcom/app/orsozoxi/AkwalDetailsActivity$2;-><init>(Lcom/app/orsozoxi/AkwalDetailsActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 176
    iget-object v3, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->feedburner:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {p1, v4}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 177
    iget-object v3, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->title:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {p1, v4}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    const/high16 v6, 0x40a00000    # 5.0f

    add-float/2addr v4, v6

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 178
    iget-object v3, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->link:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {p1, v4}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 179
    iget-object v3, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->pubDate:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {p1, v4}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 180
    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 183
    const-string v1, "<<------------- Before SetAdapter111-------------->>"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    const-string/jumbo v1, "title"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->tit:Ljava/lang/String;

    .line 185
    const-string v1, "pubDate"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->pubda:Ljava/lang/String;

    .line 186
    const-string v1, "feedburner"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->desc:Ljava/lang/String;

    .line 187
    const-string v1, "guid"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->gui:Ljava/lang/String;

    .line 188
    const-string/jumbo v1, "url"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->url:Ljava/lang/String;

    .line 189
    const-string v1, "linkk"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->link2:Ljava/lang/String;

    const p1, 0x7f0904be

    .line 190
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 192
    iget-object v1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->url:Ljava/lang/String;

    const-string v3, "https://orsozoxi.net/archives/category/taks/feed"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const v1, 0x7f120484

    .line 194
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/AkwalDetailsActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 195
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 197
    :cond_2
    iget-object v1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->url:Ljava/lang/String;

    const-string v3, "https://www.orsozoxi.net/archives/category/cards/feed"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const v1, 0x7f12017b

    .line 199
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_3
    const v1, 0x7f120033

    .line 203
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/AkwalDetailsActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 204
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    :goto_1
    const-string p1, "<<------------- Before SetAdapter1111-------------->>"

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    iget-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->tit:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 211
    iget-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->link:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->link2:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 212
    iget-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->link:Landroid/widget/TextView;

    new-instance v1, Lcom/app/orsozoxi/AkwalDetailsActivity$3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/AkwalDetailsActivity$3;-><init>(Lcom/app/orsozoxi/AkwalDetailsActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 226
    iget-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->pubda:Ljava/lang/String;

    const/16 v1, 0x10

    invoke-virtual {p1, v5, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 229
    :try_start_2
    new-instance v1, Ljava/text/SimpleDateFormat;

    invoke-direct {v1, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 230
    invoke-virtual {v1, p1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v1

    .line 232
    new-instance v3, Ljava/text/SimpleDateFormat;

    new-instance v4, Ljava/util/Locale;

    const-string v5, "ar"

    invoke-direct {v4, v5}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v0, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 233
    iget-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_2
    .catch Ljava/text/ParseException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    .line 235
    :catch_0
    :try_start_3
    iget-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 238
    :goto_2
    iget-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->feedburner:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->desc:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 239
    iget-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->feedburner:Landroid/widget/TextView;

    new-instance v0, Lcom/app/orsozoxi/AkwalDetailsActivity$4;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/AkwalDetailsActivity$4;-><init>(Lcom/app/orsozoxi/AkwalDetailsActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 248
    const-string p1, "<<------------- Before SetAdapter1-------------->>"

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const p1, 0x7f0901e8

    .line 252
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 261
    invoke-static {p0}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->gui:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/squareup/picasso/RequestCreator;->fit()Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    const v1, 0x7f080388

    invoke-virtual {v0, v1}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_3

    .line 278
    :catch_1
    const-string p1, "<<------------- Before SetAdapter2-------------->>"

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    const-string p1, "Error"

    const-string v0, "Loading exception"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    :goto_3
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getResources()Landroid/content/res/Resources;

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2

    .line 424
    invoke-super {p0, p1, p2, p3}, Lcom/app/orsozoxi/BaseActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/4 p1, 0x0

    .line 425
    aget v0, p3, p1

    if-nez v0, :cond_0

    .line 426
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

    .line 428
    invoke-virtual {p0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->shareImage()V

    :cond_0
    return-void
.end method

.method public shareImage()V
    .locals 2

    .line 289
    iget-boolean v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity;->isWhite:Z

    if-nez v0, :cond_0

    const v0, 0x7f0903d3

    .line 290
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f080091

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 291
    :cond_0
    new-instance v0, Lcom/app/orsozoxi/AkwalDetailsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/AkwalDetailsActivity$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/AkwalDetailsActivity;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 318
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 319
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/AkwalDetailsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/AkwalDetailsActivity$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/AkwalDetailsActivity;)V

    .line 320
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method
