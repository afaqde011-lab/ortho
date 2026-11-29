.class Lcom/app/orsozoxi/SearchResultActivity$2$2;
.super Ljava/lang/Object;
.source "SearchResultActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/SearchResultActivity$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

.field final synthetic val$mKey:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/SearchResultActivity$2;Landroid/widget/EditText;)V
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

    .line 200
    iput-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity$2$2;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iput-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity$2$2;->val$mKey:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 205
    iget-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity$2$2;->val$mKey:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 207
    iget-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity$2$2;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/SearchResultActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f1203a3

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 209
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 212
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity$2$2;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    iget-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$2$2;->val$mKey:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/app/orsozoxi/SearchResultActivity;->access$300(Lcom/app/orsozoxi/SearchResultActivity;Ljava/lang/String;)V

    return-void
.end method
