.class Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$3;
.super Ljava/lang/Object;
.source "PsalmodyListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 160
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$3;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    iput p2, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$3;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 165
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$3;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    invoke-static {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->access$000(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->readsheetAll(Landroid/content/Context;)V

    .line 168
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$3;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    .line 169
    invoke-static {v0}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->access$000(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-direct {p1, v0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 170
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    .line 171
    const-string/jumbo v0, "\u0642\u0627\u0626\u0645\u062a\u0649 \u0627\u0644\u0645\u0641\u0636\u0644\u0629 \u0644\u0644\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629 \u0627\u0644\u0643\u064a\u0647\u0643\u064a\u0629 \u0647\u0649\n"

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    .line 172
    :goto_0
    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v2

    iget v3, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$3;->val$position:I

    add-int/lit8 v3, v3, -0x8

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 174
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->allNames:[Ljava/lang/String;

    .line 175
    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v3

    iget v4, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$3;->val$position:I

    add-int/lit8 v4, v4, -0x8

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    aget v3, v3, v1

    add-int/lit8 v3, v3, -0x1

    aget-object v0, v0, v3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 179
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\u0627\u0644\u0623\u0646 \u062d\u0645\u0644 \u062a\u0637\u0628\u064a\u0642 \u0623\u0631\u062b\u0648\u0630\u0643\u0633\u0649+\u0627\u0644\u0642\u0637\u0645\u0627\u0631\u0633 \u0648 \u062a\u0627\u0628\u0639 \u0645\u0639\u0646\u0627 \u0627\u0644\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629 \u0627\u0644\u0643\u064a\u0647\u0643\u064a\u0629\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "www.orsozoxi.net"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 183
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 184
    const-string v1, "android.intent.action.SEND"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 185
    const-string/jumbo v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 186
    const-string v1, "android.intent.extra.TEXT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 187
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$3;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    invoke-static {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->access$000(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;)Landroid/content/Context;

    move-result-object p1

    const-string/jumbo v1, "\u0646\u0634\u0631 \u0627\u0644\u0642\u0627\u0626\u0645\u0629 \u0627\u0644\u0645\u0641\u0636\u0644\u0629"

    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
