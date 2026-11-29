package com.marshalchen.ultimaterecyclerview;

import android.view.ViewGroup;

/* JADX INFO: loaded from: classes5.dex */
public interface Scrollable {
    int getCurrentScrollY();

    void scrollVerticallyTo(int i);

    void setScrollViewCallbacks(ObservableScrollViewCallbacks observableScrollViewCallbacks);

    void setTouchInterceptionViewGroup(ViewGroup viewGroup);
}
