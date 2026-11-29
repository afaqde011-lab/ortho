.class public Lcom/app/orsozoxi/KholagyShamasMenuActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "KholagyShamasMenuActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/KholagyShamasMenuActivity$SelectArralAdapter;
    }
.end annotation


# instance fields
.field private listAdapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Lcom/app/orsozoxi/Beans/KholagyShamas;",
            ">;"
        }
    .end annotation
.end field

.field mKholagyShamasList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/KholagyShamas;",
            ">;"
        }
    .end annotation
.end field

.field private mainListView:Landroid/widget/ListView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 39
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0038

    .line 40
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->setContentView(I)V

    .line 41
    invoke-virtual {p0}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f09024c

    .line 42
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mainListView:Landroid/widget/ListView;

    .line 44
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    const v0, 0x7f09047d

    .line 45
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 46
    invoke-virtual {p1, p0}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 48
    iget-object p1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mainListView:Landroid/widget/ListView;

    new-instance v0, Lcom/app/orsozoxi/KholagyShamasMenuActivity$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/KholagyShamasMenuActivity$1;-><init>(Lcom/app/orsozoxi/KholagyShamasMenuActivity;)V

    .line 49
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 61
    invoke-virtual {p0}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->setList()V

    .line 62
    new-instance p1, Lcom/app/orsozoxi/KholagyShamasMenuActivity$SelectArralAdapter;

    iget-object v0, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/KholagyShamasMenuActivity$SelectArralAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    iput-object p1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->listAdapter:Landroid/widget/ArrayAdapter;

    .line 63
    iget-object v0, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mainListView:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public setList()V
    .locals 2

    .line 68
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f120161

    .line 69
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 70
    const-string v1, "mon_sanawy.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 71
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 73
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f120156

    .line 74
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 75
    const-string v1, "mon_nayrouz.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 76
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f12015f

    .line 79
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 80
    const-string v1, "mon_salib.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 81
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 83
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f12014d

    .line 84
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 85
    const-string v1, "mon_Kiak.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 86
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 88
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f12013a

    .line 89
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 90
    const-string v1, "mon_baramon_milad.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 91
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f120152

    .line 94
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 95
    const-string v1, "mon_basic_milad.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 96
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 98
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f12012c

    .line 99
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 100
    const-string v1, "mon_5etan.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 101
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f120137

    .line 104
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 105
    const-string v1, "mon_baramon_ghetas.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 106
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f120142

    .line 109
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 110
    const-string v1, "mon_ghetas.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 111
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f120159

    .line 114
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 115
    const-string v1, "mon_kana_elgalil.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 116
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f120146

    .line 119
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 120
    const-string v1, "mon_basic_Hakal.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 121
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 123
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f120177

    .line 124
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 125
    const-string v1, "mon_Younah.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 126
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 128
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f120164

    .line 129
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 130
    const-string v1, "mon_Kabir.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 131
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 133
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f12015d

    .line 134
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 135
    const-string v1, "mon_laazer.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 136
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 138
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f120135

    .line 139
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 140
    const-string v1, "mon_shaaneen.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 141
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 143
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f12014c

    .line 144
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 145
    const-string v1, "mon_el_aahd.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 146
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 148
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f12015c

    .line 149
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 150
    const-string v1, "mon_sabt_el_farah.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 151
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 153
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f12014f

    .line 154
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 155
    const-string v1, "mon_kyama.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 156
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 158
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f120149

    .line 159
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 160
    const-string v1, "mon_Masr.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 161
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 163
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f120167

    .line 164
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 165
    const-string v1, "mon_rosol.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 166
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 168
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f12015a

    .line 169
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 170
    const-string v1, "mon_3id_rosol.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 171
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 173
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f12013c

    .line 174
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 175
    const-string v1, "mon_bashara.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 176
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 178
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f120150

    .line 179
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 180
    const-string v1, "mon_Mary.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 181
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 183
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f120128

    .line 184
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 185
    const-string v1, "mon_29.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 186
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 188
    new-instance v0, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-direct {v0}, Lcom/app/orsozoxi/Beans/KholagyShamas;-><init>()V

    const v1, 0x7f120169

    .line 189
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setDisplayName(Ljava/lang/String;)V

    .line 190
    const-string v1, "mon_tagali.xls"

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Beans/KholagyShamas;->setFileName(Ljava/lang/String;)V

    .line 191
    iget-object v1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
