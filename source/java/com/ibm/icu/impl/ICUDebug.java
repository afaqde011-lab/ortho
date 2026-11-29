package com.ibm.icu.impl;

import com.facebook.internal.ServerProtocol;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public final class ICUDebug {
    private static boolean debug;
    private static boolean help;
    private static String params;

    static {
        try {
            params = System.getProperty("ICUDebug");
        } catch (SecurityException unused) {
        }
        String str = params;
        boolean z = true;
        boolean z2 = str != null;
        debug = z2;
        if (!z2 || (!str.equals("") && params.indexOf("help") == -1)) {
            z = false;
        }
        help = z;
        if (debug) {
            System.out.println("\nICUDebug=" + params);
        }
    }

    public static boolean enabled() {
        return debug;
    }

    public static boolean enabled(String str) {
        boolean z = false;
        if (debug) {
            z = params.indexOf(str) != -1;
            if (help) {
                System.out.println("\nICUDebug.enabled(" + str + ") = " + z);
            }
        }
        return z;
    }

    public static String value(String str) {
        String strSubstring = "false";
        if (debug) {
            int iIndexOf = params.indexOf(str);
            if (iIndexOf != -1) {
                int length = iIndexOf + str.length();
                if (params.length() <= length || params.charAt(length) != '=') {
                    strSubstring = ServerProtocol.DIALOG_RETURN_SCOPES_TRUE;
                } else {
                    int i = length + 1;
                    int iIndexOf2 = params.indexOf(",", i);
                    String str2 = params;
                    if (iIndexOf2 == -1) {
                        iIndexOf2 = str2.length();
                    }
                    strSubstring = str2.substring(i, iIndexOf2);
                }
            }
            if (help) {
                System.out.println("\nICUDebug.value(" + str + ") = " + strSubstring);
            }
        }
        return strSubstring;
    }
}
