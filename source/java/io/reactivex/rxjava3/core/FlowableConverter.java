package io.reactivex.rxjava3.core;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@FunctionalInterface
public interface FlowableConverter<T, R> {
    R apply(Flowable<T> flowable);
}
