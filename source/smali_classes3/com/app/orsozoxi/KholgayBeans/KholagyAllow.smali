.class public Lcom/app/orsozoxi/KholgayBeans/KholagyAllow;
.super Ljava/lang/Object;
.source "KholagyAllow.java"


# static fields
.field private static allowSary:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isAllowSary()Z
    .locals 1

    .line 8
    sget-boolean v0, Lcom/app/orsozoxi/KholgayBeans/KholagyAllow;->allowSary:Z

    return v0
.end method

.method public static setAllowSary(Z)V
    .locals 0

    .line 12
    sput-boolean p0, Lcom/app/orsozoxi/KholgayBeans/KholagyAllow;->allowSary:Z

    return-void
.end method
