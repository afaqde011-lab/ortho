.class public Lcom/app/orsozoxi/Message_details;
.super Lcom/app/orsozoxi/BaseActivity;
.source "Message_details.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final MENU_ITEM_8_ACTION:I

.field actionsMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private gestureDetector:Landroid/view/GestureDetector;

.field link:Ljava/lang/String;

.field linkDescription:Ljava/lang/String;

.field linkName:Ljava/lang/String;

.field private mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

.field message:Ljava/lang/String;

.field mp:Landroid/media/MediaPlayer;

.field msg:Landroid/webkit/WebView;

.field picture:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 50
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/16 v0, 0x8

    .line 59
    iput v0, p0, Lcom/app/orsozoxi/Message_details;->MENU_ITEM_8_ACTION:I

    .line 60
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/Message_details;->message:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Message_details;)Lcom/github/clans/fab/FloatingActionMenu;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/app/orsozoxi/Message_details;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    return-object p0
.end method

.method public static html2text(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 267
    invoke-static {p0}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jsoup/nodes/Document;->text()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private initFloating()V
    .locals 2

    const v0, 0x7f0902a6

    .line 248
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Message_details;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/clans/fab/FloatingActionMenu;

    iput-object v0, p0, Lcom/app/orsozoxi/Message_details;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x0

    .line 249
    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setIconAnimated(Z)V

    .line 250
    iget-object v0, p0, Lcom/app/orsozoxi/Message_details;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setClosedOnTouchOutside(Z)V

    .line 251
    iget-object v0, p0, Lcom/app/orsozoxi/Message_details;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    new-instance v1, Lcom/app/orsozoxi/Message_details$3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Message_details$3;-><init>(Lcom/app/orsozoxi/Message_details;)V

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setOnMenuButtonClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09019d

    .line 259
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Message_details;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a7

    .line 260
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Message_details;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a6

    .line 261
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Message_details;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public isStoragePermissionGranted()Z
    .locals 4

    .line 271
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/4 v2, 0x1

    if-lt v0, v1, :cond_0

    .line 273
    invoke-virtual {p0}, Lcom/app/orsozoxi/Message_details;->share()V

    return v2

    .line 277
    :cond_0
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Message_details;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    const-string v3, "Orso"

    if-nez v1, :cond_1

    .line 279
    const-string v0, "Permission is granted"

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    invoke-virtual {p0}, Lcom/app/orsozoxi/Message_details;->share()V

    return v2

    .line 284
    :cond_1
    const-string v1, "Permission is revoked"

    invoke-static {v3, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$share$0$com-app-orsozoxi-Message_details()Ljava/io/File;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    const-string v0, ""

    const v1, 0x7f0903d3

    .line 160
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Message_details;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 161
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Message_details;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 160
    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 163
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Message_details;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 167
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

    .line 168
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 169
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 170
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 171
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

    .line 173
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 175
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x64

    invoke-virtual {v2, v3, v4, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 176
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 177
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method synthetic lambda$share$1$com-app-orsozoxi-Message_details(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 0
    if-nez p1, :cond_0

    return-void

    .line 201
    :cond_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Message_details;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 211
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const v1, 0x7f1201c5

    .line 212
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Message_details;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.TEXT"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 213
    const-string v1, "image/png"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x1

    .line 214
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 216
    const-string v1, "android.intent.extra.STREAM"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const p1, 0x7f120043

    .line 217
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Message_details;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Message_details;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 309
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v0, 0x0

    sparse-switch p1, :sswitch_data_0

    return-void

    .line 317
    :sswitch_0
    iget-object p1, p0, Lcom/app/orsozoxi/Message_details;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v0}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 318
    invoke-virtual {p0}, Lcom/app/orsozoxi/Message_details;->isStoragePermissionGranted()Z

    return-void

    .line 322
    :sswitch_1
    iget-object p1, p0, Lcom/app/orsozoxi/Message_details;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v0}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 323
    iget-object p1, p0, Lcom/app/orsozoxi/Message_details;->message:Ljava/lang/String;

    invoke-static {p1}, Lcom/app/orsozoxi/Message_details;->html2text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->shareText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 312
    :sswitch_2
    iget-object p1, p0, Lcom/app/orsozoxi/Message_details;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v0}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 313
    iget-object p1, p0, Lcom/app/orsozoxi/Message_details;->message:Ljava/lang/String;

    invoke-static {p1}, Lcom/app/orsozoxi/Message_details;->html2text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->copyText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f09019d -> :sswitch_2
        0x7f0901a6 -> :sswitch_1
        0x7f0901a7 -> :sswitch_0
    .end sparse-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 67
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0043

    .line 68
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Message_details;->setContentView(I)V

    const p1, 0x7f0904be

    .line 70
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Message_details;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f120393

    .line 71
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 73
    invoke-virtual {p0}, Lcom/app/orsozoxi/Message_details;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/Message_details$1;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Message_details$1;-><init>(Lcom/app/orsozoxi/Message_details;Z)V

    invoke-virtual {p1, p0, v0}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    .line 88
    invoke-direct {p0}, Lcom/app/orsozoxi/Message_details;->initFloating()V

    const p1, 0x7f0900d4

    .line 90
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Message_details;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 91
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v2, 0x7f0c00bd

    .line 92
    invoke-virtual {v0, v2}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v2, 0x0

    .line 93
    invoke-virtual {p1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 94
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v3, 0x7f090245

    .line 95
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/Message_details;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ExpandableListView;

    .line 96
    new-instance v4, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v5, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v6, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v4, p0, p0, v5, v6}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 98
    invoke-virtual {v3, v4}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 99
    new-instance v3, Lcom/app/orsozoxi/Message_details$2;

    invoke-direct {v3, p0, v0}, Lcom/app/orsozoxi/Message_details$2;-><init>(Lcom/app/orsozoxi/Message_details;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    invoke-virtual {p0}, Lcom/app/orsozoxi/Message_details;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const v0, 0x7f0904c3

    .line 110
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Message_details;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/app/orsozoxi/Message_details;->msg:Landroid/webkit/WebView;

    .line 111
    invoke-virtual {p0}, Lcom/app/orsozoxi/Message_details;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v3, 0x80

    invoke-virtual {v0, v3}, Landroid/view/Window;->addFlags(I)V

    .line 112
    new-instance v0, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    const v3, 0x7f0903d3

    .line 114
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/Message_details;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ScrollView;

    .line 120
    const-string/jumbo v4, "type"

    invoke-virtual {p1, v4, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    if-nez v4, :cond_0

    const v4, 0x7f080326

    .line 123
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setBackgroundResource(I)V

    goto :goto_0

    :cond_0
    if-ne v4, v1, :cond_1

    const v4, 0x7f08030a

    .line 127
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setBackgroundResource(I)V

    goto :goto_0

    :cond_1
    const/4 v5, 0x2

    if-ne v4, v5, :cond_2

    const v4, 0x7f0802fa

    .line 131
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setBackgroundResource(I)V

    .line 134
    :cond_2
    :goto_0
    const-string v3, "msg"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Message_details;->message:Ljava/lang/String;

    .line 135
    iget-object p1, p0, Lcom/app/orsozoxi/Message_details;->msg:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 136
    iget-object p1, p0, Lcom/app/orsozoxi/Message_details;->msg:Landroid/webkit/WebView;

    invoke-virtual {p1, v2}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 140
    iget-object p1, p0, Lcom/app/orsozoxi/Message_details;->msg:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {v0, p0}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setDefaultFontSize(I)V

    .line 142
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "<html><head><style type=\"text/css\">body{color: #fff; }</style></head><body>"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/app/orsozoxi/Message_details;->message:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "</body></html>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 148
    iget-object v1, p0, Lcom/app/orsozoxi/Message_details;->msg:Landroid/webkit/WebView;

    const-string v5, "UTF-8"

    const-string v6, ""

    const-string v2, ""

    const-string/jumbo v4, "text/html"

    invoke-virtual/range {v1 .. v6}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2

    .line 298
    invoke-super {p0, p1, p2, p3}, Lcom/app/orsozoxi/BaseActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/4 p1, 0x0

    .line 299
    aget v0, p3, p1

    if-nez v0, :cond_0

    .line 300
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

    .line 302
    invoke-virtual {p0}, Lcom/app/orsozoxi/Message_details;->share()V

    :cond_0
    return-void
.end method

.method public share()V
    .locals 2

    .line 158
    new-instance v0, Lcom/app/orsozoxi/Message_details$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Message_details$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/Message_details;)V

    invoke-static {v0}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object v0

    .line 185
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 186
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/Message_details$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Message_details$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/Message_details;)V

    .line 187
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method
