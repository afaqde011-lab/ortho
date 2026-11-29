package com.ibm.icu.impl;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public abstract class CacheBase<K, V, D> {
    protected abstract V createInstance(K k, D d);

    public abstract V getInstance(K k, D d);
}
