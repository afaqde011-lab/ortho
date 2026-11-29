package org.apache.http.pool;

import java.io.IOException;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface ConnFactory<T, C> {
    C create(T t) throws IOException;
}
