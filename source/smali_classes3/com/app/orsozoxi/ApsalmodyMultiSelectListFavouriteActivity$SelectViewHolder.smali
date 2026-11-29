.class Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectViewHolder;
.super Ljava/lang/Object;
.source "ApsalmodyMultiSelectListFavouriteActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SelectViewHolder"
.end annotation


# instance fields
.field private checkBox:Landroid/widget/CheckBox;

.field private textView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 273
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/widget/TextView;Landroid/widget/CheckBox;)V
    .locals 0

    .line 276
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 277
    iput-object p2, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectViewHolder;->checkBox:Landroid/widget/CheckBox;

    .line 278
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectViewHolder;->textView:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public getCheckBox()Landroid/widget/CheckBox;
    .locals 1

    .line 282
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectViewHolder;->checkBox:Landroid/widget/CheckBox;

    return-object v0
.end method

.method public getTextView()Landroid/widget/TextView;
    .locals 1

    .line 290
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectViewHolder;->textView:Landroid/widget/TextView;

    return-object v0
.end method

.method public setCheckBox(Landroid/widget/CheckBox;)V
    .locals 0

    .line 286
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectViewHolder;->checkBox:Landroid/widget/CheckBox;

    return-void
.end method

.method public setTextView(Landroid/widget/TextView;)V
    .locals 0

    .line 294
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectViewHolder;->textView:Landroid/widget/TextView;

    return-void
.end method
