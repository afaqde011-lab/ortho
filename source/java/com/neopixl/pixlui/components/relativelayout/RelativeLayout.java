package com.neopixl.pixlui.components.relativelayout;

import android.content.Context;
import android.graphics.Canvas;
import android.util.AttributeSet;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class RelativeLayout extends android.widget.RelativeLayout {
    private static final String RELATIVE_LAYOUT_OS_ATTRIBUTE_TEXT_ALPHA = "alpha";
    private float mAlpha;
    private boolean mOldDeviceTextAlpha;

    public RelativeLayout(Context context) {
        super(context);
        this.mAlpha = 1.0f;
        editTextVersion();
    }

    public RelativeLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mAlpha = 1.0f;
        editTextVersion();
        if (isOldDeviceTextAlpha()) {
            setAlpha(context, attributeSet);
        }
    }

    public RelativeLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mAlpha = 1.0f;
        editTextVersion();
        if (isOldDeviceTextAlpha()) {
            setAlpha(context, attributeSet);
        }
    }

    private void editTextVersion() {
        setOldDeviceTextAlpha(false);
    }

    private void setAlpha(Context context, AttributeSet attributeSet) {
        float attributeFloatValue;
        if (isInEditMode()) {
            return;
        }
        int attributeCount = attributeSet.getAttributeCount();
        int i = 0;
        while (true) {
            if (i >= attributeCount) {
                attributeFloatValue = 1.0f;
                break;
            } else {
                if (attributeSet.getAttributeName(i).equals(RELATIVE_LAYOUT_OS_ATTRIBUTE_TEXT_ALPHA)) {
                    attributeFloatValue = attributeSet.getAttributeFloatValue(i, 1.0f);
                    break;
                }
                i++;
            }
        }
        if (attributeFloatValue != 1.0f) {
            setAlpha(attributeFloatValue);
        }
    }

    public float get_Alpha() {
        return this.mAlpha;
    }

    public boolean isOldDeviceTextAlpha() {
        return this.mOldDeviceTextAlpha;
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        Canvas canvas2;
        float f = this.mAlpha;
        if (f != 1.0f) {
            canvas2 = canvas;
            canvas2.saveLayerAlpha(0.0f, 0.0f, canvas.getWidth(), canvas.getHeight(), (int) (f * 255.0f), 4);
        } else {
            canvas2 = canvas;
        }
        super.onDraw(canvas2);
    }

    @Override // android.view.View
    public void setAlpha(float f) {
        if (isOldDeviceTextAlpha()) {
            set_Alpha(f);
        } else {
            super.setAlpha(f);
        }
    }

    public void setOldDeviceTextAlpha(boolean z) {
        this.mOldDeviceTextAlpha = z;
    }

    public void set_Alpha(float f) {
        this.mAlpha = f;
    }
}
