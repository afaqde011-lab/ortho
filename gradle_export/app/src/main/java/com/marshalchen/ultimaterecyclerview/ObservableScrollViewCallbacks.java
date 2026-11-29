package com.marshalchen.ultimaterecyclerview;

/* JADX INFO: loaded from: classes5.dex */
public interface ObservableScrollViewCallbacks {
    void onDownMotionEvent();

    void onScrollChanged(int i, boolean z, boolean z2);

    void onUpOrCancelMotionEvent(ObservableScrollState observableScrollState);
}
