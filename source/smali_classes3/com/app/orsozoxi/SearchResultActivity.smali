.class public Lcom/app/orsozoxi/SearchResultActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "SearchResultActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;
    }
.end annotation


# instance fields
.field adapterglav:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field bibleAdapter:Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;

.field books:[Ljava/lang/String;

.field chaptersnumbers:I

.field private ctx:Landroid/content/Context;

.field d:Ljava/util/Dictionary;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Dictionary<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field info:Landroid/widget/AdapterView$AdapterContextMenuInfo;

.field legendList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;"
        }
    .end annotation
.end field

.field levels:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field levelsMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private listViewFootballLegend:Landroid/widget/ListView;

.field private mResultNumTextView:Landroid/widget/TextView;

.field private message:Ljava/lang/String;

.field pos:I

.field private searchResultBeans:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;",
            ">;"
        }
    .end annotation
.end field

.field t:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 64
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 80
    iput v0, p0, Lcom/app/orsozoxi/SearchResultActivity;->pos:I

    .line 81
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity;->searchResultBeans:Ljava/util/ArrayList;

    .line 82
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity;->message:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/SearchResultActivity;)Landroid/widget/ListView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/app/orsozoxi/SearchResultActivity;->listViewFootballLegend:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$002(Lcom/app/orsozoxi/SearchResultActivity;Landroid/widget/ListView;)Landroid/widget/ListView;
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity;->listViewFootballLegend:Landroid/widget/ListView;

    return-object p1
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/SearchResultActivity;)Ljava/util/ArrayList;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/app/orsozoxi/SearchResultActivity;->searchResultBeans:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/SearchResultActivity;)Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/app/orsozoxi/SearchResultActivity;->message:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$202(Lcom/app/orsozoxi/SearchResultActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity;->message:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$284(Lcom/app/orsozoxi/SearchResultActivity;Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/app/orsozoxi/SearchResultActivity;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity;->message:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/SearchResultActivity;Ljava/lang/String;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/SearchResultActivity;->getResult(Ljava/lang/String;)V

    return-void
.end method

.method private getResult(Ljava/lang/String;)V
    .locals 4

    const v0, 0x7f09037f

    .line 225
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SearchResultActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    .line 226
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "start="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Index"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    .line 227
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 228
    iget-object v1, p0, Lcom/app/orsozoxi/SearchResultActivity;->searchResultBeans:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 229
    iget-object v1, p0, Lcom/app/orsozoxi/SearchResultActivity;->mResultNumTextView:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const v3, 0x7f1203a6

    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/SearchResultActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 231
    iget-object v1, p0, Lcom/app/orsozoxi/SearchResultActivity;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;

    if-eqz v1, :cond_0

    .line 232
    invoke-virtual {v1}, Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;->notifyDataSetChanged()V

    .line 236
    :cond_0
    new-instance v1, Lcom/app/orsozoxi/SearchResultActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/app/orsozoxi/SearchResultActivity$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/SearchResultActivity;Ljava/lang/String;)V

    invoke-static {v1}, Lio/reactivex/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Observable;

    move-result-object p1

    .line 268
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {p1, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 269
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {p1, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v1, Lcom/app/orsozoxi/SearchResultActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/SearchResultActivity$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/SearchResultActivity;Landroid/widget/ProgressBar;)V

    new-instance v0, Lcom/app/orsozoxi/SearchResultActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/SearchResultActivity$$ExternalSyntheticLambda2;-><init>(Lcom/app/orsozoxi/SearchResultActivity;)V

    .line 271
    invoke-virtual {p1, v1, v0}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method


# virtual methods
.method synthetic lambda$getResult$0$com-app-orsozoxi-SearchResultActivity(Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 241
    const-string v0, "category"

    .line 0
    const-string v1, "len="

    const/4 v2, 0x0

    .line 241
    :try_start_0
    const-string/jumbo v3, "sqlcipher"

    invoke-static {v3}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 242
    invoke-static {p0}, Lcom/app/orsozoxi/app;->getSqKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->getInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;

    move-result-object v3

    .line 243
    invoke-static {p0}, Lcom/app/orsozoxi/app;->getSqKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->open(Ljava/lang/String;)V

    .line 247
    invoke-virtual {p0}, Lcom/app/orsozoxi/SearchResultActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_0

    .line 248
    new-instance v0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;-><init>(Lcom/app/orsozoxi/SearchResultActivity;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->getOutput()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/app/orsozoxi/SearchResultActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v4, "bible_id"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v3, p1, v0}, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->getSearchResult(Ljava/lang/String;I)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    .line 249
    :cond_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/SearchResultActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_1

    .line 250
    new-instance v0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;-><init>(Lcom/app/orsozoxi/SearchResultActivity;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->getOutput()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->getSearchResult(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    .line 251
    :cond_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/SearchResultActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_2

    .line 252
    new-instance v0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;-><init>(Lcom/app/orsozoxi/SearchResultActivity;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->getOutput()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1, v5}, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->getSearchResult(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    .line 253
    :cond_2
    invoke-virtual {p0}, Lcom/app/orsozoxi/SearchResultActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v4, 0x2

    if-ne v0, v4, :cond_3

    .line 254
    new-instance v0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;-><init>(Lcom/app/orsozoxi/SearchResultActivity;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->getOutput()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {v3, p1, v0}, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->getSearchResult(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    :cond_3
    move-object p1, v2

    .line 256
    :goto_0
    const-string v0, "result="

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    invoke-virtual {v3}, Lcom/app/orsozoxi/BibleDataBase/UseDatabaseHandler;->close()V
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 263
    invoke-virtual {p1}, Landroid/database/SQLException;->printStackTrace()V

    return-object v2
.end method

.method synthetic lambda$getResult$1$com-app-orsozoxi-SearchResultActivity(Landroid/widget/ProgressBar;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 276
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "end="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Index"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x8

    .line 277
    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    const v1, 0x7f12030f

    if-nez p2, :cond_0

    .line 280
    invoke-virtual {p0}, Lcom/app/orsozoxi/SearchResultActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p1, v1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 281
    iget-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity;->mResultNumTextView:Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/SearchResultActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 285
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;

    .line 299
    iget-object v3, p0, Lcom/app/orsozoxi/SearchResultActivity;->searchResultBeans:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 303
    :cond_1
    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 304
    new-instance p1, Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;

    iget-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity;->ctx:Landroid/content/Context;

    const v0, 0x7f0c0066

    iget-object v2, p0, Lcom/app/orsozoxi/SearchResultActivity;->searchResultBeans:Ljava/util/ArrayList;

    invoke-direct {p1, p2, v0, v2}, Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;-><init>(Landroid/content/Context;ILjava/util/ArrayList;)V

    iput-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;

    .line 306
    iget-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity;->listViewFootballLegend:Landroid/widget/ListView;

    invoke-virtual {p2, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 307
    iget-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity;->searchResultBeans:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_2

    .line 309
    invoke-virtual {p0}, Lcom/app/orsozoxi/SearchResultActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p1, v1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 310
    iget-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity;->mResultNumTextView:Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/SearchResultActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 315
    :cond_2
    iget-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity;->mResultNumTextView:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const v0, 0x7f1203a6

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SearchResultActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " : "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity;->searchResultBeans:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 317
    :goto_1
    iget-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity;->bibleAdapter:Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method synthetic lambda$getResult$2$com-app-orsozoxi-SearchResultActivity(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 322
    const-string v0, "SearchResultActivity"

    const-string v1, "Database query failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 324
    iget-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity;->mResultNumTextView:Landroid/widget/TextView;

    const v0, 0x7f12030f

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SearchResultActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 93
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c004f

    .line 94
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SearchResultActivity;->setContentView(I)V

    .line 96
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v0, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 97
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const v0, 0x7f0904c6

    .line 98
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/SearchResultActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity;->mResultNumTextView:Landroid/widget/TextView;

    const v0, 0x7f080091

    if-eqz p1, :cond_1

    .line 101
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result p1

    if-nez p1, :cond_0

    .line 102
    invoke-virtual {p0}, Lcom/app/orsozoxi/SearchResultActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    goto :goto_0

    .line 104
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity;->mResultNumTextView:Landroid/widget/TextView;

    const-string v0, "#000000"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 107
    :cond_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/SearchResultActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    :goto_0
    const p1, 0x7f0904be

    .line 109
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SearchResultActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f1203a6

    .line 110
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    const p1, 0x7f0900d4

    .line 112
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/SearchResultActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 113
    new-instance v0, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v0, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v1, 0x7f0c00bd

    .line 114
    invoke-virtual {v0, v1}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v1, 0x0

    .line 115
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 116
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v1, 0x7f090245

    .line 117
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/SearchResultActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 118
    new-instance v2, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v3, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v4, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 120
    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 121
    new-instance v1, Lcom/app/orsozoxi/SearchResultActivity$1;

    invoke-direct {v1, p0, v0}, Lcom/app/orsozoxi/SearchResultActivity$1;-><init>(Lcom/app/orsozoxi/SearchResultActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    iput-object p0, p0, Lcom/app/orsozoxi/SearchResultActivity;->ctx:Landroid/content/Context;

    .line 130
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/app/orsozoxi/SearchResultActivity$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/SearchResultActivity$2;-><init>(Lcom/app/orsozoxi/SearchResultActivity;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 332
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 342
    invoke-static {p0}, Lcom/app/orsozoxi/AppLeftSlider;->setCurrentActivity(Landroid/app/Activity;)V

    .line 343
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onResume()V

    return-void
.end method
