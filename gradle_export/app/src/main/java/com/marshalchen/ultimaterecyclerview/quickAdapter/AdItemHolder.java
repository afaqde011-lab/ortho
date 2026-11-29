package com.marshalchen.ultimaterecyclerview.quickAdapter;

import android.view.View;
import com.marshalchen.ultimaterecyclerview.UltimateRecyclerviewViewHolder;

/* JADX INFO: loaded from: classes5.dex */
public abstract class AdItemHolder extends UltimateRecyclerviewViewHolder {
    private final int innerType;

    protected abstract void bindAd(View view);

    protected abstract void bindNormal(View view);

    public AdItemHolder(View view, int i) {
        super(view);
        this.innerType = i;
        if (i == 0) {
            bindNormal(view);
        } else if (i == 4) {
            bindAd(view);
        }
    }
}
