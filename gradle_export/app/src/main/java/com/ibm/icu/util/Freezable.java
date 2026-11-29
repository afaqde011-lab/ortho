package com.ibm.icu.util;

/* JADX INFO: loaded from: classes5.dex */
public interface Freezable<T> extends Cloneable {
    T cloneAsThawed();

    T freeze();

    boolean isFrozen();
}
