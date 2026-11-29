package net.fortuna.ical4j.model;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.ServiceLoader;
import java.util.function.Supplier;
import net.fortuna.ical4j.util.CompatibilityHints;
import org.apache.commons.lang3.Validate;

/* JADX INFO: loaded from: classes6.dex */
@Deprecated
public abstract class AbstractContentFactory<T> implements Serializable, Supplier<List<T>> {
    private final Map<String, T> extendedFactories = new HashMap();
    protected transient ServiceLoader<T> factoryLoader;

    protected abstract boolean factorySupports(T t, String str);

    public AbstractContentFactory(ServiceLoader<T> serviceLoader) {
        this.factoryLoader = serviceLoader;
    }

    @Deprecated
    protected final void registerExtendedFactory(String str, T t) {
        this.extendedFactories.put(str, t);
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0025  */
    /* JADX WARN: Code duplicated, block: B:12:0x002c A[RETURN] */
    protected final T getFactory(String str) {
        Validate.notBlank(str, "Invalid factory key: [%s]", str);
        for (T t : this.factoryLoader) {
            if (factorySupports(t, str)) {
                if (t == null) {
                    return this.extendedFactories.get(str);
                }
                return t;
            }
        }
        t = null;
        if (t == null) {
            return this.extendedFactories.get(str);
        }
        return t;
    }

    protected boolean allowIllegalNames() {
        return CompatibilityHints.isHintEnabled(CompatibilityHints.KEY_RELAXED_PARSING);
    }

    @Override // java.util.function.Supplier
    public List<T> get() {
        ArrayList arrayList = new ArrayList();
        Iterator<T> it2 = this.factoryLoader.iterator();
        while (it2.hasNext()) {
            arrayList.add(it2.next());
        }
        arrayList.addAll(this.extendedFactories.values());
        return arrayList;
    }
}
