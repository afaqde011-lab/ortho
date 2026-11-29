package com.ibm.icu.impl.coll;

import com.ibm.icu.util.ICUCloneNotSupportedException;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class SharedObject implements Cloneable {
    private AtomicInteger refCount = new AtomicInteger();

    public static final class Reference<T extends SharedObject> implements Cloneable {
        private T ref;

        public Reference(T t) {
            this.ref = t;
            if (t != null) {
                t.addRef();
            }
        }

        public void clear() {
            T t = this.ref;
            if (t != null) {
                t.removeRef();
                this.ref = null;
            }
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.util.ICUCloneNotSupportedException */
        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public Reference<T> m333clone() throws ICUCloneNotSupportedException {
            try {
                Reference<T> reference = (Reference) super.clone();
                T t = this.ref;
                if (t != null) {
                    t.addRef();
                }
                return reference;
            } catch (CloneNotSupportedException e) {
                throw new ICUCloneNotSupportedException(e);
            }
        }

        public T copyOnWrite() {
            T t = this.ref;
            if (t.getRefCount() <= 1) {
                return t;
            }
            T t2 = (T) t.mo332clone();
            t.removeRef();
            this.ref = t2;
            t2.addRef();
            return t2;
        }

        protected void finalize() throws Throwable {
            super.finalize();
            clear();
        }

        public T readOnly() {
            return this.ref;
        }
    }

    public final void addRef() {
        this.refCount.incrementAndGet();
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.ibm.icu.util.ICUCloneNotSupportedException */
    @Override // 
    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public SharedObject mo332clone() throws ICUCloneNotSupportedException {
        try {
            SharedObject sharedObject = (SharedObject) super.clone();
            sharedObject.refCount = new AtomicInteger();
            return sharedObject;
        } catch (CloneNotSupportedException e) {
            throw new ICUCloneNotSupportedException(e);
        }
    }

    public final void deleteIfZeroRefCount() {
    }

    public final int getRefCount() {
        return this.refCount.get();
    }

    public final void removeRef() {
        this.refCount.decrementAndGet();
    }
}
