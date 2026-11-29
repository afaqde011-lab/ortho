package com.nhaarman.listviewanimations.itemmanipulation.animateaddition;

import android.util.Pair;
import com.nhaarman.listviewanimations.util.Insertable;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class InsertQueue<T> {
    private final Insertable<T> mInsertable;
    private final Collection<AtomicInteger> mActiveIndexes = new HashSet();
    private final List<Pair<Integer, T>> mPendingItemsToInsert = new ArrayList();

    public InsertQueue(Insertable<T> insertable) {
        this.mInsertable = insertable;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    private void insertPending() {
        for (Pair<Integer, T> pair : this.mPendingItemsToInsert) {
            for (AtomicInteger atomicInteger : this.mActiveIndexes) {
                if (atomicInteger.intValue() >= ((Integer) pair.first).intValue()) {
                    atomicInteger.incrementAndGet();
                }
            }
            this.mActiveIndexes.add(new AtomicInteger(((Integer) pair.first).intValue()));
            this.mInsertable.add(((Integer) pair.first).intValue(), pair.second);
        }
        this.mPendingItemsToInsert.clear();
    }

    public void clearActive() {
        this.mActiveIndexes.clear();
        insertPending();
    }

    public Collection<Integer> getActiveIndexes() {
        HashSet hashSet = new HashSet();
        Iterator<AtomicInteger> it2 = this.mActiveIndexes.iterator();
        while (it2.hasNext()) {
            hashSet.add(Integer.valueOf(it2.next().get()));
        }
        return hashSet;
    }

    public List<Pair<Integer, T>> getPendingItemsToInsert() {
        return this.mPendingItemsToInsert;
    }

    public void insert(int i, T t) {
        if (!this.mActiveIndexes.isEmpty() || !this.mPendingItemsToInsert.isEmpty()) {
            this.mPendingItemsToInsert.add(new Pair<>(Integer.valueOf(i), t));
        } else {
            this.mActiveIndexes.add(new AtomicInteger(i));
            this.mInsertable.add(i, t);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public void insert(Collection<Pair<Integer, T>> collection) {
        if (!this.mActiveIndexes.isEmpty() || !this.mPendingItemsToInsert.isEmpty()) {
            this.mPendingItemsToInsert.addAll(collection);
            return;
        }
        for (Pair<Integer, T> pair : collection) {
            for (AtomicInteger atomicInteger : this.mActiveIndexes) {
                if (atomicInteger.intValue() >= ((Integer) pair.first).intValue()) {
                    atomicInteger.incrementAndGet();
                }
            }
            this.mActiveIndexes.add(new AtomicInteger(((Integer) pair.first).intValue()));
            this.mInsertable.add(((Integer) pair.first).intValue(), pair.second);
        }
    }

    public void insert(Pair<Integer, T>... pairArr) {
        insert(Arrays.asList(pairArr));
    }

    public void removeActiveIndex(int i) {
        Iterator<AtomicInteger> it2 = this.mActiveIndexes.iterator();
        boolean z = false;
        while (it2.hasNext() && !z) {
            if (it2.next().get() == i) {
                it2.remove();
                z = true;
            }
        }
        if (this.mActiveIndexes.isEmpty()) {
            insertPending();
        }
    }
}
