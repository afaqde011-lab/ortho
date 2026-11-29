package io.reactivex;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public interface SingleConverter<T, R> {
    R apply(Single<T> single);
}
