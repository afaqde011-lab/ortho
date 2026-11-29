package com.google.android.material.resources;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.os.Build;
import androidx.compose.ui.platform.HapticDefaults$;
import androidx.core.content.ContextCompat$;
import androidx.core.math.MathUtils;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class TypefaceUtils {
    private TypefaceUtils() {
    }

    public static Typeface maybeCopyWithFontWeightAdjustment(Context context, Typeface typeface) {
        return maybeCopyWithFontWeightAdjustment(context.getResources().getConfiguration(), typeface);
    }

    public static Typeface maybeCopyWithFontWeightAdjustment(Configuration configuration, Typeface typeface) {
        if (Build.VERSION.SDK_INT < 31 || HapticDefaults$.ExternalSyntheticApiModelOutline0.m(configuration) == Integer.MAX_VALUE || HapticDefaults$.ExternalSyntheticApiModelOutline0.m(configuration) == 0 || typeface == null) {
            return null;
        }
        return ContextCompat$.ExternalSyntheticApiModelOutline0.m(typeface, MathUtils.clamp(typeface.getWeight() + HapticDefaults$.ExternalSyntheticApiModelOutline0.m(configuration), 1, 1000), typeface.isItalic());
    }
}
