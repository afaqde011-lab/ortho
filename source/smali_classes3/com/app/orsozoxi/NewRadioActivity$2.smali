.class Lcom/app/orsozoxi/NewRadioActivity$2;
.super Ljava/lang/Object;
.source "NewRadioActivity.java"

# interfaces
.implements Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation$OnTabSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/NewRadioActivity;->initFooter()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/NewRadioActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/NewRadioActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 177
    iput-object p1, p0, Lcom/app/orsozoxi/NewRadioActivity$2;->this$0:Lcom/app/orsozoxi/NewRadioActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTabSelected(IZ)Z
    .locals 0

    .line 181
    iget-object p2, p0, Lcom/app/orsozoxi/NewRadioActivity$2;->this$0:Lcom/app/orsozoxi/NewRadioActivity;

    invoke-virtual {p2, p1}, Lcom/app/orsozoxi/NewRadioActivity;->displayView(I)V

    const/4 p1, 0x1

    return p1
.end method
