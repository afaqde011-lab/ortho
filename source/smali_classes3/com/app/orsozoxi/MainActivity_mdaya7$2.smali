.class Lcom/app/orsozoxi/MainActivity_mdaya7$2;
.super Ljava/lang/Object;
.source "MainActivity_mdaya7.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_mdaya7;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private adapter7rof:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private spinner7rof:Landroid/widget/Spinner;

.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_mdaya7;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 103
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/MainActivity_mdaya7$2;)Landroid/widget/Spinner;
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->spinner7rof:Landroid/widget/Spinner;

    return-object p0
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 108
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    invoke-static {v0, v0}, Lcom/app/orsozoxi/MainActivity_mdaya7;->access$102(Lcom/app/orsozoxi/MainActivity_mdaya7;Landroid/content/Context;)Landroid/content/Context;

    .line 109
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    const/4 v1, 0x0

    iput v1, v0, Lcom/app/orsozoxi/MainActivity_mdaya7;->counterr:I

    .line 111
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivity_mdaya7;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v2, 0x80

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 113
    new-instance v0, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 116
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    const v2, 0x7f0901c2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/MainActivity_mdaya7;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/app/orsozoxi/MainActivity_mdaya7;->t:Landroid/widget/TextView;

    .line 118
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    const v2, 0x7f090420

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/MainActivity_mdaya7;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->spinner7rof:Landroid/widget/Spinner;

    .line 119
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    const v2, 0x7f090421

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/MainActivity_mdaya7;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    iput-object v2, v0, Lcom/app/orsozoxi/MainActivity_mdaya7;->spinner:Landroid/widget/Spinner;

    .line 120
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    const v2, 0x7f090422

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/MainActivity_mdaya7;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    iput-object v2, v0, Lcom/app/orsozoxi/MainActivity_mdaya7;->spinner2:Landroid/widget/Spinner;

    .line 121
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_mdaya7;->spinner2:Landroid/widget/Spinner;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    const v3, 0x7f120451

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/MainActivity_mdaya7;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 122
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_mdaya7;->spinner:Landroid/widget/Spinner;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    const v3, 0x7f120043

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/MainActivity_mdaya7;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 124
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 125
    const-string/jumbo v2, "\u0623"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string/jumbo v2, "\u0628"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string/jumbo v2, "\u062a"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string/jumbo v2, "\u062b"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 126
    const-string/jumbo v2, "\u062d"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string/jumbo v2, "\u062f"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string/jumbo v2, "\u0631"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string/jumbo v2, "\u0632"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 127
    const-string/jumbo v2, "\u0633"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string/jumbo v2, "\u0634"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string/jumbo v2, "\u0635"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string/jumbo v2, "\u0639"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 128
    const-string/jumbo v2, "\u063a"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string/jumbo v2, "\u0641"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string/jumbo v2, "\u0642"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string/jumbo v2, "\u0643"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 129
    const-string/jumbo v2, "\u0644"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string/jumbo v2, "\u0645"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string/jumbo v2, "\u0646"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string/jumbo v2, "\u0647"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 130
    const-string/jumbo v2, "\u0648"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string/jumbo v2, "\u0649"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 132
    new-instance v2, Landroid/widget/ArrayAdapter;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    const v4, 0x7f0c0174

    invoke-direct {v2, v3, v4, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v2, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->adapter7rof:Landroid/widget/ArrayAdapter;

    const v0, 0x7f0c0173

    .line 134
    invoke-virtual {v2, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 135
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->spinner7rof:Landroid/widget/Spinner;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->adapter7rof:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 136
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->spinner7rof:Landroid/widget/Spinner;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    const v3, 0x7f12009b

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/MainActivity_mdaya7;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 137
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->spinner7rof:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->performClick()Z

    .line 142
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->spinner7rof:Landroid/widget/Spinner;

    new-instance v2, Lcom/app/orsozoxi/MainActivity_mdaya7$2$1;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivity_mdaya7$2$1;-><init>(Lcom/app/orsozoxi/MainActivity_mdaya7$2;)V

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 168
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iput v1, v0, Lcom/app/orsozoxi/MainActivity_mdaya7;->chaptersnumbers:I

    .line 169
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_mdaya7;->spinner:Landroid/widget/Spinner;

    new-instance v1, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_mdaya7$2$2;-><init>(Lcom/app/orsozoxi/MainActivity_mdaya7$2;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 385
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_mdaya7$2;->this$0:Lcom/app/orsozoxi/MainActivity_mdaya7;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_mdaya7;->spinner2:Landroid/widget/Spinner;

    new-instance v1, Lcom/app/orsozoxi/MainActivity_mdaya7$2$3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_mdaya7$2$3;-><init>(Lcom/app/orsozoxi/MainActivity_mdaya7$2;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method
