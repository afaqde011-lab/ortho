package com.marshalchen.ultimaterecyclerview.expanx.Util;

import com.marshalchen.ultimaterecyclerview.expanx.ExpandableItemData;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public interface ParentVH<bindData extends ExpandableItemData> {
    void bindView(bindData binddata, int i, ItemDataClickListener itemDataClickListener);

    int closeDegree();

    void onParentItemClick(String str);

    int openDegree();

    void rotationExpandIcon(float f, float f2);
}
