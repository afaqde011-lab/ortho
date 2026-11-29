package io.reactivex.rxjava3.internal.jdk8;

import com.ibm.icu.text.UnicodeSet$$ExternalSyntheticApiModelOutline0;
import io.reactivex.rxjava3.core.Observable;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.functions.Function;
import io.reactivex.rxjava3.internal.observers.BasicFuseableObserver;
import java.util.Objects;
import java.util.Optional;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public final class ObservableMapOptional<T, R> extends Observable<R> {
    final Function<? super T, Optional<? extends R>> mapper;
    final Observable<T> source;

    static final class MapOptionalObserver<T, R> extends BasicFuseableObserver<T, R> {
        final Function<? super T, Optional<? extends R>> mapper;

        MapOptionalObserver(Observer<? super R> observer, Function<? super T, Optional<? extends R>> function) {
            super(observer);
            this.mapper = function;
        }

        @Override // io.reactivex.rxjava3.core.Observer
        public void onNext(T t) {
            if (this.done) {
                return;
            }
            if (this.sourceMode != 0) {
                this.downstream.onNext(null);
                return;
            }
            try {
                Optional optionalM18m = UnicodeSet$$ExternalSyntheticApiModelOutline0.m18m(Objects.requireNonNull(this.mapper.apply(t), "The mapper returned a null Optional"));
                if (optionalM18m.isPresent()) {
                    this.downstream.onNext((Object) optionalM18m.get());
                }
            } catch (Throwable th) {
                fail(th);
            }
        }

        @Override // io.reactivex.rxjava3.internal.fuseable.SimpleQueue
        public R poll() throws Throwable {
            Optional optionalM18m;
            do {
                T tPoll = this.qd.poll();
                if (tPoll == null) {
                    return null;
                }
                optionalM18m = UnicodeSet$$ExternalSyntheticApiModelOutline0.m18m(Objects.requireNonNull(this.mapper.apply(tPoll), "The mapper returned a null Optional"));
            } while (!optionalM18m.isPresent());
            return (R) optionalM18m.get();
        }

        @Override // io.reactivex.rxjava3.internal.fuseable.QueueFuseable
        public int requestFusion(int i) {
            return transitiveBoundaryFusion(i);
        }
    }

    public ObservableMapOptional(Observable<T> observable, Function<? super T, Optional<? extends R>> function) {
        this.source = observable;
        this.mapper = function;
    }

    @Override // io.reactivex.rxjava3.core.Observable
    protected void subscribeActual(Observer<? super R> observer) {
        this.source.subscribe(new MapOptionalObserver(observer, this.mapper));
    }
}
