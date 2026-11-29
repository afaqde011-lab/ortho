package com.hieupt.android.standalonescrollbar.viewhelper;

import android.graphics.Canvas;
import android.graphics.Rect;
import android.view.View;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.gms.analytics.ecommerce.Promotion;
import com.hieupt.android.standalonescrollbar.HorizontalScrollableView;
import com.hieupt.android.standalonescrollbar.ScrollableView;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: HorizontalRecyclerViewHelper.kt */
/* JADX INFO: loaded from: classes4.dex */
@Metadata(d1 = {"\u0000N\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\t\n\u0002\b\u0013\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0000\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J+\u0010\u000b\u001a\u00020\f2!\u0010\r\u001a\u001d\u0012\u0013\u0012\u00110\u000f¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0012\u0012\u0004\u0012\u00020\f0\u000eH\u0016J+\u0010\u0013\u001a\u00020\f2!\u0010\u0014\u001a\u001d\u0012\u0013\u0012\u00110\u000f¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0012\u0012\u0004\u0012\u00020\f0\u000eH\u0016J\u0010\u0010!\u001a\u00020\f2\u0006\u0010\"\u001a\u00020\u0016H\u0016J\u0018\u0010-\u001a\u00020\f2\u0006\u0010.\u001a\u00020\u00162\u0006\u0010\"\u001a\u00020\u0016H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00078BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0006\u0010\bR\u000e\u0010\t\u001a\u00020\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0015\u001a\u00020\u00168VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0017\u0010\u0018R\u0014\u0010\u0019\u001a\u00020\u00168VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u001a\u0010\u0018R\u0014\u0010\u001b\u001a\u00020\u001c8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u001d\u0010\u001eR\u0014\u0010\u001f\u001a\u00020\u001c8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b \u0010\u001eR\u0014\u0010#\u001a\u00020\u00168BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b$\u0010\u0018R\u0014\u0010%\u001a\u00020\u00168BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b&\u0010\u0018R\u0014\u0010'\u001a\u00020\u00168BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b(\u0010\u0018R\u0014\u0010)\u001a\u00020\u00168BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b*\u0010\u0018R\u0014\u0010+\u001a\u00020\u00168BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b,\u0010\u0018R\u0016\u0010/\u001a\u0004\u0018\u0001008BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b1\u00102¨\u00063"}, d2 = {"Lcom/hieupt/android/standalonescrollbar/viewhelper/HorizontalRecyclerViewHelper;", "Lcom/hieupt/android/standalonescrollbar/HorizontalScrollableView;", Promotion.ACTION_VIEW, "Landroidx/recyclerview/widget/RecyclerView;", "<init>", "(Landroidx/recyclerview/widget/RecyclerView;)V", "isLayoutRtl", "", "()Z", "tempRect", "Landroid/graphics/Rect;", "addOnScrollChangedListener", "", "onScrollChanged", "Lkotlin/Function1;", "Lcom/hieupt/android/standalonescrollbar/ScrollableView;", "Lkotlin/ParameterName;", "name", "caller", "addOnDraw", "onDraw", "viewWidth", "", "getViewWidth", "()I", "viewHeight", "getViewHeight", "scrollRange", "", "getScrollRange", "()J", "scrollOffset", "getScrollOffset", "scrollTo", TypedValues.CycleType.S_WAVE_OFFSET, "itemCount", "getItemCount", "itemWidth", "getItemWidth", "firstItemPosition", "getFirstItemPosition", "firstItemAdapterPosition", "getFirstItemAdapterPosition", "firstItemOffset", "getFirstItemOffset", "scrollToPositionWithOffset", "position", "horizontalLinearLayoutManager", "Landroidx/recyclerview/widget/LinearLayoutManager;", "getHorizontalLinearLayoutManager", "()Landroidx/recyclerview/widget/LinearLayoutManager;", "android-standalone-scroll-bar_release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class HorizontalRecyclerViewHelper implements HorizontalScrollableView {
    private final Rect tempRect;
    private final RecyclerView view;

    public HorizontalRecyclerViewHelper(RecyclerView view) {
        Intrinsics.checkNotNullParameter(view, "view");
        this.view = view;
        this.tempRect = new Rect();
    }

    @Override // com.hieupt.android.standalonescrollbar.HorizontalScrollableView, com.hieupt.android.standalonescrollbar.ScrollableView
    public long getScrollOffsetRange() {
        return HorizontalScrollableView.DefaultImpls.getScrollOffsetRange(this);
    }

    private final boolean isLayoutRtl() {
        return this.view.getLayoutDirection() == 1;
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public void addOnScrollChangedListener(final Function1<? super ScrollableView, Unit> onScrollChanged) {
        Intrinsics.checkNotNullParameter(onScrollChanged, "onScrollChanged");
        this.view.addOnScrollListener(new RecyclerView.OnScrollListener() { // from class: com.hieupt.android.standalonescrollbar.viewhelper.HorizontalRecyclerViewHelper.addOnScrollChangedListener.1
            @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
            public void onScrolled(RecyclerView recyclerView, int dx, int dy) {
                Intrinsics.checkNotNullParameter(recyclerView, "recyclerView");
                onScrollChanged.invoke(this);
            }
        });
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public void addOnDraw(final Function1<? super ScrollableView, Unit> onDraw) {
        Intrinsics.checkNotNullParameter(onDraw, "onDraw");
        this.view.addItemDecoration(new RecyclerView.ItemDecoration() { // from class: com.hieupt.android.standalonescrollbar.viewhelper.HorizontalRecyclerViewHelper.addOnDraw.1
            @Override // androidx.recyclerview.widget.RecyclerView.ItemDecoration
            public void onDrawOver(Canvas c, RecyclerView parent, RecyclerView.State state) {
                Intrinsics.checkNotNullParameter(c, "c");
                Intrinsics.checkNotNullParameter(parent, "parent");
                Intrinsics.checkNotNullParameter(state, "state");
                super.onDrawOver(c, parent, state);
                onDraw.invoke(this);
            }
        });
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public int getViewWidth() {
        return this.view.getWidth();
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public int getViewHeight() {
        return this.view.getHeight();
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public long getScrollRange() {
        if (getItemCount() == 0 || getItemWidth() == 0) {
            return 0L;
        }
        return ((long) this.view.getPaddingStart()) + (((long) getItemCount()) * ((long) getItemWidth())) + ((long) this.view.getPaddingEnd());
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public long getScrollOffset() {
        long paddingStart;
        long width;
        int firstItemPosition = getFirstItemPosition();
        if (firstItemPosition == -1) {
            return 0L;
        }
        int itemWidth = getItemWidth();
        int firstItemOffset = getFirstItemOffset();
        if (isLayoutRtl()) {
            paddingStart = ((long) this.view.getPaddingStart()) + (((long) firstItemPosition) * ((long) itemWidth)) + ((long) firstItemOffset);
            width = this.view.getWidth();
        } else {
            paddingStart = ((long) this.view.getPaddingStart()) + (((long) firstItemPosition) * ((long) itemWidth));
            width = firstItemOffset;
        }
        return paddingStart - width;
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public void scrollTo(int offset) {
        this.view.stopScroll();
        int paddingStart = offset - this.view.getPaddingStart();
        int itemWidth = getItemWidth();
        int iMax = Math.max(0, paddingStart / itemWidth);
        scrollToPositionWithOffset(iMax, (itemWidth * iMax) - paddingStart);
    }

    private final int getItemCount() {
        int itemCount;
        LinearLayoutManager horizontalLinearLayoutManager = getHorizontalLinearLayoutManager();
        if (horizontalLinearLayoutManager == null || (itemCount = horizontalLinearLayoutManager.getItemCount()) == 0) {
            return 0;
        }
        return horizontalLinearLayoutManager instanceof GridLayoutManager ? ((itemCount - 1) / ((GridLayoutManager) horizontalLinearLayoutManager).getSpanCount()) + 1 : itemCount;
    }

    private final int getItemWidth() {
        if (this.view.getChildCount() == 0) {
            return 0;
        }
        this.view.getDecoratedBoundsWithMargins(this.view.getChildAt(0), this.tempRect);
        return this.tempRect.width();
    }

    private final int getFirstItemPosition() {
        int firstItemAdapterPosition = getFirstItemAdapterPosition();
        LinearLayoutManager horizontalLinearLayoutManager = getHorizontalLinearLayoutManager();
        if (horizontalLinearLayoutManager == null) {
            return -1;
        }
        return horizontalLinearLayoutManager instanceof GridLayoutManager ? firstItemAdapterPosition / ((GridLayoutManager) horizontalLinearLayoutManager).getSpanCount() : firstItemAdapterPosition;
    }

    private final int getFirstItemAdapterPosition() {
        if (this.view.getChildCount() == 0) {
            return -1;
        }
        View childAt = this.view.getChildAt(0);
        LinearLayoutManager horizontalLinearLayoutManager = getHorizontalLinearLayoutManager();
        if (horizontalLinearLayoutManager == null) {
            return -1;
        }
        return horizontalLinearLayoutManager.getPosition(childAt);
    }

    private final int getFirstItemOffset() {
        if (this.view.getChildCount() == 0) {
            return -1;
        }
        this.view.getDecoratedBoundsWithMargins(this.view.getChildAt(0), this.tempRect);
        if (isLayoutRtl()) {
            return this.tempRect.right;
        }
        return this.tempRect.left;
    }

    private final void scrollToPositionWithOffset(int position, int offset) {
        LinearLayoutManager horizontalLinearLayoutManager = getHorizontalLinearLayoutManager();
        if (horizontalLinearLayoutManager == null) {
            return;
        }
        if (horizontalLinearLayoutManager instanceof GridLayoutManager) {
            position *= ((GridLayoutManager) horizontalLinearLayoutManager).getSpanCount();
        }
        horizontalLinearLayoutManager.scrollToPositionWithOffset(position, offset - this.view.getPaddingStart());
    }

    private final LinearLayoutManager getHorizontalLinearLayoutManager() {
        RecyclerView.LayoutManager layoutManager = this.view.getLayoutManager();
        LinearLayoutManager linearLayoutManager = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : null;
        if (linearLayoutManager != null && linearLayoutManager.getOrientation() == 0) {
            return linearLayoutManager;
        }
        return null;
    }
}
