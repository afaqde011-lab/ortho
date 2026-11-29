.class Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;
.super Landroid/widget/ArrayAdapter;
.source "MainActivitysite_aya3t.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/MainActivitysite_aya3t;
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

.field final synthetic this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/MainActivitysite_aya3t;Landroid/content/Context;ILjava/util/List;)V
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

    .line 180
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;->this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

    .line 181
    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 178
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;->list:Ljava/util/ArrayList;

    .line 182
    iput-object p4, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;->rssFeedLst:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public LoadImageFromWebOperations(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 170
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getContent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/InputStream;

    .line 171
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
    .locals 7

    if-nez p2, :cond_0

    .line 189
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;->this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

    const p3, 0x7f0c00bf

    const/4 v0, 0x0

    invoke-static {p2, p3, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 192
    :cond_0
    iget-object p3, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;->rssFeedLst:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/RSSFeed;

    .line 194
    new-instance p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;

    invoke-direct {p3}, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;-><init>()V

    const v0, 0x7f090144

    .line 195
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->description:Landroid/widget/TextView;

    const v0, 0x7f0903f6

    .line 196
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->title:Landroid/widget/TextView;

    const v0, 0x7f090139

    .line 197
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->pubDate:Landroid/widget/TextView;

    const v0, 0x7f090510

    .line 198
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->link:Landroid/widget/TextView;

    .line 199
    new-instance v0, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 201
    iget-object v0, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->title:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/RSSFeed;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 202
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/RSSFeed;->getPubDate()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x10

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 203
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/RSSFeed;->getFeedburnerOrigLink()Ljava/lang/String;

    move-result-object v1

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 205
    array-length v4, v1

    const/16 v5, 0xa

    const-string v6, ""

    if-le v4, v5, :cond_2

    :goto_0
    if-ge v2, v5, :cond_1

    .line 207
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v1, v2

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 209
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "...\u0627\u0644\u0645\u0632\u064a\u062f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 212
    :cond_2
    new-instance v1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v2, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssAdapter;->this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

    const-class v3, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v1, v2, v3}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 213
    invoke-virtual {v1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    .line 214
    const-string v2, "#FF6600"

    const/4 v3, -0x1

    const/16 v4, -0x100

    if-eqz v1, :cond_4

    .line 215
    invoke-virtual {v1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v1

    if-nez v1, :cond_3

    .line 216
    iget-object v1, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->description:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 217
    iget-object v1, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->title:Landroid/widget/TextView;

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 218
    iget-object v1, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->link:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 219
    iget-object v1, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 221
    :cond_3
    iget-object v1, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->description:Landroid/widget/TextView;

    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 222
    iget-object v1, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 223
    iget-object v1, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->link:Landroid/widget/TextView;

    const v2, -0xffff01

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 224
    iget-object v1, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 227
    :cond_4
    iget-object v1, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->description:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 228
    iget-object v1, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->title:Landroid/widget/TextView;

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 229
    iget-object v1, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->link:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 230
    iget-object v1, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 233
    :goto_1
    iget-object v1, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->description:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 234
    iget-object v1, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 235
    iget-object p3, p3, Lcom/app/orsozoxi/MainActivitysite_aya3t$RssHolder;->link:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/RSSFeed;->getLink()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method
