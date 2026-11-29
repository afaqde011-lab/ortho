package com.sun.mail.iap;

import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public interface Literal {
    int size();

    void writeTo(OutputStream outputStream) throws IOException;
}
