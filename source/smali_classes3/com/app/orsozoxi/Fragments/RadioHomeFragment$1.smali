.class Lcom/app/orsozoxi/Fragments/RadioHomeFragment$1;
.super Ljava/lang/Object;
.source "RadioHomeFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->alert()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

.field final synthetic val$dontShowAgain:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;Landroid/widget/CheckBox;)V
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

    .line 132
    iput-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$1;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    iput-object p2, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$1;->val$dontShowAgain:Landroid/widget/CheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 136
    iget-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$1;->val$dontShowAgain:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 137
    const-string p1, "checked"

    goto :goto_0

    .line 136
    :cond_0
    const-string p1, "NOT checked"

    .line 140
    :goto_0
    iget-object p2, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$1;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-virtual {p2}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const-string v0, "RadioOrsozoxi"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    .line 141
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 143
    const-string/jumbo v0, "skipMessage"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 144
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 147
    iget-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$1;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-static {p1}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->access$000(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V

    return-void
.end method
