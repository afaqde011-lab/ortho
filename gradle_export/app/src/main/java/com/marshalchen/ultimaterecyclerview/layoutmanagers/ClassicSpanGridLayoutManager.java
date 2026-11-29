package com.marshalchen.ultimaterecyclerview.layoutmanagers;

import android.content.Context;
import androidx.recyclerview.widget.GridLayoutManager;
import com.marshalchen.ultimaterecyclerview.UltimateViewAdapter;
import com.marshalchen.ultimaterecyclerview.quickAdapter.easyRegularAdapter;

/* JADX INFO: loaded from: classes5.dex */
public class ClassicSpanGridLayoutManager extends GridLayoutManager {
    public static final int DEFAULT = -1;
    public static final int NEWSPAGE = 2;
    public static final int VIDEOPOST = 1;
    private GridLayoutManager.SpanSizeLookup m;
    private final UltimateViewAdapter mAdapter;
    private int mode;

    protected int onGetSpeanSize(int i) {
        int itemViewType;
        int i2 = this.mode;
        if (i2 == 2) {
            UltimateViewAdapter ultimateViewAdapter = this.mAdapter;
            if ((ultimateViewAdapter instanceof easyRegularAdapter) && ((itemViewType = ultimateViewAdapter.getItemViewType(i)) == 2 || itemViewType == 1 || i == 0)) {
                return getSpanCount();
            }
        } else if (i2 == -1) {
            UltimateViewAdapter ultimateViewAdapter2 = this.mAdapter;
            if (ultimateViewAdapter2 instanceof easyRegularAdapter) {
                easyRegularAdapter easyregularadapter = (easyRegularAdapter) ultimateViewAdapter2;
                if (easyregularadapter.getItemViewType(i) == 2) {
                    return getSpanCount();
                }
                if (easyregularadapter.getItemViewType(i) == 1) {
                    return getSpanCount();
                }
                easyregularadapter.getItemViewType(i);
            }
        }
        return 1;
    }

    public ClassicSpanGridLayoutManager(Context context, int i, easyRegularAdapter easyregularadapter) {
        super(context, i);
        this.mode = -1;
        GridLayoutManager.SpanSizeLookup spanSizeLookup = new GridLayoutManager.SpanSizeLookup() { // from class: com.marshalchen.ultimaterecyclerview.layoutmanagers.ClassicSpanGridLayoutManager.1
            @Override // androidx.recyclerview.widget.GridLayoutManager.SpanSizeLookup
            public int getSpanGroupIndex(int i2, int i3) {
                return super.getSpanGroupIndex(i2, i3);
            }

            @Override // androidx.recyclerview.widget.GridLayoutManager.SpanSizeLookup
            public int getSpanSize(int i2) {
                return ClassicSpanGridLayoutManager.this.onGetSpeanSize(i2);
            }
        };
        this.m = spanSizeLookup;
        this.mAdapter = easyregularadapter;
        setSpanSizeLookup(spanSizeLookup);
    }

    public ClassicSpanGridLayoutManager(Context context, int i, int i2, int i3, easyRegularAdapter easyregularadapter) {
        super(context, i, i3, false);
        this.mode = -1;
        GridLayoutManager.SpanSizeLookup spanSizeLookup = new GridLayoutManager.SpanSizeLookup() { // from class: com.marshalchen.ultimaterecyclerview.layoutmanagers.ClassicSpanGridLayoutManager.1
            @Override // androidx.recyclerview.widget.GridLayoutManager.SpanSizeLookup
            public int getSpanGroupIndex(int i4, int i5) {
                return super.getSpanGroupIndex(i4, i5);
            }

            @Override // androidx.recyclerview.widget.GridLayoutManager.SpanSizeLookup
            public int getSpanSize(int i4) {
                return ClassicSpanGridLayoutManager.this.onGetSpeanSize(i4);
            }
        };
        this.m = spanSizeLookup;
        this.mAdapter = easyregularadapter;
        setSpanSizeLookup(spanSizeLookup);
        if (i2 > 0) {
            this.mode = i2;
        }
    }

    public ClassicSpanGridLayoutManager(Context context, int i, int i2, easyRegularAdapter easyregularadapter) {
        super(context, i);
        this.mode = -1;
        GridLayoutManager.SpanSizeLookup spanSizeLookup = new GridLayoutManager.SpanSizeLookup() { // from class: com.marshalchen.ultimaterecyclerview.layoutmanagers.ClassicSpanGridLayoutManager.1
            @Override // androidx.recyclerview.widget.GridLayoutManager.SpanSizeLookup
            public int getSpanGroupIndex(int i4, int i5) {
                return super.getSpanGroupIndex(i4, i5);
            }

            @Override // androidx.recyclerview.widget.GridLayoutManager.SpanSizeLookup
            public int getSpanSize(int i4) {
                return ClassicSpanGridLayoutManager.this.onGetSpeanSize(i4);
            }
        };
        this.m = spanSizeLookup;
        this.mAdapter = easyregularadapter;
        setSpanSizeLookup(spanSizeLookup);
        this.mode = i2;
    }
}
