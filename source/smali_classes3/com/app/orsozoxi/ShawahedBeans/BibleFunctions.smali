.class public Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions;
.super Ljava/lang/Object;
.source "BibleFunctions.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fillSpecialSafrs()Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;",
            ">;"
        }
    .end annotation

    .line 549
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 550
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/4 v2, 0x1

    .line 551
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 552
    const-string/jumbo v2, "\u062a\u0643"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 553
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 555
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/4 v2, 0x2

    .line 556
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 557
    const-string/jumbo v2, "\u062e\u0631"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 558
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 560
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/4 v2, 0x3

    .line 561
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 562
    const-string/jumbo v2, "\u0644\u0627"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 563
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 565
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/4 v2, 0x4

    .line 566
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 567
    const-string/jumbo v2, "\u0639\u062f"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 568
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 570
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/4 v2, 0x5

    .line 571
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 572
    const-string/jumbo v2, "\u062a\u062b"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 573
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 575
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/4 v2, 0x6

    .line 576
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 577
    const-string/jumbo v2, "\u064a\u0634"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 578
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 580
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/4 v2, 0x7

    .line 581
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 582
    const-string/jumbo v2, "\u0642\u0636"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 583
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 585
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x8

    .line 586
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 587
    const-string/jumbo v2, "\u0631\u0627"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 588
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 590
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x9

    .line 591
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 592
    const-string v2, "1\u0635\u0645"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 593
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 595
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0xa

    .line 596
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 597
    const-string v2, "2\u0635\u0645"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 598
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 600
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0xb

    .line 601
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 602
    const-string v2, "1\u0645\u0644"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 603
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 605
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0xc

    .line 606
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 607
    const-string v2, "2\u0645\u0644"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 608
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 610
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0xd

    .line 611
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 612
    const-string v2, "1\u0623\u064a"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 613
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 615
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0xe

    .line 616
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 617
    const-string v2, "2\u0623\u064a"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 618
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 620
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0xf

    .line 621
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 622
    const-string/jumbo v2, "\u0639\u0632"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 623
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 625
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x10

    .line 626
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 627
    const-string/jumbo v2, "\u0646\u062d"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 628
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 630
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x11

    .line 631
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 632
    const-string/jumbo v2, "\u0637\u0648"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 633
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 635
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x12

    .line 636
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 637
    const-string/jumbo v2, "\u064a\u0647\u0648"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 638
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 640
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x13

    .line 641
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 642
    const-string/jumbo v2, "\u0623\u0633"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 643
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 645
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x14

    .line 646
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 647
    const-string/jumbo v2, "\u0623\u064a"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 648
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 650
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x15

    .line 651
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 652
    const-string/jumbo v2, "\u0645\u0632"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 653
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 655
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x16

    .line 656
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 657
    const-string/jumbo v2, "\u0623\u0645"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 658
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 660
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x17

    .line 661
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 662
    const-string/jumbo v2, "\u062c\u0627"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 663
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 665
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x18

    .line 666
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 667
    const-string/jumbo v2, "\u0646\u0634"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 668
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 670
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x19

    .line 671
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 672
    const-string/jumbo v2, "\u062d\u0643"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 673
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 675
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x1a

    .line 676
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 677
    const-string/jumbo v2, "\u0633\u064a"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 678
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 680
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x1b

    .line 681
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 682
    const-string/jumbo v2, "\u0623\u0634"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 683
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 685
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x1c

    .line 686
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 687
    const-string/jumbo v2, "\u0623\u0631"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 688
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 690
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x1d

    .line 691
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 692
    const-string/jumbo v2, "\u0645\u0631\u0627"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 693
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 695
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x1e

    .line 696
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 697
    const-string/jumbo v2, "\u0628\u0627"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 698
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 700
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x1f

    .line 701
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 702
    const-string/jumbo v2, "\u062d\u0632"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 703
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 705
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x20

    .line 706
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 707
    const-string/jumbo v2, "\u062f\u0627"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 708
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 710
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x21

    .line 711
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 712
    const-string/jumbo v2, "\u0647\u0648"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 713
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 715
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x22

    .line 716
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 717
    const-string/jumbo v2, "\u064a\u0624"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 718
    const-string/jumbo v2, "\u064a\u0648\u0621"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial2(Ljava/lang/String;)V

    .line 719
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 721
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x23

    .line 722
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 723
    const-string/jumbo v2, "\u0639\u0627"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 724
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 726
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x24

    .line 727
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 728
    const-string/jumbo v2, "\u0639\u0648"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 729
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 731
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x25

    .line 732
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 733
    const-string/jumbo v2, "\u064a\u0648\u0646"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 734
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 736
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x26

    .line 737
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 738
    const-string/jumbo v2, "\u0645\u064a"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 739
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 741
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x27

    .line 742
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 743
    const-string/jumbo v2, "\u0646\u0627"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 744
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 746
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x28

    .line 747
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 748
    const-string/jumbo v2, "\u062d\u0628"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 749
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 751
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x29

    .line 752
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 753
    const-string/jumbo v2, "\u0635\u0641"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 754
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 756
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x2a

    .line 757
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 758
    const-string/jumbo v2, "\u062d\u062c"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 759
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 761
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x2b

    .line 762
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 763
    const-string/jumbo v2, "\u0632\u0643"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 764
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 766
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x2c

    .line 767
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 768
    const-string/jumbo v2, "\u0645\u0644"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 769
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 771
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x2d

    .line 772
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 773
    const-string v2, "1\u0645\u0643"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 774
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 776
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x2e

    .line 777
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 778
    const-string v2, "2\u0645\u0643"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 779
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 781
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x2f

    .line 782
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 783
    const-string/jumbo v2, "\u0645\u062a"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 784
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 786
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x30

    .line 787
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 788
    const-string/jumbo v2, "\u0645\u0631"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 789
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 791
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x31

    .line 792
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 793
    const-string/jumbo v2, "\u0644\u0648"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 794
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 796
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x32

    .line 797
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 798
    const-string/jumbo v2, "\u064a\u0648"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 799
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 801
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x33

    .line 802
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 803
    const-string/jumbo v2, "\u0623\u0639"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 804
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 806
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x34

    .line 807
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 808
    const-string/jumbo v2, "\u0631\u0648"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 809
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 811
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x35

    .line 812
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 813
    const-string v2, "1\u0643\u0648"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 814
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 816
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x36

    .line 817
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 818
    const-string v2, "2\u0643\u0648"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 819
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 821
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x37

    .line 822
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 823
    const-string/jumbo v2, "\u063a\u0644"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 824
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 826
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x38

    .line 827
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 828
    const-string/jumbo v2, "\u0623\u0641"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 829
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 831
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x39

    .line 832
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 833
    const-string/jumbo v2, "\u0641\u064a"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 834
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 836
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x3a

    .line 837
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 838
    const-string/jumbo v2, "\u0643\u0648"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 839
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 841
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x3b

    .line 842
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 843
    const-string v2, "1\u062a\u0633"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 844
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 846
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x3c

    .line 847
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 848
    const-string v2, "2\u062a\u0633"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 849
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 851
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x3d

    .line 852
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 853
    const-string v2, "1\u062a\u0649"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 854
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 856
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x3e

    .line 857
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 858
    const-string v2, "2\u062a\u064a"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 859
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 861
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x3f

    .line 862
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 863
    const-string/jumbo v2, "\u062a\u064a"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 864
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 866
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x40

    .line 867
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 868
    const-string/jumbo v2, "\u0641\u0644"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 869
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 871
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x41

    .line 872
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 873
    const-string/jumbo v2, "\u0639\u0628"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 874
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 876
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x42

    .line 877
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 878
    const-string/jumbo v2, "\u064a\u0639"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 879
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 881
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x43

    .line 882
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 883
    const-string v2, "1\u0628\u0637"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 884
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 886
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x44

    .line 887
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 888
    const-string v2, "2\u0628\u0637"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 889
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 891
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x45

    .line 892
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 893
    const-string v2, "1\u064a\u0648"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 894
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 896
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x46

    .line 897
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 898
    const-string v2, "2\u064a\u0648"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 899
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 901
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x47

    .line 902
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 903
    const-string v2, "3\u064a\u0648"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 904
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 906
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x48

    .line 907
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 908
    const-string/jumbo v2, "\u064a\u0647"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 909
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 911
    new-instance v1, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;

    invoke-direct {v1}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;-><init>()V

    const/16 v2, 0x49

    .line 912
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSafrId(I)V

    .line 913
    const-string/jumbo v2, "\u0631\u0624"

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->setSpecial(Ljava/lang/String;)V

    .line 914
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public static getAs7a7AyatAllSequenceDifferentOld(Landroid/app/Activity;II)Ljava/util/ArrayList;
    .locals 81
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "II)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move/from16 v0, p2

    const-string v1, "mybible/old/46-Makabyeen2/"

    const-string v2, "mybible/old/45-Makabyeen1/"

    const-string v3, "mybible/old/44-Malakhy/"

    const-string v4, "mybible/old/43-Zakaria/"

    const-string v5, "mybible/old/42-Heggi/"

    const-string v6, "mybible/old/41-Saphnia/"

    const-string v7, "mybible/old/40-Habakouk/"

    const-string v8, "mybible/old/39-Na7oum/"

    const-string v9, "mybible/old/38-Mikha/"

    const-string v10, "mybible/old/37-Younan/"

    const-string v11, "mybible/old/36-Obadiah/"

    const-string v12, "mybible/old/35-Amous/"

    const-string v13, "mybible/new/73-RoyaYou7ana/"

    const-string v14, "mybible/old/34-Uoyel/"

    const-string v15, "mybible/new/72-Yahouza/"

    move-object/from16 v16, v13

    const-string v13, "mybible/old/33-Hosa3/"

    move-object/from16 v17, v15

    const-string v15, "mybible/new/71-You7ana3/"

    move-object/from16 v18, v15

    const-string v15, "mybible/old/32-Daniel/"

    move-object/from16 v19, v1

    const-string v1, "mybible/new/70-You7ana2/"

    move-object/from16 v20, v1

    const-string v1, "mybible/old/31-Ezkial/"

    move-object/from16 v21, v2

    const-string v2, "mybible/new/69-You7ana1/"

    move-object/from16 v22, v2

    const-string v2, "mybible/old/30-Baroo5/"

    move-object/from16 v23, v3

    const-string v3, "mybible/new/68-Botros2/"

    move-object/from16 v24, v3

    const-string v3, "mybible/old/29-MarasyArmya/"

    move-object/from16 v25, v4

    const-string v4, "mybible/new/67-Botros1/"

    move-object/from16 v26, v4

    const-string v4, "mybible/old/28-Armya/"

    move-object/from16 v27, v5

    const-string v5, "mybible/new/66-Yaquob/"

    move-object/from16 v28, v5

    const-string v5, "mybible/old/27-Ash3ya/"

    move-object/from16 v29, v6

    const-string v6, "mybible/new/65-Abranyen/"

    move-object/from16 v30, v6

    const-string v6, "mybible/old/26-Yasho3EbnSira5/"

    move-object/from16 v31, v7

    const-string v7, "mybible/new/64-Philimon/"

    move-object/from16 v32, v7

    const-string v7, "mybible/old/25-7ekma/"

    move-object/from16 v33, v8

    const-string v8, "mybible/new/63-Titues/"

    move-object/from16 v34, v8

    const-string v8, "mybible/old/24-NashedElAnshad/"

    move-object/from16 v35, v9

    const-string v9, "mybible/new/62-Timosawes2/"

    move-object/from16 v36, v9

    const-string v9, "mybible/old/23-Gam3a/"

    move-object/from16 v37, v10

    const-string v10, "mybible/new/61-Timosawes1/"

    move-object/from16 v38, v10

    const-string v10, "mybible/old/22-Amsal/"

    move-object/from16 v39, v11

    const-string v11, "mybible/new/60-Tsaloneky2/"

    move-object/from16 v40, v11

    const-string v11, "mybible/old/21-Psalms/"

    move-object/from16 v41, v12

    const-string v12, "mybible/new/59-Tsaloneky1/"

    move-object/from16 v42, v12

    const-string v12, "mybible/old/20-Ayob/"

    move-object/from16 v43, v14

    const-string v14, "mybible/new/58-Kolosy/"

    move-object/from16 v44, v14

    const-string v14, "mybible/old/19-Aster/"

    move-object/from16 v45, v13

    const-string v13, "mybible/new/57-Philipy/"

    move-object/from16 v46, v13

    const-string v13, "mybible/old/18-Yahodet/"

    move-object/from16 v47, v15

    const-string v15, "mybible/new/56-Afasos/"

    move-object/from16 v48, v15

    const-string v15, "mybible/old/17-Tobya/"

    move-object/from16 v49, v1

    const-string v1, "mybible/new/55-Ghalatia/"

    move-object/from16 v50, v1

    const-string v1, "mybible/old/16-Na7amya/"

    move-object/from16 v51, v2

    const-string v2, "mybible/new/54-Koronsos2/"

    move-object/from16 v52, v2

    const-string v2, "mybible/old/15-Ezra/"

    move-object/from16 v53, v3

    const-string v3, "mybible/new/53-Koronsos1/"

    move-object/from16 v54, v3

    const-string v3, "mybible/old/14-AkhbarAyam2/"

    move-object/from16 v55, v4

    const-string v4, "mybible/new/52-Romia/"

    move-object/from16 v56, v4

    const-string v4, "mybible/old/13-AkhbarAyam1/"

    move-object/from16 v57, v5

    const-string v5, "mybible/new/51-A3mal/"

    move-object/from16 v58, v5

    const-string v5, "mybible/old/12-Mlokk2/"

    move-object/from16 v59, v6

    const-string v6, "mybible/new/50-Yo7ana/"

    move-object/from16 v60, v6

    const-string v6, "mybible/old/11-Mlokk1/"

    move-object/from16 v61, v7

    const-string v7, "mybible/new/49-Loka/"

    move-object/from16 v62, v7

    const-string v7, "mybible/old/10-Samuel2/"

    move-object/from16 v63, v8

    const-string v8, "mybible/new/48-Morkos/"

    move-object/from16 v64, v8

    const-string v8, "mybible/old/09-Samuel1/"

    move-object/from16 v65, v9

    const-string v9, "mybible/new/47-Matta/"

    move-object/from16 v66, v9

    const-string v9, "mybible/old/08-Ra3os/"

    move-object/from16 v67, v10

    const-string v10, "mybible/old/07-Kodah/"

    move-object/from16 v68, v11

    const-string v11, "mybible/old/06-Yasho3/"

    move-object/from16 v69, v12

    const-string v12, "mybible/old/05-Tasnya/"

    move-object/from16 v70, v14

    const-string v14, "mybible/old/04-Addad/"

    move-object/from16 v71, v13

    const-string v13, "mybible/old/03-Laween/"

    move-object/from16 v72, v15

    const-string v15, "mybible/old/02-Khrog/"

    move-object/from16 v73, v1

    const-string v1, "mybible/old/01-Takwen/"

    move-object/from16 v74, v2

    const-string v2, "boo="

    move-object/from16 v75, v2

    add-int/lit8 v2, p1, -0x1

    const/16 v76, 0x0

    move-object/from16 v77, v3

    const/16 v3, 0x2d

    if-le v2, v3, :cond_0

    move/from16 v78, v76

    goto :goto_0

    :cond_0
    const/16 v78, 0x1

    .line 84
    :goto_0
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    .line 88
    const-string v79, ""

    const/16 v80, 0x0

    move-object/from16 p0, v3

    const-string v3, ".txt"

    if-eqz v78, :cond_2f

    if-nez v2, :cond_2

    .line 93
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    :cond_1
    :goto_1
    move-object/from16 v1, p0

    move-object/from16 v0, v79

    goto/16 :goto_2

    :cond_2
    const/4 v1, 0x1

    if-ne v2, v1, :cond_3

    .line 97
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto :goto_1

    :cond_3
    const/4 v1, 0x2

    if-ne v2, v1, :cond_4

    .line 101
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto :goto_1

    :cond_4
    const/4 v1, 0x3

    if-ne v2, v1, :cond_5

    .line 105
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto :goto_1

    :cond_5
    const/4 v1, 0x4

    if-ne v2, v1, :cond_6

    .line 109
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto :goto_1

    :cond_6
    const/4 v1, 0x5

    if-ne v2, v1, :cond_7

    .line 113
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto :goto_1

    :cond_7
    const/4 v1, 0x6

    if-ne v2, v1, :cond_8

    .line 117
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto :goto_1

    :cond_8
    const/4 v1, 0x7

    if-ne v2, v1, :cond_9

    .line 121
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_9
    const/16 v1, 0x8

    if-ne v2, v1, :cond_a

    .line 125
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_a
    const/16 v1, 0x9

    if-ne v2, v1, :cond_b

    .line 129
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_b
    const/16 v1, 0xa

    if-ne v2, v1, :cond_c

    .line 133
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_c
    const/16 v1, 0xb

    if-ne v2, v1, :cond_d

    .line 137
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_d
    const/16 v1, 0xc

    if-ne v2, v1, :cond_e

    .line 141
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_e
    const/16 v1, 0xd

    if-ne v2, v1, :cond_f

    .line 145
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v77

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_f
    const/16 v1, 0xe

    if-ne v2, v1, :cond_10

    .line 149
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v74

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_10
    const/16 v1, 0xf

    if-ne v2, v1, :cond_11

    .line 153
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v73

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_11
    const/16 v1, 0x10

    if-ne v2, v1, :cond_12

    .line 157
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v72

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_12
    const/16 v1, 0x11

    if-ne v2, v1, :cond_13

    .line 161
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v71

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_13
    const/16 v1, 0x12

    if-ne v2, v1, :cond_14

    .line 165
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v70

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_14
    const/16 v1, 0x13

    if-ne v2, v1, :cond_15

    .line 169
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v69

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_15
    const/16 v1, 0x14

    if-ne v2, v1, :cond_16

    .line 173
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v68

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_16
    const/16 v1, 0x15

    if-ne v2, v1, :cond_17

    .line 177
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v67

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_17
    const/16 v1, 0x16

    if-ne v2, v1, :cond_18

    .line 181
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v65

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_18
    const/16 v1, 0x17

    if-ne v2, v1, :cond_19

    .line 185
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v63

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_19
    const/16 v1, 0x18

    if-ne v2, v1, :cond_1a

    .line 189
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v61

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_1a
    const/16 v1, 0x19

    if-ne v2, v1, :cond_1b

    .line 193
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v59

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_1b
    const/16 v1, 0x1a

    if-ne v2, v1, :cond_1c

    .line 197
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v57

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_1c
    const/16 v1, 0x1b

    if-ne v2, v1, :cond_1d

    .line 201
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v55

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_1d
    const/16 v1, 0x1c

    if-ne v2, v1, :cond_1e

    .line 205
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v53

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_1e
    const/16 v1, 0x1d

    if-ne v2, v1, :cond_1f

    .line 209
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v51

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_1f
    const/16 v1, 0x1e

    if-ne v2, v1, :cond_20

    .line 213
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v49

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_20
    const/16 v1, 0x1f

    if-ne v2, v1, :cond_21

    .line 217
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v47

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_21
    const/16 v1, 0x20

    if-ne v2, v1, :cond_22

    .line 221
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v45

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_22
    const/16 v1, 0x21

    if-ne v2, v1, :cond_23

    .line 225
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v43

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_23
    const/16 v1, 0x22

    if-ne v2, v1, :cond_24

    .line 229
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v41

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_24
    const/16 v1, 0x23

    if-ne v2, v1, :cond_25

    .line 233
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v39

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_25
    const/16 v1, 0x24

    if-ne v2, v1, :cond_26

    .line 237
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v37

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_26
    const/16 v1, 0x25

    if-ne v2, v1, :cond_27

    .line 241
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v35

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_27
    const/16 v1, 0x26

    if-ne v2, v1, :cond_28

    .line 245
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v33

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_28
    const/16 v1, 0x27

    if-ne v2, v1, :cond_29

    .line 249
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v31

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_29
    const/16 v1, 0x28

    if-ne v2, v1, :cond_2a

    .line 253
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v29

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_2a
    const/16 v1, 0x29

    if-ne v2, v1, :cond_2b

    .line 257
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v27

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_2b
    const/16 v1, 0x2a

    if-ne v2, v1, :cond_2c

    .line 261
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v25

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_2c
    const/16 v1, 0x2b

    if-ne v2, v1, :cond_2d

    .line 265
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v23

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_2d
    const/16 v1, 0x2c

    if-ne v2, v1, :cond_2e

    .line 269
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v21

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    :cond_2e
    const/16 v1, 0x2d

    if-ne v2, v1, :cond_1

    .line 273
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v19

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_1

    .line 275
    :goto_2
    invoke-virtual {v1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    :goto_3
    move-object v1, v0

    goto/16 :goto_6

    :cond_2f
    move-object/from16 v1, p0

    .line 279
    const-string v4, "bookind="

    new-instance v5, Ljava/lang/StringBuilder;

    move-object/from16 v6, v75

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v4, 0x2e

    if-ne v2, v4, :cond_31

    .line 283
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v66

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    :cond_30
    :goto_4
    move-object/from16 v0, v79

    goto/16 :goto_5

    :cond_31
    const/16 v4, 0x2f

    if-ne v2, v4, :cond_32

    .line 287
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v64

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto :goto_4

    :cond_32
    const/16 v4, 0x30

    if-ne v2, v4, :cond_33

    .line 291
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v62

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto :goto_4

    :cond_33
    const/16 v4, 0x31

    if-ne v2, v4, :cond_34

    .line 295
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v60

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto :goto_4

    :cond_34
    const/16 v4, 0x32

    if-ne v2, v4, :cond_35

    .line 299
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v58

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto :goto_4

    :cond_35
    const/16 v4, 0x33

    if-ne v2, v4, :cond_36

    .line 303
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v56

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto :goto_4

    :cond_36
    const/16 v4, 0x34

    if-ne v2, v4, :cond_37

    .line 307
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v54

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_37
    const/16 v4, 0x35

    if-ne v2, v4, :cond_38

    .line 311
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v52

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_38
    const/16 v4, 0x36

    if-ne v2, v4, :cond_39

    .line 315
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v50

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_39
    const/16 v4, 0x37

    if-ne v2, v4, :cond_3a

    .line 319
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v48

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_3a
    const/16 v4, 0x38

    if-ne v2, v4, :cond_3b

    .line 323
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v46

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_3b
    const/16 v4, 0x39

    if-ne v2, v4, :cond_3c

    .line 327
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v44

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_3c
    const/16 v4, 0x3a

    if-ne v2, v4, :cond_3d

    .line 331
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v42

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_3d
    const/16 v4, 0x3b

    if-ne v2, v4, :cond_3e

    .line 335
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v40

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_3e
    const/16 v4, 0x3c

    if-ne v2, v4, :cond_3f

    .line 339
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v38

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_3f
    const/16 v4, 0x3d

    if-ne v2, v4, :cond_40

    .line 343
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v36

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_40
    const/16 v4, 0x3e

    if-ne v2, v4, :cond_41

    .line 347
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v34

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_41
    const/16 v4, 0x3f

    if-ne v2, v4, :cond_42

    .line 351
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v32

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_42
    const/16 v4, 0x40

    if-ne v2, v4, :cond_43

    .line 355
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v30

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_43
    const/16 v4, 0x41

    if-ne v2, v4, :cond_44

    .line 359
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v28

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_44
    const/16 v4, 0x42

    if-ne v2, v4, :cond_45

    .line 363
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v26

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_45
    const/16 v4, 0x43

    if-ne v2, v4, :cond_46

    .line 367
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v24

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_46
    const/16 v4, 0x44

    if-ne v2, v4, :cond_47

    .line 371
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v22

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_47
    const/16 v4, 0x45

    if-ne v2, v4, :cond_48

    .line 375
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v20

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_48
    const/16 v4, 0x46

    if-ne v2, v4, :cond_49

    .line 379
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v18

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_49
    const/16 v4, 0x47

    if-ne v2, v4, :cond_4a

    .line 383
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v17

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    :cond_4a
    const/16 v4, 0x48

    if-ne v2, v4, :cond_30

    .line 387
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v16

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v79

    goto/16 :goto_4

    .line 389
    :goto_5
    invoke-virtual {v1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_3

    .line 392
    :goto_6
    :try_start_1
    invoke-static {v1}, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions;->loadTextFile(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 393
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 394
    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    move/from16 v3, v76

    .line 395
    :goto_7
    array-length v4, v0

    if-ge v3, v4, :cond_4b

    .line 396
    const-string v4, "orso"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ayah="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v0, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_4b
    if-eqz v1, :cond_4c

    .line 408
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :cond_4c
    return-object v2

    :catch_1
    move-exception v0

    goto :goto_8

    :catchall_0
    move-exception v0

    goto :goto_9

    :catch_2
    move-exception v0

    move-object/from16 v1, v80

    .line 404
    :goto_8
    :try_start_3
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v1, :cond_4d

    .line 408
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    :catch_3
    :cond_4d
    return-object v80

    :catchall_1
    move-exception v0

    move-object/from16 v80, v1

    :goto_9
    if-eqz v80, :cond_4e

    :try_start_5
    invoke-virtual/range {v80 .. v80}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    .line 412
    :catch_4
    :cond_4e
    throw v0
.end method

.method public static loadTextFile(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 539
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    .line 540
    new-array v1, v1, [B

    .line 542
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    .line 543
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 544
    :cond_0
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0
.end method

.method public static setAyahWithShawahedText(Landroid/app/Activity;Ljava/util/ArrayList;Landroid/view/View;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/ShawahedBeans/Shahed;",
            ">;",
            "Landroid/view/View;",
            "Ljava/lang/String;",
            "Landroid/widget/TextView;",
            ")V"
        }
    .end annotation

    .line 420
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " "

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 421
    const-string v0, ""

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 426
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "("

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {v0}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getFillShahed()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 429
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 431
    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 434
    new-instance v2, Landroid/text/SpannableString;

    invoke-direct {v2, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 436
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    .line 438
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    .line 441
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "span="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/text/SpannableString;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "orso"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 442
    new-instance v3, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;

    invoke-direct {v3, p0, v0, p4}, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;-><init>(Landroid/app/Activity;Lcom/app/orsozoxi/ShawahedBeans/Shahed;Landroid/widget/TextView;)V

    .line 526
    invoke-virtual {v0}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getFillShahed()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, p3

    add-int/lit8 v4, v4, 0x2

    .line 442
    invoke-virtual {v2, v3, p3, v4, v1}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 527
    invoke-virtual {v0}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getFillShahed()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr p3, v0

    add-int/lit8 p3, p3, 0x3

    goto :goto_1

    .line 535
    :cond_1
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
