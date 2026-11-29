.class public Lcom/app/orsozoxi/Fragments/SuggestFragment;
.super Landroidx/fragment/app/Fragment;
.source "SuggestFragment.java"


# instance fields
.field buttonSend:Landroid/widget/Button;

.field private rootView:Landroid/view/View;

.field textMessage:Landroid/widget/EditText;

.field textSubject:Landroid/widget/EditText;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method private initView()V
    .locals 2

    .line 47
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/SuggestFragment;->rootView:Landroid/view/View;

    const v1, 0x7f0900de

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/app/orsozoxi/Fragments/SuggestFragment;->buttonSend:Landroid/widget/Button;

    .line 48
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/SuggestFragment;->rootView:Landroid/view/View;

    const v1, 0x7f090177

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/app/orsozoxi/Fragments/SuggestFragment;->textSubject:Landroid/widget/EditText;

    .line 49
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/SuggestFragment;->rootView:Landroid/view/View;

    const v1, 0x7f090176

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/app/orsozoxi/Fragments/SuggestFragment;->textMessage:Landroid/widget/EditText;

    .line 50
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/SuggestFragment;->buttonSend:Landroid/widget/Button;

    new-instance v1, Lcom/app/orsozoxi/Fragments/SuggestFragment$1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Fragments/SuggestFragment$1;-><init>(Lcom/app/orsozoxi/Fragments/SuggestFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c00aa

    const/4 v0, 0x0

    .line 37
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Fragments/SuggestFragment;->rootView:Landroid/view/View;

    .line 40
    invoke-direct {p0}, Lcom/app/orsozoxi/Fragments/SuggestFragment;->initView()V

    .line 41
    iget-object p1, p0, Lcom/app/orsozoxi/Fragments/SuggestFragment;->rootView:Landroid/view/View;

    return-object p1
.end method
