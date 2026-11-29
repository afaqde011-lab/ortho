.class public Lcom/app/orsozoxi/HMSPushDeepLink;
.super Landroid/app/Activity;
.source "HMSPushDeepLink.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public insertnewmessage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 49
    new-instance v0, Lcom/app/orsozoxi/Adapters/DBAdapter;

    invoke-virtual {p0}, Lcom/app/orsozoxi/HMSPushDeepLink;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Adapters/DBAdapter;-><init>(Landroid/content/Context;)V

    .line 50
    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter;->open()Lcom/app/orsozoxi/Adapters/DBAdapter;

    .line 51
    invoke-virtual {v0, p1, p2}, Lcom/app/orsozoxi/Adapters/DBAdapter;->insert(Ljava/lang/String;Ljava/lang/String;)J

    .line 52
    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter;->close()V

    return-void
.end method

.method public isRepeated(Ljava/lang/String;)Z
    .locals 6

    .line 57
    new-instance v0, Lcom/app/orsozoxi/Adapters/DBAdapter;

    invoke-virtual {p0}, Lcom/app/orsozoxi/HMSPushDeepLink;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/app/orsozoxi/Adapters/DBAdapter;-><init>(Landroid/content/Context;)V

    .line 58
    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter;->open()Lcom/app/orsozoxi/Adapters/DBAdapter;

    .line 59
    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter;->fetchAll()Landroid/database/Cursor;

    move-result-object v1

    .line 60
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    if-lez v2, :cond_3

    .line 62
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 63
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 65
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1

    .line 67
    :cond_0
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x2

    .line 68
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-nez v4, :cond_0

    .line 71
    :cond_1
    invoke-virtual {v0}, Lcom/app/orsozoxi/Adapters/DBAdapter;->close()V

    .line 72
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v5

    :goto_0
    if-lez v0, :cond_3

    .line 74
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v5

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    return p1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 16
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 17
    invoke-virtual {p0}, Lcom/app/orsozoxi/HMSPushDeepLink;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 25
    const-string v0, "message"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 26
    const-string v1, "link"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 30
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/HMSPushDeepLink;->isRepeated(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 32
    invoke-virtual {p0, v0, p1}, Lcom/app/orsozoxi/HMSPushDeepLink;->insertnewmessage(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/app/orsozoxi/MainActivityGCM;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v2, 0x10008000

    .line 35
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 36
    const-string v2, "name"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 37
    const-string v0, "email"

    const-string v2, "22"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 38
    const-string v0, "image"

    invoke-virtual {v1, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 39
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/HMSPushDeepLink;->startActivity(Landroid/content/Intent;)V

    .line 40
    invoke-virtual {p0}, Lcom/app/orsozoxi/HMSPushDeepLink;->finish()V

    return-void

    .line 43
    :cond_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/HMSPushDeepLink;->finish()V

    :cond_1
    return-void
.end method
