package com.nhaarman.listviewanimations.itemmanipulation.dragdrop;

import android.widget.AbsListView;
import com.nhaarman.listviewanimations.util.ListViewWrapper;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public interface DragAndDropListViewWrapper extends ListViewWrapper {
    int computeVerticalScrollExtent();

    int computeVerticalScrollOffset();

    int computeVerticalScrollRange();

    int pointToPosition(int i, int i2);

    void setOnScrollListener(AbsListView.OnScrollListener onScrollListener);
}
