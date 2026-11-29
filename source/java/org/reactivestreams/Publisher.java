package org.reactivestreams;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface Publisher<T> {
    void subscribe(Subscriber<? super T> subscriber);
}
