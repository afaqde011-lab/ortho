package com.ibm.icu.impl;

import com.ibm.icu.util.ULocale;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.EventListener;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.Map;
import java.util.Set;
import java.util.SortedMap;
import java.util.TreeMap;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class ICUService extends ICUNotifier {
    private static final boolean DEBUG = ICUDebug.enabled("service");
    private Map<String, CacheEntry> cache;
    private int defaultSize;
    private LocaleRef dnref;
    private final List<Factory> factories;
    private final ICURWLock factoryLock;
    private Map<String, Factory> idcache;
    protected final String name;

    private static final class CacheEntry {
        final String actualDescriptor;
        final Object service;

        CacheEntry(String str, Object obj) {
            this.actualDescriptor = str;
            this.service = obj;
        }
    }

    public interface Factory {
        Object create(Key key, ICUService iCUService);

        String getDisplayName(String str, ULocale uLocale);

        void updateVisibleIDs(Map<String, Factory> map);
    }

    public static class Key {
        private final String id;

        public Key(String str) {
            this.id = str;
        }

        public String canonicalID() {
            return this.id;
        }

        public String currentDescriptor() {
            return "/" + currentID();
        }

        public String currentID() {
            return canonicalID();
        }

        public boolean fallback() {
            return false;
        }

        public final String id() {
            return this.id;
        }

        public boolean isFallbackOf(String str) {
            return canonicalID().equals(str);
        }
    }

    private static class LocaleRef {

        /* JADX INFO: renamed from: com, reason: collision with root package name */
        private Comparator<Object> f6com;
        private SortedMap<String, String> dnCache;
        private final ULocale locale;

        LocaleRef(SortedMap<String, String> sortedMap, ULocale uLocale, Comparator<Object> comparator) {
            this.locale = uLocale;
            this.f6com = comparator;
            this.dnCache = sortedMap;
        }

        SortedMap<String, String> get(ULocale uLocale, Comparator<Object> comparator) {
            SortedMap<String, String> sortedMap = this.dnCache;
            if (sortedMap == null || !this.locale.equals(uLocale)) {
                return null;
            }
            Comparator<Object> comparator2 = this.f6com;
            if (comparator2 == comparator || (comparator2 != null && comparator2.equals(comparator))) {
                return sortedMap;
            }
            return null;
        }
    }

    public interface ServiceListener extends EventListener {
        void serviceChanged(ICUService iCUService);
    }

    public static class SimpleFactory implements Factory {
        protected String id;
        protected Object instance;
        protected boolean visible;

        public SimpleFactory(Object obj, String str) {
            this(obj, str, true);
        }

        public SimpleFactory(Object obj, String str, boolean z) {
            if (obj == null || str == null) {
                throw new IllegalArgumentException("Instance or id is null");
            }
            this.instance = obj;
            this.id = str;
            this.visible = z;
        }

        @Override // com.ibm.icu.impl.ICUService.Factory
        public Object create(Key key, ICUService iCUService) {
            if (this.id.equals(key.currentID())) {
                return this.instance;
            }
            return null;
        }

        @Override // com.ibm.icu.impl.ICUService.Factory
        public String getDisplayName(String str, ULocale uLocale) {
            if (this.visible && this.id.equals(str)) {
                return str;
            }
            return null;
        }

        public String toString() {
            return super.toString() + ", id: " + this.id + ", visible: " + this.visible;
        }

        @Override // com.ibm.icu.impl.ICUService.Factory
        public void updateVisibleIDs(Map<String, Factory> map) {
            if (this.visible) {
                map.put(this.id, this);
            } else {
                map.remove(this.id);
            }
        }
    }

    public ICUService() {
        this.factoryLock = new ICURWLock();
        this.factories = new ArrayList();
        this.defaultSize = 0;
        this.name = "";
    }

    public ICUService(String str) {
        this.factoryLock = new ICURWLock();
        this.factories = new ArrayList();
        this.defaultSize = 0;
        this.name = str;
    }

    private Map<String, Factory> getVisibleIDMap() {
        synchronized (this) {
            Map<String, Factory> map = this.idcache;
            if (map != null) {
                return map;
            }
            try {
                this.factoryLock.acquireRead();
                HashMap map2 = new HashMap();
                List<Factory> list = this.factories;
                ListIterator<Factory> listIterator = list.listIterator(list.size());
                while (listIterator.hasPrevious()) {
                    listIterator.previous().updateVisibleIDs(map2);
                }
                Map<String, Factory> mapUnmodifiableMap = Collections.unmodifiableMap(map2);
                this.idcache = mapUnmodifiableMap;
                this.factoryLock.releaseRead();
                return mapUnmodifiableMap;
            } catch (Throwable th) {
                this.factoryLock.releaseRead();
                throw th;
            }
        }
    }

    @Override // com.ibm.icu.impl.ICUNotifier
    protected boolean acceptsListener(EventListener eventListener) {
        return eventListener instanceof ServiceListener;
    }

    protected void clearCaches() {
        this.cache = null;
        this.idcache = null;
        this.dnref = null;
    }

    protected void clearServiceCache() {
        this.cache = null;
    }

    public Key createKey(String str) {
        if (str == null) {
            return null;
        }
        return new Key(str);
    }

    public final List<Factory> factories() {
        try {
            this.factoryLock.acquireRead();
            return new ArrayList(this.factories);
        } finally {
            this.factoryLock.releaseRead();
        }
    }

    public Object get(String str) {
        return getKey(createKey(str), null);
    }

    public Object get(String str, String[] strArr) {
        if (str != null) {
            return getKey(createKey(str), strArr);
        }
        throw new NullPointerException("descriptor must not be null");
    }

    public String getDisplayName(String str) {
        return getDisplayName(str, ULocale.getDefault(ULocale.Category.DISPLAY));
    }

    public String getDisplayName(String str, ULocale uLocale) {
        Map<String, Factory> visibleIDMap = getVisibleIDMap();
        Factory factory = visibleIDMap.get(str);
        if (factory != null) {
            return factory.getDisplayName(str, uLocale);
        }
        Key keyCreateKey = createKey(str);
        while (keyCreateKey.fallback()) {
            Factory factory2 = visibleIDMap.get(keyCreateKey.currentID());
            if (factory2 != null) {
                return factory2.getDisplayName(str, uLocale);
            }
        }
        return null;
    }

    public SortedMap<String, String> getDisplayNames() {
        return getDisplayNames(ULocale.getDefault(ULocale.Category.DISPLAY), null, null);
    }

    public SortedMap<String, String> getDisplayNames(ULocale uLocale) {
        return getDisplayNames(uLocale, null, null);
    }

    public SortedMap<String, String> getDisplayNames(ULocale uLocale, String str) {
        return getDisplayNames(uLocale, null, str);
    }

    public SortedMap<String, String> getDisplayNames(ULocale uLocale, Comparator<Object> comparator) {
        return getDisplayNames(uLocale, comparator, null);
    }

    public SortedMap<String, String> getDisplayNames(ULocale uLocale, Comparator<Object> comparator, String str) {
        LocaleRef localeRef = this.dnref;
        SortedMap<String, String> sortedMapUnmodifiableSortedMap = localeRef != null ? localeRef.get(uLocale, comparator) : null;
        while (sortedMapUnmodifiableSortedMap == null) {
            synchronized (this) {
                LocaleRef localeRef2 = this.dnref;
                if (localeRef == localeRef2 || localeRef2 == null) {
                    TreeMap treeMap = new TreeMap(comparator);
                    for (Map.Entry<String, Factory> entry : getVisibleIDMap().entrySet()) {
                        String key = entry.getKey();
                        treeMap.put(entry.getValue().getDisplayName(key, uLocale), key);
                    }
                    sortedMapUnmodifiableSortedMap = Collections.unmodifiableSortedMap(treeMap);
                    this.dnref = new LocaleRef(sortedMapUnmodifiableSortedMap, uLocale, comparator);
                } else {
                    sortedMapUnmodifiableSortedMap = localeRef2.get(uLocale, comparator);
                    localeRef = localeRef2;
                }
            }
        }
        Key keyCreateKey = createKey(str);
        if (keyCreateKey == null) {
            return sortedMapUnmodifiableSortedMap;
        }
        TreeMap treeMap2 = new TreeMap((SortedMap) sortedMapUnmodifiableSortedMap);
        Iterator it = treeMap2.entrySet().iterator();
        while (it.hasNext()) {
            if (!keyCreateKey.isFallbackOf((String) ((Map.Entry) it.next()).getValue())) {
                it.remove();
            }
        }
        return treeMap2;
    }

    public Object getKey(Key key) {
        return getKey(key, null);
    }

    public Object getKey(Key key, String[] strArr) {
        return getKey(key, strArr, null);
    }

    public Object getKey(Key key, String[] strArr, Factory factory) {
        boolean z;
        int i;
        int i2;
        CacheEntry cacheEntry;
        char c;
        if (this.factories.size() == 0) {
            return handleDefault(key, strArr);
        }
        boolean z2 = DEBUG;
        if (z2) {
            System.out.println("Service: " + this.name + " key: " + key.canonicalID());
        }
        if (key != null) {
            try {
                this.factoryLock.acquireRead();
                Map<String, CacheEntry> concurrentHashMap = this.cache;
                if (concurrentHashMap == null) {
                    if (z2) {
                        System.out.println("Service " + this.name + " cache was empty");
                    }
                    concurrentHashMap = new ConcurrentHashMap<>();
                }
                int size = this.factories.size();
                ArrayList<String> arrayList = null;
                if (factory != null) {
                    int i3 = 0;
                    while (true) {
                        if (i3 >= size) {
                            i2 = 0;
                            break;
                        }
                        if (factory == this.factories.get(i3)) {
                            i2 = i3 + 1;
                            break;
                        }
                        i3++;
                    }
                    if (i2 == 0) {
                        throw new IllegalStateException("Factory " + factory + "not registered with service: " + this);
                    }
                    i = 0;
                    z = false;
                } else {
                    z = true;
                    i = 0;
                    i2 = 0;
                }
                boolean z3 = false;
                loop1: while (true) {
                    String strCurrentDescriptor = key.currentDescriptor();
                    boolean z4 = DEBUG;
                    if (z4) {
                        System.out.println(this.name + "[" + i + "] looking for: " + strCurrentDescriptor);
                        i++;
                    }
                    cacheEntry = concurrentHashMap.get(strCurrentDescriptor);
                    if (cacheEntry != null) {
                        if (z4) {
                            System.out.println(this.name + " found with descriptor: " + strCurrentDescriptor);
                        }
                        z = z3;
                        c = 0;
                        break;
                    }
                    if (z4) {
                        System.out.println("did not find: " + strCurrentDescriptor + " in cache");
                    }
                    int i4 = i2;
                    while (i4 < size) {
                        int i5 = i4 + 1;
                        Factory factory2 = this.factories.get(i4);
                        boolean z5 = DEBUG;
                        if (z5) {
                            c = 0;
                            System.out.println("trying factory[" + i4 + "] " + factory2.toString());
                        } else {
                            c = 0;
                        }
                        Object objCreate = factory2.create(key, this);
                        if (objCreate != null) {
                            cacheEntry = new CacheEntry(strCurrentDescriptor, objCreate);
                            if (!z5) {
                                break loop1;
                            }
                            System.out.println(this.name + " factory supported: " + strCurrentDescriptor + ", caching");
                            break loop1;
                        }
                        if (z5) {
                            System.out.println("factory did not support: " + strCurrentDescriptor);
                        }
                        i = i;
                        i4 = i5;
                    }
                    int i6 = i;
                    c = 0;
                    if (arrayList == null) {
                        arrayList = new ArrayList(5);
                    }
                    arrayList.add(strCurrentDescriptor);
                    if (!key.fallback()) {
                        break;
                    }
                    i = i6;
                    z3 = z;
                }
                if (cacheEntry != null) {
                    if (z) {
                        if (DEBUG) {
                            System.out.println("caching '" + cacheEntry.actualDescriptor + "'");
                        }
                        concurrentHashMap.put(cacheEntry.actualDescriptor, cacheEntry);
                        if (arrayList != null) {
                            for (String str : arrayList) {
                                if (DEBUG) {
                                    System.out.println(this.name + " adding descriptor: '" + str + "' for actual: '" + cacheEntry.actualDescriptor + "'");
                                }
                                concurrentHashMap.put(str, cacheEntry);
                            }
                        }
                        this.cache = concurrentHashMap;
                    }
                    if (strArr != null) {
                        if (cacheEntry.actualDescriptor.indexOf("/") == 0) {
                            strArr[c] = cacheEntry.actualDescriptor.substring(1);
                        } else {
                            strArr[c] = cacheEntry.actualDescriptor;
                        }
                    }
                    if (DEBUG) {
                        System.out.println("found in service: " + this.name);
                    }
                    Object obj = cacheEntry.service;
                    this.factoryLock.releaseRead();
                    return obj;
                }
                this.factoryLock.releaseRead();
            } catch (Throwable th) {
                this.factoryLock.releaseRead();
                throw th;
            }
        }
        if (DEBUG) {
            System.out.println("not found in service: " + this.name);
        }
        return handleDefault(key, strArr);
    }

    public String getName() {
        return this.name;
    }

    public Set<String> getVisibleIDs() {
        return getVisibleIDs(null);
    }

    public Set<String> getVisibleIDs(String str) {
        Set<String> setKeySet = getVisibleIDMap().keySet();
        Key keyCreateKey = createKey(str);
        if (keyCreateKey == null) {
            return setKeySet;
        }
        HashSet hashSet = new HashSet(setKeySet.size());
        for (String str2 : setKeySet) {
            if (keyCreateKey.isFallbackOf(str2)) {
                hashSet.add(str2);
            }
        }
        return hashSet;
    }

    protected Object handleDefault(Key key, String[] strArr) {
        return null;
    }

    public boolean isDefault() {
        return this.factories.size() == this.defaultSize;
    }

    protected void markDefault() {
        this.defaultSize = this.factories.size();
    }

    @Override // com.ibm.icu.impl.ICUNotifier
    protected void notifyListener(EventListener eventListener) {
        ((ServiceListener) eventListener).serviceChanged(this);
    }

    protected void reInitializeFactories() {
        this.factories.clear();
    }

    public final Factory registerFactory(Factory factory) {
        factory.getClass();
        try {
            this.factoryLock.acquireWrite();
            this.factories.add(0, factory);
            clearCaches();
            this.factoryLock.releaseWrite();
            notifyChanged();
            return factory;
        } catch (Throwable th) {
            this.factoryLock.releaseWrite();
            throw th;
        }
    }

    public Factory registerObject(Object obj, String str) {
        return registerObject(obj, str, true);
    }

    public Factory registerObject(Object obj, String str, boolean z) {
        return registerFactory(new SimpleFactory(obj, createKey(str).canonicalID(), z));
    }

    public final void reset() {
        try {
            this.factoryLock.acquireWrite();
            reInitializeFactories();
            clearCaches();
            this.factoryLock.releaseWrite();
            notifyChanged();
        } catch (Throwable th) {
            this.factoryLock.releaseWrite();
            throw th;
        }
    }

    public String stats() {
        ICURWLock.Stats statsResetStats = this.factoryLock.resetStats();
        return statsResetStats != null ? statsResetStats.toString() : "no stats";
    }

    public String toString() {
        return super.toString() + "{" + this.name + "}";
    }

    public final boolean unregisterFactory(Factory factory) {
        boolean z;
        factory.getClass();
        try {
            this.factoryLock.acquireWrite();
            if (this.factories.remove(factory)) {
                clearCaches();
                z = true;
            } else {
                z = false;
            }
            if (z) {
                notifyChanged();
            }
            return z;
        } finally {
            this.factoryLock.releaseWrite();
        }
    }
}
