.class public Lcom/app/orsozoxi/AppLeftSlider;
.super Landroid/app/Application;
.source "AppLeftSlider.java"


# static fields
.field private static activityApp:Landroid/app/Activity;

.field public static currentActivity:Landroid/app/Activity;

.field static expListView:Landroid/widget/ExpandableListView;

.field private static leftSliderMenu:Lcom/app/orsozoxi/Beans/LeftSliderMenu;

.field static listAdapter:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

.field static listDataChild:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field static listDataHeader:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

.field private static mTitle:Ljava/lang/CharSequence;

.field private static navDrawerItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static navMenuIcons:Landroid/content/res/TypedArray;

.field private static navMenuTitles:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/CharSequence;
    .locals 1

    .line 29
    sget-object v0, Lcom/app/orsozoxi/AppLeftSlider;->mTitle:Ljava/lang/CharSequence;

    return-object v0
.end method

.method static synthetic access$100()Landroid/app/Activity;
    .locals 1

    .line 29
    sget-object v0, Lcom/app/orsozoxi/AppLeftSlider;->activityApp:Landroid/app/Activity;

    return-object v0
.end method

.method public static getCurrentActivity()Landroid/app/Activity;
    .locals 1

    .line 63
    sget-object v0, Lcom/app/orsozoxi/AppLeftSlider;->currentActivity:Landroid/app/Activity;

    return-object v0
.end method

.method public static getLeftSliderMenu()Lcom/app/orsozoxi/Beans/LeftSliderMenu;
    .locals 1

    .line 32
    sget-object v0, Lcom/app/orsozoxi/AppLeftSlider;->leftSliderMenu:Lcom/app/orsozoxi/Beans/LeftSliderMenu;

    return-object v0
.end method

.method public static leftMenuSlider(Landroid/app/Activity;Landroid/os/Bundle;Landroid/view/View;Z)Lcom/app/orsozoxi/Views/MenuDateView;
    .locals 6

    .line 73
    sput-object p0, Lcom/app/orsozoxi/AppLeftSlider;->activityApp:Landroid/app/Activity;

    .line 74
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p3, 0x7f03001e

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/app/orsozoxi/AppLeftSlider;->navMenuTitles:[Ljava/lang/String;

    .line 78
    sget-object p1, Lcom/app/orsozoxi/AppLeftSlider;->activityApp:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p3, 0x7f03001d

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object p1

    sput-object p1, Lcom/app/orsozoxi/AppLeftSlider;->navMenuIcons:Landroid/content/res/TypedArray;

    .line 81
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const p3, 0x7f0c009f

    const/4 v0, 0x0

    .line 82
    invoke-virtual {p1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    .line 83
    sget-object v1, Lcom/app/orsozoxi/AppLeftSlider;->activityApp:Landroid/app/Activity;

    const v2, 0x7f090169

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/drawerlayout/widget/DrawerLayout;

    sput-object v1, Lcom/app/orsozoxi/AppLeftSlider;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v1, 0x7f090245

    .line 84
    invoke-virtual {p3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    sput-object v1, Lcom/app/orsozoxi/AppLeftSlider;->expListView:Landroid/widget/ExpandableListView;

    .line 88
    sget-object v1, Lcom/app/orsozoxi/AppLeftSlider;->navMenuIcons:Landroid/content/res/TypedArray;

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 90
    invoke-static {p0}, Lcom/app/orsozoxi/AppLeftSlider;->prepareListData(Landroid/app/Activity;)V

    .line 92
    new-instance p0, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v1, Lcom/app/orsozoxi/AppLeftSlider;->activityApp:Landroid/app/Activity;

    sget-object v2, Lcom/app/orsozoxi/AppLeftSlider;->listDataHeader:Ljava/util/List;

    sget-object v3, Lcom/app/orsozoxi/AppLeftSlider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {p0, v1, v1, v2, v3}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    sput-object p0, Lcom/app/orsozoxi/AppLeftSlider;->listAdapter:Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    .line 95
    sget-object v1, Lcom/app/orsozoxi/AppLeftSlider;->expListView:Landroid/widget/ExpandableListView;

    invoke-virtual {v1, p0}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    const p0, 0x7f0c00b0

    .line 115
    invoke-virtual {p1, p0, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;

    const p1, 0x7f0900d4

    .line 117
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 119
    new-instance v0, Lcom/app/orsozoxi/AppLeftSlider$1;

    sget-object v1, Lcom/app/orsozoxi/AppLeftSlider;->activityApp:Landroid/app/Activity;

    sget-object v2, Lcom/app/orsozoxi/AppLeftSlider;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v4, 0x7f120043

    const v5, 0x7f120043

    const v3, 0x7f08016a

    invoke-direct/range {v0 .. v5}, Lcom/app/orsozoxi/AppLeftSlider$1;-><init>(Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;III)V

    .line 134
    sget-object v0, Lcom/app/orsozoxi/AppLeftSlider;->expListView:Landroid/widget/ExpandableListView;

    new-instance v1, Lcom/app/orsozoxi/AppLeftSlider$2;

    invoke-direct {v1, p1}, Lcom/app/orsozoxi/AppLeftSlider$2;-><init>(Landroid/widget/Button;)V

    invoke-virtual {v0, v1}, Landroid/widget/ExpandableListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 144
    new-instance v0, Lcom/app/orsozoxi/Views/ClickListenerForScrolling;

    invoke-direct {v0, p0, p3}, Lcom/app/orsozoxi/Views/ClickListenerForScrolling;-><init>(Lcom/app/orsozoxi/Views/UKHorizontalScrollView;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v0, 0x2

    .line 147
    new-array v0, v0, [Landroid/view/View;

    const/4 v1, 0x0

    aput-object p3, v0, v1

    const/4 p3, 0x1

    aput-object p2, v0, p3

    .line 151
    new-instance p2, Lcom/app/orsozoxi/Views/SizeCallbackForMenu;

    invoke-direct {p2, p1}, Lcom/app/orsozoxi/Views/SizeCallbackForMenu;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, v0, p3, p2}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;->initViews([Landroid/view/View;ILcom/app/orsozoxi/Views/UKHorizontalScrollView$SizeCallback;)V

    .line 153
    new-instance p2, Lcom/app/orsozoxi/Views/MenuDateView;

    invoke-direct {p2, p0, p1}, Lcom/app/orsozoxi/Views/MenuDateView;-><init>(Lcom/app/orsozoxi/Views/UKHorizontalScrollView;Landroid/widget/Button;)V

    return-object p2
.end method

.method private static prepareListData(Landroid/app/Activity;)V
    .locals 8

    .line 157
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    sput-object p0, Lcom/app/orsozoxi/AppLeftSlider;->listDataHeader:Ljava/util/List;

    .line 158
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    sput-object p0, Lcom/app/orsozoxi/AppLeftSlider;->listDataChild:Ljava/util/HashMap;

    .line 161
    sget-object p0, Lcom/app/orsozoxi/AppLeftSlider;->listDataHeader:Ljava/util/List;

    const-string/jumbo v0, "\u0627\u0644\u0643\u062a\u0627\u0628 \u0627\u0644\u0645\u0642\u062f\u0633"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    sget-object p0, Lcom/app/orsozoxi/AppLeftSlider;->listDataHeader:Ljava/util/List;

    const-string/jumbo v0, "\u0627\u0644\u0645\u0646\u062c\u0644\u064a\u0629"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 163
    sget-object p0, Lcom/app/orsozoxi/AppLeftSlider;->listDataHeader:Ljava/util/List;

    const-string/jumbo v0, "\u0643\u0646\u0648\u0632 \u0643\u0646\u064a\u0633\u062a\u0646\u0627"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    sget-object p0, Lcom/app/orsozoxi/AppLeftSlider;->listDataHeader:Ljava/util/List;

    const-string/jumbo v0, "\u0627\u0644\u0645\u064a\u062f\u064a\u0627"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 165
    sget-object p0, Lcom/app/orsozoxi/AppLeftSlider;->listDataHeader:Ljava/util/List;

    const-string/jumbo v0, "\u062a\u0627\u0628\u0639\u0646\u0627"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 166
    sget-object p0, Lcom/app/orsozoxi/AppLeftSlider;->listDataHeader:Ljava/util/List;

    const-string/jumbo v0, "\u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 171
    const-string/jumbo v0, "\u0627\u0644\u0639\u0647\u062f \u0627\u0644\u0642\u062f\u064a\u0645"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 172
    const-string/jumbo v0, "\u0627\u0644\u0639\u0647\u062f \u0627\u0644\u062c\u062f\u064a\u062f"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 173
    const-string/jumbo v0, "\u0627\u0644\u0643\u062a\u0627\u0628 \u0627\u0644\u0645\u0642\u062f\u0633 \u0627\u0644\u064a\u0648\u0645\u0649"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 175
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 176
    const-string/jumbo v1, "\u0627\u0644\u062e\u0648\u0644\u0627\u062c\u0649 \u0627\u0644\u0645\u0642\u062f\u0633"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    const-string/jumbo v1, "\u0627\u0644\u0623\u062c\u0628\u064a\u0629"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 178
    const-string/jumbo v1, "\u0627\u0644\u0642\u0637\u0645\u0627\u0631\u0633"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 179
    const-string/jumbo v1, "\u0627\u0644\u0633\u0646\u0643\u0633\u0627\u0631"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 180
    const-string/jumbo v1, "\u0627\u0644\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629 \u0627\u0644\u0643\u064a\u0647\u0643\u064a\u0629"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 181
    const-string/jumbo v1, "\u0623\u0633\u0628\u0648\u0639 \u0627\u0644\u0622\u0644\u0627\u0645"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 182
    const-string/jumbo v1, "\u0635\u0644\u0648\u0627\u062a \u0627\u0644\u0642\u0646\u062f\u064a\u0644"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    const-string/jumbo v1, "\u0635\u0644\u0648\u0627\u062a \u0627\u0644\u0644\u0642\u0627\u0646"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    const-string/jumbo v1, "\u0635\u0644\u0648\u0627\u062a \u0627\u0644\u0633\u062c\u062f\u0629"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 185
    const-string/jumbo v1, "\u0635\u0644\u0648\u0627\u062a \u0627\u0644\u0642\u0633\u0645"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 186
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 187
    const-string/jumbo v2, "\u0623\u0642\u0648\u0627\u0644 \u0627\u0644\u0623\u0628\u0627\u0621"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 188
    const-string/jumbo v2, "\u0637\u0642\u0633 \u0627\u0644\u0643\u0646\u064a\u0633\u0629"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 189
    const-string/jumbo v2, "\u0627\u0644\u0622\u064a\u0629 \u0627\u0644\u0635\u062d\u064a\u062d\u0629"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 191
    const-string/jumbo v2, "\u0645\u062f\u0627\u064a\u062d \u0627\u0644\u0642\u062f\u064a\u0633\u064a\u0646"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 193
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 194
    const-string/jumbo v3, "\u0631\u0627\u062f\u064a\u0648 \u0623\u0631\u062b\u0648\u0630\u0643\u0633\u0649"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    const-string/jumbo v3, "\u0642\u0646\u0627\u0629 \u0627\u0644\u064a\u0648\u062a\u064a\u0648\u0628"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 197
    const-string/jumbo v3, "\u0627\u0644\u0623\u0644\u0639\u0627\u0628"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 199
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 200
    const-string/jumbo v4, "\u0627\u0644\u0641\u064a\u0633\u0628\u0648\u0643"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 201
    const-string/jumbo v4, "\u0627\u0644\u062a\u0648\u064a\u062a\u0631"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 202
    const-string/jumbo v4, "\u0627\u0644\u0645\u0648\u0642\u0639"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 203
    const-string/jumbo v4, "\u0631\u0627\u0633\u0644\u0646\u0627"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 205
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 206
    const-string/jumbo v5, "\u0636\u0628\u0637 \u0627\u0644\u062e\u0637"

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 207
    const-string/jumbo v5, "\u0636\u0628\u0637 \u0645\u0646\u0628\u0629 \u0627\u0644\u0642\u062f\u0627\u0633"

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 208
    const-string/jumbo v5, "\u0636\u0628\u0637 \u0645\u0646\u0628\u0629 \u0627\u0644\u0625\u0639\u062a\u0631\u0627\u0641"

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 209
    const-string/jumbo v5, "\u0636\u0628\u0637 \u0645\u0646\u0628\u0629 \u0627\u0644\u0623\u062c\u0628\u064a\u0629"

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    const-string/jumbo v5, "\u0625\u0633\u062a\u0642\u0628\u0627\u0644 \u0627\u0644\u0623\u062e\u0628\u0627\u0631"

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 211
    const-string/jumbo v5, "\u062a\u0641\u0639\u064a\u0644 \u0627\u0644\u062e\u0644\u0641\u064a\u0629"

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 212
    const-string/jumbo v5, "\u0623\u062c\u0646\u062f\u0629 \u0627\u0644\u0623\u0639\u064a\u0627\u062f"

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 213
    const-string/jumbo v5, "\u0646\u0634\u0631 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    sget-object v5, Lcom/app/orsozoxi/AppLeftSlider;->listDataChild:Ljava/util/HashMap;

    sget-object v6, Lcom/app/orsozoxi/AppLeftSlider;->listDataHeader:Ljava/util/List;

    const/4 v7, 0x0

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    sget-object p0, Lcom/app/orsozoxi/AppLeftSlider;->listDataChild:Ljava/util/HashMap;

    sget-object v5, Lcom/app/orsozoxi/AppLeftSlider;->listDataHeader:Ljava/util/List;

    const/4 v6, 0x1

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p0, v5, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    sget-object p0, Lcom/app/orsozoxi/AppLeftSlider;->listDataChild:Ljava/util/HashMap;

    sget-object v0, Lcom/app/orsozoxi/AppLeftSlider;->listDataHeader:Ljava/util/List;

    const/4 v5, 0x2

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    sget-object p0, Lcom/app/orsozoxi/AppLeftSlider;->listDataChild:Ljava/util/HashMap;

    sget-object v0, Lcom/app/orsozoxi/AppLeftSlider;->listDataHeader:Ljava/util/List;

    const/4 v1, 0x3

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    sget-object p0, Lcom/app/orsozoxi/AppLeftSlider;->listDataChild:Ljava/util/HashMap;

    sget-object v0, Lcom/app/orsozoxi/AppLeftSlider;->listDataHeader:Ljava/util/List;

    const/4 v1, 0x4

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    sget-object p0, Lcom/app/orsozoxi/AppLeftSlider;->listDataChild:Ljava/util/HashMap;

    sget-object v0, Lcom/app/orsozoxi/AppLeftSlider;->listDataHeader:Ljava/util/List;

    const/4 v1, 0x5

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static setCurrentActivity(Landroid/app/Activity;)V
    .locals 0

    .line 67
    sput-object p0, Lcom/app/orsozoxi/AppLeftSlider;->currentActivity:Landroid/app/Activity;

    return-void
.end method

.method public static setLeftSliderMenu(Lcom/app/orsozoxi/Beans/LeftSliderMenu;)V
    .locals 0

    .line 36
    sput-object p0, Lcom/app/orsozoxi/AppLeftSlider;->leftSliderMenu:Lcom/app/orsozoxi/Beans/LeftSliderMenu;

    return-void
.end method
