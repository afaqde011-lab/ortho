package net.fortuna.ical4j.transform.rfc5545;

/* JADX INFO: loaded from: classes6.dex */
public interface Rfc5545Rule<T> {
    void applyTo(T t);

    Class<T> getSupportedType();
}
