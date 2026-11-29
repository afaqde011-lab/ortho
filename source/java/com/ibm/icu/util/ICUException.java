package com.ibm.icu.util;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class ICUException extends RuntimeException {
    private static final long serialVersionUID = -3067399656455755650L;

    public ICUException() {
    }

    public ICUException(String str) {
        super(str);
    }

    public ICUException(String str, Throwable th) {
        super(str, th);
    }

    public ICUException(Throwable th) {
        super(th);
    }
}
