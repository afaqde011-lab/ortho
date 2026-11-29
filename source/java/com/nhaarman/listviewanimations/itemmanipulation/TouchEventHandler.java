package com.nhaarman.listviewanimations.itemmanipulation;

import android.view.MotionEvent;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public interface TouchEventHandler {
    boolean isInteracting();

    boolean onTouchEvent(MotionEvent motionEvent);
}
