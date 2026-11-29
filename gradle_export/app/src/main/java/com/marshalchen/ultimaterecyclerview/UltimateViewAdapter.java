package com.marshalchen.ultimaterecyclerview;

import android.animation.Animator;
import android.animation.ObjectAnimator;
import android.os.Handler;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.RecyclerView.ViewHolder;
import com.marshalchen.ultimaterecyclerview.itemTouchHelper.ItemTouchHelperAdapter;
import com.marshalchen.ultimaterecyclerview.stickyheadersrecyclerview.StickyRecyclerHeadersAdapter;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes5.dex */
public abstract class UltimateViewAdapter<VH extends RecyclerView.ViewHolder> extends RecyclerView.Adapter<VH> implements StickyRecyclerHeadersAdapter<RecyclerView.ViewHolder>, ItemTouchHelperAdapter {
    public UltimateViewAdapter<VH>.delayEnableLoadmore cbloadmore;
    protected int mEmptyViewOnInitPolicy;
    protected int mEmptyViewPolicy;
    protected Handler timer = new Handler();
    protected UltimateRecyclerView.CustomRelativeWrapper customHeaderView = null;
    protected View customLoadMoreView = null;
    protected View customLoadMoreItemView = null;
    private boolean customHeader = false;
    private int loadmoresetingswatch = 0;
    public boolean enabled_custom_load_more_view = false;
    protected final Object mLock = new Object();
    protected OnStartDragListener mDragStartListener = null;

    protected enum AdapterAnimationType {
        AlphaIn,
        SlideInBottom,
        ScaleIn,
        SlideInLeft,
        SlideInRight
    }

    public interface OnStartDragListener {
        void onStartDrag(RecyclerView.ViewHolder viewHolder);
    }

    public static class VIEW_TYPES {
        public static final int ADVIEW = 4;
        public static final int CUSTOMVIEW = 5;
        public static final int FOOTER = 2;
        public static final int HEADER = 1;
        public static final int NORMAL = 0;
        public static final int NOVIEW = 3;
        public static final int SECTION = 6;
    }

    public abstract long generateHeaderId(int i);

    public VH getAdViewHolder(View view) {
        return null;
    }

    public abstract int getAdapterItemCount();

    public VH getNoViewHolder(View view) {
        return null;
    }

    protected boolean isOnAdView(int i) {
        return false;
    }

    protected boolean isOnCustomView(int i) {
        return false;
    }

    public VH newCustomViewHolder(View view) {
        return null;
    }

    public abstract VH newFooterHolder(View view);

    public abstract VH newHeaderHolder(View view);

    public abstract VH onCreateViewHolder(ViewGroup viewGroup);

    protected void removeNotifyExternal(int i) {
    }

    public void setCustomHeaderView(UltimateRecyclerView.CustomRelativeWrapper customRelativeWrapper) {
        this.customHeaderView = customRelativeWrapper;
        this.customHeader = true;
    }

    public UltimateRecyclerView.CustomRelativeWrapper getCustomHeaderView() {
        return this.customHeaderView;
    }

    public boolean hasHeaderView() {
        return this.customHeader;
    }

    public final void setCustomLoadMoreView(View view) {
        this.customLoadMoreView = view;
    }

    public final View getCustomLoadMoreView() {
        return this.customLoadMoreView;
    }

    public final boolean enableLoadMore() {
        return this.enabled_custom_load_more_view;
    }

    private class delayEnableLoadmore implements Runnable {
        private boolean enabled;

        public delayEnableLoadmore(boolean z) {
            this.enabled = z;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (!this.enabled && UltimateViewAdapter.this.loadmoresetingswatch > 0 && UltimateViewAdapter.this.customLoadMoreView != null) {
                int itemCount = UltimateViewAdapter.this.getItemCount();
                if (UltimateViewAdapter.this.getAdapterItemCount() > 0 && UltimateViewAdapter.this.customLoadMoreItemView != null) {
                    UltimateViewAdapter.this.notifyItemRemoved(itemCount - 1);
                }
                UltimateViewAdapter ultimateViewAdapter = UltimateViewAdapter.this;
                ultimateViewAdapter.detectDispatchLoadMoreDisplay(ultimateViewAdapter.getAdapterItemCount(), UltimateViewAdapter.this.getItemCount());
            }
            UltimateViewAdapter.this.enabled_custom_load_more_view = this.enabled;
            if (this.enabled && UltimateViewAdapter.this.customLoadMoreView == null) {
                UltimateViewAdapter.this.enabled_custom_load_more_view = false;
            }
            if (this.enabled) {
                UltimateViewAdapter.this.revealDispatchLoadMoreView();
            }
        }
    }

    public final void enableLoadMore(boolean z) {
        this.cbloadmore = new delayEnableLoadmore(z);
    }

    public final void internalExecuteLoadingView() {
        UltimateViewAdapter<VH>.delayEnableLoadmore delayenableloadmore = this.cbloadmore;
        if (delayenableloadmore != null) {
            this.timer.post(delayenableloadmore);
            this.loadmoresetingswatch++;
            this.cbloadmore = null;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onDetachedFromRecyclerView(RecyclerView recyclerView) {
        super.onDetachedFromRecyclerView(recyclerView);
        this.timer.removeCallbacks(this.cbloadmore);
    }

    public final void setEmptyViewPolicy(int i) {
        this.mEmptyViewPolicy = i;
    }

    public final void setEmptyViewOnInitPolicy(int i) {
        this.mEmptyViewOnInitPolicy = i;
    }

    public final int getEmptyViewPolicy() {
        return this.mEmptyViewPolicy;
    }

    public final int getEmptyViewInitPolicy() {
        return this.mEmptyViewOnInitPolicy;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public VH onCreateViewHolder(ViewGroup viewGroup, int i) {
        if (i == 2) {
            VH vh = (VH) newFooterHolder(this.customLoadMoreView);
            this.customLoadMoreItemView = vh.itemView;
            if (getAdapterItemCount() == 0) {
                removeDispatchLoadMoreView();
            }
            if (this.enabled_custom_load_more_view && getAdapterItemCount() > 0) {
                revealDispatchLoadMoreView();
            }
            return vh;
        }
        if (i == 1) {
            return (VH) newHeaderHolder(this.customHeaderView);
        }
        if (i == 4) {
            return (VH) getAdViewHolder(this.customHeaderView);
        }
        if (i == 5) {
            return (VH) newCustomViewHolder(this.customHeaderView);
        }
        if (i == 3) {
            return (VH) getNoViewHolder(this.customHeaderView);
        }
        return (VH) onCreateViewHolder(viewGroup);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemViewType(int i) {
        if (getAdapterItemCount() != 0) {
            if (getAdapterItemCount() > 0) {
                if (i == getItemCount() - 1 && enableLoadMore()) {
                    return 2;
                }
                if (i == 0 && hasHeaderView()) {
                    return 1;
                }
                if (isOnCustomView(i) || isOnAdView(i)) {
                    return 4;
                }
            }
            return 0;
        }
        if (i == 0) {
            if (enableLoadMore() && hasHeaderView()) {
                return 2;
            }
            if (enableLoadMore() || !hasHeaderView()) {
                return (!enableLoadMore() || hasHeaderView()) ? 3 : 2;
            }
            return 1;
        }
        if (i == 1) {
            if (enableLoadMore() && hasHeaderView()) {
                return 2;
            }
            if ((enableLoadMore() || !hasHeaderView()) && enableLoadMore()) {
                hasHeaderView();
            }
        }
        return 3;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return getAdapterItemCount() + totalAdditionalItems();
    }

    public int getAdditionalItems() {
        return totalAdditionalItems();
    }

    protected int totalAdditionalItems() {
        boolean zHasHeaderView = hasHeaderView();
        return enableLoadMore() ? (zHasHeaderView ? 1 : 0) + 1 : zHasHeaderView ? 1 : 0;
    }

    public final void toggleSelection(int i) {
        notifyItemChanged(i);
    }

    public final void clearSelection(int i) {
        notifyItemChanged(i);
    }

    public final void setSelected(int i) {
        notifyItemChanged(i);
    }

    public void swapPositions(List<?> list, int i, int i2) {
        if (hasHeaderView()) {
            i--;
            i2--;
        }
        if (enableLoadMore() && i2 == getItemCount() - 1) {
            return;
        }
        if (hasHeaderView() && i2 == 0) {
            return;
        }
        if (hasHeaderView() && i == 0) {
            return;
        }
        if (enableLoadMore() && i == getItemCount() - 1) {
            return;
        }
        Collections.swap(list, i, i2);
    }

    public final <T> void insertInternal(List<T> list, T t, int i) {
        list.add(i, t);
        if (hasHeaderView()) {
            i++;
        }
        notifyItemInserted(i);
    }

    public final <T> void insertFirstInternal(List<T> list, T t) {
        insertInternal(list, t, 0);
    }

    public final <T> void insertLastInternal(List<T> list, T t) {
        insertInternal(list, t, getAdapterItemCount());
    }

    public final <T> void insertInternal(List<T> list, List<T> list2) {
        try {
            Iterator<T> it2 = list.iterator();
            int itemCount = getItemCount();
            if (enableLoadMore()) {
                itemCount--;
            }
            synchronized (this.mLock) {
                while (it2.hasNext()) {
                    list2.add(list2.size(), it2.next());
                }
            }
            if (list.size() == 1) {
                notifyItemInserted(itemCount);
            } else if (list.size() > 1) {
                notifyItemRangeInserted(itemCount, list.size());
            }
            if (this.enabled_custom_load_more_view) {
                revealDispatchLoadMoreView();
            }
        } catch (Exception e) {
            Log.d("fillInStackTrace", e.fillInStackTrace().getCause().getMessage().toString() + " : ");
        }
    }

    public final <T> void removeInternal(List<T> list, int i) {
        if (hasHeaderView() && i == 0) {
            return;
        }
        if (!(enableLoadMore() && i == getItemCount() - 1) && list.size() > 0) {
            synchronized (this.mLock) {
                list.remove(hasHeaderView() ? i - 1 : i);
            }
            removeNotifyExternal(i);
            notifyItemRemoved(i);
        }
    }

    public final <T> void removeFirstInternal(List<T> list) {
        removeInternal(list, 0);
    }

    public final <T> void removeLastInternal(List<T> list) {
        removeInternal(list, getAdapterItemCount() - 1);
    }

    public final <T> void clearInternal(List<T> list) {
        int size = list.size();
        int itemCount = getItemCount();
        synchronized (this.mLock) {
            list.clear();
        }
        notifyAfterRemoveAllData(size, itemCount);
    }

    protected boolean detectDispatchLoadMoreDisplay(int i, int i2) {
        if (i == 0) {
            if (i2 == 2) {
                if (this.mEmptyViewPolicy != UltimateRecyclerView.EMPTY_KEEP_HEADER_AND_LOARMORE && (this.mEmptyViewPolicy == UltimateRecyclerView.EMPTY_KEEP_HEADER || this.mEmptyViewPolicy == UltimateRecyclerView.EMPTY_CLEAR_ALL)) {
                    removeDispatchLoadMoreView();
                }
            } else {
                if (i2 == 1) {
                    if (this.mEmptyViewPolicy != UltimateRecyclerView.EMPTY_KEEP_HEADER_AND_LOARMORE && (this.mEmptyViewPolicy == UltimateRecyclerView.EMPTY_KEEP_HEADER || this.mEmptyViewPolicy == UltimateRecyclerView.EMPTY_CLEAR_ALL)) {
                        removeDispatchLoadMoreView();
                    }
                    return true;
                }
                if (i2 == 0) {
                    if (this.mEmptyViewPolicy == UltimateRecyclerView.EMPTY_KEEP_HEADER_AND_LOARMORE || this.mEmptyViewPolicy == UltimateRecyclerView.EMPTY_KEEP_HEADER || this.mEmptyViewPolicy == UltimateRecyclerView.EMPTY_SHOW_LOADMORE_ONLY) {
                        notifyDataSetChanged();
                    }
                    return true;
                }
            }
        }
        return false;
    }

    protected void revealDispatchLoadMoreView() {
        View view = this.customLoadMoreItemView;
        if (view == null || view.getVisibility() == 0) {
            return;
        }
        this.customLoadMoreItemView.setVisibility(0);
    }

    protected void removeDispatchLoadMoreView() {
        View view = this.customLoadMoreItemView;
        if (view == null || view.getVisibility() == 8) {
            return;
        }
        this.customLoadMoreItemView.setVisibility(8);
    }

    protected void notifyAfterRemoveAllData(int i, int i2) {
        try {
            boolean zHasHeaderView = hasHeaderView();
            int i3 = hasHeaderView() ? i + 1 : i;
            if (detectDispatchLoadMoreDisplay(i, i2) || i == 0) {
                return;
            }
            if (this.mEmptyViewPolicy == UltimateRecyclerView.EMPTY_KEEP_HEADER_AND_LOARMORE) {
                if (hasHeaderView()) {
                    notifyItemRangeChanged(zHasHeaderView ? 1 : 0, i);
                    return;
                } else {
                    notifyDataSetChanged();
                    return;
                }
            }
            if (this.mEmptyViewPolicy == UltimateRecyclerView.EMPTY_KEEP_HEADER) {
                notifyItemRangeRemoved(zHasHeaderView ? 1 : 0, i);
                removeDispatchLoadMoreView();
            } else if (this.mEmptyViewPolicy == UltimateRecyclerView.EMPTY_CLEAR_ALL) {
                notifyItemRangeRemoved(0, i3);
                removeDispatchLoadMoreView();
            } else if (this.mEmptyViewPolicy == UltimateRecyclerView.EMPTY_SHOW_LOADMORE_ONLY) {
                notifyItemRangeRemoved(0, i3);
                revealDispatchLoadMoreView();
            } else {
                notifyItemRangeRemoved(0, i3);
            }
        } catch (Exception e) {
            Log.d("fillInStackTrace", e.fillInStackTrace().getCause().getMessage().toString() + " : ");
        }
    }

    public final <T> void removeAllInternal(List<T> list) {
        clearInternal(list);
    }

    @Override // com.marshalchen.ultimaterecyclerview.stickyheadersrecyclerview.StickyRecyclerHeadersAdapter
    public long getHeaderId(int i) {
        if (hasHeaderView() && i == 0) {
            return -1L;
        }
        if ((enableLoadMore() && i >= getItemCount() - 1) || getAdapterItemCount() <= 0) {
            return -1L;
        }
        if (hasHeaderView()) {
            i--;
        }
        return generateHeaderId(i);
    }

    protected Animator[] getAdapterAnimations(View view, AdapterAnimationType adapterAnimationType) {
        if (adapterAnimationType == AdapterAnimationType.ScaleIn) {
            return new ObjectAnimator[]{ObjectAnimator.ofFloat(view, "scaleX", 0.5f, 1.0f), ObjectAnimator.ofFloat(view, "scaleY", 0.5f, 1.0f)};
        }
        if (adapterAnimationType == AdapterAnimationType.AlphaIn) {
            return new Animator[]{ObjectAnimator.ofFloat(view, "alpha", 0.5f, 1.0f)};
        }
        if (adapterAnimationType == AdapterAnimationType.SlideInBottom) {
            return new Animator[]{ObjectAnimator.ofFloat(view, "translationY", view.getMeasuredHeight(), 0.0f)};
        }
        if (adapterAnimationType == AdapterAnimationType.SlideInLeft) {
            return new Animator[]{ObjectAnimator.ofFloat(view, "translationX", -view.getRootView().getWidth(), 0.0f)};
        }
        if (adapterAnimationType == AdapterAnimationType.SlideInRight) {
            return new Animator[]{ObjectAnimator.ofFloat(view, "translationX", view.getRootView().getWidth(), 0.0f)};
        }
        return null;
    }

    @Override // com.marshalchen.ultimaterecyclerview.itemTouchHelper.ItemTouchHelperAdapter
    public void onItemMove(int i, int i2) {
        notifyItemMoved(i, i2);
    }

    @Override // com.marshalchen.ultimaterecyclerview.itemTouchHelper.ItemTouchHelperAdapter
    public void onItemDismiss(int i) {
        if (hasHeaderView() && getItemViewType(i) == 1) {
            return;
        }
        if (enableLoadMore() && getItemViewType(i) == 2) {
            return;
        }
        notifyDataSetChanged();
    }
}
