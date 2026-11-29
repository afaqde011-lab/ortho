package org.apache.commons.lang3.concurrent;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface Computable<I, O> {
    O compute(I i) throws InterruptedException;
}
