package rx.internal.producers;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import rx.Observer;
import rx.Producer;
import rx.Subscriber;
import rx.exceptions.Exceptions;
import rx.exceptions.OnErrorThrowable;

/* JADX INFO: loaded from: classes6.dex */
public final class ProducerObserverArbiter<T> implements Producer, Observer<T> {
    static final Producer NULL_PRODUCER = new Producer() { // from class: rx.internal.producers.ProducerObserverArbiter.1
        @Override // rx.Producer
        public void request(long j) {
        }
    };
    final Subscriber<? super T> child;
    Producer currentProducer;
    boolean emitting;
    volatile boolean hasError;
    Producer missedProducer;
    long missedRequested;
    Object missedTerminal;
    List<T> queue;
    long requested;

    public ProducerObserverArbiter(Subscriber<? super T> subscriber) {
        this.child = subscriber;
    }

    @Override // rx.Observer
    public void onNext(T t) {
        synchronized (this) {
            if (this.emitting) {
                List arrayList = this.queue;
                if (arrayList == null) {
                    arrayList = new ArrayList(4);
                    this.queue = arrayList;
                }
                arrayList.add(t);
                return;
            }
            try {
                this.child.onNext(t);
                long j = this.requested;
                if (j != Long.MAX_VALUE) {
                    this.requested = j - 1;
                }
                emitLoop();
            } catch (Throwable th) {
                synchronized (this) {
                    this.emitting = false;
                    throw th;
                }
            }
        }
    }

    @Override // rx.Observer
    public void onError(Throwable th) {
        boolean z;
        synchronized (this) {
            if (this.emitting) {
                this.missedTerminal = th;
                z = false;
            } else {
                this.emitting = true;
                z = true;
            }
        }
        if (z) {
            this.child.onError(th);
        } else {
            this.hasError = true;
        }
    }

    @Override // rx.Observer
    public void onCompleted() {
        synchronized (this) {
            if (this.emitting) {
                this.missedTerminal = true;
            } else {
                this.emitting = true;
                this.child.onCompleted();
            }
        }
    }

    @Override // rx.Producer
    public void request(long j) {
        if (j < 0) {
            throw new IllegalArgumentException("n >= 0 required");
        }
        if (j == 0) {
            return;
        }
        synchronized (this) {
            if (this.emitting) {
                this.missedRequested += j;
                return;
            }
            this.emitting = true;
            try {
                long j2 = this.requested + j;
                if (j2 < 0) {
                    j2 = Long.MAX_VALUE;
                }
                this.requested = j2;
                Producer producer = this.currentProducer;
                if (producer != null) {
                    producer.request(j);
                }
                emitLoop();
            } catch (Throwable th) {
                synchronized (this) {
                    this.emitting = false;
                    throw th;
                }
            }
        }
    }

    public void setProducer(Producer producer) {
        synchronized (this) {
            if (this.emitting) {
                if (producer == null) {
                    producer = NULL_PRODUCER;
                }
                this.missedProducer = producer;
                return;
            }
            this.emitting = true;
            try {
                this.currentProducer = producer;
                long j = this.requested;
                if (producer != null && j != 0) {
                    producer.request(j);
                }
                emitLoop();
            } catch (Throwable th) {
                synchronized (this) {
                    this.emitting = false;
                    throw th;
                }
            }
        }
    }

    void emitLoop() {
        long size;
        Subscriber<? super T> subscriber = this.child;
        while (true) {
            synchronized (this) {
                long j = this.missedRequested;
                Producer producer = this.missedProducer;
                Object obj = this.missedTerminal;
                List<T> list = this.queue;
                if (j == 0 && producer == null && list == null && obj == null) {
                    this.emitting = false;
                    return;
                }
                this.missedRequested = 0L;
                this.missedProducer = null;
                this.queue = null;
                this.missedTerminal = null;
                boolean z = list == null || list.isEmpty();
                if (obj != null) {
                    if (obj != Boolean.TRUE) {
                        subscriber.onError((Throwable) obj);
                        return;
                    } else if (z) {
                        subscriber.onCompleted();
                        return;
                    }
                }
                if (list != null) {
                    Iterator<T> it2 = list.iterator();
                    while (true) {
                        if (it2.hasNext()) {
                            T next = it2.next();
                            if (subscriber.isUnsubscribed()) {
                                return;
                            }
                            if (this.hasError) {
                                continue;
                            } else {
                                try {
                                    subscriber.onNext(next);
                                } catch (Throwable th) {
                                    Exceptions.throwIfFatal(th);
                                    subscriber.onError(OnErrorThrowable.addValueAsLastCause(th, next));
                                    return;
                                }
                            }
                        } else {
                            size = list.size();
                        }
                    }
                } else {
                    size = 0;
                }
                long j2 = this.requested;
                if (j2 != Long.MAX_VALUE) {
                    if (j != 0) {
                        j2 += j;
                        if (j2 < 0) {
                            j2 = Long.MAX_VALUE;
                        }
                    }
                    if (size != 0 && j2 != Long.MAX_VALUE) {
                        j2 -= size;
                        if (j2 < 0) {
                            throw new IllegalStateException("More produced than requested");
                        }
                    }
                    this.requested = j2;
                }
                if (producer != null) {
                    if (producer == NULL_PRODUCER) {
                        this.currentProducer = null;
                    } else {
                        this.currentProducer = producer;
                        if (j2 != 0) {
                            producer.request(j2);
                        }
                    }
                } else {
                    Producer producer2 = this.currentProducer;
                    if (producer2 != null && j != 0) {
                        producer2.request(j);
                    }
                }
            }
        }
    }
}
