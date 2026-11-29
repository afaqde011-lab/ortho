package com.huawei.hms.audiokit;

/* JADX INFO: loaded from: classes4.dex */
public abstract class f<T> {
    private T a;

    protected abstract T a();

    public final T b() {
        T t;
        synchronized (this) {
            if (this.a == null) {
                this.a = a();
            }
            t = this.a;
        }
        return t;
    }
}
