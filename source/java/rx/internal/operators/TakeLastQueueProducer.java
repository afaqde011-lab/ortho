package rx.internal.operators;

import java.util.Deque;
import java.util.concurrent.atomic.AtomicLongFieldUpdater;
import rx.Producer;
import rx.Subscriber;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
final class TakeLastQueueProducer<T> implements Producer {
    private static final AtomicLongFieldUpdater<TakeLastQueueProducer> REQUESTED_UPDATER = AtomicLongFieldUpdater.newUpdater(TakeLastQueueProducer.class, "requested");
    private final Deque<Object> deque;
    private final NotificationLite<T> notification;
    private final Subscriber<? super T> subscriber;
    private volatile boolean emittingStarted = false;
    private volatile long requested = 0;

    public TakeLastQueueProducer(NotificationLite<T> notificationLite, Deque<Object> deque, Subscriber<? super T> subscriber) {
        this.notification = notificationLite;
        this.deque = deque;
        this.subscriber = subscriber;
    }

    void emit(long j) {
        Object objPoll;
        if (this.requested == Long.MAX_VALUE) {
            if (j == 0) {
                try {
                    for (Object obj : this.deque) {
                        if (this.subscriber.isUnsubscribed()) {
                            this.deque.clear();
                            return;
                        }
                        this.notification.accept(this.subscriber, obj);
                    }
                } catch (Throwable th) {
                    try {
                        this.subscriber.onError(th);
                    } finally {
                        this.deque.clear();
                    }
                }
                return;
            }
            return;
        }
        if (j != 0) {
            return;
        }
        while (true) {
            long j2 = this.requested;
            int i = 0;
            while (true) {
                j2--;
                if (j2 < 0 || (objPoll = this.deque.poll()) == null) {
                    break;
                }
                if (this.subscriber.isUnsubscribed() || this.notification.accept(this.subscriber, objPoll)) {
                    return;
                } else {
                    i++;
                }
            }
            while (true) {
                long j3 = this.requested;
                long j4 = j3 - ((long) i);
                if (j3 == Long.MAX_VALUE) {
                    break;
                }
                if (REQUESTED_UPDATER.compareAndSet(this, j3, j4)) {
                    if (j4 != 0) {
                        break;
                    } else {
                        return;
                    }
                }
            }
        }
    }

    @Override // rx.Producer
    public void request(long j) {
        if (this.requested == Long.MAX_VALUE) {
            return;
        }
        long andSet = j == Long.MAX_VALUE ? REQUESTED_UPDATER.getAndSet(this, Long.MAX_VALUE) : BackpressureUtils.getAndAddRequest(REQUESTED_UPDATER, this, j);
        if (this.emittingStarted) {
            emit(andSet);
        }
    }

    void startEmitting() {
        if (this.emittingStarted) {
            return;
        }
        this.emittingStarted = true;
        emit(0L);
    }
}
