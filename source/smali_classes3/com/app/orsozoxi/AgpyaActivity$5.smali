.class Lcom/app/orsozoxi/AgpyaActivity$5;
.super Ljava/lang/Object;
.source "AgpyaActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/AgpyaActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/AgpyaActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/AgpyaActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 202
    iput-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 18

    move-object/from16 v1, p0

    .line 204
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-static {v0, v0}, Lcom/app/orsozoxi/AgpyaActivity;->access$402(Lcom/app/orsozoxi/AgpyaActivity;Landroid/content/Context;)Landroid/content/Context;

    .line 205
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    new-instance v2, Landroid/view/GestureDetector;

    new-instance v3, Lcom/app/orsozoxi/AgpyaActivity$SwipeDetector;

    iget-object v4, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const/4 v5, 0x0

    invoke-direct {v3, v4, v5}, Lcom/app/orsozoxi/AgpyaActivity$SwipeDetector;-><init>(Lcom/app/orsozoxi/AgpyaActivity;Lcom/app/orsozoxi/AgpyaActivity$1;)V

    invoke-direct {v2, v3}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    invoke-static {v0, v2}, Lcom/app/orsozoxi/AgpyaActivity;->access$502(Lcom/app/orsozoxi/AgpyaActivity;Landroid/view/GestureDetector;)Landroid/view/GestureDetector;

    .line 206
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const/4 v2, 0x0

    iput v2, v0, Lcom/app/orsozoxi/AgpyaActivity;->counterr:I

    .line 209
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const v3, 0x7f09049c

    invoke-virtual {v0, v3}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    .line 210
    iget-object v3, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-virtual {v3}, Lcom/app/orsozoxi/AgpyaActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    .line 213
    iget-object v4, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const v6, 0x7f090421

    invoke-virtual {v4, v6}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/Spinner;

    iput-object v6, v4, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    .line 214
    iget-object v4, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const v6, 0x7f090422

    invoke-virtual {v4, v6}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/Spinner;

    iput-object v6, v4, Lcom/app/orsozoxi/AgpyaActivity;->spinner2:Landroid/widget/Spinner;

    .line 215
    iget-object v4, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v4, v4, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    iget-object v6, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const v7, 0x7f120043

    invoke-virtual {v6, v7}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 218
    const-string/jumbo v4, "type"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "agypa"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v7, ""

    const/4 v8, -0x1

    if-eqz v6, :cond_0

    .line 220
    iget-object v4, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const v6, 0x7f120492

    invoke-virtual {v4, v6}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    .line 223
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const/16 v4, 0xb

    new-array v6, v4, [Ljava/lang/String;

    iput-object v6, v0, Lcom/app/orsozoxi/AgpyaActivity;->agynames:[Ljava/lang/String;

    .line 224
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    iget-object v6, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const v9, 0x7f120031

    invoke-virtual {v6, v9}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 226
    const-string v0, "index"

    invoke-virtual {v3, v0, v8}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v3, "agypa.orso"

    move-object/from16 v17, v3

    move v3, v0

    move-object/from16 v0, v17

    goto/16 :goto_3

    .line 228
    :cond_0
    const-string v6, "sagda"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v9, 0x4

    if-eqz v6, :cond_1

    .line 230
    iget-object v3, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const v4, 0x7f120398

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    .line 233
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    new-array v3, v9, [Ljava/lang/String;

    iput-object v3, v0, Lcom/app/orsozoxi/AgpyaActivity;->agynames:[Ljava/lang/String;

    .line 234
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    iget-object v3, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 235
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v0, v9}, Landroid/widget/Spinner;->setVisibility(I)V

    const-string v3, "sagda.orso"

    :goto_0
    move-object v0, v3

    move v3, v8

    move v4, v9

    goto/16 :goto_3

    .line 237
    :cond_1
    const-string v6, "lakan"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 239
    iget-object v3, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const v4, 0x7f120200

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    .line 242
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    new-array v3, v9, [Ljava/lang/String;

    iput-object v3, v0, Lcom/app/orsozoxi/AgpyaActivity;->agynames:[Ljava/lang/String;

    .line 243
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    iget-object v3, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    const-string v3, "lakan.orso"

    goto :goto_0

    .line 245
    :cond_2
    const-string v6, "kandil"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 247
    iget-object v3, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const v4, 0x7f1201f6

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    .line 250
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const/4 v3, 0x7

    new-array v6, v3, [Ljava/lang/String;

    iput-object v6, v0, Lcom/app/orsozoxi/AgpyaActivity;->agynames:[Ljava/lang/String;

    .line 251
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v0, v9}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 252
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    iget-object v6, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-virtual {v6, v4}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    const-string v0, "kandil.orso"

    :goto_1
    move v4, v3

    :goto_2
    move v3, v8

    goto/16 :goto_3

    .line 254
    :cond_3
    const-string v6, "kism"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 256
    iget-object v3, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const v4, 0x7f1201f9

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    .line 259
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const/16 v3, 0x27

    new-array v6, v3, [Ljava/lang/String;

    iput-object v6, v0, Lcom/app/orsozoxi/AgpyaActivity;->agynames:[Ljava/lang/String;

    .line 260
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    iget-object v6, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-virtual {v6, v4}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 261
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v0, v9}, Landroid/widget/Spinner;->setVisibility(I)V

    const-string v0, "kism.orso"

    goto :goto_1

    .line 263
    :cond_4
    const-string/jumbo v6, "taks"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 265
    iget-object v3, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const v4, 0x7f120485

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    .line 268
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const/16 v4, 0x12

    new-array v3, v4, [Ljava/lang/String;

    iput-object v3, v0, Lcom/app/orsozoxi/AgpyaActivity;->agynames:[Ljava/lang/String;

    .line 269
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    iget-object v3, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const v6, 0x7f120484

    invoke-virtual {v3, v6}, Lcom/app/orsozoxi/AgpyaActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 270
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v0, v9}, Landroid/widget/Spinner;->setVisibility(I)V

    const-string/jumbo v3, "taks.orso"

    move-object v0, v3

    goto :goto_2

    :cond_5
    move v4, v2

    move-object v0, v7

    goto :goto_2

    .line 273
    :goto_3
    iget-object v6, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-virtual {v6}, Lcom/app/orsozoxi/AgpyaActivity;->getWindow()Landroid/view/Window;

    move-result-object v6

    const/16 v9, 0x80

    invoke-virtual {v6, v9}, Landroid/view/Window;->addFlags(I)V

    .line 275
    new-instance v6, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v6}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 279
    iget-object v6, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    iput-object v9, v6, Lcom/app/orsozoxi/AgpyaActivity;->legendList:Ljava/util/List;

    .line 281
    iget-object v6, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    new-instance v9, Ljava/util/Hashtable;

    invoke-direct {v9}, Ljava/util/Hashtable;-><init>()V

    iput-object v9, v6, Lcom/app/orsozoxi/AgpyaActivity;->d:Ljava/util/Dictionary;

    .line 282
    iget-object v6, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    iput-object v9, v6, Lcom/app/orsozoxi/AgpyaActivity;->levelsMap:Ljava/util/HashMap;

    .line 283
    iget-object v6, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    iput-object v9, v6, Lcom/app/orsozoxi/AgpyaActivity;->levels:Ljava/util/ArrayList;

    .line 284
    iget-object v6, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    iput-object v9, v6, Lcom/app/orsozoxi/AgpyaActivity;->sp2:Ljava/util/ArrayList;

    .line 287
    iget-object v6, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const v9, 0x7f0901c2

    invoke-virtual {v6, v9}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    iput-object v9, v6, Lcom/app/orsozoxi/AgpyaActivity;->t:Landroid/widget/TextView;

    .line 291
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v9, "beshooooooooooooooooooooooooo222222"

    invoke-virtual {v6, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 300
    :try_start_0
    new-instance v6, Ljava/lang/String;

    iget-object v9, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const-string v10, "orsozoxi"

    invoke-static {v9, v10, v0}, Lcom/app/orsozoxi/app;->decodeFile2(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    .line 303
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    move-object v6, v5

    .line 306
    :goto_4
    const-string v0, "\n"

    invoke-virtual {v6, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    move v9, v2

    move v10, v9

    move v12, v10

    move v14, v12

    move-object v11, v7

    move-object v13, v11

    .line 311
    :goto_5
    array-length v15, v6

    if-ge v9, v15, :cond_10

    if-ge v9, v4, :cond_6

    .line 313
    sget-object v15, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v2, "agypa_names"

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v2, v6, v9

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 315
    iget-object v2, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v2, v2, Lcom/app/orsozoxi/AgpyaActivity;->d:Ljava/util/Dictionary;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aget-object v15, v6, v9

    invoke-virtual {v2, v5, v15}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    iget-object v2, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v2, v2, Lcom/app/orsozoxi/AgpyaActivity;->agynames:[Ljava/lang/String;

    aget-object v5, v6, v9

    aput-object v5, v2, v9

    goto :goto_6

    .line 317
    :cond_6
    aget-object v2, v6, v9

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    :goto_6
    move/from16 v16, v4

    goto/16 :goto_9

    .line 319
    :cond_7
    aget-object v2, v6, v9

    const-string v5, "++++++++++"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    aget-object v2, v6, v9

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto/16 :goto_8

    .line 328
    :cond_8
    aget-object v2, v6, v9

    const-string v15, "+++"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v8, "+"

    if-nez v2, :cond_c

    aget-object v2, v6, v9

    move/from16 v16, v4

    const-string v4, "+++++"

    .line 329
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    aget-object v2, v6, v9

    const-string v4, "+++ "

    .line 330
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    aget-object v2, v6, v9

    .line 331
    invoke-virtual {v2, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_9

    aget-object v2, v6, v9

    .line 332
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    goto/16 :goto_7

    .line 339
    :cond_9
    aget-object v2, v6, v9

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 340
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "mzmor:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 341
    iget-object v2, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v2, v2, Lcom/app/orsozoxi/AgpyaActivity;->levels:Ljava/util/ArrayList;

    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v13, v7

    goto/16 :goto_9

    .line 344
    :cond_a
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 345
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v6, v9

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "@"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 346
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v5, v6, v9

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 347
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "title:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 348
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ayah:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_9

    .line 350
    :cond_b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v6, v9

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_9

    :cond_c
    move/from16 v16, v4

    .line 334
    :cond_d
    :goto_7
    iget-object v2, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v2, v2, Lcom/app/orsozoxi/AgpyaActivity;->levelsMap:Ljava/util/HashMap;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/util/ArrayList;

    iget-object v8, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v8, v8, Lcom/app/orsozoxi/AgpyaActivity;->levels:Ljava/util/ArrayList;

    invoke-direct {v5, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v14, v14, 0x1

    .line 338
    iget-object v2, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v2, v2, Lcom/app/orsozoxi/AgpyaActivity;->levels:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    goto :goto_9

    :cond_e
    :goto_8
    move/from16 v16, v4

    if-nez v12, :cond_f

    add-int/lit8 v12, v12, 0x1

    goto :goto_9

    .line 323
    :cond_f
    iget-object v2, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v2, v2, Lcom/app/orsozoxi/AgpyaActivity;->sp2:Ljava/util/ArrayList;

    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    move-object v11, v7

    const/4 v14, 0x0

    :goto_9
    add-int/lit8 v9, v9, 0x1

    move/from16 v4, v16

    const/4 v2, 0x0

    const/4 v5, 0x0

    const/4 v8, -0x1

    goto/16 :goto_5

    .line 354
    :cond_10
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    new-instance v2, Landroid/widget/ArrayAdapter;

    iget-object v4, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const v5, 0x7f0c0174

    iget-object v6, v4, Lcom/app/orsozoxi/AgpyaActivity;->agynames:[Ljava/lang/String;

    invoke-direct {v2, v4, v5, v6}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    iput-object v2, v0, Lcom/app/orsozoxi/AgpyaActivity;->adapter:Landroid/widget/ArrayAdapter;

    .line 356
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity;->adapter:Landroid/widget/ArrayAdapter;

    const v2, 0x7f0c0173

    invoke-virtual {v0, v2}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 357
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    iget-object v2, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v2, v2, Lcom/app/orsozoxi/AgpyaActivity;->adapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    const/4 v2, -0x1

    if-ne v3, v2, :cond_11

    .line 360
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lcom/app/orsozoxi/AgpyaActivity$5$1;

    invoke-direct {v2, v1}, Lcom/app/orsozoxi/AgpyaActivity$5$1;-><init>(Lcom/app/orsozoxi/AgpyaActivity$5;)V

    const-wide/16 v3, 0x64

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_a

    .line 371
    :cond_11
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0, v3}, Landroid/widget/Spinner;->setSelection(I)V

    .line 375
    :goto_a
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const/4 v2, 0x0

    iput v2, v0, Lcom/app/orsozoxi/AgpyaActivity;->chaptersnumbers:I

    .line 376
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    new-instance v2, Lcom/app/orsozoxi/AgpyaActivity$5$2;

    invoke-direct {v2, v1}, Lcom/app/orsozoxi/AgpyaActivity$5$2;-><init>(Lcom/app/orsozoxi/AgpyaActivity$5;)V

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 418
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    const v2, 0x7f09023a

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/AgpyaActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-static {v0, v2}, Lcom/app/orsozoxi/AgpyaActivity;->access$802(Lcom/app/orsozoxi/AgpyaActivity;Lcom/app/orsozoxi/Views/NonScrollListView;)Lcom/app/orsozoxi/Views/NonScrollListView;

    .line 419
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/AgpyaActivity;->access$800(Lcom/app/orsozoxi/AgpyaActivity;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setBackgroundColor(I)V

    .line 420
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/AgpyaActivity;->access$800(Lcom/app/orsozoxi/AgpyaActivity;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setCacheColorHint(I)V

    .line 421
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/AgpyaActivity;->access$800(Lcom/app/orsozoxi/AgpyaActivity;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lcom/app/orsozoxi/Views/NonScrollListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 427
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/AgpyaActivity;->access$800(Lcom/app/orsozoxi/AgpyaActivity;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setClickable(Z)V

    .line 428
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity;->spinner2:Landroid/widget/Spinner;

    new-instance v2, Lcom/app/orsozoxi/AgpyaActivity$5$3;

    invoke-direct {v2, v1}, Lcom/app/orsozoxi/AgpyaActivity$5$3;-><init>(Lcom/app/orsozoxi/AgpyaActivity$5;)V

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 446
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-virtual {v0}, Lcom/app/orsozoxi/AgpyaActivity;->getResources()Landroid/content/res/Resources;

    .line 447
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    new-instance v2, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;

    iget-object v3, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-static {v3}, Lcom/app/orsozoxi/AgpyaActivity;->access$400(Lcom/app/orsozoxi/AgpyaActivity;)Landroid/content/Context;

    move-result-object v3

    iget-object v4, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v4, v4, Lcom/app/orsozoxi/AgpyaActivity;->legendList:Ljava/util/List;

    const v5, 0x7f0c0165

    invoke-direct {v2, v3, v5, v4}, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v2, v0, Lcom/app/orsozoxi/AgpyaActivity;->agpyaAdapter:Lcom/app/orsozoxi/Adapters/SanaksarAdapter;

    .line 449
    iget-object v0, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/AgpyaActivity;->access$800(Lcom/app/orsozoxi/AgpyaActivity;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v0

    iget-object v2, v1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v2, v2, Lcom/app/orsozoxi/AgpyaActivity;->agpyaAdapter:Lcom/app/orsozoxi/Adapters/SanaksarAdapter;

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method
