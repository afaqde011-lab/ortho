package com.ibm.icu.impl;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class Assert {
    public static void assrt(String str, boolean z) {
        if (z) {
            return;
        }
        throw new IllegalStateException("assert '" + str + "' failed");
    }

    public static void assrt(boolean z) {
        if (!z) {
            throw new IllegalStateException("assert failed");
        }
    }

    public static void fail(Exception exc) {
        fail(exc.toString());
    }

    public static void fail(String str) {
        throw new IllegalStateException("failure '" + str + "'");
    }
}
