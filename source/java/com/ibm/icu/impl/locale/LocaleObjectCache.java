package com.ibm.icu.impl.locale;

import java.lang.ref.ReferenceQueue;
import java.lang.ref.SoftReference;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public abstract class LocaleObjectCache<K, V> {
    private ConcurrentHashMap<K, CacheEntry<K, V>> _map;
    private ReferenceQueue<V> _queue;

    private static class CacheEntry<K, V> extends SoftReference<V> {
        private K _key;

        CacheEntry(K k, V v, ReferenceQueue<V> referenceQueue) {
            super(v, referenceQueue);
            this._key = k;
        }

        K getKey() {
            return this._key;
        }
    }

    public LocaleObjectCache() {
        this(16, 0.75f, 16);
    }

    public LocaleObjectCache(int i, float f, int i2) {
        this._queue = new ReferenceQueue<>();
        this._map = new ConcurrentHashMap<>(i, f, i2);
    }

    private void cleanStaleEntries() {
        while (true) {
            CacheEntry cacheEntry = (CacheEntry) this._queue.poll();
            if (cacheEntry == null) {
                return;
            } else {
                this._map.remove(cacheEntry.getKey());
            }
        }
    }

    protected abstract V createObject(K k);

    public V get(K k) {
        cleanStaleEntries();
        CacheEntry<K, V> cacheEntry = this._map.get(k);
        V vCreateObject = cacheEntry != null ? cacheEntry.get() : null;
        if (vCreateObject == null) {
            K kNormalizeKey = normalizeKey(k);
            if (kNormalizeKey == null) {
                return null;
            }
            CacheEntry<K, V> cacheEntry2 = this._map.get(kNormalizeKey);
            if (cacheEntry2 != null) {
                vCreateObject = cacheEntry2.get();
            }
            if (vCreateObject != null) {
                return vCreateObject;
            }
            vCreateObject = createObject(kNormalizeKey);
            if (vCreateObject == null) {
                return null;
            }
            this._map.put(kNormalizeKey, new CacheEntry<>(kNormalizeKey, vCreateObject, this._queue));
            cleanStaleEntries();
        }
        return vCreateObject;
    }

    protected K normalizeKey(K k) {
        return k;
    }
}
