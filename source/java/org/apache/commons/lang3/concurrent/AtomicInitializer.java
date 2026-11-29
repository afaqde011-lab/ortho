package org.apache.commons.lang3.concurrent;

import androidx.compose.animation.core.MutatorMutex$;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public abstract class AtomicInitializer<T> implements ConcurrentInitializer<T> {
    private final AtomicReference<T> reference = new AtomicReference<>();

    @Override // org.apache.commons.lang3.concurrent.ConcurrentInitializer
    public T get() throws ConcurrentException {
        T t = this.reference.get();
        if (t != null) {
            return t;
        }
        T tInitialize = initialize();
        return !MutatorMutex$.ExternalSyntheticBackportWithForwarding0.m(this.reference, (Object) null, tInitialize) ? this.reference.get() : tInitialize;
    }

    protected abstract T initialize() throws ConcurrentException;
}
