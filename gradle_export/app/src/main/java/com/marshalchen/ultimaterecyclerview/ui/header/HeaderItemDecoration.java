package com.marshalchen.ultimaterecyclerview.ui.header;

import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.StaggeredGridLayoutManager;

/* JADX INFO: loaded from: classes5.dex */
public class HeaderItemDecoration extends RecyclerView.ItemDecoration {
    private int mHeaderHeight;
    private int mNumberOfChildren;
    private boolean mReversed;

    public HeaderItemDecoration(RecyclerView.LayoutManager layoutManager, int i, boolean z) {
        if (layoutManager.getClass() == LinearLayoutManager.class) {
            this.mNumberOfChildren = 1;
        } else if (layoutManager.getClass() == GridLayoutManager.class) {
            this.mNumberOfChildren = ((GridLayoutManager) layoutManager).getSpanCount();
        } else if (layoutManager instanceof StaggeredGridLayoutManager) {
            this.mNumberOfChildren = ((StaggeredGridLayoutManager) layoutManager).getSpanCount();
        }
        this.mHeaderHeight = i;
        this.mReversed = z;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.ItemDecoration
    public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
        super.getItemOffsets(rect, view, recyclerView, state);
        int i = recyclerView.getChildLayoutPosition(view) < this.mNumberOfChildren ? this.mHeaderHeight : 0;
        if (this.mReversed) {
            rect.bottom = i;
        } else {
            rect.top = i;
        }
    }
}
