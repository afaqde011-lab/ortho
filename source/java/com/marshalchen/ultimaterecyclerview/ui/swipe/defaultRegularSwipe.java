package com.marshalchen.ultimaterecyclerview.ui.swipe;

import androidx.recyclerview.widget.RecyclerView;
import com.marshalchen.ultimaterecyclerview.quickAdapter.easyRegularAdapter;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class defaultRegularSwipe<T extends easyRegularAdapter> implements SwipeableRecyclerViewTouchListener.SwipeListener {
    private T mAdapter;

    public defaultRegularSwipe(T t) {
        this.mAdapter = t;
    }

    @Override // com.marshalchen.ultimaterecyclerview.ui.swipe.SwipeableRecyclerViewTouchListener.SwipeListener
    public boolean canSwipe(int i) {
        if (this.mAdapter.enableLoadMore() && i == this.mAdapter.getItemCount() - 1) {
            return false;
        }
        return (this.mAdapter.hasHeaderView() && i == 0) ? false : true;
    }

    @Override // com.marshalchen.ultimaterecyclerview.ui.swipe.SwipeableRecyclerViewTouchListener.SwipeListener
    public void onDismissedBySwipeLeft(RecyclerView recyclerView, int[] iArr) {
        for (int i : iArr) {
            this.mAdapter.removeAt(i);
        }
        this.mAdapter.notifyDataSetChanged();
    }

    @Override // com.marshalchen.ultimaterecyclerview.ui.swipe.SwipeableRecyclerViewTouchListener.SwipeListener
    public void onDismissedBySwipeRight(RecyclerView recyclerView, int[] iArr) {
        for (int i : iArr) {
            this.mAdapter.removeAt(i);
        }
        this.mAdapter.notifyDataSetChanged();
    }
}
