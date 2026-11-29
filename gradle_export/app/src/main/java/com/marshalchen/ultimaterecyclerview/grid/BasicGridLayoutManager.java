package com.marshalchen.ultimaterecyclerview.grid;

import android.content.Context;
import androidx.recyclerview.widget.GridLayoutManager;
import com.marshalchen.ultimaterecyclerview.UltimateViewAdapter;

/* JADX INFO: loaded from: classes5.dex */
public class BasicGridLayoutManager extends GridLayoutManager {
    protected int headerSpan;
    private final UltimateViewAdapter mAdapter;
    protected GridLayoutManager.SpanSizeLookup mSpanSizeLookUp;

    protected int getNormalSpanCount(int i) {
        return 1;
    }

    protected int getSpanInterval(int i) {
        if (i % (getSpanCount() * 10) == 0) {
            return getSpanCount();
        }
        return 1;
    }

    protected int getHeaderSpanCount(int i) {
        return this.headerSpan;
    }

    protected GridLayoutManager.SpanSizeLookup decideSpanSizeCal() {
        return this.mSpanSizeLookUp;
    }

    public BasicGridLayoutManager(Context context, int i, UltimateViewAdapter ultimateViewAdapter) {
        super(context, i);
        this.headerSpan = 2;
        this.mSpanSizeLookUp = new GridLayoutManager.SpanSizeLookup() { // from class: com.marshalchen.ultimaterecyclerview.grid.BasicGridLayoutManager.1
            @Override // androidx.recyclerview.widget.GridLayoutManager.SpanSizeLookup
            public int getSpanSize(int i2) {
                if (BasicGridLayoutManager.this.mAdapter.getItemViewType(i2) != 2) {
                    if (BasicGridLayoutManager.this.mAdapter.getItemViewType(i2) == 1) {
                        return BasicGridLayoutManager.this.getSpanCount();
                    }
                    return BasicGridLayoutManager.this.getNormalSpanCount(i2);
                }
                return BasicGridLayoutManager.this.getSpanCount();
            }
        };
        this.mAdapter = ultimateViewAdapter;
        setSpanSizeLookup(decideSpanSizeCal());
    }

    public BasicGridLayoutManager(Context context, int i, int i2, boolean z, UltimateViewAdapter ultimateViewAdapter) {
        super(context, i, i2, z);
        this.headerSpan = 2;
        this.mSpanSizeLookUp = new GridLayoutManager.SpanSizeLookup() { // from class: com.marshalchen.ultimaterecyclerview.grid.BasicGridLayoutManager.1
            @Override // androidx.recyclerview.widget.GridLayoutManager.SpanSizeLookup
            public int getSpanSize(int i3) {
                if (BasicGridLayoutManager.this.mAdapter.getItemViewType(i3) != 2) {
                    if (BasicGridLayoutManager.this.mAdapter.getItemViewType(i3) == 1) {
                        return BasicGridLayoutManager.this.getSpanCount();
                    }
                    return BasicGridLayoutManager.this.getNormalSpanCount(i3);
                }
                return BasicGridLayoutManager.this.getSpanCount();
            }
        };
        this.mAdapter = ultimateViewAdapter;
        setSpanSizeLookup(decideSpanSizeCal());
    }
}
