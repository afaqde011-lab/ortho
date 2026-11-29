package com.app.orsozoxi.Alarm.Bubbles;

import android.content.Context;
import android.util.AttributeSet;
import android.view.WindowManager;
import android.widget.FrameLayout;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class BubbleBaseLayout extends FrameLayout {
    private BubblesLayoutCoordinator layoutCoordinator;
    private WindowManager.LayoutParams params;
    private WindowManager windowManager;

    public BubbleBaseLayout(Context context) {
        super(context);
    }

    public BubbleBaseLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public BubbleBaseLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    BubblesLayoutCoordinator getLayoutCoordinator() {
        return this.layoutCoordinator;
    }

    public WindowManager.LayoutParams getViewParams() {
        return this.params;
    }

    WindowManager getWindowManager() {
        return this.windowManager;
    }

    public void setLayoutCoordinator(BubblesLayoutCoordinator bubblesLayoutCoordinator) {
        this.layoutCoordinator = bubblesLayoutCoordinator;
    }

    public void setViewParams(WindowManager.LayoutParams layoutParams) {
        this.params = layoutParams;
    }

    public void setWindowManager(WindowManager windowManager) {
        this.windowManager = windowManager;
    }
}
