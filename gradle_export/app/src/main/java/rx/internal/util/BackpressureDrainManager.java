package rx.internal.util;

import java.util.concurrent.atomic.AtomicLongFieldUpdater;
import rx.Producer;

/* JADX INFO: loaded from: classes6.dex */
public final class BackpressureDrainManager implements Producer {
    protected static final AtomicLongFieldUpdater<BackpressureDrainManager> REQUESTED_COUNT = AtomicLongFieldUpdater.newUpdater(BackpressureDrainManager.class, "requestedCount");
    protected final BackpressureQueueCallback actual;
    protected boolean emitting;
    protected Throwable exception;
    protected volatile long requestedCount;
    protected volatile boolean terminated;

    public interface BackpressureQueueCallback {
        boolean accept(Object obj);

        void complete(Throwable th);

        Object peek();

        Object poll();
    }

    public BackpressureDrainManager(BackpressureQueueCallback backpressureQueueCallback) {
        this.actual = backpressureQueueCallback;
    }

    public final boolean isTerminated() {
        return this.terminated;
    }

    public final void terminate() {
        this.terminated = true;
    }

    public final void terminate(Throwable th) {
        if (this.terminated) {
            return;
        }
        this.exception = th;
        this.terminated = true;
    }

    public final void terminateAndDrain() throws Throwable {
        this.terminated = true;
        drain();
    }

    public final void terminateAndDrain(Throwable th) throws Throwable {
        if (this.terminated) {
            return;
        }
        this.exception = th;
        this.terminated = true;
        drain();
    }

    @Override // rx.Producer
    public final void request(long j) throws Throwable {
        long j2;
        boolean z;
        long j3;
        if (j == 0) {
            return;
        }
        do {
            j2 = this.requestedCount;
            z = j2 == 0;
            j3 = Long.MAX_VALUE;
            if (j2 == Long.MAX_VALUE) {
                break;
            }
            if (j == Long.MAX_VALUE) {
                j3 = j;
                z = true;
            } else if (j2 <= Long.MAX_VALUE - j) {
                j3 = j2 + j;
            }
        } while (!REQUESTED_COUNT.compareAndSet(this, j2, j3));
        if (z) {
            drain();
        }
    }

    /* JADX WARN: Code duplicated, block: B:24:0x002f A[Catch: all -> 0x0083, TRY_ENTER, TryCatch #2 {all -> 0x0083, blocks: (B:10:0x0010, B:26:0x0035, B:16:0x001d, B:24:0x002f, B:58:0x0076), top: B:79:0x0010 }] */
    /* JADX WARN: Code duplicated, block: B:58:0x0076 A[Catch: all -> 0x0083, TRY_ENTER, TRY_LEAVE, TryCatch #2 {all -> 0x0083, blocks: (B:10:0x0010, B:26:0x0035, B:16:0x001d, B:24:0x002f, B:58:0x0076), top: B:79:0x0010 }] */
    /* JADX WARN: Code duplicated, block: B:61:0x007d A[LOOP:1: B:12:0x0013->B:61:0x007d, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:89:0x007c A[SYNTHETIC] */
    public final void drain() throws Throwable {
        Object objPoll;
        synchronized (this) {
            if (this.emitting) {
                return;
            }
            boolean z = true;
            this.emitting = true;
            boolean z2 = this.terminated;
            long j = this.requestedCount;
            try {
                BackpressureQueueCallback backpressureQueueCallback = this.actual;
                while (true) {
                    int i = 0;
                    while (true) {
                        try {
                            if (j <= 0 && !z2) {
                                break;
                            }
                            if (z2) {
                                if (backpressureQueueCallback.peek() != null) {
                                    if (j == 0) {
                                        break;
                                    }
                                    objPoll = backpressureQueueCallback.poll();
                                    if (objPoll != null) {
                                        break;
                                    }
                                    if (backpressureQueueCallback.accept(objPoll)) {
                                        return;
                                    }
                                    j--;
                                    i++;
                                } else {
                                    backpressureQueueCallback.complete(this.exception);
                                    return;
                                }
                            } else {
                                objPoll = backpressureQueueCallback.poll();
                                if (objPoll != null) {
                                    break;
                                }
                                if (backpressureQueueCallback.accept(objPoll)) {
                                    return;
                                }
                                j--;
                                i++;
                            }
                        } catch (Throwable th) {
                            th = th;
                            if (!z) {
                                synchronized (this) {
                                    this.emitting = false;
                                }
                            }
                            throw th;
                        }
                    }
                    try {
                        synchronized (this) {
                            try {
                                z2 = this.terminated;
                                boolean z3 = backpressureQueueCallback.peek() != null;
                                if (this.requestedCount != Long.MAX_VALUE) {
                                    long jAddAndGet = REQUESTED_COUNT.addAndGet(this, -i);
                                    if ((jAddAndGet != 0 && z3) || (z2 && !z3)) {
                                        j = jAddAndGet;
                                    }
                                    this.emitting = false;
                                    return;
                                }
                                if (!z3 && !z2) {
                                    this.emitting = false;
                                    return;
                                }
                                j = Long.MAX_VALUE;
                            } catch (Throwable th2) {
                                th = th2;
                                throw th;
                            }
                        }
                    } catch (Throwable th3) {
                        th = th3;
                    }
                    throw th;
                }
            } catch (Throwable th4) {
                th = th4;
                z = false;
            }
        }
    }
}
