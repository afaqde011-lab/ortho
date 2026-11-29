package com.marshalchen.ultimaterecyclerview.expanx.Util;

import com.marshalchen.ultimaterecyclerview.expanx.ExpandableItemData;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public interface ChildVH<bindData extends ExpandableItemData> {
    void bindView(bindData binddata, int i);

    void onChildItemClick(String str, String str2);
}
