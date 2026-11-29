.class Lcom/app/orsozoxi/MainActivity_Bible$4;
.super Ljava/lang/Object;
.source "MainActivity_Bible.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_Bible;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_Bible;

.field final synthetic val$gotoButton:Landroid/widget/Button;

.field final synthetic val$ii:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_Bible;Landroid/widget/Button;Landroid/content/Intent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 320
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iput-object p2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->val$gotoButton:Landroid/widget/Button;

    iput-object p3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->val$ii:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 15

    .line 324
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$400(Lcom/app/orsozoxi/MainActivity_Bible;)V

    .line 326
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->val$gotoButton:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/MainActivity_Bible$4$1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_Bible$4$1;-><init>(Lcom/app/orsozoxi/MainActivity_Bible$4;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 347
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const/4 v1, 0x0

    iput v1, v0, Lcom/app/orsozoxi/MainActivity_Bible;->counterr:I

    .line 349
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivity_Bible;->getResources()Landroid/content/res/Resources;

    .line 350
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v2, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$600(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$502(Lcom/app/orsozoxi/MainActivity_Bible;Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;)Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    .line 351
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v2, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$600(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$702(Lcom/app/orsozoxi/MainActivity_Bible;Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;)Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

    .line 352
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible;->legendList:Ljava/util/List;

    .line 355
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivity_Bible;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v2, 0x80

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 357
    new-instance v0, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 361
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v2, Ljava/util/Hashtable;

    invoke-direct {v2}, Ljava/util/Hashtable;-><init>()V

    iput-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible;->d:Ljava/util/Dictionary;

    .line 362
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible;->levelsMap:Ljava/util/HashMap;

    .line 363
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible;->levels:Ljava/util/ArrayList;

    .line 366
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const v2, 0x7f0901c2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible;->t:Landroid/widget/TextView;

    .line 368
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const v2, 0x7f09041f

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    iput-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    .line 369
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const v2, 0x7f090423

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    iput-object v2, v0, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    .line 370
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const v2, 0x7f09023a

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-static {v0, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->access$802(Lcom/app/orsozoxi/MainActivity_Bible;Lcom/app/orsozoxi/Views/NonScrollListView;)Lcom/app/orsozoxi/Views/NonScrollListView;

    .line 371
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Views/NonScrollListView;->setBackgroundColor(I)V

    .line 372
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Views/NonScrollListView;->setCacheColorHint(I)V

    .line 373
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    const v0, 0x7f0c0173

    const v2, 0x7f0c0174

    const/16 v3, 0x2e

    .line 376
    :try_start_0
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-virtual {v4}, Lcom/app/orsozoxi/MainActivity_Bible;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    const-string v5, "biblenames.xml"

    invoke-virtual {v4, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    .line 377
    invoke-virtual {v4}, Ljava/io/InputStream;->available()I

    move-result v5

    .line 378
    new-array v5, v5, [B

    .line 379
    invoke-virtual {v4, v5}, Ljava/io/InputStream;->read([B)I

    .line 380
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([B)V

    .line 382
    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 385
    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const/16 v6, 0x49

    new-array v7, v6, [Ljava/lang/String;

    iput-object v7, v5, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    .line 386
    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v7, Ljava/util/Hashtable;

    invoke-direct {v7}, Ljava/util/Hashtable;-><init>()V

    iput-object v7, v5, Lcom/app/orsozoxi/MainActivity_Bible;->d:Ljava/util/Dictionary;

    move v5, v1

    .line 387
    :goto_0
    array-length v7, v4

    if-ge v5, v7, :cond_1

    if-ge v5, v6, :cond_0

    .line 389
    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v7, v7, Lcom/app/orsozoxi/MainActivity_Bible;->d:Ljava/util/Dictionary;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aget-object v9, v4, v5

    invoke-virtual {v7, v8, v9}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 390
    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v7, v7, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    aget-object v8, v4, v5

    aput-object v8, v7, v5

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 394
    :cond_1
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-boolean v4, v4, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    if-eqz v4, :cond_2

    .line 395
    new-array v4, v3, [Ljava/lang/String;

    move v5, v1

    :goto_1
    if-ge v5, v3, :cond_4

    .line 397
    iget-object v6, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v6, v6, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    aget-object v6, v6, v5

    aput-object v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    const/16 v4, 0x1b

    .line 400
    new-array v5, v4, [Ljava/lang/String;

    move v6, v1

    :goto_2
    if-ge v6, v4, :cond_3

    .line 402
    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v7, v7, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    add-int/lit8 v8, v6, 0x2e

    aget-object v7, v7, v8

    aput-object v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_3
    move-object v4, v5

    .line 405
    :cond_4
    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v6, Landroid/widget/ArrayAdapter;

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-direct {v6, v7, v2, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    iput-object v6, v5, Lcom/app/orsozoxi/MainActivity_Bible;->adapter:Landroid/widget/ArrayAdapter;

    .line 407
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v4, v4, Lcom/app/orsozoxi/MainActivity_Bible;->adapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v4, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 408
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v4, v4, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v5, v5, Lcom/app/orsozoxi/MainActivity_Bible;->adapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 409
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-boolean v4, v4, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    if-eqz v4, :cond_5

    .line 410
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v4, v4, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const v6, 0x7f12046a

    invoke-virtual {v5, v6}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 412
    :cond_5
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v4, v4, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const v6, 0x7f120468

    invoke-virtual {v5, v6}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 417
    :catch_0
    :goto_3
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {}, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions;->fillSpecialSafrs()Ljava/util/ArrayList;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/app/orsozoxi/MainActivity_Bible;->access$902(Lcom/app/orsozoxi/MainActivity_Bible;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 422
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v5, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    iget-object v6, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v8, v6, Lcom/app/orsozoxi/MainActivity_Bible;->legendList:Ljava/util/List;

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v9, v7, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v10, v7, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget v11, v7, Lcom/app/orsozoxi/MainActivity_Bible;->currentayah:I

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    .line 424
    invoke-static {v7}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1000(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    move-result-object v12

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v7}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1100(Lcom/app/orsozoxi/MainActivity_Bible;)Z

    move-result v13

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v7}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1200(Lcom/app/orsozoxi/MainActivity_Bible;)I

    move-result v14

    const v7, 0x7f0c0165

    invoke-direct/range {v5 .. v14}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;-><init>(Landroid/app/Activity;ILjava/util/List;[Ljava/lang/String;Ljava/util/ArrayList;ILcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;ZI)V

    iput-object v5, v4, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    .line 425
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v4}, Lcom/app/orsozoxi/MainActivity_Bible;->access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v4

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v5, v5, Lcom/app/orsozoxi/MainActivity_Bible;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;

    invoke-virtual {v4, v5}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 426
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iput v1, v4, Lcom/app/orsozoxi/MainActivity_Bible;->chaptersnumbers:I

    .line 427
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v4, v4, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    new-instance v5, Lcom/app/orsozoxi/MainActivity_Bible$4$2;

    invoke-direct {v5, p0}, Lcom/app/orsozoxi/MainActivity_Bible$4$2;-><init>(Lcom/app/orsozoxi/MainActivity_Bible$4;)V

    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 514
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v4}, Lcom/app/orsozoxi/MainActivity_Bible;->access$500(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    move-result-object v4

    invoke-virtual {v4}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;->open()Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    .line 515
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v4}, Lcom/app/orsozoxi/MainActivity_Bible;->access$700(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

    move-result-object v4

    invoke-virtual {v4}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->open()Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

    .line 522
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v4}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1300(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/widget/CheckBox;

    move-result-object v4

    new-instance v5, Lcom/app/orsozoxi/MainActivity_Bible$4$3;

    invoke-direct {v5, p0}, Lcom/app/orsozoxi/MainActivity_Bible$4$3;-><init>(Lcom/app/orsozoxi/MainActivity_Bible$4;)V

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 560
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->val$ii:Landroid/content/Intent;

    invoke-virtual {v4}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    const/4 v5, 0x1

    if-eqz v4, :cond_7

    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->val$ii:Landroid/content/Intent;

    invoke-virtual {v4}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    const-string v6, "as7a7"

    invoke-virtual {v4, v6}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 562
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-boolean v3, v3, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    const-string v4, "safr"

    const/16 v7, 0x2f

    if-nez v3, :cond_6

    .line 563
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v8, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->val$ii:Landroid/content/Intent;

    invoke-virtual {v8, v4, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v8

    sub-int/2addr v8, v7

    invoke-static {v3, v8}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1402(Lcom/app/orsozoxi/MainActivity_Bible;I)I

    .line 564
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v8, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->val$ii:Landroid/content/Intent;

    invoke-virtual {v8, v6, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v8

    invoke-static {v3, v8}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1202(Lcom/app/orsozoxi/MainActivity_Bible;I)I

    .line 565
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v3, v3, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    iget-object v8, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->val$ii:Landroid/content/Intent;

    invoke-virtual {v8, v4, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    sub-int/2addr v4, v7

    invoke-virtual {v3, v4}, Landroid/widget/Spinner;->setSelection(I)V

    .line 566
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v3, v3, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->val$ii:Landroid/content/Intent;

    invoke-virtual {v4, v6, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 574
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iput-boolean v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarked:Z

    goto/16 :goto_4

    .line 577
    :cond_6
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v8, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->val$ii:Landroid/content/Intent;

    invoke-virtual {v8, v4, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v7

    sub-int/2addr v7, v5

    invoke-static {v3, v7}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1402(Lcom/app/orsozoxi/MainActivity_Bible;I)I

    .line 578
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->val$ii:Landroid/content/Intent;

    invoke-virtual {v7, v6, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v7

    invoke-static {v3, v7}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1202(Lcom/app/orsozoxi/MainActivity_Bible;I)I

    .line 579
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v3, v3, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->val$ii:Landroid/content/Intent;

    invoke-virtual {v7, v4, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    sub-int/2addr v4, v5

    invoke-virtual {v3, v4}, Landroid/widget/Spinner;->setSelection(I)V

    .line 580
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v3, v3, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->val$ii:Landroid/content/Intent;

    invoke-virtual {v4, v6, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 582
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iput-boolean v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarked:Z

    goto/16 :goto_4

    .line 588
    :cond_7
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v4}, Lcom/app/orsozoxi/MainActivity_Bible;->access$500(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    move-result-object v4

    invoke-virtual {v4}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;->fetchfirst()Ljava/lang/String;

    move-result-object v4

    .line 589
    iget-object v6, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v6}, Lcom/app/orsozoxi/MainActivity_Bible;->access$700(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

    move-result-object v6

    invoke-virtual {v6}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->fetchfirst()Ljava/lang/String;

    move-result-object v6

    .line 591
    iget-object v7, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-boolean v7, v7, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    const-string v8, "keychap"

    const-string v9, "\\+"

    const-string v10, ""

    const-string/jumbo v11, "spliterin"

    if-nez v7, :cond_8

    .line 592
    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9

    .line 593
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 594
    invoke-virtual {v4, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 595
    iget-object v6, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    aget-object v1, v4, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v6, v1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1402(Lcom/app/orsozoxi/MainActivity_Bible;I)I

    .line 596
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    aget-object v4, v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v1, v4}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1202(Lcom/app/orsozoxi/MainActivity_Bible;I)I

    .line 597
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v6}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1200(Lcom/app/orsozoxi/MainActivity_Bible;)I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 601
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v1, v1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v4}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1400(Lcom/app/orsozoxi/MainActivity_Bible;)I

    move-result v4

    sub-int/2addr v4, v3

    invoke-virtual {v1, v4}, Landroid/widget/Spinner;->setSelection(I)V

    .line 602
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v1, v1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1200(Lcom/app/orsozoxi/MainActivity_Bible;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/Spinner;->setSelection(I)V

    .line 603
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iput-boolean v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarked:Z

    goto :goto_4

    .line 607
    :cond_8
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 608
    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    .line 609
    invoke-virtual {v6, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 610
    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    aget-object v1, v3, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v4, v1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1402(Lcom/app/orsozoxi/MainActivity_Bible;I)I

    .line 611
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    aget-object v3, v3, v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v1, v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1202(Lcom/app/orsozoxi/MainActivity_Bible;I)I

    .line 612
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v4}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1200(Lcom/app/orsozoxi/MainActivity_Bible;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 614
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v1, v1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner:Landroid/widget/Spinner;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1400(Lcom/app/orsozoxi/MainActivity_Bible;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/Spinner;->setSelection(I)V

    .line 615
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v1, v1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1200(Lcom/app/orsozoxi/MainActivity_Bible;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/Spinner;->setSelection(I)V

    .line 616
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iput-boolean v5, v1, Lcom/app/orsozoxi/MainActivity_Bible;->bookmarked:Z

    .line 623
    :cond_9
    :goto_4
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$500(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleNew;->close()V

    .line 624
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$700(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/Adapters/DBAdapter_bookmarkBibleOld;->close()V

    .line 627
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v1, v1, Lcom/app/orsozoxi/MainActivity_Bible;->spinner2:Landroid/widget/Spinner;

    new-instance v3, Lcom/app/orsozoxi/MainActivity_Bible$4$4;

    invoke-direct {v3, p0}, Lcom/app/orsozoxi/MainActivity_Bible$4$4;-><init>(Lcom/app/orsozoxi/MainActivity_Bible$4;)V

    invoke-virtual {v1, v3}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 681
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1, v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1802(Lcom/app/orsozoxi/MainActivity_Bible;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 682
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v1, Lcom/app/orsozoxi/MainActivity_Bible;->current:Ljava/util/ArrayList;

    .line 683
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v1

    new-instance v3, Lcom/app/orsozoxi/MainActivity_Bible$4$5;

    invoke-direct {v3, p0}, Lcom/app/orsozoxi/MainActivity_Bible$4$5;-><init>(Lcom/app/orsozoxi/MainActivity_Bible$4;)V

    .line 684
    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Views/NonScrollListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 743
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v1}, Lcom/app/orsozoxi/MainActivity_Bible;->access$800(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v1

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    .line 744
    invoke-static {v3}, Lcom/app/orsozoxi/MainActivity_Bible;->access$1900(Lcom/app/orsozoxi/MainActivity_Bible;)Landroid/widget/AdapterView$OnItemLongClickListener;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Views/NonScrollListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 748
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const v3, 0x7f090414

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Spinner;

    iput-object v3, v1, Lcom/app/orsozoxi/MainActivity_Bible;->introSpin:Landroid/widget/Spinner;

    .line 749
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const v3, 0x7f09040e

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/MainActivity_Bible;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Spinner;

    iput-object v3, v1, Lcom/app/orsozoxi/MainActivity_Bible;->asksSpin:Landroid/widget/Spinner;

    .line 751
    new-instance v1, Landroid/widget/ArrayAdapter;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v4, v3, Lcom/app/orsozoxi/MainActivity_Bible;->books:[Ljava/lang/String;

    invoke-direct {v1, v3, v2, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 753
    invoke-virtual {v1, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 754
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->introSpin:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 755
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->introSpin:Landroid/widget/Spinner;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const v3, 0x7f120058

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 757
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->asksSpin:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 758
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->asksSpin:Landroid/widget/Spinner;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const v2, 0x7f120059

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/MainActivity_Bible;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 760
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->asksSpin:Landroid/widget/Spinner;

    new-instance v1, Lcom/app/orsozoxi/MainActivity_Bible$4$6;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_Bible$4$6;-><init>(Lcom/app/orsozoxi/MainActivity_Bible$4;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 830
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->introSpin:Landroid/widget/Spinner;

    new-instance v1, Lcom/app/orsozoxi/MainActivity_Bible$4$7;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_Bible$4$7;-><init>(Lcom/app/orsozoxi/MainActivity_Bible$4;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method
