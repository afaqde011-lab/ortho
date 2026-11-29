package rx.internal.operators;

import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.atomic.AtomicLongFieldUpdater;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public final class BackpressureUtils {
    private BackpressureUtils() {
        throw new IllegalStateException("No instances!");
    }

    public static long getAndAddRequest(AtomicLong atomicLong, long j) {
        long j2;
        long j3;
        do {
            j2 = atomicLong.get();
            j3 = j2 + j;
            if (j3 < 0) {
                j3 = Long.MAX_VALUE;
            }
        } while (!atomicLong.compareAndSet(j2, j3));
        return j2;
    }

    public static <T> long getAndAddRequest(AtomicLongFieldUpdater<T> atomicLongFieldUpdater, T t, long j) {
        while (true) {
            long j2 = atomicLongFieldUpdater.get(t);
            long j3 = j2 + j;
            if (j3 < 0) {
                j3 = Long.MAX_VALUE;
            }
            long j4 = j3;
            AtomicLongFieldUpdater<T> atomicLongFieldUpdater2 = atomicLongFieldUpdater;
            T t2 = t;
            if (atomicLongFieldUpdater2.compareAndSet(t2, j2, j4)) {
                return j2;
            }
            atomicLongFieldUpdater = atomicLongFieldUpdater2;
            t = t2;
        }
    }
}
