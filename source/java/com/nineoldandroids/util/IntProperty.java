package com.nineoldandroids.util;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class IntProperty<T> extends Property<T, Integer> {
    public IntProperty(String str) {
        super(Integer.class, str);
    }

    @Override // com.nineoldandroids.util.Property
    public final void set(T t, Integer num) {
        num.intValue();
        set((Object) t, num);
    }

    public abstract void setValue(T t, int i);
}
