package com.ibm.icu.impl.coll;

import com.ibm.icu.impl.ICUData;
import com.ibm.icu.impl.ICUResourceBundle;
import com.ibm.icu.util.ULocale;
import com.ibm.icu.util.UResourceBundle;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public final class CollationLoader {
    private static volatile String rootRules;

    private static final class ASCII {
        private ASCII() {
        }

        static String toLowerCase(String str) {
            int i = 0;
            while (i < str.length()) {
                char cCharAt = str.charAt(i);
                if ('A' > cCharAt || cCharAt > 'Z') {
                    i++;
                } else {
                    StringBuilder sb = new StringBuilder(str.length());
                    sb.append((CharSequence) str, 0, i);
                    sb.append((char) (cCharAt + ' '));
                    while (true) {
                        i++;
                        if (i >= str.length()) {
                            return sb.toString();
                        }
                        char cCharAt2 = str.charAt(i);
                        if ('A' <= cCharAt2 && cCharAt2 <= 'Z') {
                            cCharAt2 = (char) (cCharAt2 + ' ');
                        }
                        sb.append(cCharAt2);
                    }
                }
            }
            return str;
        }
    }

    private CollationLoader() {
    }

    private static final UResourceBundle findWithFallback(UResourceBundle uResourceBundle, String str) {
        return ((ICUResourceBundle) uResourceBundle).findWithFallback(str);
    }

    public static String getRootRules() {
        loadRootRules();
        return rootRules;
    }

    private static void loadRootRules() {
        if (rootRules != null) {
            return;
        }
        synchronized (CollationLoader.class) {
            if (rootRules == null) {
                rootRules = UResourceBundle.getBundleInstance(ICUData.ICU_COLLATION_BASE_NAME, ULocale.ROOT).getString("UCARules");
            }
        }
    }

    static String loadRules(ULocale uLocale, String str) {
        return ((ICUResourceBundle) UResourceBundle.getBundleInstance(ICUData.ICU_COLLATION_BASE_NAME, uLocale)).getWithFallback("collations/" + ASCII.toLowerCase(str)).getString("Sequence");
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.util.ICUException */
    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.util.ICUUncheckedIOException */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x00b9, code lost:
    
        if (r11.equals("standard") != false) goto L69;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static com.ibm.icu.impl.coll.CollationTailoring loadTailoring(com.ibm.icu.util.ULocale r11, com.ibm.icu.util.Output<com.ibm.icu.util.ULocale> r12) throws com.ibm.icu.util.ICUException, com.ibm.icu.util.ICUUncheckedIOException {
        /*
            Method dump skipped, instruction units count: 307
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ibm.icu.impl.coll.CollationLoader.loadTailoring(com.ibm.icu.util.ULocale, com.ibm.icu.util.Output):com.ibm.icu.impl.coll.CollationTailoring");
    }
}
