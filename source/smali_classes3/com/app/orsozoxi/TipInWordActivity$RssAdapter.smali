.class Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;
.super Landroid/widget/ArrayAdapter;
.source "TipInWordActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/TipInWordActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RssAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/app/orsozoxi/Beans/RSSFeed;",
        ">;"
    }
.end annotation


# instance fields
.field list:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private rssFeedLst:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/app/orsozoxi/TipInWordActivity;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/TipInWordActivity;Landroid/content/Context;ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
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
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;)V"
        }
    .end annotation

    .line 174
    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;->this$0:Lcom/app/orsozoxi/TipInWordActivity;

    .line 175
    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 173
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;->list:Ljava/util/ArrayList;

    .line 176
    iput-object p4, p0, Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;->rssFeedLst:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public LoadImageFromWebOperations(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 166
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getContent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/InputStream;

    .line 167
    const-string/jumbo v0, "src name"

    invoke-static {p1, v0}, Landroid/graphics/drawable/Drawable;->createFromStream(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 8

    if-nez p2, :cond_0

    .line 182
    iget-object p2, p0, Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;->this$0:Lcom/app/orsozoxi/TipInWordActivity;

    const p3, 0x7f0c00c0

    const/4 v0, 0x0

    invoke-static {p2, p3, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 185
    :cond_0
    iget-object p3, p0, Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;->rssFeedLst:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/RSSFeed;

    .line 187
    new-instance p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;

    invoke-direct {p3}, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;-><init>()V

    const v0, 0x7f090144

    .line 188
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->description:Landroid/widget/TextView;

    const v0, 0x7f0903f6

    .line 189
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->title:Landroid/widget/TextView;

    const v0, 0x7f090139

    .line 190
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->pubDate:Landroid/widget/TextView;

    const v0, 0x7f0901f0

    .line 191
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->src:Landroid/widget/ImageView;

    .line 193
    new-instance v0, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 196
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v1, p0, Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;->this$0:Lcom/app/orsozoxi/TipInWordActivity;

    const-class v2, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 197
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const/16 v1, -0x100

    .line 198
    const-string v2, "#FF6600"

    const/4 v3, -0x1

    if-eqz v0, :cond_2

    .line 200
    invoke-virtual {v0}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v0

    if-nez v0, :cond_1

    .line 202
    iget-object v0, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->description:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 203
    iget-object v0, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->title:Landroid/widget/TextView;

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 205
    iget-object v0, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 209
    :cond_1
    iget-object v0, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->description:Landroid/widget/TextView;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 210
    iget-object v0, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 212
    iget-object v0, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->pubDate:Landroid/widget/TextView;

    const v1, -0xffff01

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 217
    :cond_2
    iget-object v0, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->description:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 218
    iget-object v0, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->title:Landroid/widget/TextView;

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 220
    iget-object v0, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 233
    :goto_0
    iget-object v0, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->title:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/RSSFeed;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 234
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/RSSFeed;->getPubDate()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x10

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 235
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/RSSFeed;->getFeedburnerOrigLink()Ljava/lang/String;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 237
    array-length v3, v0

    const/16 v4, 0xa

    const-string v5, ""

    if-le v3, v4, :cond_4

    move v3, v2

    move-object v6, v5

    :goto_1
    if-ge v3, v4, :cond_3

    .line 241
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v0, v3

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 243
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "...\u0627\u0644\u0645\u0632\u064a\u062f"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_4
    move-object v0, v5

    .line 246
    :goto_2
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 247
    iget-object v0, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->description:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_3

    .line 249
    :cond_5
    iget-object v1, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->description:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 250
    iget-object v1, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->description:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 266
    :goto_3
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordActivity$RssAdapter;->this$0:Lcom/app/orsozoxi/TipInWordActivity;

    invoke-static {v0}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v0

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/RSSFeed;->getGuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    invoke-virtual {p1}, Lcom/squareup/picasso/RequestCreator;->fit()Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    const v0, 0x7f080388

    invoke-virtual {p1, v0}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    iget-object p3, p3, Lcom/app/orsozoxi/TipInWordActivity$RssHolder;->src:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    return-object p2
.end method
