package com.ibm.icu.impl;

import com.huawei.hms.framework.common.ContainerUtils;
import java.util.Map;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class ImmutableEntry<K, V> implements Map.Entry<K, V> {
    final K k;
    final V v;

    ImmutableEntry(K k, V v) {
        this.k = k;
        this.v = v;
    }

    @Override // java.util.Map.Entry
    public boolean equals(Object obj) {
        try {
            Map.Entry entry = (Map.Entry) obj;
            return UnicodeMap.areEqual(entry.getKey(), this.k) && UnicodeMap.areEqual(entry.getValue(), this.v);
        } catch (ClassCastException unused) {
        }
    }

    @Override // java.util.Map.Entry
    public K getKey() {
        return this.k;
    }

    @Override // java.util.Map.Entry
    public V getValue() {
        return this.v;
    }

    @Override // java.util.Map.Entry
    public int hashCode() {
        K k = this.k;
        int iHashCode = k == null ? 0 : k.hashCode();
        V v = this.v;
        return iHashCode ^ (v != null ? v.hashCode() : 0);
    }

    @Override // java.util.Map.Entry
    public V setValue(V v) {
        throw new UnsupportedOperationException();
    }

    public String toString() {
        return this.k + ContainerUtils.KEY_VALUE_DELIMITER + this.v;
    }
}
