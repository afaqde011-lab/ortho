package com.marshalchen.ultimaterecyclerview.expanx.Util;

import android.view.View;
import com.marshalchen.ultimaterecyclerview.expanx.ExpandableItemData;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class child<T extends ExpandableItemData> extends BaseViewHolder<T> implements ChildVH<T> {
    protected ChildClickListener listener;

    public child(View view) {
        super(view);
    }

    public void setChildListener(ChildClickListener childClickListener) {
        this.listener = childClickListener;
    }
}
