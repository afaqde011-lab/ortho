.class public final synthetic Landroidx/compose/runtime/snapshots/tooling/SnapshotObserver$-CC;
.super Ljava/lang/Object;
.source "SnapshotObserver.kt"


# direct methods
.method public static $default$onApplied(Landroidx/compose/runtime/snapshots/tooling/SnapshotObserver;Landroidx/compose/runtime/snapshots/Snapshot;Ljava/util/Set;)V
    .locals 0
    .param p0, "_this"    # Landroidx/compose/runtime/snapshots/tooling/SnapshotObserver;

    .line 0
    return-void
.end method

.method public static $default$onCreated(Landroidx/compose/runtime/snapshots/tooling/SnapshotObserver;Landroidx/compose/runtime/snapshots/Snapshot;Landroidx/compose/runtime/snapshots/Snapshot;Landroidx/compose/runtime/snapshots/tooling/SnapshotInstanceObservers;)V
    .locals 0
    .param p0, "_this"    # Landroidx/compose/runtime/snapshots/tooling/SnapshotObserver;

    .line 0
    return-void
.end method

.method public static $default$onCreating(Landroidx/compose/runtime/snapshots/tooling/SnapshotObserver;Landroidx/compose/runtime/snapshots/Snapshot;Z)Landroidx/compose/runtime/snapshots/tooling/SnapshotInstanceObservers;
    .locals 0
    .param p0, "_this"    # Landroidx/compose/runtime/snapshots/tooling/SnapshotObserver;
    .annotation runtime Lkotlin/Deprecated;
        message = "Deprecated and renamed to onPreCreate. This method will be removed before 1.8.0 stable"
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "onPreCreate"
            imports = {}
        .end subannotation
    .end annotation

    .line 0
    const/4 p1, 0x0

    return-object p1
.end method

.method public static $default$onDisposing(Landroidx/compose/runtime/snapshots/tooling/SnapshotObserver;Landroidx/compose/runtime/snapshots/Snapshot;)V
    .locals 0
    .param p0, "_this"    # Landroidx/compose/runtime/snapshots/tooling/SnapshotObserver;
    .annotation runtime Lkotlin/Deprecated;
        message = "Deprecated and renamed to onPreDispose. This method will be removed before 1.8.0 stable"
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "onPreDispose"
            imports = {}
        .end subannotation
    .end annotation

    .line 0
    return-void
.end method

.method public static $default$onPreCreate(Landroidx/compose/runtime/snapshots/tooling/SnapshotObserver;Landroidx/compose/runtime/snapshots/Snapshot;Z)Landroidx/compose/runtime/snapshots/tooling/SnapshotInstanceObservers;
    .locals 0
    .param p0, "_this"    # Landroidx/compose/runtime/snapshots/tooling/SnapshotObserver;

    .line 71
    invoke-interface {p0, p1, p2}, Landroidx/compose/runtime/snapshots/tooling/SnapshotObserver;->onCreating(Landroidx/compose/runtime/snapshots/Snapshot;Z)Landroidx/compose/runtime/snapshots/tooling/SnapshotInstanceObservers;

    move-result-object p1

    return-object p1
.end method

.method public static $default$onPreDispose(Landroidx/compose/runtime/snapshots/tooling/SnapshotObserver;Landroidx/compose/runtime/snapshots/Snapshot;)V
    .locals 0
    .param p0, "_this"    # Landroidx/compose/runtime/snapshots/tooling/SnapshotObserver;

    .line 110
    invoke-interface {p0, p1}, Landroidx/compose/runtime/snapshots/tooling/SnapshotObserver;->onDisposing(Landroidx/compose/runtime/snapshots/Snapshot;)V

    return-void
.end method
