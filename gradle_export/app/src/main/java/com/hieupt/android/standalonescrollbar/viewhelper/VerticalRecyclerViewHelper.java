package com.hieupt.android.standalonescrollbar.viewhelper;

import android.graphics.Canvas;
import android.graphics.Rect;
import android.view.View;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.gms.analytics.ecommerce.Promotion;
import com.hieupt.android.standalonescrollbar.ScrollableView;
import com.hieupt.android.standalonescrollbar.VerticalScrollableView;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: VerticalRecyclerViewHelper.kt */
/* JADX INFO: loaded from: classes4.dex */
@Metadata(d1 = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\t\n\u0002\b\u0013\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0000\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J+\u0010\b\u001a\u00020\t2!\u0010\n\u001a\u001d\u0012\u0013\u0012\u00110\f¢\u0006\f\b\r\u0012\b\b\u000e\u0012\u0004\b\b(\u000f\u0012\u0004\u0012\u00020\t0\u000bH\u0016J+\u0010\u0010\u001a\u00020\t2!\u0010\u0011\u001a\u001d\u0012\u0013\u0012\u00110\f¢\u0006\f\b\r\u0012\b\b\u000e\u0012\u0004\b\b(\u000f\u0012\u0004\u0012\u00020\t0\u000bH\u0016J\u0010\u0010\u001e\u001a\u00020\t2\u0006\u0010\u001f\u001a\u00020\u0013H\u0016J\u0018\u0010*\u001a\u00020\t2\u0006\u0010+\u001a\u00020\u00132\u0006\u0010\u001f\u001a\u00020\u0013H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\u00020\u00138VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0014\u0010\u0015R\u0014\u0010\u0016\u001a\u00020\u00138VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0017\u0010\u0015R\u0014\u0010\u0018\u001a\u00020\u00198VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u001a\u0010\u001bR\u0014\u0010\u001c\u001a\u00020\u00198VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u001d\u0010\u001bR\u0014\u0010 \u001a\u00020\u00138BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b!\u0010\u0015R\u0014\u0010\"\u001a\u00020\u00138BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b#\u0010\u0015R\u0014\u0010$\u001a\u00020\u00138BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b%\u0010\u0015R\u0014\u0010&\u001a\u00020\u00138BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b'\u0010\u0015R\u0014\u0010(\u001a\u00020\u00138BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b)\u0010\u0015R\u0016\u0010,\u001a\u0004\u0018\u00010-8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b.\u0010/¨\u00060"}, d2 = {"Lcom/hieupt/android/standalonescrollbar/viewhelper/VerticalRecyclerViewHelper;", "Lcom/hieupt/android/standalonescrollbar/VerticalScrollableView;", Promotion.ACTION_VIEW, "Landroidx/recyclerview/widget/RecyclerView;", "<init>", "(Landroidx/recyclerview/widget/RecyclerView;)V", "tempRect", "Landroid/graphics/Rect;", "addOnScrollChangedListener", "", "onScrollChanged", "Lkotlin/Function1;", "Lcom/hieupt/android/standalonescrollbar/ScrollableView;", "Lkotlin/ParameterName;", "name", "caller", "addOnDraw", "onDraw", "viewWidth", "", "getViewWidth", "()I", "viewHeight", "getViewHeight", "scrollRange", "", "getScrollRange", "()J", "scrollOffset", "getScrollOffset", "scrollTo", TypedValues.CycleType.S_WAVE_OFFSET, "itemCount", "getItemCount", "itemHeight", "getItemHeight", "firstItemPosition", "getFirstItemPosition", "firstItemAdapterPosition", "getFirstItemAdapterPosition", "firstItemOffset", "getFirstItemOffset", "scrollToPositionWithOffset", "position", "verticalLinearLayoutManager", "Landroidx/recyclerview/widget/LinearLayoutManager;", "getVerticalLinearLayoutManager", "()Landroidx/recyclerview/widget/LinearLayoutManager;", "android-standalone-scroll-bar_release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class VerticalRecyclerViewHelper implements VerticalScrollableView {
    private final Rect tempRect;
    private final RecyclerView view;

    public VerticalRecyclerViewHelper(RecyclerView view) {
        Intrinsics.checkNotNullParameter(view, "view");
        this.view = view;
        this.tempRect = new Rect();
    }

    @Override // com.hieupt.android.standalonescrollbar.VerticalScrollableView, com.hieupt.android.standalonescrollbar.ScrollableView
    public long getScrollOffsetRange() {
        return VerticalScrollableView.DefaultImpls.getScrollOffsetRange(this);
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public void addOnScrollChangedListener(final Function1<? super ScrollableView, Unit> onScrollChanged) {
        Intrinsics.checkNotNullParameter(onScrollChanged, "onScrollChanged");
        this.view.addOnScrollListener(new RecyclerView.OnScrollListener() { // from class: com.hieupt.android.standalonescrollbar.viewhelper.VerticalRecyclerViewHelper.addOnScrollChangedListener.1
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
        this.view.addItemDecoration(new RecyclerView.ItemDecoration() { // from class: com.hieupt.android.standalonescrollbar.viewhelper.VerticalRecyclerViewHelper.addOnDraw.1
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
        if (getItemCount() == 0 || getItemHeight() == 0) {
            return 0L;
        }
        return ((long) this.view.getPaddingTop()) + (((long) getItemCount()) * ((long) getItemHeight())) + ((long) this.view.getPaddingBottom());
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public long getScrollOffset() {
        int firstItemPosition = getFirstItemPosition();
        if (firstItemPosition == -1) {
            return 0L;
        }
        return (((long) this.view.getPaddingTop()) + (((long) firstItemPosition) * ((long) getItemHeight()))) - ((long) getFirstItemOffset());
    }

    @Override // com.hieupt.android.standalonescrollbar.ScrollableView
    public void scrollTo(int offset) {
        this.view.stopScroll();
        int paddingTop = offset - this.view.getPaddingTop();
        int itemHeight = getItemHeight();
        int iMax = Math.max(0, paddingTop / itemHeight);
        scrollToPositionWithOffset(iMax, (itemHeight * iMax) - paddingTop);
    }

    private final int getItemCount() {
        int itemCount;
        LinearLayoutManager verticalLinearLayoutManager = getVerticalLinearLayoutManager();
        if (verticalLinearLayoutManager == null || (itemCount = verticalLinearLayoutManager.getItemCount()) == 0) {
            return 0;
        }
        return verticalLinearLayoutManager instanceof GridLayoutManager ? ((itemCount - 1) / ((GridLayoutManager) verticalLinearLayoutManager).getSpanCount()) + 1 : itemCount;
    }

    private final int getItemHeight() {
        if (this.view.getChildCount() == 0) {
            return 0;
        }
        this.view.getDecoratedBoundsWithMargins(this.view.getChildAt(0), this.tempRect);
        return this.tempRect.height();
    }

    private final int getFirstItemPosition() {
        int firstItemAdapterPosition = getFirstItemAdapterPosition();
        LinearLayoutManager verticalLinearLayoutManager = getVerticalLinearLayoutManager();
        if (verticalLinearLayoutManager == null) {
            return -1;
        }
        return verticalLinearLayoutManager instanceof GridLayoutManager ? firstItemAdapterPosition / ((GridLayoutManager) verticalLinearLayoutManager).getSpanCount() : firstItemAdapterPosition;
    }

    private final int getFirstItemAdapterPosition() {
        if (this.view.getChildCount() == 0) {
            return -1;
        }
        View childAt = this.view.getChildAt(0);
        LinearLayoutManager verticalLinearLayoutManager = getVerticalLinearLayoutManager();
        if (verticalLinearLayoutManager == null) {
            return -1;
        }
        return verticalLinearLayoutManager.getPosition(childAt);
    }

    private final int getFirstItemOffset() {
        if (this.view.getChildCount() == 0) {
            return -1;
        }
        this.view.getDecoratedBoundsWithMargins(this.view.getChildAt(0), this.tempRect);
        return this.tempRect.top;
    }

    private final void scrollToPositionWithOffset(int position, int offset) {
        LinearLayoutManager verticalLinearLayoutManager = getVerticalLinearLayoutManager();
        if (verticalLinearLayoutManager == null) {
            return;
        }
        if (verticalLinearLayoutManager instanceof GridLayoutManager) {
            position *= ((GridLayoutManager) verticalLinearLayoutManager).getSpanCount();
        }
        verticalLinearLayoutManager.scrollToPositionWithOffset(position, offset - this.view.getPaddingTop());
    }

    private final LinearLayoutManager getVerticalLinearLayoutManager() {
        RecyclerView.LayoutManager layoutManager = this.view.getLayoutManager();
        LinearLayoutManager linearLayoutManager = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : null;
        if (linearLayoutManager != null && linearLayoutManager.getOrientation() == 1) {
            return linearLayoutManager;
        }
        return null;
    }
}
