.class public Lcom/app/orsozoxi/Messages;
.super Lcom/app/orsozoxi/BaseActivity;
.source "Messages.java"


# instance fields
.field private CommemtsAdapter:Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 11

    .line 25
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0044

    .line 26
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Messages;->setContentView(I)V

    .line 28
    invoke-virtual {p0}, Lcom/app/orsozoxi/Messages;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 29
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 31
    invoke-virtual {p0}, Lcom/app/orsozoxi/Messages;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v0, 0x7f080091

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 33
    new-instance p1, Lcom/app/orsozoxi/Adapters/DBAdapter;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Messages;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/app/orsozoxi/Adapters/DBAdapter;-><init>(Landroid/content/Context;)V

    .line 34
    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/DBAdapter;->open()Lcom/app/orsozoxi/Adapters/DBAdapter;

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 36
    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/DBAdapter;->fetchAll()Landroid/database/Cursor;

    move-result-object v1

    .line 37
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 39
    invoke-virtual {p0}, Lcom/app/orsozoxi/Messages;->getIntent()Landroid/content/Intent;

    move-result-object v3

    .line 40
    const-string/jumbo v4, "type"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    const/4 v4, 0x2

    const/4 v6, 0x1

    if-nez v3, :cond_0

    .line 43
    invoke-virtual {p0}, Lcom/app/orsozoxi/Messages;->getWindow()Landroid/view/Window;

    move-result-object v7

    const v8, 0x7f080326

    invoke-virtual {v7, v8}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    goto :goto_0

    :cond_0
    if-ne v3, v6, :cond_1

    .line 47
    invoke-virtual {p0}, Lcom/app/orsozoxi/Messages;->getWindow()Landroid/view/Window;

    move-result-object v7

    const v8, 0x7f08030a

    invoke-virtual {v7, v8}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    goto :goto_0

    :cond_1
    if-ne v3, v4, :cond_2

    .line 51
    invoke-virtual {p0}, Lcom/app/orsozoxi/Messages;->getWindow()Landroid/view/Window;

    move-result-object v7

    const v8, 0x7f0802fa

    invoke-virtual {v7, v8}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 55
    :cond_2
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_7

    :cond_3
    move v7, v5

    move v8, v7

    .line 58
    :goto_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    if-ge v7, v9, :cond_5

    .line 60
    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-interface {v1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    move v8, v6

    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 65
    :cond_5
    new-instance v7, Lcom/app/orsozoxi/Beans/gcm_msgs;

    invoke-direct {v7}, Lcom/app/orsozoxi/Beans/gcm_msgs;-><init>()V

    .line 66
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Lcom/app/orsozoxi/Beans/gcm_msgs;->setMsg(Ljava/lang/String;)V

    .line 67
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Lcom/app/orsozoxi/Beans/gcm_msgs;->setImagelink(Ljava/lang/String;)V

    if-nez v8, :cond_6

    .line 70
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 71
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 73
    :cond_6
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "dis"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 74
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "display"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 75
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    if-nez v7, :cond_3

    .line 77
    :cond_7
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 78
    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/DBAdapter;->close()V

    const p1, 0x7f090133

    .line 80
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Messages;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    .line 81
    invoke-virtual {p1, v5}, Landroid/widget/ListView;->setCacheColorHint(I)V

    const/4 v1, 0x0

    .line 82
    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 85
    invoke-virtual {p1, v6}, Landroid/widget/ListView;->setTextFilterEnabled(Z)V

    .line 86
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 87
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v6

    :goto_2
    if-ltz v2, :cond_b

    if-nez v3, :cond_8

    .line 91
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/Beans/gcm_msgs;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Beans/gcm_msgs;->getImagelink()Ljava/lang/String;

    move-result-object v7

    const-string v8, "https://www.orsozoxi.net/bprsms/images/bpr.jpg"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 93
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/Beans/gcm_msgs;

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_8
    if-ne v3, v6, :cond_9

    .line 98
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/Beans/gcm_msgs;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Beans/gcm_msgs;->getImagelink()Ljava/lang/String;

    move-result-object v7

    const-string v8, "https://www.orsozoxi.net/gcmsms/images/orsozoxisms.jpg"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 100
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/Beans/gcm_msgs;

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_9
    if-ne v3, v4, :cond_a

    .line 105
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/Beans/gcm_msgs;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Beans/gcm_msgs;->getImagelink()Ljava/lang/String;

    move-result-object v7

    const-string v8, "https://www.orsozoxi.net/gcmnews/images/news.jpg"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 107
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/Beans/gcm_msgs;

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a
    :goto_3
    add-int/lit8 v2, v2, -0x1

    goto :goto_2

    .line 111
    :cond_b
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const v2, 0x7f0904c3

    if-nez v0, :cond_c

    .line 113
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/Messages;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    .line 116
    :cond_c
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/Messages;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 118
    :goto_4
    new-instance v0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;-><init>(Landroid/app/Activity;Ljava/util/ArrayList;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Messages;->CommemtsAdapter:Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;

    .line 119
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 120
    new-instance v0, Lcom/app/orsozoxi/Messages$1;

    invoke-direct {v0, p0, v1, v3}, Lcom/app/orsozoxi/Messages$1;-><init>(Lcom/app/orsozoxi/Messages;Ljava/util/ArrayList;I)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 136
    iget-object p1, p0, Lcom/app/orsozoxi/Messages;->CommemtsAdapter:Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->notifyDataSetChanged()V

    return-void
.end method
