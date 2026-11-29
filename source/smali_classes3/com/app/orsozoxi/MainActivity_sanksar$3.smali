.class Lcom/app/orsozoxi/MainActivity_sanksar$3;
.super Ljava/lang/Object;
.source "MainActivity_sanksar.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_sanksar;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_sanksar;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_sanksar;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 137
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 143
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f110005

    invoke-static {v1, v2}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$202(Lcom/app/orsozoxi/MainActivity_sanksar;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;

    .line 144
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    const v1, 0x7f0900cb

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_sanksar;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    invoke-static {v0, v1}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$302(Lcom/app/orsozoxi/MainActivity_sanksar;Landroid/widget/Button;)Landroid/widget/Button;

    .line 145
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$300(Lcom/app/orsozoxi/MainActivity_sanksar;)Landroid/widget/Button;

    move-result-object v0

    const v1, 0x7f0800ad

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 146
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$300(Lcom/app/orsozoxi/MainActivity_sanksar;)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_sanksar$3$1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_sanksar$3$1;-><init>(Lcom/app/orsozoxi/MainActivity_sanksar$3;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 165
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$400(Lcom/app/orsozoxi/MainActivity_sanksar;)V

    .line 167
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->sayer:Ljava/util/ArrayList;

    .line 168
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->sayerTitle:Ljava/util/ArrayList;

    .line 169
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    const v1, 0x7f090422

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_sanksar;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    iput-object v1, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    .line 170
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    const v1, 0x7f120470

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_sanksar;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_sanksar;->setTitle(Ljava/lang/CharSequence;)V

    .line 171
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    new-instance v1, Lcom/ibm/icu/util/CopticCalendar;

    invoke-direct {v1}, Lcom/ibm/icu/util/CopticCalendar;-><init>()V

    iput-object v1, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    .line 172
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {v0, v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$502(Lcom/app/orsozoxi/MainActivity_sanksar;Landroid/content/Context;)Landroid/content/Context;

    .line 173
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    const/4 v1, 0x0

    iput v1, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->counterr:I

    .line 174
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v2, 0x80

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 175
    new-instance v0, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 180
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->legendList:Ljava/util/List;

    .line 181
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    const v2, 0x7f0901c2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/MainActivity_sanksar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->t:Landroid/widget/TextView;

    .line 183
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iput v1, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->chaptersnumbers:I

    .line 184
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    const v2, 0x7f09023a

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/MainActivity_sanksar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-static {v0, v2}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$602(Lcom/app/orsozoxi/MainActivity_sanksar;Lcom/app/orsozoxi/Views/NonScrollListView;)Lcom/app/orsozoxi/Views/NonScrollListView;

    .line 185
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$600(Lcom/app/orsozoxi/MainActivity_sanksar;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Views/NonScrollListView;->setBackgroundColor(I)V

    .line 186
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$600(Lcom/app/orsozoxi/MainActivity_sanksar;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 187
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$600(Lcom/app/orsozoxi/MainActivity_sanksar;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Views/NonScrollListView;->setClickable(Z)V

    .line 190
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    new-instance v2, Lcom/app/orsozoxi/MainActivity_sanksar$3$2;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivity_sanksar$3$2;-><init>(Lcom/app/orsozoxi/MainActivity_sanksar$3;)V

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 205
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    const v2, 0x7f090135

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/MainActivity_sanksar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 206
    new-instance v2, Lcom/app/orsozoxi/MainActivity_sanksar$3$3;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivity_sanksar$3$3;-><init>(Lcom/app/orsozoxi/MainActivity_sanksar$3;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 216
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    const v2, 0x7f090134

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/MainActivity_sanksar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 217
    new-instance v2, Lcom/app/orsozoxi/MainActivity_sanksar$3$4;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/MainActivity_sanksar$3$4;-><init>(Lcom/app/orsozoxi/MainActivity_sanksar$3;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 237
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$700(Lcom/app/orsozoxi/MainActivity_sanksar;)V

    .line 239
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v2, 0xb

    .line 240
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 243
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "now"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "orso"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/MainActivity_sanksar;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v3

    .line 246
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/16 v5, 0x11

    const/4 v6, 0x6

    if-lt v2, v5, :cond_0

    .line 248
    invoke-virtual {v3, v6}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/2addr v2, v4

    invoke-virtual {v3, v6, v2}, Ljava/util/Calendar;->set(II)V

    .line 249
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object v2, v2, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    iget-object v5, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object v5, v5, Lcom/app/orsozoxi/MainActivity_sanksar;->copticCalendar:Lcom/ibm/icu/util/CopticCalendar;

    invoke-virtual {v5, v6}, Lcom/ibm/icu/util/CopticCalendar;->get(I)I

    move-result v5

    add-int/2addr v5, v4

    invoke-virtual {v2, v6, v5}, Lcom/ibm/icu/util/CopticCalendar;->set(II)V

    .line 252
    :cond_0
    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    const/4 v7, 0x5

    const/4 v8, 0x2

    if-ne v2, v5, :cond_1

    .line 253
    invoke-virtual {v3, v7}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v0, v7}, Ljava/util/Calendar;->get(I)I

    move-result v5

    if-ne v2, v5, :cond_1

    .line 254
    invoke-virtual {v3, v8}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v0, v8}, Ljava/util/Calendar;->get(I)I

    move-result v5

    if-ne v2, v5, :cond_1

    .line 256
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {v2, v4}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$802(Lcom/app/orsozoxi/MainActivity_sanksar;Z)Z

    .line 257
    iget-object v2, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/MainActivity_sanksar;->copticToString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/app/orsozoxi/MainActivity_sanksar;->sanksarDayTitle:Ljava/lang/String;

    .line 259
    :cond_1
    invoke-virtual {v3, v6}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x27

    invoke-virtual {v3, v6, v1}, Ljava/util/Calendar;->set(II)V

    .line 260
    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v2

    if-ne v1, v2, :cond_2

    .line 261
    invoke-virtual {v3, v7}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v7}, Ljava/util/Calendar;->get(I)I

    move-result v2

    if-ne v1, v2, :cond_2

    .line 262
    invoke-virtual {v3, v8}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v8}, Ljava/util/Calendar;->get(I)I

    move-result v2

    if-ne v1, v2, :cond_2

    .line 264
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {v1, v4}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$902(Lcom/app/orsozoxi/MainActivity_sanksar;Z)Z

    .line 265
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v1, v4}, Lcom/app/orsozoxi/MainActivity_sanksar;->copticToString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/app/orsozoxi/MainActivity_sanksar;->sanksarDayTitle:Ljava/lang/String;

    .line 267
    :cond_2
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/MainActivity_sanksar;->getOrthodoxEaster(I)Ljava/util/Calendar;

    move-result-object v1

    .line 268
    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x31

    invoke-virtual {v1, v6, v2}, Ljava/util/Calendar;->set(II)V

    .line 269
    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    if-ne v2, v3, :cond_3

    .line 270
    invoke-virtual {v1, v7}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v0, v7}, Ljava/util/Calendar;->get(I)I

    move-result v3

    if-ne v2, v3, :cond_3

    .line 271
    invoke-virtual {v1, v8}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v8}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-ne v1, v0, :cond_3

    .line 273
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {v0, v4}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$1002(Lcom/app/orsozoxi/MainActivity_sanksar;Z)Z

    .line 274
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v0, v8}, Lcom/app/orsozoxi/MainActivity_sanksar;->copticToString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->sanksarDayTitle:Ljava/lang/String;

    .line 276
    :cond_3
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$800(Lcom/app/orsozoxi/MainActivity_sanksar;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$1000(Lcom/app/orsozoxi/MainActivity_sanksar;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$900(Lcom/app/orsozoxi/MainActivity_sanksar;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 278
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_sanksar;->copticToString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->sanksarDayTitle:Ljava/lang/String;

    .line 281
    :cond_4
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/app/orsozoxi/MainActivity_sanksar$3$5;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_sanksar$3$5;-><init>(Lcom/app/orsozoxi/MainActivity_sanksar$3;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
