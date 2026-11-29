package com.ibm.icu.impl;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class IllegalIcuArgumentException extends IllegalArgumentException {
    private static final long serialVersionUID = 3789261542830211225L;

    public IllegalIcuArgumentException(String str) {
        super(str);
    }

    public IllegalIcuArgumentException(String str, Throwable th) {
        super(str, th);
    }

    public IllegalIcuArgumentException(Throwable th) {
        super(th);
    }

    @Override // java.lang.Throwable
    public synchronized IllegalIcuArgumentException initCause(Throwable th) {
        return (IllegalIcuArgumentException) super.initCause(th);
    }
}
