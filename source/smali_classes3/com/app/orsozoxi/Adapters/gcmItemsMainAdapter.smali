.class public Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;
.super Landroid/widget/BaseAdapter;
.source "gcmItemsMainAdapter.java"


# instance fields
.field private activity:Landroid/app/Activity;

.field private comment:Lcom/app/orsozoxi/Beans/gcm_msgs;

.field private comments:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/gcm_msgs;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/gcm_msgs;",
            ">;)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 32
    iput-object p2, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->comments:Ljava/util/ArrayList;

    .line 33
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->activity:Landroid/app/Activity;

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;)Landroid/app/Activity;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;)Lcom/app/orsozoxi/Beans/gcm_msgs;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->comment:Lcom/app/orsozoxi/Beans/gcm_msgs;

    return-object p0
.end method

.method static synthetic access$102(Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;Lcom/app/orsozoxi/Beans/gcm_msgs;)Lcom/app/orsozoxi/Beans/gcm_msgs;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->comment:Lcom/app/orsozoxi/Beans/gcm_msgs;

    return-object p1
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;)Ljava/util/ArrayList;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->comments:Ljava/util/ArrayList;

    return-object p0
.end method

.method public static html2text(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 52
    invoke-static {p0}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jsoup/nodes/Document;->text()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->comments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->comments:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    .line 57
    iget-object p2, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->activity:Landroid/app/Activity;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c00ac

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 59
    iget-object p3, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->comments:Ljava/util/ArrayList;

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/app/orsozoxi/Beans/gcm_msgs;

    iput-object p3, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->comment:Lcom/app/orsozoxi/Beans/gcm_msgs;

    const p3, 0x7f0901c2

    .line 62
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    const v0, 0x7f0901c3

    .line 63
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 64
    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->comment:Lcom/app/orsozoxi/Beans/gcm_msgs;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Beans/gcm_msgs;->getMsg()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->html2text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "comment:-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 66
    iget-object p3, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->comment:Lcom/app/orsozoxi/Beans/gcm_msgs;

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/gcm_msgs;->getImagelink()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_3

    .line 69
    iget-object p3, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->comment:Lcom/app/orsozoxi/Beans/gcm_msgs;

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/gcm_msgs;->getImagelink()Ljava/lang/String;

    move-result-object p3

    const-string v1, "https://www.orsozoxi.net/bprsms/images/bpr.jpg"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    const p3, 0x7f080327

    .line 71
    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 73
    :cond_0
    iget-object p3, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->comment:Lcom/app/orsozoxi/Beans/gcm_msgs;

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/gcm_msgs;->getImagelink()Ljava/lang/String;

    move-result-object p3

    const-string v1, "https://www.orsozoxi.net/gcmsms/images/orsozoxisms.jpg"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    const p3, 0x7f08030b

    .line 75
    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 77
    :cond_1
    iget-object p3, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->comment:Lcom/app/orsozoxi/Beans/gcm_msgs;

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/gcm_msgs;->getImagelink()Ljava/lang/String;

    move-result-object p3

    const-string v1, "https://www.orsozoxi.net/gcmnews/images/news.jpg"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    const p3, 0x7f0802f9

    .line 79
    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_2
    const p3, 0x7f0900b8

    .line 89
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    new-instance v0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;-><init>(Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;I)V

    invoke-virtual {p3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3
    return-object p2
.end method

.method public getallmsgsAnddeleteold(Ljava/lang/String;I)V
    .locals 9

    .line 126
    new-instance v0, Lcom/app/orsozoxi/Adapters/DBAdapter;

    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Adapters/DBAdapter;-><init>(Landroid/content/Context;)V

    .line 127
    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter;->open()Lcom/app/orsozoxi/Adapters/DBAdapter;

    .line 128
    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter;->fetchAll()Landroid/database/Cursor;

    move-result-object v1

    .line 131
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    const/4 v3, -0x1

    const-string v4, ""

    if-eqz v2, :cond_2

    const/4 v2, 0x0

    move v5, v3

    move-object v6, v4

    :cond_0
    const/4 v7, 0x1

    .line 133
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 135
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    move v5, v2

    :cond_1
    add-int/2addr v2, v7

    .line 138
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    if-nez v7, :cond_0

    goto :goto_0

    :cond_2
    move v5, v3

    move-object v6, v4

    .line 140
    :goto_0
    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter;->close()V

    if-eq v5, v3, :cond_4

    .line 143
    new-instance p1, Lcom/app/orsozoxi/Adapters/DBAdapter;

    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->activity:Landroid/app/Activity;

    invoke-direct {p1, v0}, Lcom/app/orsozoxi/Adapters/DBAdapter;-><init>(Landroid/content/Context;)V

    .line 144
    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/DBAdapter;->open()Lcom/app/orsozoxi/Adapters/DBAdapter;

    .line 145
    invoke-virtual {p1, v6}, Lcom/app/orsozoxi/Adapters/DBAdapter;->fetchOne(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 146
    invoke-virtual {p1, v6}, Lcom/app/orsozoxi/Adapters/DBAdapter;->fetchOne(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Adapters/DBAdapter;->deleteone(I)V

    .line 149
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "delete="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "orso2"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/DBAdapter;->close()V

    .line 152
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->comments:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 153
    invoke-virtual {p0}, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->notifyDataSetChanged()V

    :cond_4
    return-void
.end method
