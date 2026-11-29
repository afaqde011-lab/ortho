package com.hieupt.android.standalonescrollbar.viewhelper;

import android.graphics.Canvas;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import com.hieupt.android.standalonescrollbar.HorizontalScrollableView;
import com.hieupt.android.standalonescrollbar.ScrollableView;
import com.hieupt.android.standalonescrollbar.view.HorizontalScrollView2;
import com.hieupt.android.standalonescrollbar.view.OnDrawListener;
import com.hieupt.android.standalonescrollbar.view.OnScrollChangedListener;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: HorizontalScrollViewHelper.kt */
/* JADX INFO: loaded from: classes4.dex */
@Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\t\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\b\u0000\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J+\u0010\u0012\u001a\u00020\u00132!\u0010\u0014\u001a\u001d\u0012\u0013\u0012\u00110\u0016¢\u0006\f\b\u0017\u0012\b\b\u0018\u0012\u0004\b\b(\u0019\u0012\u0004\u0012\u00020\u00130\u0015H\u0016J+\u0010\u001a\u001a\u00020\u00132!\u0010\u001b\u001a\u001d\u0012\u0013\u0012\u00110\u0016¢\u0006\f\b\u0017\u0012\b\b\u0018\u0012\u0004\b\b(\u0019\u0012\u0004\u0012\u00020\u00130\u0015H\u0016J\u0010\u0010\u001c\u001a\u00020\u00132\u0006\u0010\u001d\u001a\u00020\u0007H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00078VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\b\u0010\tR\u0014\u0010\n\u001a\u00020\u00078VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u000b\u0010\tR\u0014\u0010\f\u001a\u00020\r8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u000e\u0010\u000fR\u0014\u0010\u0010\u001a\u00020\r8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0011\u0010\u000f¨\u0006\u001e"}, d2 = {"Lcom/hieupt/android/standalonescrollbar/viewhelper/HorizontalScrollViewHelper;", "Lcom/hieupt/android/standalonescrollbar/HorizontalScrollableView;", "scrollView", "Lcom/hieupt/android/standalonescrollbar/view/HorizontalScrollView2;", "<init>", "(Lcom/hieupt/android/standalonescrollbar/view/HorizontalScrollView2;)V", "viewWidth", "", "getViewWidth", "()I", "viewHeight", "getViewHeight", "scrollRange", "", "getScrollRange", "()J", "scrollOffset", "getScrollOffset", "addOnScrollChangedListener", "", "onScrollChanged", "Lkotlin/Function1;", "Lcom/hieupt/android/standalonescrollbar/ScrollableView;", "Lkotlin/ParameterName;", "name", "caller", "addOnDraw", "onDraw", "scrollTo", TypedValues.CycleType.S_WAVE_OFFSET, "android-standalone-scroll-bar_release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class HorizontalScrollViewHelper implements HorizontalScrollableView {
    private final HorizontalScrollView2 scrollView;

    public HorizontalScrollViewHelper(HorizontalScrollView2 scrollView) {
        Intrinsics.checkNotNullParameter(scrollView, "scrollView");
        this.scrollView = scrollView;
    }

    @Override // com.hieupt.android.standalonescrollbar.HorizontalScrollableView, com.hieupt.android.standalonescrollbar.ScrollableView
    public long getScrollOffsetRange() {
        return HorizontalScrollableView.DefaultImpls.getScrollOffsetRange(this);
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public int getViewWidth() {
        return this.scrollView.getWidth();
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public int getViewHeight() {
        return this.scrollView.getHeight();
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public long getScrollRange() {
        return ((long) this.scrollView.calculateHorizontalScrollRange()) + ((long) this.scrollView.getPaddingStart()) + ((long) this.scrollView.getPaddingEnd());
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public long getScrollOffset() {
        return this.scrollView.calculateHorizontalScrollOffset();
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public void addOnScrollChangedListener(final Function1<? super ScrollableView, Unit> onScrollChanged) {
        Intrinsics.checkNotNullParameter(onScrollChanged, "onScrollChanged");
        this.scrollView.addOnScrollListener(new OnScrollChangedListener() { // from class: com.hieupt.android.standalonescrollbar.viewhelper.HorizontalScrollViewHelper$$ExternalSyntheticLambda0
            @Override // com.hieupt.android.standalonescrollbar.view.OnScrollChangedListener
            public final void onScrollChanged(int i, int i2, int i3, int i4) {
                onScrollChanged.invoke(this);
            }
        });
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public void addOnDraw(final Function1<? super ScrollableView, Unit> onDraw) {
        Intrinsics.checkNotNullParameter(onDraw, "onDraw");
        this.scrollView.addOnDrawListener(new OnDrawListener() { // from class: com.hieupt.android.standalonescrollbar.viewhelper.HorizontalScrollViewHelper$$ExternalSyntheticLambda1
            @Override // com.hieupt.android.standalonescrollbar.view.OnDrawListener
            public final void onDraw(Canvas canvas) {
                HorizontalScrollViewHelper.addOnDraw$lambda$1(onDraw, this, canvas);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addOnDraw$lambda$1(Function1 function1, HorizontalScrollViewHelper horizontalScrollViewHelper, Canvas it2) {
        Intrinsics.checkNotNullParameter(it2, "it");
        function1.invoke(horizontalScrollViewHelper);
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public void scrollTo(int offset) {
        HorizontalScrollView2 horizontalScrollView2 = this.scrollView;
        horizontalScrollView2.scrollTo(offset, horizontalScrollView2.getScrollY());
    }
}
