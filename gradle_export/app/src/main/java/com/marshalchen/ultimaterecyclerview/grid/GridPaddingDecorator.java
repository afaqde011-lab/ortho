package com.marshalchen.ultimaterecyclerview.grid;

import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: loaded from: classes5.dex */
public class GridPaddingDecorator extends RecyclerView.ItemDecoration {
    private int mHPadding;
    private int mSpanCt;
    private int mVPadding;

    public GridPaddingDecorator(int i, int i2, int i3) {
        this.mSpanCt = i3;
        this.mVPadding = i;
        this.mHPadding = i2;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.ItemDecoration
    public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
        int childAdapterPosition = recyclerView.getChildAdapterPosition(view);
        if (childAdapterPosition < recyclerView.getAdapter().getItemCount() - this.mSpanCt) {
            rect.bottom = this.mVPadding;
        }
        int i = this.mSpanCt;
        if (childAdapterPosition % i < i - 1) {
            rect.right = this.mHPadding;
        }
    }
}
