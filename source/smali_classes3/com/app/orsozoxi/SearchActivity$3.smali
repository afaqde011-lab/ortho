.class Lcom/app/orsozoxi/SearchActivity$3;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/SearchActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/SearchActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/SearchActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lcom/app/orsozoxi/SearchActivity$3;->this$0:Lcom/app/orsozoxi/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 113
    iget-object p1, p0, Lcom/app/orsozoxi/SearchActivity$3;->this$0:Lcom/app/orsozoxi/SearchActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/SearchActivity;->access$200(Lcom/app/orsozoxi/SearchActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 114
    iget-object p1, p0, Lcom/app/orsozoxi/SearchActivity$3;->this$0:Lcom/app/orsozoxi/SearchActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/SearchActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f1203a3

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 116
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 118
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/SearchActivity$3;->this$0:Lcom/app/orsozoxi/SearchActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/SearchActivity;->access$000(Lcom/app/orsozoxi/SearchActivity;)I

    move-result p1

    const/4 v0, 0x3

    const-string v1, "category"

    const-string v2, "search"

    if-ne p1, v0, :cond_1

    .line 120
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/SearchActivity$3;->this$0:Lcom/app/orsozoxi/SearchActivity;

    const-class v3, Lcom/app/orsozoxi/SearchResultActivity;

    invoke-direct {p1, v0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 122
    iget-object v0, p0, Lcom/app/orsozoxi/SearchActivity$3;->this$0:Lcom/app/orsozoxi/SearchActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/SearchActivity;->access$200(Lcom/app/orsozoxi/SearchActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 123
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 122
    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v0, -0x1

    .line 124
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 125
    iget-object v0, p0, Lcom/app/orsozoxi/SearchActivity$3;->this$0:Lcom/app/orsozoxi/SearchActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/SearchActivity;->access$300(Lcom/app/orsozoxi/SearchActivity;)Landroid/widget/Spinner;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    const-string v1, "bible_id"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 126
    iget-object v0, p0, Lcom/app/orsozoxi/SearchActivity$3;->this$0:Lcom/app/orsozoxi/SearchActivity;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/SearchActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 131
    :cond_1
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/SearchActivity$3;->this$0:Lcom/app/orsozoxi/SearchActivity;

    const-class v3, Lcom/app/orsozoxi/SearchResultActivity;

    invoke-direct {p1, v0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 133
    iget-object v0, p0, Lcom/app/orsozoxi/SearchActivity$3;->this$0:Lcom/app/orsozoxi/SearchActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/SearchActivity;->access$200(Lcom/app/orsozoxi/SearchActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 134
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 133
    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 135
    iget-object v0, p0, Lcom/app/orsozoxi/SearchActivity$3;->this$0:Lcom/app/orsozoxi/SearchActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/SearchActivity;->access$000(Lcom/app/orsozoxi/SearchActivity;)I

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 136
    iget-object v0, p0, Lcom/app/orsozoxi/SearchActivity$3;->this$0:Lcom/app/orsozoxi/SearchActivity;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/SearchActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
