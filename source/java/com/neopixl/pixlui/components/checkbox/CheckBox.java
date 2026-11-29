package com.neopixl.pixlui.components.checkbox;

import android.content.Context;
import android.graphics.Typeface;
import android.util.AttributeSet;
import com.android.export.AllCapsTransformationMethod;
import com.neopixl.pixlui.components.textview.FontFactory;
import com.neopixl.pixlui.intern.PixlUIContants;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class CheckBox extends android.widget.CheckBox {
    private static String BUTTON_ATTRIBUTE_FONT_NAME = "typeface";
    private static final String BUTTON_OS_ATTRIBUTE_TEXT_ALL_CAPS = "textAllCaps";
    private boolean mOldDeviceTextAllCaps;

    public CheckBox(Context context) {
        super(context);
        checkBoxVersion();
    }

    public CheckBox(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        checkBoxVersion();
        setCustomFont(context, attributeSet);
        if (isOldDeviceTextAllCaps()) {
            setAllCaps(context, attributeSet);
        }
    }

    public CheckBox(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        checkBoxVersion();
        setCustomFont(context, attributeSet);
        if (isOldDeviceTextAllCaps()) {
            setAllCaps(context, attributeSet);
        }
    }

    private void checkBoxVersion() {
        setOldDeviceTextAllCaps(false);
    }

    private void setAllCaps(Context context, AttributeSet attributeSet) {
        if (isInEditMode()) {
            return;
        }
        int attributeCount = attributeSet.getAttributeCount();
        boolean attributeBooleanValue = false;
        for (int i = 0; i < attributeCount; i++) {
            if (attributeSet.getAttributeName(i).equals(BUTTON_OS_ATTRIBUTE_TEXT_ALL_CAPS)) {
                attributeBooleanValue = attributeSet.getAttributeBooleanValue(i, false);
                break;
            }
        }
        if (attributeBooleanValue) {
            setAllCaps(attributeBooleanValue);
        }
    }

    private void setCustomFont(Context context, AttributeSet attributeSet) {
        String attributeValue = attributeSet.getAttributeValue(PixlUIContants.SCHEMA_URL, BUTTON_ATTRIBUTE_FONT_NAME);
        if (attributeValue != null) {
            setPaintFlags(getPaintFlags() | 192);
            setCustomFont(context, attributeValue);
        }
    }

    public boolean isOldDeviceTextAllCaps() {
        return this.mOldDeviceTextAllCaps;
    }

    @Override // android.widget.TextView
    public void setAllCaps(boolean z) {
        if (!isOldDeviceTextAllCaps()) {
            super.setAllCaps(z);
        } else if (z) {
            setTransformationMethod(new AllCapsTransformationMethod(getContext()));
        } else {
            setTransformationMethod(null);
        }
    }

    public boolean setCustomFont(Context context, String str) {
        Typeface font = FontFactory.getInstance(context).getFont(str);
        if (font == null) {
            return false;
        }
        setTypeface(font);
        return true;
    }

    public void setOldDeviceTextAllCaps(boolean z) {
        this.mOldDeviceTextAllCaps = z;
    }
}
