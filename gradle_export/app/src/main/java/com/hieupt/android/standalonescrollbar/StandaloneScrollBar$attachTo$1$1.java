package com.hieupt.android.standalonescrollbar;

import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.FunctionReferenceImpl;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: StandaloneScrollBar.kt */
/* JADX INFO: loaded from: classes4.dex */
@Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
/* synthetic */ class StandaloneScrollBar$attachTo$1$1 extends FunctionReferenceImpl implements Function1<ScrollableView, Unit> {
    StandaloneScrollBar$attachTo$1$1(Object obj) {
        super(1, obj, StandaloneScrollBar.class, "onScrollChanged", "onScrollChanged(Lcom/hieupt/android/standalonescrollbar/ScrollableView;)V", 0);
    }

    @Override // kotlin.jvm.functions.Function1
    public /* bridge */ /* synthetic */ Unit invoke(ScrollableView scrollableView) {
        invoke2(scrollableView);
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final void invoke2(ScrollableView p0) {
        Intrinsics.checkNotNullParameter(p0, "p0");
        ((StandaloneScrollBar) this.receiver).onScrollChanged(p0);
    }
}
