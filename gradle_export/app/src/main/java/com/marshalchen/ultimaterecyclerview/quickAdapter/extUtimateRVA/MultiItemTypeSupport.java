package com.marshalchen.ultimaterecyclerview.quickAdapter.extUtimateRVA;

/* JADX INFO: loaded from: classes5.dex */
public interface MultiItemTypeSupport<T> {
    int getItemViewType(int i, T t);

    int getLayoutId(int i, T t);

    int getViewTypeCount();
}
