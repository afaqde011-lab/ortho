package com.getbase.floatingactionbutton;

import android.graphics.Rect;
import android.view.MotionEvent;
import android.view.TouchDelegate;
import android.view.View;
import java.util.ArrayList;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class TouchDelegateGroup extends TouchDelegate {
    private static final Rect USELESS_HACKY_RECT = new Rect();
    private TouchDelegate mCurrentTouchDelegate;
    private boolean mEnabled;
    private final ArrayList<TouchDelegate> mTouchDelegates;

    public TouchDelegateGroup(View view) {
        super(USELESS_HACKY_RECT, view);
        this.mTouchDelegates = new ArrayList<>();
    }

    public void addTouchDelegate(TouchDelegate touchDelegate) {
        this.mTouchDelegates.add(touchDelegate);
    }

    public void clearTouchDelegates() {
        this.mTouchDelegates.clear();
        this.mCurrentTouchDelegate = null;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x001a  */
    @Override // android.view.TouchDelegate
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (!this.mEnabled) {
            return false;
        }
        int action = motionEvent.getAction();
        TouchDelegate touchDelegate = null;
        if (action == 0) {
            for (int i = 0; i < this.mTouchDelegates.size(); i++) {
                TouchDelegate touchDelegate2 = this.mTouchDelegates.get(i);
                if (touchDelegate2.onTouchEvent(motionEvent)) {
                    this.mCurrentTouchDelegate = touchDelegate2;
                    return true;
                }
            }
        } else if (action == 1) {
            TouchDelegate touchDelegate3 = this.mCurrentTouchDelegate;
            this.mCurrentTouchDelegate = null;
            touchDelegate = touchDelegate3;
        } else if (action == 2) {
            touchDelegate = this.mCurrentTouchDelegate;
        } else if (action == 3) {
            TouchDelegate touchDelegate4 = this.mCurrentTouchDelegate;
            this.mCurrentTouchDelegate = null;
            touchDelegate = touchDelegate4;
        }
        return touchDelegate != null && touchDelegate.onTouchEvent(motionEvent);
    }

    public void removeTouchDelegate(TouchDelegate touchDelegate) {
        this.mTouchDelegates.remove(touchDelegate);
        if (this.mCurrentTouchDelegate == touchDelegate) {
            this.mCurrentTouchDelegate = null;
        }
    }

    public void setEnabled(boolean z) {
        this.mEnabled = z;
    }
}
