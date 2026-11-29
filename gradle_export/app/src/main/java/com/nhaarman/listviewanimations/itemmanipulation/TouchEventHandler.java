package com.nhaarman.listviewanimations.itemmanipulation;

import android.view.MotionEvent;

/* JADX INFO: loaded from: classes5.dex */
public interface TouchEventHandler {
    boolean isInteracting();

    boolean onTouchEvent(MotionEvent motionEvent);
}
