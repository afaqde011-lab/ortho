package com.ibm.icu.message2;

import com.ibm.icu.util.ULocale;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
@Deprecated
public enum Directionality {
    UNKNOWN,
    LTR,
    RTL,
    AUTO,
    INHERIT;

    @Deprecated
    public static Directionality of(ULocale uLocale) {
        if (uLocale == null) {
            return INHERIT;
        }
        return uLocale.isRightToLeft() ? RTL : LTR;
    }
}
