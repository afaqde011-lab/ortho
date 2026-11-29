package com.hieupt.android.standalonescrollbar;

import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.FunctionReferenceImpl;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: StandaloneScrollBar.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
@Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
/* synthetic */ class StandaloneScrollBar$attachTo$1$1 extends FunctionReferenceImpl implements Function1<ScrollableView, Unit> {
    StandaloneScrollBar$attachTo$1$1(Object obj) {
        super(1, obj, StandaloneScrollBar.class, "onScrollChanged", "onScrollChanged(Lcom/hieupt/android/standalonescrollbar/ScrollableView;)V", 0);
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((ScrollableView) obj);
        return Unit.INSTANCE;
    }

    public final void invoke(ScrollableView scrollableView) {
        Intrinsics.checkNotNullParameter(scrollableView, "p0");
        ((StandaloneScrollBar) this.receiver).onScrollChanged(scrollableView);
    }
}
