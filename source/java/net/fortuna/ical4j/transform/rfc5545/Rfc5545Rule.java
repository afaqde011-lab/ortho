package net.fortuna.ical4j.transform.rfc5545;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface Rfc5545Rule<T> {
    void applyTo(T t);

    Class<T> getSupportedType();
}
