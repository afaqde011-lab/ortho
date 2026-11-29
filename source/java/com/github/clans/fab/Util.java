package com.github.clans.fab;

import android.content.Context;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
final class Util {
    private Util() {
    }

    static int dpToPx(Context context, float f) {
        return Math.round(f * context.getResources().getDisplayMetrics().density);
    }

    static boolean hasJellyBean() {
        return true;
    }

    static boolean hasLollipop() {
        return true;
    }
}
