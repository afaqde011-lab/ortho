.class Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;
.super Ljava/lang/Object;
.source "ApsalmodyMultiSelectListFavouriteActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "mItems"
.end annotation


# instance fields
.field private checked:Z

.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 231
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 228
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->name:Ljava/lang/String;

    const/4 v0, 0x0

    .line 229
    iput-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->checked:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 229
    iput-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->checked:Z

    .line 235
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->name:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 238
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 239
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->name:Ljava/lang/String;

    .line 240
    iput-boolean p2, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->checked:Z

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->name:Ljava/lang/String;

    return-object v0
.end method

.method public isChecked()Z
    .locals 1

    .line 252
    iget-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->checked:Z

    return v0
.end method

.method public setChecked(Z)V
    .locals 0

    .line 256
    iput-boolean p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->checked:Z

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 248
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->name:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 260
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->name:Ljava/lang/String;

    return-object v0
.end method

.method public toggleChecked()V
    .locals 1

    .line 264
    iget-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->checked:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->checked:Z

    return-void
.end method
