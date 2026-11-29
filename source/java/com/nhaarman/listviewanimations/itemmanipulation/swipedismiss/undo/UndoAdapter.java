package com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.undo;

import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public interface UndoAdapter {
    View getUndoClickView(View view);

    View getUndoView(int i, View view, ViewGroup viewGroup);
}
