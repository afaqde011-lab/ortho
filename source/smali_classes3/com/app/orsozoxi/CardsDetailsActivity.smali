.class public Lcom/app/orsozoxi/CardsDetailsActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "CardsDetailsActivity.java"


# instance fields
.field private final CONTEXT_MENU_ID:I

.field def:I

.field private gestureDetector:Landroid/view/GestureDetector;

.field gui:Ljava/lang/String;

.field options:Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

.field tit:Ljava/lang/String;

.field title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 57
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    .line 59
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/CardsDetailsActivity;->tit:Ljava/lang/String;

    .line 60
    iput-object v0, p0, Lcom/app/orsozoxi/CardsDetailsActivity;->gui:Ljava/lang/String;

    const/4 v0, 0x0

    .line 62
    iput v0, p0, Lcom/app/orsozoxi/CardsDetailsActivity;->def:I

    const/4 v0, 0x1

    .line 64
    iput v0, p0, Lcom/app/orsozoxi/CardsDetailsActivity;->CONTEXT_MENU_ID:I

    return-void
.end method


# virtual methods
.method public isStoragePermissionGranted()Z
    .locals 5

    .line 249
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_0

    .line 251
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/CardsDetailsActivity;->share(I)V

    return v2

    .line 255
    :cond_0
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/CardsDetailsActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    const-string v4, "Orso"

    if-nez v1, :cond_1

    .line 257
    const-string v0, "Permission is granted"

    invoke-static {v4, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/CardsDetailsActivity;->share(I)V

    return v2

    .line 262
    :cond_1
    const-string v1, "Permission is revoked"

    invoke-static {v4, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return v3
.end method

.method synthetic lambda$share$0$com-app-orsozoxi-CardsDetailsActivity()Ljava/io/File;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    const-string v0, ""

    const v1, 0x7f0901e8

    .line 187
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/CardsDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 188
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/CardsDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 187
    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 190
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/CardsDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 194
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

    .line 195
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 196
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 197
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 198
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

    .line 200
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 202
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x64

    invoke-virtual {v2, v3, v4, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 203
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 204
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method synthetic lambda$share$1$com-app-orsozoxi-CardsDetailsActivity(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    if-nez p1, :cond_0

    return-void

    .line 228
    :cond_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/CardsDetailsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 238
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 239
    const-string v1, "android.intent.extra.TEXT"

    iget-object v2, p0, Lcom/app/orsozoxi/CardsDetailsActivity;->tit:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 240
    const-string v1, "image/png"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x1

    .line 241
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 243
    const-string v1, "android.intent.extra.STREAM"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const p1, 0x7f120043

    .line 244
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/CardsDetailsActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/CardsDetailsActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 70
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0024

    .line 71
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/CardsDetailsActivity;->setContentView(I)V

    .line 73
    new-instance p1, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    invoke-direct {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;-><init>()V

    new-instance v0, Lcom/nostra13/universalimageloader/core/display/RoundedBitmapDisplayer;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lcom/nostra13/universalimageloader/core/display/RoundedBitmapDisplayer;-><init>(I)V

    .line 74
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->displayer(Lcom/nostra13/universalimageloader/core/display/BitmapDisplayer;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->cacheInMemory()Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    sget-object v0, Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;->EXACTLY:Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;

    .line 75
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->imageScaleType(Lcom/nostra13/universalimageloader/core/assist/ImageScaleType;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->cacheOnDisc()Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    const v0, 0x7f080387

    .line 76
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showImageForEmptyUri(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    .line 77
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showImageOnFail(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    .line 78
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->showStubImage(I)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 79
    invoke-virtual {p1, v0}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->bitmapConfig(Landroid/graphics/Bitmap$Config;)Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/nostra13/universalimageloader/core/DisplayImageOptions$Builder;->build()Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/CardsDetailsActivity;->options:Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

    const p1, 0x7f0904be

    .line 80
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/CardsDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f0900d1

    .line 81
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/CardsDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    const/4 v1, 0x0

    .line 83
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 84
    new-instance v2, Lcom/app/orsozoxi/CardsDetailsActivity$1;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/CardsDetailsActivity$1;-><init>(Lcom/app/orsozoxi/CardsDetailsActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f12017b

    .line 93
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    const p1, 0x7f090499

    .line 96
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/CardsDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/CardsDetailsActivity;->title:Landroid/widget/TextView;

    .line 99
    invoke-virtual {p0}, Lcom/app/orsozoxi/CardsDetailsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 101
    const-string/jumbo v0, "title"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/CardsDetailsActivity;->tit:Ljava/lang/String;

    .line 103
    const-string v0, "guid"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/CardsDetailsActivity;->gui:Ljava/lang/String;

    .line 105
    iget-object p1, p0, Lcom/app/orsozoxi/CardsDetailsActivity;->title:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/app/orsozoxi/CardsDetailsActivity;->tit:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    invoke-virtual {p0}, Lcom/app/orsozoxi/CardsDetailsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 107
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 109
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v0, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 110
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 111
    const-string v0, "#FF6600"

    const v2, 0x7f080091

    if-eqz p1, :cond_1

    .line 113
    :try_start_1
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result p1

    if-nez p1, :cond_0

    .line 115
    invoke-virtual {p0}, Lcom/app/orsozoxi/CardsDetailsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 117
    iget-object p1, p0, Lcom/app/orsozoxi/CardsDetailsActivity;->title:Landroid/widget/TextView;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 125
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/CardsDetailsActivity;->title:Landroid/widget/TextView;

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 133
    :cond_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/CardsDetailsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 135
    iget-object p1, p0, Lcom/app/orsozoxi/CardsDetailsActivity;->title:Landroid/widget/TextView;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_0
    const p1, 0x7f0900d4

    .line 140
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/CardsDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 141
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v2, 0x7f0c00bd

    .line 142
    invoke-virtual {v0, v2}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    .line 143
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 144
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v1, 0x7f090245

    .line 145
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/CardsDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 146
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 148
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 149
    new-instance v1, Lcom/app/orsozoxi/CardsDetailsActivity$2;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/CardsDetailsActivity$2;-><init>(Lcom/app/orsozoxi/CardsDetailsActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0901e8

    .line 160
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/CardsDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 162
    invoke-static {}, Lcom/nostra13/universalimageloader/core/ImageLoader;->getInstance()Lcom/nostra13/universalimageloader/core/ImageLoader;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/CardsDetailsActivity;->gui:Ljava/lang/String;

    iget-object v2, p0, Lcom/app/orsozoxi/CardsDetailsActivity;->options:Lcom/nostra13/universalimageloader/core/DisplayImageOptions;

    invoke-virtual {v0, v1, p1, v2}, Lcom/nostra13/universalimageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Landroid/widget/ImageView;Lcom/nostra13/universalimageloader/core/DisplayImageOptions;)V

    .line 163
    new-instance v0, Lcom/app/orsozoxi/CardsDetailsActivity$3;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/CardsDetailsActivity$3;-><init>(Lcom/app/orsozoxi/CardsDetailsActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    .line 175
    :catch_0
    const-string p1, "BEFORE"

    const-string v0, "<<------------- Before SetAdapter2-------------->>"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    const-string p1, "Error"

    const-string v0, "Loading exception"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2

    .line 276
    invoke-super {p0, p1, p2, p3}, Lcom/app/orsozoxi/BaseActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/4 p1, 0x0

    .line 277
    aget v0, p3, p1

    if-nez v0, :cond_0

    .line 278
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Permission: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object p2, p2, p1

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p2, "was "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget p2, p3, p1

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "Orso"

    invoke-static {p3, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/CardsDetailsActivity;->share(I)V

    :cond_0
    return-void
.end method

.method public share(I)V
    .locals 1

    .line 185
    new-instance p1, Lcom/app/orsozoxi/CardsDetailsActivity$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/app/orsozoxi/CardsDetailsActivity$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/CardsDetailsActivity;)V

    invoke-static {p1}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object p1

    .line 212
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 213
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/CardsDetailsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/CardsDetailsActivity$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/CardsDetailsActivity;)V

    .line 214
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method
