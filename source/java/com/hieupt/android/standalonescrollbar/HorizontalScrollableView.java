package com.hieupt.android.standalonescrollbar;

import kotlin.Metadata;

/* JADX INFO: compiled from: HorizontalScrollableView.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
@Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\bf\u0018\u00002\u00020\u0001R\u0014\u0010\u0002\u001a\u00020\u00038VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0004\u0010\u0005¨\u0006\u0006"}, d2 = {"Lcom/hieupt/android/standalonescrollbar/HorizontalScrollableView;", "Lcom/hieupt/android/standalonescrollbar/ScrollableView;", "scrollOffsetRange", "", "getScrollOffsetRange", "()J", "android-standalone-scroll-bar_release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public interface HorizontalScrollableView extends ScrollableView {

    /* JADX INFO: compiled from: HorizontalScrollableView.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    public static final class DefaultImpls {
        public static long getScrollOffsetRange(HorizontalScrollableView horizontalScrollableView) {
            return horizontalScrollableView.getScrollRange() - ((long) horizontalScrollableView.getViewWidth());
        }
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    long getScrollOffsetRange();
}
