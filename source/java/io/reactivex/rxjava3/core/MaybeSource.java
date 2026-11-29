package io.reactivex.rxjava3.core;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@FunctionalInterface
public interface MaybeSource<T> {
    void subscribe(MaybeObserver<? super T> maybeObserver);
}
