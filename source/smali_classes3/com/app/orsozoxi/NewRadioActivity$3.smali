.class Lcom/app/orsozoxi/NewRadioActivity$3;
.super Ljava/lang/Object;
.source "NewRadioActivity.java"

# interfaces
.implements Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigation$OnNavigationPositionListener;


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

    .line 185
    iput-object p1, p0, Lcom/app/orsozoxi/NewRadioActivity$3;->this$0:Lcom/app/orsozoxi/NewRadioActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPositionChange(I)V
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/app/orsozoxi/NewRadioActivity$3;->this$0:Lcom/app/orsozoxi/NewRadioActivity;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/NewRadioActivity;->displayView(I)V

    return-void
.end method
