package org.apache.commons.collections4.map;

import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.Serializable;
import java.util.Iterator;
import java.util.Map;
import org.apache.commons.collections4.MapIterator;
import org.apache.commons.collections4.keyvalue.MultiKey;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class MultiKeyMap<K, V> extends AbstractMapDecorator<MultiKey<? extends K>, V> implements Serializable, Cloneable {
    private static final long serialVersionUID = -1788199231038721040L;

    public MultiKeyMap() {
        this(new HashedMap());
    }

    protected MultiKeyMap(AbstractHashedMap<MultiKey<? extends K>, V> abstractHashedMap) {
        super(abstractHashedMap);
        this.map = abstractHashedMap;
    }

    public static <K, V> MultiKeyMap<K, V> multiKeyMap(AbstractHashedMap<MultiKey<? extends K>, V> abstractHashedMap) {
        if (abstractHashedMap == null) {
            throw new NullPointerException("Map must not be null");
        }
        if (abstractHashedMap.size() <= 0) {
            return new MultiKeyMap<>(abstractHashedMap);
        }
        throw new IllegalArgumentException("Map must be empty");
    }

    private void readObject(ObjectInputStream objectInputStream) throws ClassNotFoundException, IOException {
        objectInputStream.defaultReadObject();
        this.map = (Map) objectInputStream.readObject();
    }

    private void writeObject(ObjectOutputStream objectOutputStream) throws IOException {
        objectOutputStream.defaultWriteObject();
        objectOutputStream.writeObject(this.map);
    }

    protected void checkKey(MultiKey<?> multiKey) {
        if (multiKey == null) {
            throw new NullPointerException("Key must not be null");
        }
    }

    public MultiKeyMap<K, V> clone() {
        try {
            return (MultiKeyMap) super.clone();
        } catch (CloneNotSupportedException unused) {
            throw new InternalError();
        }
    }

    public boolean containsKey(Object obj, Object obj2) {
        int iHash = hash(obj, obj2);
        for (AbstractHashedMap.HashEntry<K, V> hashEntry = decorated().data[decorated().hashIndex(iHash, decorated().data.length)]; hashEntry != null; hashEntry = hashEntry.next) {
            if (hashEntry.hashCode == iHash && isEqualKey(hashEntry, obj, obj2)) {
                return true;
            }
        }
        return false;
    }

    public boolean containsKey(Object obj, Object obj2, Object obj3) {
        int iHash = hash(obj, obj2, obj3);
        for (AbstractHashedMap.HashEntry<K, V> hashEntry = decorated().data[decorated().hashIndex(iHash, decorated().data.length)]; hashEntry != null; hashEntry = hashEntry.next) {
            if (hashEntry.hashCode == iHash && isEqualKey(hashEntry, obj, obj2, obj3)) {
                return true;
            }
        }
        return false;
    }

    public boolean containsKey(Object obj, Object obj2, Object obj3, Object obj4) {
        Object obj5;
        Object obj6;
        Object obj7;
        Object obj8;
        int iHash = hash(obj, obj2, obj3, obj4);
        AbstractHashedMap.HashEntry<K, V> hashEntry = decorated().data[decorated().hashIndex(iHash, decorated().data.length)];
        while (hashEntry != null) {
            if (hashEntry.hashCode == iHash) {
                obj5 = obj;
                obj6 = obj2;
                obj7 = obj3;
                obj8 = obj4;
                if (isEqualKey(hashEntry, obj5, obj6, obj7, obj8)) {
                    return true;
                }
            } else {
                obj5 = obj;
                obj6 = obj2;
                obj7 = obj3;
                obj8 = obj4;
            }
            hashEntry = hashEntry.next;
            obj = obj5;
            obj2 = obj6;
            obj3 = obj7;
            obj4 = obj8;
        }
        return false;
    }

    public boolean containsKey(Object obj, Object obj2, Object obj3, Object obj4, Object obj5) {
        Object obj6;
        int iHash = hash(obj, obj2, obj3, obj4, obj5);
        AbstractHashedMap.HashEntry<K, V> hashEntry = decorated().data[decorated().hashIndex(iHash, decorated().data.length)];
        while (hashEntry != null) {
            if (hashEntry.hashCode == iHash) {
                obj6 = obj;
                if (isEqualKey(hashEntry, obj6, obj2, obj3, obj4, obj5)) {
                    return true;
                }
            } else {
                obj6 = obj;
            }
            hashEntry = hashEntry.next;
            obj = obj6;
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // org.apache.commons.collections4.map.AbstractMapDecorator
    public AbstractHashedMap<MultiKey<? extends K>, V> decorated() {
        return (AbstractHashedMap) super.decorated();
    }

    public V get(Object obj, Object obj2) {
        int iHash = hash(obj, obj2);
        for (AbstractHashedMap.HashEntry<K, V> hashEntry = decorated().data[decorated().hashIndex(iHash, decorated().data.length)]; hashEntry != null; hashEntry = hashEntry.next) {
            if (hashEntry.hashCode == iHash && isEqualKey(hashEntry, obj, obj2)) {
                return hashEntry.getValue();
            }
        }
        return null;
    }

    public V get(Object obj, Object obj2, Object obj3) {
        int iHash = hash(obj, obj2, obj3);
        for (AbstractHashedMap.HashEntry<K, V> hashEntry = decorated().data[decorated().hashIndex(iHash, decorated().data.length)]; hashEntry != null; hashEntry = hashEntry.next) {
            if (hashEntry.hashCode == iHash && isEqualKey(hashEntry, obj, obj2, obj3)) {
                return hashEntry.getValue();
            }
        }
        return null;
    }

    public V get(Object obj, Object obj2, Object obj3, Object obj4) {
        Object obj5;
        Object obj6;
        Object obj7;
        Object obj8;
        int iHash = hash(obj, obj2, obj3, obj4);
        AbstractHashedMap.HashEntry<K, V> hashEntry = decorated().data[decorated().hashIndex(iHash, decorated().data.length)];
        while (hashEntry != null) {
            if (hashEntry.hashCode == iHash) {
                obj5 = obj;
                obj6 = obj2;
                obj7 = obj3;
                obj8 = obj4;
                if (isEqualKey(hashEntry, obj5, obj6, obj7, obj8)) {
                    return hashEntry.getValue();
                }
            } else {
                obj5 = obj;
                obj6 = obj2;
                obj7 = obj3;
                obj8 = obj4;
            }
            hashEntry = hashEntry.next;
            obj = obj5;
            obj2 = obj6;
            obj3 = obj7;
            obj4 = obj8;
        }
        return null;
    }

    public V get(Object obj, Object obj2, Object obj3, Object obj4, Object obj5) {
        Object obj6;
        int iHash = hash(obj, obj2, obj3, obj4, obj5);
        AbstractHashedMap.HashEntry<K, V> hashEntry = decorated().data[decorated().hashIndex(iHash, decorated().data.length)];
        while (hashEntry != null) {
            if (hashEntry.hashCode == iHash) {
                obj6 = obj;
                if (isEqualKey(hashEntry, obj6, obj2, obj3, obj4, obj5)) {
                    return hashEntry.getValue();
                }
            } else {
                obj6 = obj;
            }
            hashEntry = hashEntry.next;
            obj = obj6;
        }
        return null;
    }

    protected int hash(Object obj, Object obj2) {
        int iHashCode = obj != null ? obj.hashCode() : 0;
        if (obj2 != null) {
            iHashCode ^= obj2.hashCode();
        }
        int i = iHashCode + (~(iHashCode << 9));
        int i2 = i ^ (i >>> 14);
        int i3 = i2 + (i2 << 4);
        return i3 ^ (i3 >>> 10);
    }

    protected int hash(Object obj, Object obj2, Object obj3) {
        int iHashCode = obj != null ? obj.hashCode() : 0;
        if (obj2 != null) {
            iHashCode ^= obj2.hashCode();
        }
        if (obj3 != null) {
            iHashCode ^= obj3.hashCode();
        }
        int i = iHashCode + (~(iHashCode << 9));
        int i2 = i ^ (i >>> 14);
        int i3 = i2 + (i2 << 4);
        return i3 ^ (i3 >>> 10);
    }

    protected int hash(Object obj, Object obj2, Object obj3, Object obj4) {
        int iHashCode = obj != null ? obj.hashCode() : 0;
        if (obj2 != null) {
            iHashCode ^= obj2.hashCode();
        }
        if (obj3 != null) {
            iHashCode ^= obj3.hashCode();
        }
        if (obj4 != null) {
            iHashCode ^= obj4.hashCode();
        }
        int i = iHashCode + (~(iHashCode << 9));
        int i2 = i ^ (i >>> 14);
        int i3 = i2 + (i2 << 4);
        return i3 ^ (i3 >>> 10);
    }

    protected int hash(Object obj, Object obj2, Object obj3, Object obj4, Object obj5) {
        int iHashCode = obj != null ? obj.hashCode() : 0;
        if (obj2 != null) {
            iHashCode ^= obj2.hashCode();
        }
        if (obj3 != null) {
            iHashCode ^= obj3.hashCode();
        }
        if (obj4 != null) {
            iHashCode ^= obj4.hashCode();
        }
        if (obj5 != null) {
            iHashCode ^= obj5.hashCode();
        }
        int i = iHashCode + (~(iHashCode << 9));
        int i2 = i ^ (i >>> 14);
        int i3 = i2 + (i2 << 4);
        return i3 ^ (i3 >>> 10);
    }

    protected boolean isEqualKey(AbstractHashedMap.HashEntry<MultiKey<? extends K>, V> hashEntry, Object obj, Object obj2) {
        MultiKey<? extends K> key = hashEntry.getKey();
        return key.size() == 2 && (obj == key.getKey(0) || (obj != null && obj.equals(key.getKey(0)))) && (obj2 == key.getKey(1) || (obj2 != null && obj2.equals(key.getKey(1))));
    }

    protected boolean isEqualKey(AbstractHashedMap.HashEntry<MultiKey<? extends K>, V> hashEntry, Object obj, Object obj2, Object obj3) {
        MultiKey<? extends K> key = hashEntry.getKey();
        return key.size() == 3 && (obj == key.getKey(0) || (obj != null && obj.equals(key.getKey(0)))) && ((obj2 == key.getKey(1) || (obj2 != null && obj2.equals(key.getKey(1)))) && (obj3 == key.getKey(2) || (obj3 != null && obj3.equals(key.getKey(2)))));
    }

    protected boolean isEqualKey(AbstractHashedMap.HashEntry<MultiKey<? extends K>, V> hashEntry, Object obj, Object obj2, Object obj3, Object obj4) {
        MultiKey<? extends K> key = hashEntry.getKey();
        return key.size() == 4 && (obj == key.getKey(0) || (obj != null && obj.equals(key.getKey(0)))) && ((obj2 == key.getKey(1) || (obj2 != null && obj2.equals(key.getKey(1)))) && ((obj3 == key.getKey(2) || (obj3 != null && obj3.equals(key.getKey(2)))) && (obj4 == key.getKey(3) || (obj4 != null && obj4.equals(key.getKey(3))))));
    }

    protected boolean isEqualKey(AbstractHashedMap.HashEntry<MultiKey<? extends K>, V> hashEntry, Object obj, Object obj2, Object obj3, Object obj4, Object obj5) {
        MultiKey<? extends K> key = hashEntry.getKey();
        return key.size() == 5 && (obj == key.getKey(0) || (obj != null && obj.equals(key.getKey(0)))) && ((obj2 == key.getKey(1) || (obj2 != null && obj2.equals(key.getKey(1)))) && ((obj3 == key.getKey(2) || (obj3 != null && obj3.equals(key.getKey(2)))) && ((obj4 == key.getKey(3) || (obj4 != null && obj4.equals(key.getKey(3)))) && (obj5 == key.getKey(4) || (obj5 != null && obj5.equals(key.getKey(4)))))));
    }

    @Override // org.apache.commons.collections4.map.AbstractIterableMap, org.apache.commons.collections4.IterableGet
    public MapIterator<MultiKey<? extends K>, V> mapIterator() {
        return decorated().mapIterator();
    }

    public V put(K k, K k2, V v) {
        int iHash = hash(k, k2);
        int iHashIndex = decorated().hashIndex(iHash, decorated().data.length);
        for (AbstractHashedMap.HashEntry<K, V> hashEntry = decorated().data[iHashIndex]; hashEntry != null; hashEntry = hashEntry.next) {
            if (hashEntry.hashCode == iHash && isEqualKey(hashEntry, k, k2)) {
                V value = hashEntry.getValue();
                decorated().updateEntry(hashEntry, v);
                return value;
            }
        }
        decorated().addMapping(iHashIndex, iHash, new MultiKey<>(k, k2), v);
        return null;
    }

    public V put(K k, K k2, K k3, V v) {
        int iHash = hash(k, k2, k3);
        int iHashIndex = decorated().hashIndex(iHash, decorated().data.length);
        for (AbstractHashedMap.HashEntry<K, V> hashEntry = decorated().data[iHashIndex]; hashEntry != null; hashEntry = hashEntry.next) {
            if (hashEntry.hashCode == iHash && isEqualKey(hashEntry, k, k2, k3)) {
                V value = hashEntry.getValue();
                decorated().updateEntry(hashEntry, v);
                return value;
            }
        }
        decorated().addMapping(iHashIndex, iHash, new MultiKey<>(k, k2, k3), v);
        return null;
    }

    public V put(K k, K k2, K k3, K k4, V v) {
        K k5;
        K k6;
        K k7;
        K k8;
        int iHash = hash(k, k2, k3, k4);
        int iHashIndex = decorated().hashIndex(iHash, decorated().data.length);
        AbstractHashedMap.HashEntry<K, V> hashEntry = decorated().data[iHashIndex];
        while (hashEntry != null) {
            if (hashEntry.hashCode == iHash) {
                k5 = k;
                k6 = k2;
                k7 = k3;
                k8 = k4;
                if (isEqualKey(hashEntry, k5, k6, k7, k8)) {
                    V value = hashEntry.getValue();
                    decorated().updateEntry(hashEntry, v);
                    return value;
                }
            } else {
                k5 = k;
                k6 = k2;
                k7 = k3;
                k8 = k4;
            }
            hashEntry = hashEntry.next;
            k = k5;
            k2 = k6;
            k3 = k7;
            k4 = k8;
        }
        decorated().addMapping(iHashIndex, iHash, new MultiKey<>(k, k2, k3, k4), v);
        return null;
    }

    public V put(K k, K k2, K k3, K k4, K k5, V v) {
        int iHash = hash(k, k2, k3, k4, k5);
        int iHashIndex = decorated().hashIndex(iHash, decorated().data.length);
        for (AbstractHashedMap.HashEntry<K, V> hashEntry = decorated().data[iHashIndex]; hashEntry != null; hashEntry = hashEntry.next) {
            if (hashEntry.hashCode == iHash && isEqualKey(hashEntry, k, k2, k3, k4, k5)) {
                V value = hashEntry.getValue();
                decorated().updateEntry(hashEntry, v);
                return value;
            }
        }
        decorated().addMapping(iHashIndex, iHash, new MultiKey<>(k, k2, k3, k4, k5), v);
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // org.apache.commons.collections4.map.AbstractMapDecorator, java.util.Map, org.apache.commons.collections4.Put
    public V put(MultiKey<? extends K> multiKey, V v) {
        checkKey(multiKey);
        return (V) super.put(multiKey, v);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // org.apache.commons.collections4.map.AbstractMapDecorator, java.util.Map, org.apache.commons.collections4.Put
    public void putAll(Map<? extends MultiKey<? extends K>, ? extends V> map) {
        Iterator it = map.keySet().iterator();
        while (it.hasNext()) {
            checkKey((MultiKey) it.next());
        }
        super.putAll(map);
    }

    public boolean removeAll(Object obj) {
        MapIterator<MultiKey<? extends K>, V> mapIterator = mapIterator();
        boolean z = false;
        while (mapIterator.hasNext()) {
            MultiKey<? extends K> next = mapIterator.next();
            if (next.size() >= 1) {
                K key = next.getKey(0);
                if (obj == null) {
                    if (key == null) {
                        mapIterator.remove();
                        z = true;
                    }
                } else if (obj.equals(key)) {
                    mapIterator.remove();
                    z = true;
                }
            }
        }
        return z;
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0032 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:26:0x0038 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:27:0x002f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:28:0x0038 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:34:0x0006 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:36:0x0006 A[SYNTHETIC] */
    public boolean removeAll(Object obj, Object obj2) {
        K key;
        MapIterator<MultiKey<? extends K>, V> mapIterator = mapIterator();
        boolean z = false;
        while (mapIterator.hasNext()) {
            MultiKey<? extends K> next = mapIterator.next();
            if (next.size() >= 2) {
                K key2 = next.getKey(0);
                if (obj == null) {
                    if (key2 == null) {
                        key = next.getKey(1);
                        if (obj2 == null) {
                            if (key == null) {
                                mapIterator.remove();
                                z = true;
                            }
                        } else if (obj2.equals(key)) {
                            mapIterator.remove();
                            z = true;
                        }
                    }
                } else if (obj.equals(key2)) {
                    key = next.getKey(1);
                    if (obj2 == null) {
                        if (key == null) {
                            mapIterator.remove();
                            z = true;
                        }
                    } else if (obj2.equals(key)) {
                        mapIterator.remove();
                        z = true;
                    }
                }
            }
        }
        return z;
    }

    /* JADX WARN: Code duplicated, block: B:31:0x0032 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:32:0x0038 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:33:0x0042 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:34:0x0048 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:35:0x003f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:36:0x0048 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:37:0x002f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:38:0x0038 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:44:0x0006 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:45:0x0006 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:47:0x0006 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:48:0x0006 A[SYNTHETIC] */
    public boolean removeAll(Object obj, Object obj2, Object obj3) {
        K key;
        K key2;
        MapIterator<MultiKey<? extends K>, V> mapIterator = mapIterator();
        boolean z = false;
        while (mapIterator.hasNext()) {
            MultiKey<? extends K> next = mapIterator.next();
            if (next.size() >= 3) {
                K key3 = next.getKey(0);
                if (obj == null) {
                    if (key3 == null) {
                        key = next.getKey(1);
                        if (obj2 == null) {
                            if (key == null) {
                                key2 = next.getKey(2);
                                if (obj3 == null) {
                                    if (key2 == null) {
                                        mapIterator.remove();
                                        z = true;
                                    }
                                } else if (obj3.equals(key2)) {
                                    mapIterator.remove();
                                    z = true;
                                }
                            }
                        } else if (obj2.equals(key)) {
                            key2 = next.getKey(2);
                            if (obj3 == null) {
                                if (key2 == null) {
                                    mapIterator.remove();
                                    z = true;
                                }
                            } else if (obj3.equals(key2)) {
                                mapIterator.remove();
                                z = true;
                            }
                        }
                    }
                } else if (obj.equals(key3)) {
                    key = next.getKey(1);
                    if (obj2 == null) {
                        if (key == null) {
                            key2 = next.getKey(2);
                            if (obj3 == null) {
                                if (key2 == null) {
                                    mapIterator.remove();
                                    z = true;
                                }
                            } else if (obj3.equals(key2)) {
                                mapIterator.remove();
                                z = true;
                            }
                        }
                    } else if (obj2.equals(key)) {
                        key2 = next.getKey(2);
                        if (obj3 == null) {
                            if (key2 == null) {
                                mapIterator.remove();
                                z = true;
                            }
                        } else if (obj3.equals(key2)) {
                            mapIterator.remove();
                            z = true;
                        }
                    }
                }
            }
        }
        return z;
    }

    /* JADX WARN: Code duplicated, block: B:37:0x0032 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:38:0x0038 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:39:0x0042 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:40:0x0048 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:41:0x0052 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:42:0x0058 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:43:0x004f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:44:0x0058 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:45:0x003f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:46:0x0048 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:47:0x002f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:48:0x0038 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:54:0x0006 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:55:0x0006 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:56:0x0006 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:58:0x0006 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:59:0x0006 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:60:0x0006 A[SYNTHETIC] */
    public boolean removeAll(Object obj, Object obj2, Object obj3, Object obj4) {
        K key;
        K key2;
        K key3;
        MapIterator<MultiKey<? extends K>, V> mapIterator = mapIterator();
        boolean z = false;
        while (mapIterator.hasNext()) {
            MultiKey<? extends K> next = mapIterator.next();
            if (next.size() >= 4) {
                K key4 = next.getKey(0);
                if (obj == null) {
                    if (key4 == null) {
                        key = next.getKey(1);
                        if (obj2 == null) {
                            if (key == null) {
                                key2 = next.getKey(2);
                                if (obj3 == null) {
                                    if (key2 == null) {
                                        key3 = next.getKey(3);
                                        if (obj4 == null) {
                                            if (key3 == null) {
                                                mapIterator.remove();
                                                z = true;
                                            }
                                        } else if (obj4.equals(key3)) {
                                            mapIterator.remove();
                                            z = true;
                                        }
                                    }
                                } else if (obj3.equals(key2)) {
                                    key3 = next.getKey(3);
                                    if (obj4 == null) {
                                        if (key3 == null) {
                                            mapIterator.remove();
                                            z = true;
                                        }
                                    } else if (obj4.equals(key3)) {
                                        mapIterator.remove();
                                        z = true;
                                    }
                                }
                            }
                        } else if (obj2.equals(key)) {
                            key2 = next.getKey(2);
                            if (obj3 == null) {
                                if (key2 == null) {
                                    key3 = next.getKey(3);
                                    if (obj4 == null) {
                                        if (key3 == null) {
                                            mapIterator.remove();
                                            z = true;
                                        }
                                    } else if (obj4.equals(key3)) {
                                        mapIterator.remove();
                                        z = true;
                                    }
                                }
                            } else if (obj3.equals(key2)) {
                                key3 = next.getKey(3);
                                if (obj4 == null) {
                                    if (key3 == null) {
                                        mapIterator.remove();
                                        z = true;
                                    }
                                } else if (obj4.equals(key3)) {
                                    mapIterator.remove();
                                    z = true;
                                }
                            }
                        }
                    }
                } else if (obj.equals(key4)) {
                    key = next.getKey(1);
                    if (obj2 == null) {
                        if (key == null) {
                            key2 = next.getKey(2);
                            if (obj3 == null) {
                                if (key2 == null) {
                                    key3 = next.getKey(3);
                                    if (obj4 == null) {
                                        if (key3 == null) {
                                            mapIterator.remove();
                                            z = true;
                                        }
                                    } else if (obj4.equals(key3)) {
                                        mapIterator.remove();
                                        z = true;
                                    }
                                }
                            } else if (obj3.equals(key2)) {
                                key3 = next.getKey(3);
                                if (obj4 == null) {
                                    if (key3 == null) {
                                        mapIterator.remove();
                                        z = true;
                                    }
                                } else if (obj4.equals(key3)) {
                                    mapIterator.remove();
                                    z = true;
                                }
                            }
                        }
                    } else if (obj2.equals(key)) {
                        key2 = next.getKey(2);
                        if (obj3 == null) {
                            if (key2 == null) {
                                key3 = next.getKey(3);
                                if (obj4 == null) {
                                    if (key3 == null) {
                                        mapIterator.remove();
                                        z = true;
                                    }
                                } else if (obj4.equals(key3)) {
                                    mapIterator.remove();
                                    z = true;
                                }
                            }
                        } else if (obj3.equals(key2)) {
                            key3 = next.getKey(3);
                            if (obj4 == null) {
                                if (key3 == null) {
                                    mapIterator.remove();
                                    z = true;
                                }
                            } else if (obj4.equals(key3)) {
                                mapIterator.remove();
                                z = true;
                            }
                        }
                    }
                }
            }
        }
        return z;
    }

    public V removeMultiKey(Object obj, Object obj2) {
        int iHash = hash(obj, obj2);
        int iHashIndex = decorated().hashIndex(iHash, decorated().data.length);
        AbstractHashedMap.HashEntry<K, V> hashEntry = null;
        for (AbstractHashedMap.HashEntry<K, V> hashEntry2 = decorated().data[iHashIndex]; hashEntry2 != null; hashEntry2 = hashEntry2.next) {
            if (hashEntry2.hashCode == iHash && isEqualKey(hashEntry2, obj, obj2)) {
                V value = hashEntry2.getValue();
                decorated().removeMapping(hashEntry2, iHashIndex, hashEntry);
                return value;
            }
            hashEntry = hashEntry2;
        }
        return null;
    }

    public V removeMultiKey(Object obj, Object obj2, Object obj3) {
        int iHash = hash(obj, obj2, obj3);
        int iHashIndex = decorated().hashIndex(iHash, decorated().data.length);
        AbstractHashedMap.HashEntry<K, V> hashEntry = null;
        for (AbstractHashedMap.HashEntry<K, V> hashEntry2 = decorated().data[iHashIndex]; hashEntry2 != null; hashEntry2 = hashEntry2.next) {
            if (hashEntry2.hashCode == iHash && isEqualKey(hashEntry2, obj, obj2, obj3)) {
                V value = hashEntry2.getValue();
                decorated().removeMapping(hashEntry2, iHashIndex, hashEntry);
                return value;
            }
            hashEntry = hashEntry2;
        }
        return null;
    }

    public V removeMultiKey(Object obj, Object obj2, Object obj3, Object obj4) {
        Object obj5;
        Object obj6;
        Object obj7;
        Object obj8;
        int iHash = hash(obj, obj2, obj3, obj4);
        int iHashIndex = decorated().hashIndex(iHash, decorated().data.length);
        AbstractHashedMap.HashEntry<K, V> hashEntry = decorated().data[iHashIndex];
        AbstractHashedMap.HashEntry<K, V> hashEntry2 = null;
        while (hashEntry != null) {
            if (hashEntry.hashCode == iHash) {
                obj5 = obj;
                obj6 = obj2;
                obj7 = obj3;
                obj8 = obj4;
                if (isEqualKey(hashEntry, obj5, obj6, obj7, obj8)) {
                    V value = hashEntry.getValue();
                    decorated().removeMapping(hashEntry, iHashIndex, hashEntry2);
                    return value;
                }
            } else {
                obj5 = obj;
                obj6 = obj2;
                obj7 = obj3;
                obj8 = obj4;
            }
            hashEntry2 = hashEntry;
            obj2 = obj6;
            obj3 = obj7;
            obj4 = obj8;
            hashEntry = hashEntry.next;
            obj = obj5;
        }
        return null;
    }

    public V removeMultiKey(Object obj, Object obj2, Object obj3, Object obj4, Object obj5) {
        int iHash = hash(obj, obj2, obj3, obj4, obj5);
        int iHashIndex = decorated().hashIndex(iHash, decorated().data.length);
        AbstractHashedMap.HashEntry<K, V> hashEntry = decorated().data[iHashIndex];
        AbstractHashedMap.HashEntry<K, V> hashEntry2 = null;
        while (hashEntry != null) {
            if (hashEntry.hashCode == iHash && isEqualKey(hashEntry, obj, obj2, obj3, obj4, obj5)) {
                V value = hashEntry.getValue();
                decorated().removeMapping(hashEntry, iHashIndex, hashEntry2);
                return value;
            }
            AbstractHashedMap.HashEntry<K, V> hashEntry3 = hashEntry;
            hashEntry = hashEntry.next;
            hashEntry2 = hashEntry3;
        }
        return null;
    }
}
