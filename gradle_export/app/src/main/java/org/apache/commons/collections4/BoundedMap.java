package org.apache.commons.collections4;

/* JADX INFO: loaded from: classes6.dex */
public interface BoundedMap<K, V> extends IterableMap<K, V> {
    boolean isFull();

    int maxSize();
}
