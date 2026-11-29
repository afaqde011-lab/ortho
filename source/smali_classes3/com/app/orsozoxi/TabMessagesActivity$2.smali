.class Lcom/app/orsozoxi/TabMessagesActivity$2;
.super Ljava/lang/Object;
.source "TabMessagesActivity.java"

# interfaces
.implements Landroid/widget/TabHost$OnTabChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/TabMessagesActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/TabMessagesActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/TabMessagesActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 107
    iput-object p1, p0, Lcom/app/orsozoxi/TabMessagesActivity$2;->this$0:Lcom/app/orsozoxi/TabMessagesActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTabChanged(Ljava/lang/String;)V
    .locals 3

    const/4 p1, 0x0

    .line 110
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/TabMessagesActivity$2;->this$0:Lcom/app/orsozoxi/TabMessagesActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/TabMessagesActivity;->access$000(Lcom/app/orsozoxi/TabMessagesActivity;)Landroid/widget/TabHost;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TabWidget;->getChildCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 111
    iget-object v0, p0, Lcom/app/orsozoxi/TabMessagesActivity$2;->this$0:Lcom/app/orsozoxi/TabMessagesActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/TabMessagesActivity;->access$000(Lcom/app/orsozoxi/TabMessagesActivity;)Landroid/widget/TabHost;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TabWidget;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0800b8

    .line 112
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 114
    iget-object v0, p0, Lcom/app/orsozoxi/TabMessagesActivity$2;->this$0:Lcom/app/orsozoxi/TabMessagesActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/TabMessagesActivity;->access$000(Lcom/app/orsozoxi/TabMessagesActivity;)Landroid/widget/TabHost;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TabWidget;->getChildTabViewAt(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x1020016

    .line 115
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 116
    iget-object v1, p0, Lcom/app/orsozoxi/TabMessagesActivity$2;->this$0:Lcom/app/orsozoxi/TabMessagesActivity;

    invoke-virtual {v1}, Lcom/app/orsozoxi/TabMessagesActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0604e7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 118
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/TabMessagesActivity$2;->this$0:Lcom/app/orsozoxi/TabMessagesActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/TabMessagesActivity;->access$000(Lcom/app/orsozoxi/TabMessagesActivity;)Landroid/widget/TabHost;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object p1

    iget-object v0, p0, Lcom/app/orsozoxi/TabMessagesActivity$2;->this$0:Lcom/app/orsozoxi/TabMessagesActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/TabMessagesActivity;->access$000(Lcom/app/orsozoxi/TabMessagesActivity;)Landroid/widget/TabHost;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TabHost;->getCurrentTab()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TabWidget;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0800bb

    .line 119
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    return-void
.end method
