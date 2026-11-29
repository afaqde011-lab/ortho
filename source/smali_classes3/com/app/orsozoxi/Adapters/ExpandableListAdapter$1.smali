.class Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;
.super Ljava/lang/Object;
.source "ExpandableListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->getChildView(IIZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

.field final synthetic val$alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

.field final synthetic val$childPosition:I

.field final synthetic val$groupPosition:I


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;IILcom/app/orsozoxi/Others/AlertDialogManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 110
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    iput p2, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$groupPosition:I

    iput p3, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$childPosition:I

    iput-object p4, p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 16

    move-object/from16 v0, p0

    .line 115
    iget v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$groupPosition:I

    const/4 v4, 0x7

    const/16 v5, 0xa

    const-string/jumbo v8, "\u064a\u062c\u0628 \u0627\u0644\u0625\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a \u0644\u0645\u0634\u0627\u0647\u062f\u0629 \u0647\u0630\u0627 \u0627\u0644\u0645\u062d\u062a\u0648\u0649"

    const-string v9, "No Internet Connection"

    const/4 v10, 0x4

    const-string v11, "new"

    const/4 v12, 0x0

    .line 294
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    const/4 v14, 0x3

    .line 115
    const-string v15, "preact"

    const/4 v2, 0x2

    const-string/jumbo v6, "url"

    const/4 v7, 0x1

    const-string/jumbo v3, "type"

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_0

    .line 342
    :pswitch_0
    iget v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$childPosition:I

    if-nez v1, :cond_0

    .line 344
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-virtual {v1, v12}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->getUrl(I)V

    return-void

    :cond_0
    if-ne v1, v7, :cond_1

    .line 349
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->getUrl(I)V

    return-void

    :cond_1
    if-ne v1, v2, :cond_2

    .line 353
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-virtual {v1, v5}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->getUrl(I)V

    return-void

    :cond_2
    if-ne v1, v14, :cond_3

    .line 357
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-virtual {v1, v4}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->getUrl(I)V

    return-void

    :cond_3
    if-ne v1, v10, :cond_4

    .line 361
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    const/16 v2, 0x9

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->getUrl(I)V

    return-void

    :cond_4
    const/4 v2, 0x5

    if-ne v1, v2, :cond_5

    .line 365
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->getUrl(I)V

    return-void

    :cond_5
    const/4 v2, 0x6

    if-ne v1, v2, :cond_23

    .line 369
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->getUrl(I)V

    return-void

    .line 336
    :pswitch_1
    iget v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$childPosition:I

    if-nez v1, :cond_23

    .line 337
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lit/orsozoxi/android/orsonotes/NotesMainActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 338
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 298
    :pswitch_2
    iget v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$childPosition:I

    if-nez v1, :cond_6

    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->checkinternet()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 300
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v4, Lcom/app/orsozoxi/zweilawebsite;

    invoke-direct {v1, v2, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 301
    const-string v2, "https://www.facebook.com/orsozoxi"

    invoke-virtual {v1, v6, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 302
    const-string/jumbo v2, "\u0641\u064a\u0633\u0628\u0648\u0643"

    invoke-virtual {v1, v15, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 303
    invoke-virtual {v1, v3, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 304
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 306
    :cond_6
    iget v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$childPosition:I

    if-ne v1, v7, :cond_7

    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->checkinternet()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 308
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v4, Lcom/app/orsozoxi/zweilawebsite;

    invoke-direct {v1, v2, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 309
    const-string v2, "https://mobile.twitter.com/orsozoxi"

    invoke-virtual {v1, v6, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 310
    const-string/jumbo v2, "\u062a\u0648\u064a\u062a\u0631"

    invoke-virtual {v1, v15, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 311
    invoke-virtual {v1, v3, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 312
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 314
    :cond_7
    iget v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$childPosition:I

    if-ne v1, v2, :cond_8

    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->checkinternet()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 316
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v4, Lcom/app/orsozoxi/zweilawebsite;

    invoke-direct {v1, v2, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 317
    const-string v2, "https://orsozoxi.net/"

    invoke-virtual {v1, v6, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 318
    const-string/jumbo v2, "\u0645\u0648\u0642\u0639\u0646\u0627"

    invoke-virtual {v1, v15, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 319
    invoke-virtual {v1, v3, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 320
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 322
    :cond_8
    iget v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$childPosition:I

    if-ne v1, v14, :cond_9

    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->checkinternet()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 324
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/SendEmailActivityOptions;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 325
    const-string v2, "email"

    const-string v3, "orsozoxi.app@orsozoxi.net"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 326
    const-string/jumbo v2, "\u0631\u0627\u0633\u0644\u0646\u0627"

    invoke-virtual {v1, v15, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 327
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 331
    :cond_9
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v1, v2, v9, v8, v13}, Lcom/app/orsozoxi/Others/AlertDialogManager;->showAlertDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void

    .line 260
    :pswitch_3
    iget v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$childPosition:I

    if-nez v1, :cond_a

    .line 262
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/MainActivityCards;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 263
    const-string v2, "https://www.orsozoxi.net/archives/category/cards/feed"

    invoke-virtual {v1, v6, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 264
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_a
    if-ne v1, v7, :cond_b

    .line 266
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->checkinternet()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 268
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/NewRadioActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 269
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 271
    :cond_b
    iget v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$childPosition:I

    if-ne v1, v2, :cond_d

    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->checkinternet()Z

    move-result v1

    if-eqz v1, :cond_d

    .line 273
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->isPlay_Store()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 274
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 275
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 279
    :cond_c
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v4, Lcom/app/orsozoxi/zweilawebsite;

    invoke-direct {v1, v2, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 280
    const-string v2, "https://www.youtube.com/channel/UCU6j31zEB-Bo-1vDWlQOF2g"

    invoke-virtual {v1, v6, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 281
    const-string/jumbo v2, "\u0642\u0646\u0627\u0629 \u0627\u0644\u064a\u0648\u062a\u064a\u0648\u0628"

    invoke-virtual {v1, v15, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 282
    invoke-virtual {v1, v3, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 283
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 286
    :cond_d
    iget v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$childPosition:I

    if-ne v1, v14, :cond_e

    .line 288
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/Games;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 289
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 293
    :cond_e
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v1, v2, v9, v8, v13}, Lcom/app/orsozoxi/Others/AlertDialogManager;->showAlertDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void

    .line 204
    :pswitch_4
    iget v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$childPosition:I

    if-nez v1, :cond_10

    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->checkinternet()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 206
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 207
    invoke-static {}, Lcom/app/orsozoxi/Orsozoxi;->isPlay_Store()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 208
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 209
    const-string v2, "isHistory"

    invoke-virtual {v1, v2, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 210
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 214
    :cond_f
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v4, Lcom/app/orsozoxi/zweilawebsite;

    invoke-direct {v1, v2, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 215
    const-string v2, "https://www.youtube.com/channel/UCAga3fiKOaUy0xVAl2f856Q"

    invoke-virtual {v1, v6, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 216
    const-string/jumbo v2, "\u0628\u0631\u0646\u0627\u0645\u062c H120"

    invoke-virtual {v1, v15, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 217
    invoke-virtual {v1, v3, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 218
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 221
    :cond_10
    iget v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$childPosition:I

    if-ne v1, v7, :cond_11

    .line 223
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 224
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v4, Lcom/app/orsozoxi/AgpyaActivity;

    invoke-direct {v1, v2, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 225
    const-string/jumbo v2, "taks"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 226
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_11
    if-ne v1, v2, :cond_12

    .line 230
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 231
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/AkwalActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 232
    const-string v2, "https://www.orsozoxi.net/archives/category/konuz/akwaal/feed"

    invoke-virtual {v1, v6, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 233
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_12
    if-ne v1, v14, :cond_13

    .line 237
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 238
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/TipInWordActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 239
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_13
    if-ne v1, v10, :cond_14

    .line 243
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 244
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/MainActivitysite_aya3t;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 245
    const-string v2, "https://orsozoxi.net/archives/category/trueaya/feed"

    invoke-virtual {v1, v6, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 246
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_14
    const/4 v2, 0x5

    if-ne v1, v2, :cond_15

    .line 249
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 250
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/MainActivity_mdaya7;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 251
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 253
    :cond_15
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->checkinternet()Z

    move-result v1

    if-nez v1, :cond_23

    .line 255
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$alert:Lcom/app/orsozoxi/Others/AlertDialogManager;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v1, v2, v9, v8, v13}, Lcom/app/orsozoxi/Others/AlertDialogManager;->showAlertDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void

    .line 143
    :pswitch_5
    iget v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$childPosition:I

    if-nez v1, :cond_16

    .line 144
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 145
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 146
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_16
    if-ne v1, v7, :cond_17

    .line 149
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 150
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v4, Lcom/app/orsozoxi/AgpyaActivity;

    invoke-direct {v1, v2, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 151
    const-string v2, "agypa"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 152
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_17
    if-ne v1, v2, :cond_18

    .line 154
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 155
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/Katamaras;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 156
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_18
    if-ne v1, v14, :cond_19

    .line 159
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 160
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 161
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_19
    if-ne v1, v10, :cond_1a

    .line 164
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 165
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy_menu;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 166
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_1a
    const/4 v2, 0x5

    if-ne v1, v2, :cond_1b

    .line 169
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 170
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/MainActivity_PsalList;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 171
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_1b
    const/4 v2, 0x6

    if-ne v1, v2, :cond_1c

    .line 174
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 175
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/MainActivity_dallal;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 176
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_1c
    if-ne v1, v4, :cond_1d

    .line 179
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 180
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v4, Lcom/app/orsozoxi/AgpyaActivity;

    invoke-direct {v1, v2, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 181
    const-string v2, "kandil"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 182
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_1d
    const/16 v2, 0x8

    if-ne v1, v2, :cond_1e

    .line 185
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 186
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v4, Lcom/app/orsozoxi/AgpyaActivity;

    invoke-direct {v1, v2, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 187
    const-string v2, "lakan"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 188
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_1e
    const/16 v2, 0x9

    if-ne v1, v2, :cond_1f

    .line 191
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 192
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/Sagda_menu;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 194
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_1f
    if-ne v1, v5, :cond_23

    .line 197
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 198
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v4, Lcom/app/orsozoxi/AgpyaActivity;

    invoke-direct {v1, v2, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 199
    const-string v2, "kism"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 200
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 118
    :pswitch_6
    iget v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->val$childPosition:I

    const-string v3, "isOld"

    if-nez v1, :cond_20

    .line 119
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 120
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v4, Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-direct {v1, v2, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 121
    invoke-virtual {v1, v3, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 122
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_20
    if-ne v1, v7, :cond_21

    .line 125
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 126
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v4, Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-direct {v1, v2, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 127
    invoke-virtual {v1, v3, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 128
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_21
    if-ne v1, v2, :cond_22

    .line 131
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 132
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/Daily_bible;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 133
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_22
    if-ne v1, v14, :cond_23

    .line 136
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$000(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)V

    .line 137
    new-instance v1, Landroid/content/Intent;

    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/app/orsozoxi/Daily_bible_twoyears;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 138
    iget-object v2, v0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    invoke-static {v2}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;->access$100(Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :cond_23
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
