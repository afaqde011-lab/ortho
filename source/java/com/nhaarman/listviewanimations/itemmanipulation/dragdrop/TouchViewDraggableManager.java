package com.nhaarman.listviewanimations.itemmanipulation.dragdrop;

import android.view.View;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class TouchViewDraggableManager implements DraggableManager {
    private final int mTouchViewResId;

    public TouchViewDraggableManager(int i) {
        this.mTouchViewResId = i;
    }

    @Override // com.nhaarman.listviewanimations.itemmanipulation.dragdrop.DraggableManager
    public boolean isDraggable(View view, int i, float f, float f2) {
        View viewFindViewById = view.findViewById(this.mTouchViewResId);
        if (viewFindViewById != null) {
            boolean z = ((float) viewFindViewById.getLeft()) <= f && ((float) viewFindViewById.getRight()) >= f;
            boolean z2 = ((float) viewFindViewById.getTop()) <= f2 && ((float) viewFindViewById.getBottom()) >= f2;
            if (z && z2) {
                return true;
            }
        }
        return false;
    }
}
