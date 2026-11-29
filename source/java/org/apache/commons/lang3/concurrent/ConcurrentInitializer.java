package org.apache.commons.lang3.concurrent;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface ConcurrentInitializer<T> {
    T get() throws ConcurrentException;
}
