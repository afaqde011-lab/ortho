.class public Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "ApsalmodySaintsSelectionActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;,
        Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$SelectArralAdapter;,
        Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$SelectViewHolder;
    }
.end annotation


# instance fields
.field private addedSelectId:I

.field allSelected:Ljava/lang/String;

.field checked:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private id:I

.field private isAdd:Z

.field private itemss:[Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;

.field private listAdapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;",
            ">;"
        }
    .end annotation
.end field

.field private mainListView:Landroid/widget/ListView;

.field private planetList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;",
            ">;"
        }
    .end annotation
.end field

.field private saintSavedList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/Saints;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->checked:Ljava/util/ArrayList;

    .line 49
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->allSelected:Ljava/lang/String;

    const/4 v0, 0x0

    .line 51
    iput v0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->addedSelectId:I

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;)Landroid/widget/ArrayAdapter;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->listAdapter:Landroid/widget/ArrayAdapter;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->saveFavoriteSaintsList()V

    return-void
.end method

.method private addSaints()V
    .locals 8

    .line 144
    const-string v0, "orsozoxi"

    :try_start_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "psalmodySanawy/Saints_Doxology.xls"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 146
    new-instance v2, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;

    invoke-direct {v2, v1}, Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;-><init>(Ljava/io/InputStream;)V

    .line 149
    new-instance v1, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;

    invoke-direct {v1, v2}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;-><init>(Lorg/apache/poi/poifs/filesystem/POIFSFileSystem;)V

    const/4 v2, 0x0

    .line 152
    invoke-virtual {v1, v2}, Lorg/apache/poi/hssf/usermodel/HSSFWorkbook;->getSheetAt(I)Lorg/apache/poi/hssf/usermodel/HSSFSheet;

    move-result-object v1

    .line 155
    invoke-virtual {v1}, Lorg/apache/poi/hssf/usermodel/HSSFSheet;->rowIterator()Ljava/util/Iterator;

    move-result-object v1

    .line 156
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 157
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 158
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 159
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 161
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 163
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/poi/hssf/usermodel/HSSFRow;

    const/4 v4, 0x3

    .line 165
    invoke-virtual {v3, v4}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v4

    .line 168
    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 169
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    .line 170
    invoke-virtual {v4}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v4

    .line 169
    invoke-static {p0, v5, v4}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 172
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    .line 173
    invoke-virtual {v3, v2}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v6

    invoke-virtual {v6}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v6

    .line 172
    invoke-static {p0, v5, v6}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 174
    invoke-direct {p0, v5}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->getIdFromFloatCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 176
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    const/4 v7, 0x1

    .line 177
    invoke-virtual {v3, v7}, Lorg/apache/poi/hssf/usermodel/HSSFRow;->getCell(I)Lorg/apache/poi/hssf/usermodel/HSSFCell;

    move-result-object v3

    invoke-virtual {v3}, Lorg/apache/poi/hssf/usermodel/HSSFCell;->toString()Ljava/lang/String;

    move-result-object v3

    .line 176
    invoke-static {p0, v6, v3}, Lcom/app/orsozoxi/app;->decodeText(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 179
    new-instance v6, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;

    invoke-direct {v6}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;-><init>()V

    .line 180
    invoke-virtual {v6, v5}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->setId(Ljava/lang/String;)V

    .line 181
    invoke-virtual {v6, v3}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->setName(Ljava/lang/String;)V

    .line 183
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v4, "all"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 185
    invoke-virtual {v6, v7}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->setChecked(Z)V

    .line 186
    invoke-virtual {v6, v7}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->setByDefault(Z)V

    .line 187
    iget-object v3, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->planetList:Ljava/util/ArrayList;

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 189
    :cond_2
    invoke-direct {p0, v5}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->isInPreference(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 191
    invoke-virtual {v6, v7}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->setChecked(Z)V

    .line 192
    invoke-virtual {v6, v2}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->setByDefault(Z)V

    .line 193
    iget-object v3, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->planetList:Ljava/util/ArrayList;

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 197
    :cond_3
    invoke-virtual {v6, v2}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->setChecked(Z)V

    .line 198
    invoke-virtual {v6, v2}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->setByDefault(Z)V

    .line 199
    iget-object v3, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->planetList:Ljava/util/ArrayList;

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :cond_4
    return-void

    :catch_0
    move-exception v0

    .line 205
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private getIdFromFloatCell(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 227
    const-string v0, ""

    if-eqz p1, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 230
    :cond_0
    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    float-to-int p1, p1

    .line 233
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    return-object v0
.end method

.method private isInPreference(Ljava/lang/String;)Z
    .locals 3

    .line 211
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->saintSavedList:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    move v0, v1

    .line 214
    :goto_0
    iget-object v2, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->saintSavedList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 216
    iget-object v2, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->saintSavedList:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/Beans/Saints;

    invoke-virtual {v2}, Lcom/app/orsozoxi/Beans/Saints;->getSaintId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private saveFavoriteSaintsList()V
    .locals 5

    .line 123
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/Beans/SaintPrefs;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 125
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    .line 126
    :goto_0
    iget-object v3, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->planetList:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 128
    iget-object v3, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->planetList:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;

    invoke-virtual {v3}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->isByDefault()Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->planetList:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;

    invoke-virtual {v3}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->isChecked()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 130
    new-instance v3, Lcom/app/orsozoxi/Beans/Saints;

    invoke-direct {v3}, Lcom/app/orsozoxi/Beans/Saints;-><init>()V

    .line 131
    iget-object v4, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->planetList:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;

    invoke-virtual {v4}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/Beans/Saints;->setSaintId(Ljava/lang/String;)V

    .line 132
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 135
    :cond_1
    new-instance v2, Lcom/app/orsozoxi/Beans/SaintPrefs;

    invoke-direct {v2}, Lcom/app/orsozoxi/Beans/SaintPrefs;-><init>()V

    .line 136
    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Beans/SaintPrefs;->setSaintsList(Ljava/util/ArrayList;)V

    .line 137
    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 60
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0053

    .line 61
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->setContentView(I)V

    .line 62
    invoke-virtual {p0}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f09024c

    .line 64
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->mainListView:Landroid/widget/ListView;

    .line 67
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    const v0, 0x7f09047d

    .line 68
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 69
    invoke-virtual {p1, p0}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 72
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v0, Lcom/app/orsozoxi/Beans/SaintPrefs;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 73
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/SaintPrefs;

    if-eqz p1, :cond_0

    .line 74
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/SaintPrefs;->getSaintsList()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 75
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/SaintPrefs;->getSaintsList()Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->saintSavedList:Ljava/util/ArrayList;

    .line 80
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->mainListView:Landroid/widget/ListView;

    new-instance v0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$1;-><init>(Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;)V

    .line 81
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 98
    invoke-virtual {p0}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->getLastNonConfigurationInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;

    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->itemss:[Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;

    .line 100
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->planetList:Ljava/util/ArrayList;

    .line 102
    invoke-direct {p0}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->addSaints()V

    .line 106
    new-instance p1, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$SelectArralAdapter;

    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->planetList:Ljava/util/ArrayList;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$SelectArralAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->listAdapter:Landroid/widget/ArrayAdapter;

    .line 107
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->mainListView:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const p1, 0x7f0900ae

    .line 108
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$2;-><init>(Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 3

    const/4 v0, 0x1

    .line 239
    const-string v1, "Products"

    const/4 v2, 0x0

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 240
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    .line 246
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 249
    :goto_0
    iget-object v1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->checked:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 250
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->checked:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pos : "

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 254
    :cond_1
    :goto_1
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
