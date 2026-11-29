package com.hieupt.android.standalonescrollbar;

import androidx.constraintlayout.core.motion.utils.TypedValues;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;

/* JADX INFO: compiled from: ScrollableView.kt */
/* JADX INFO: loaded from: classes4.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\t\n\u0002\b\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\bf\u0018\u00002\u00020\u0001J+\u0010\u0010\u001a\u00020\u00112!\u0010\u0012\u001a\u001d\u0012\u0013\u0012\u00110\u0000¢\u0006\f\b\u0014\u0012\b\b\u0015\u0012\u0004\b\b(\u0016\u0012\u0004\u0012\u00020\u00110\u0013H&J+\u0010\u0017\u001a\u00020\u00112!\u0010\u0018\u001a\u001d\u0012\u0013\u0012\u00110\u0000¢\u0006\f\b\u0014\u0012\b\b\u0015\u0012\u0004\b\b(\u0016\u0012\u0004\u0012\u00020\u00110\u0013H&J\u0010\u0010\u0019\u001a\u00020\u00112\u0006\u0010\u001a\u001a\u00020\u0003H&R\u0012\u0010\u0002\u001a\u00020\u0003X¦\u0004¢\u0006\u0006\u001a\u0004\b\u0004\u0010\u0005R\u0012\u0010\u0006\u001a\u00020\u0003X¦\u0004¢\u0006\u0006\u001a\u0004\b\u0007\u0010\u0005R\u0012\u0010\b\u001a\u00020\tX¦\u0004¢\u0006\u0006\u001a\u0004\b\n\u0010\u000bR\u0012\u0010\f\u001a\u00020\tX¦\u0004¢\u0006\u0006\u001a\u0004\b\r\u0010\u000bR\u0012\u0010\u000e\u001a\u00020\tX¦\u0004¢\u0006\u0006\u001a\u0004\b\u000f\u0010\u000b¨\u0006\u001b"}, d2 = {"Lcom/hieupt/android/standalonescrollbar/ScrollableView;", "", "viewWidth", "", "getViewWidth", "()I", "viewHeight", "getViewHeight", "scrollRange", "", "getScrollRange", "()J", "scrollOffset", "getScrollOffset", "scrollOffsetRange", "getScrollOffsetRange", "addOnScrollChangedListener", "", "onScrollChanged", "Lkotlin/Function1;", "Lkotlin/ParameterName;", "name", "caller", "addOnDraw", "onDraw", "scrollTo", TypedValues.CycleType.S_WAVE_OFFSET, "android-standalone-scroll-bar_release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public interface ScrollableView {
    void addOnDraw(Function1<? super ScrollableView, Unit> onDraw);

    void addOnScrollChangedListener(Function1<? super ScrollableView, Unit> onScrollChanged);

    long getScrollOffset();

    long getScrollOffsetRange();

    long getScrollRange();

    int getViewHeight();

    int getViewWidth();

    void scrollTo(int offset);
}
