.class Lcom/app/orsozoxi/SearchActivity$1;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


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

    .line 40
    iput-object p1, p0, Lcom/app/orsozoxi/SearchActivity$1;->this$0:Lcom/app/orsozoxi/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 0

    packed-switch p2, :pswitch_data_0

    return-void

    .line 56
    :pswitch_0
    iget-object p1, p0, Lcom/app/orsozoxi/SearchActivity$1;->this$0:Lcom/app/orsozoxi/SearchActivity;

    const/4 p2, 0x3

    invoke-static {p1, p2}, Lcom/app/orsozoxi/SearchActivity;->access$002(Lcom/app/orsozoxi/SearchActivity;I)I

    return-void

    .line 50
    :pswitch_1
    iget-object p1, p0, Lcom/app/orsozoxi/SearchActivity$1;->this$0:Lcom/app/orsozoxi/SearchActivity;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/app/orsozoxi/SearchActivity;->access$002(Lcom/app/orsozoxi/SearchActivity;I)I

    return-void

    .line 53
    :pswitch_2
    iget-object p1, p0, Lcom/app/orsozoxi/SearchActivity$1;->this$0:Lcom/app/orsozoxi/SearchActivity;

    const/4 p2, 0x2

    invoke-static {p1, p2}, Lcom/app/orsozoxi/SearchActivity;->access$002(Lcom/app/orsozoxi/SearchActivity;I)I

    return-void

    .line 47
    :pswitch_3
    iget-object p1, p0, Lcom/app/orsozoxi/SearchActivity$1;->this$0:Lcom/app/orsozoxi/SearchActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/app/orsozoxi/SearchActivity;->access$002(Lcom/app/orsozoxi/SearchActivity;I)I

    return-void

    :pswitch_data_0
    .packed-switch 0x7f0903a6
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
