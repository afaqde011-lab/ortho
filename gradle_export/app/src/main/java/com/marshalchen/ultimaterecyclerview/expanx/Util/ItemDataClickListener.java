package com.marshalchen.ultimaterecyclerview.expanx.Util;

import com.marshalchen.ultimaterecyclerview.expanx.ExpandableItemData;

/* JADX INFO: loaded from: classes5.dex */
public interface ItemDataClickListener<T extends ExpandableItemData> {
    void onExpandChildren(T t);

    void onHideChildren(T t);
}
