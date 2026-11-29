package com.app.orsozoxi.Views;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.widget.ScrollView;
import androidx.viewpager.widget.ViewPager;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class CustomScrollView extends ScrollView {
    ViewPager parentPager;
    float touchX;
    float touchY;

    public CustomScrollView(Context context) {
        super(context);
        this.touchX = 0.0f;
        this.touchY = 0.0f;
    }

    public CustomScrollView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.touchX = 0.0f;
        this.touchY = 0.0f;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0031  */
    @Override // android.widget.ScrollView, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.touchX = motionEvent.getX();
            this.touchY = motionEvent.getY();
            return super.onTouchEvent(motionEvent);
        }
        if (actionMasked == 1) {
            this.touchX = 0.0f;
            this.touchY = 0.0f;
        } else {
            if (actionMasked == 2) {
                if (Math.abs(this.touchX - motionEvent.getX()) < 40.0f) {
                    return super.onTouchEvent(motionEvent);
                }
                ViewPager viewPager = this.parentPager;
                if (viewPager == null) {
                    return false;
                }
                return viewPager.onTouchEvent(motionEvent);
            }
            if (actionMasked == 3) {
                this.touchX = 0.0f;
                this.touchY = 0.0f;
            }
        }
        return super.onTouchEvent(motionEvent);
    }

    public void setParentPager(ViewPager viewPager) {
        this.parentPager = viewPager;
    }
}
