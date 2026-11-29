package rx.internal.operators;

import java.util.ArrayList;
import java.util.Queue;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.atomic.AtomicLong;
import rx.Observable;
import rx.Producer;
import rx.Subscriber;
import rx.exceptions.CompositeException;
import rx.exceptions.Exceptions;
import rx.exceptions.MissingBackpressureException;
import rx.internal.util.RxRingBuffer;
import rx.internal.util.ScalarSynchronousObservable;
import rx.subscriptions.CompositeSubscription;

/* JADX INFO: loaded from: classes6.dex */
public final class OperatorMerge<T> implements Observable.Operator<T, Observable<? extends T>> {
    final boolean delayErrors;
    final int maxConcurrent;

    private static final class HolderNoDelay {
        static final OperatorMerge<Object> INSTANCE = new OperatorMerge<>(false, Integer.MAX_VALUE);

        private HolderNoDelay() {
        }
    }

    private static final class HolderDelayErrors {
        static final OperatorMerge<Object> INSTANCE = new OperatorMerge<>(true, Integer.MAX_VALUE);

        private HolderDelayErrors() {
        }
    }

    public static <T> OperatorMerge<T> instance(boolean z) {
        if (z) {
            return (OperatorMerge<T>) HolderDelayErrors.INSTANCE;
        }
        return (OperatorMerge<T>) HolderNoDelay.INSTANCE;
    }

    public static <T> OperatorMerge<T> instance(boolean z, int i) {
        if (i == Integer.MAX_VALUE) {
            return instance(z);
        }
        return new OperatorMerge<>(z, i);
    }

    private OperatorMerge(boolean z, int i) {
        this.delayErrors = z;
        this.maxConcurrent = i;
    }

    @Override // rx.functions.Func1
    public Subscriber<Observable<? extends T>> call(Subscriber<? super T> subscriber) {
        MergeSubscriber mergeSubscriber = new MergeSubscriber(subscriber, this.delayErrors, this.maxConcurrent);
        MergeProducer<T> mergeProducer = new MergeProducer<>(mergeSubscriber);
        mergeSubscriber.producer = mergeProducer;
        subscriber.add(mergeSubscriber);
        subscriber.setProducer(mergeProducer);
        return mergeSubscriber;
    }

    static final class MergeProducer<T> extends AtomicLong implements Producer {
        private static final long serialVersionUID = -1214379189873595503L;
        final MergeSubscriber<T> subscriber;

        public MergeProducer(MergeSubscriber<T> mergeSubscriber) {
            this.subscriber = mergeSubscriber;
        }

        @Override // rx.Producer
        public void request(long j) throws Throwable {
            if (j <= 0) {
                if (j < 0) {
                    throw new IllegalArgumentException("n >= 0 required");
                }
            } else {
                if (get() == Long.MAX_VALUE) {
                    return;
                }
                BackpressureUtils.getAndAddRequest(this, j);
                this.subscriber.emit();
            }
        }

        public long produced(int i) {
            return addAndGet(-i);
        }
    }

    static final class MergeSubscriber<T> extends Subscriber<Observable<? extends T>> {
        static final InnerSubscriber<?>[] EMPTY = new InnerSubscriber[0];
        final Subscriber<? super T> child;
        final boolean delayErrors;
        volatile boolean done;
        boolean emitting;
        volatile ConcurrentLinkedQueue<Throwable> errors;
        long lastId;
        int lastIndex;
        final int maxConcurrent;
        boolean missed;
        MergeProducer<T> producer;
        volatile RxRingBuffer queue;
        volatile CompositeSubscription subscriptions;
        long uniqueId;
        final NotificationLite<T> nl = NotificationLite.instance();
        final Object innerGuard = new Object();
        volatile InnerSubscriber<?>[] innerSubscribers = EMPTY;

        public MergeSubscriber(Subscriber<? super T> subscriber, boolean z, int i) {
            this.child = subscriber;
            this.delayErrors = z;
            this.maxConcurrent = i;
            request(Math.min(i, RxRingBuffer.SIZE));
        }

        Queue<Throwable> getOrCreateErrorQueue() {
            ConcurrentLinkedQueue<Throwable> concurrentLinkedQueue;
            ConcurrentLinkedQueue<Throwable> concurrentLinkedQueue2 = this.errors;
            if (concurrentLinkedQueue2 != null) {
                return concurrentLinkedQueue2;
            }
            synchronized (this) {
                concurrentLinkedQueue = this.errors;
                if (concurrentLinkedQueue == null) {
                    concurrentLinkedQueue = new ConcurrentLinkedQueue<>();
                    this.errors = concurrentLinkedQueue;
                }
            }
            return concurrentLinkedQueue;
        }

        CompositeSubscription getOrCreateComposite() {
            CompositeSubscription compositeSubscription;
            boolean z;
            CompositeSubscription compositeSubscription2 = this.subscriptions;
            if (compositeSubscription2 != null) {
                return compositeSubscription2;
            }
            synchronized (this) {
                compositeSubscription = this.subscriptions;
                if (compositeSubscription == null) {
                    compositeSubscription = new CompositeSubscription();
                    this.subscriptions = compositeSubscription;
                    z = true;
                } else {
                    z = false;
                }
            }
            if (z) {
                add(compositeSubscription);
            }
            return compositeSubscription;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // rx.Observer
        public void onNext(Observable<? extends T> observable) throws Throwable {
            if (observable == null) {
                return;
            }
            if (observable instanceof ScalarSynchronousObservable) {
                tryEmit(((ScalarSynchronousObservable) observable).get());
                return;
            }
            long j = this.uniqueId;
            this.uniqueId = 1 + j;
            InnerSubscriber innerSubscriber = new InnerSubscriber(this, j);
            addInner(innerSubscriber);
            observable.unsafeSubscribe(innerSubscriber);
            emit();
        }

        private void reportError() {
            ArrayList arrayList = new ArrayList(this.errors);
            if (arrayList.size() == 1) {
                this.child.onError((Throwable) arrayList.get(0));
            } else {
                this.child.onError(new CompositeException(arrayList));
            }
        }

        @Override // rx.Observer
        public void onError(Throwable th) throws Throwable {
            getOrCreateErrorQueue().offer(th);
            this.done = true;
            emit();
        }

        @Override // rx.Observer
        public void onCompleted() throws Throwable {
            this.done = true;
            emit();
        }

        /* JADX WARN: Multi-variable type inference failed */
        void addInner(InnerSubscriber<T> innerSubscriber) {
            getOrCreateComposite().add(innerSubscriber);
            synchronized (this.innerGuard) {
                InnerSubscriber<?>[] innerSubscriberArr = this.innerSubscribers;
                int length = innerSubscriberArr.length;
                InnerSubscriber<?>[] innerSubscriberArr2 = new InnerSubscriber[length + 1];
                System.arraycopy(innerSubscriberArr, 0, innerSubscriberArr2, 0, length);
                innerSubscriberArr2[length] = innerSubscriber;
                this.innerSubscribers = innerSubscriberArr2;
            }
        }

        void removeInner(InnerSubscriber<T> innerSubscriber) {
            RxRingBuffer rxRingBuffer = innerSubscriber.queue;
            if (rxRingBuffer != null) {
                rxRingBuffer.release();
            }
            this.subscriptions.remove(innerSubscriber);
            synchronized (this.innerGuard) {
                InnerSubscriber<?>[] innerSubscriberArr = this.innerSubscribers;
                int length = innerSubscriberArr.length;
                int i = 0;
                while (true) {
                    if (i >= length) {
                        i = -1;
                        break;
                    } else if (innerSubscriber.equals(innerSubscriberArr[i])) {
                        break;
                    } else {
                        i++;
                    }
                }
                if (i < 0) {
                    return;
                }
                if (length == 1) {
                    this.innerSubscribers = EMPTY;
                    return;
                }
                InnerSubscriber<?>[] innerSubscriberArr2 = new InnerSubscriber[length - 1];
                System.arraycopy(innerSubscriberArr, 0, innerSubscriberArr2, 0, i);
                System.arraycopy(innerSubscriberArr, i + 1, innerSubscriberArr2, i, (length - i) - 1);
                this.innerSubscribers = innerSubscriberArr2;
            }
        }

        void tryEmit(InnerSubscriber<T> innerSubscriber, T t) throws Throwable {
            long j = this.producer.get();
            boolean z = false;
            if (j != 0) {
                synchronized (this) {
                    j = this.producer.get();
                    if (!this.emitting && j != 0) {
                        this.emitting = true;
                        z = true;
                    }
                }
            }
            if (z) {
                emitScalar(innerSubscriber, t, j);
            } else {
                queueScalar(innerSubscriber, t);
            }
        }

        protected void queueScalar(InnerSubscriber<T> innerSubscriber, T t) throws Throwable {
            RxRingBuffer spscInstance = innerSubscriber.queue;
            if (spscInstance == null) {
                spscInstance = RxRingBuffer.getSpscInstance();
                innerSubscriber.add(spscInstance);
                innerSubscriber.queue = spscInstance;
            }
            try {
                spscInstance.onNext(this.nl.next(t));
                emit();
            } catch (IllegalStateException e) {
                if (innerSubscriber.isUnsubscribed()) {
                    return;
                }
                innerSubscriber.unsubscribe();
                innerSubscriber.onError(e);
            } catch (MissingBackpressureException e2) {
                innerSubscriber.unsubscribe();
                innerSubscriber.onError(e2);
            }
        }

        /* JADX WARN: Code duplicated, block: B:34:0x004a  */
        /* JADX WARN: Code duplicated, block: B:46:0x004b A[EXC_TOP_SPLITTER, SYNTHETIC] */
        protected void emitScalar(InnerSubscriber<T> innerSubscriber, T t, long j) throws Throwable {
            boolean z = true;
            try {
                try {
                    try {
                        this.child.onNext(t);
                    } catch (Throwable th) {
                        th = th;
                        z = false;
                        if (!z) {
                            synchronized (this) {
                                this.emitting = false;
                            }
                        }
                        throw th;
                    }
                } catch (Throwable th2) {
                    if (!this.delayErrors) {
                        Exceptions.throwIfFatal(th2);
                        innerSubscriber.unsubscribe();
                        innerSubscriber.onError(th2);
                        return;
                    }
                    getOrCreateErrorQueue().offer(th2);
                }
                if (j != Long.MAX_VALUE) {
                    this.producer.produced(1);
                }
                innerSubscriber.requestMore(1L);
                synchronized (this) {
                    if (!this.missed) {
                        this.emitting = false;
                    } else {
                        this.missed = false;
                        emitLoop();
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                if (!z) {
                    synchronized (this) {
                        this.emitting = false;
                    }
                }
                throw th;
            }
        }

        public void requestMore(long j) {
            request(j);
        }

        void tryEmit(T t) throws Throwable {
            long j = this.producer.get();
            boolean z = false;
            if (j != 0) {
                synchronized (this) {
                    j = this.producer.get();
                    if (!this.emitting && j != 0) {
                        this.emitting = true;
                        z = true;
                    }
                }
            }
            if (z) {
                emitScalar(t, j);
            } else {
                queueScalar(t);
            }
        }

        protected void queueScalar(T t) throws Throwable {
            RxRingBuffer spscInstance = this.queue;
            if (spscInstance == null) {
                spscInstance = RxRingBuffer.getSpscInstance();
                add(spscInstance);
                this.queue = spscInstance;
            }
            try {
                spscInstance.onNext(this.nl.next(t));
                emit();
            } catch (IllegalStateException e) {
                if (isUnsubscribed()) {
                    return;
                }
                unsubscribe();
                onError(e);
            } catch (MissingBackpressureException e2) {
                unsubscribe();
                onError(e2);
            }
        }

        /* JADX WARN: Code duplicated, block: B:34:0x004a  */
        /* JADX WARN: Code duplicated, block: B:46:0x004b A[EXC_TOP_SPLITTER, SYNTHETIC] */
        protected void emitScalar(T t, long j) throws Throwable {
            boolean z = true;
            try {
                try {
                    try {
                        this.child.onNext(t);
                    } catch (Throwable th) {
                        th = th;
                        z = false;
                        if (!z) {
                            synchronized (this) {
                                this.emitting = false;
                            }
                        }
                        throw th;
                    }
                } catch (Throwable th2) {
                    if (!this.delayErrors) {
                        Exceptions.throwIfFatal(th2);
                        unsubscribe();
                        onError(th2);
                        return;
                    }
                    getOrCreateErrorQueue().offer(th2);
                }
                if (j != Long.MAX_VALUE) {
                    this.producer.produced(1);
                }
                requestMore(1L);
                synchronized (this) {
                    if (!this.missed) {
                        this.emitting = false;
                    } else {
                        this.missed = false;
                        emitLoop();
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                if (!z) {
                    synchronized (this) {
                        this.emitting = false;
                    }
                }
                throw th;
            }
        }

        void emit() throws Throwable {
            synchronized (this) {
                if (this.emitting) {
                    this.missed = true;
                } else {
                    this.emitting = true;
                    emitLoop();
                }
            }
        }

        /* JADX WARN: Bottom block not found for handler: all -> 0x01a6 */
        /* JADX WARN: Code duplicated, block: B:109:0x013c A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:110:0x013e A[Catch: all -> 0x01a8, TRY_ENTER, TryCatch #6 {all -> 0x01a8, blocks: (B:3:0x0003, B:4:0x0005, B:7:0x000c, B:17:0x0030, B:22:0x003f, B:34:0x0064, B:26:0x004a, B:28:0x004e, B:33:0x005d, B:38:0x007b, B:45:0x0096, B:48:0x00a1, B:51:0x00a9, B:53:0x00ad, B:56:0x00b4, B:59:0x00bd, B:57:0x00b8, B:62:0x00c3, B:64:0x00ca, B:72:0x00dd, B:75:0x00e6, B:78:0x00eb, B:79:0x00ee, B:82:0x00fa, B:85:0x0101, B:89:0x0109, B:92:0x0110, B:95:0x0115, B:98:0x011c, B:110:0x013e, B:112:0x014a, B:116:0x0154, B:119:0x015c, B:121:0x0162, B:124:0x016c, B:127:0x0172, B:130:0x0177, B:131:0x017b, B:134:0x0187, B:137:0x018f, B:23:0x0045), top: B:179:0x0003, inners: #8 }] */
        /* JADX WARN: Code duplicated, block: B:111:0x0145  */
        /* JADX WARN: Code duplicated, block: B:115:0x0152 A[ADDED_TO_REGION] */
        /* JADX WARN: Code duplicated, block: B:124:0x016c A[Catch: all -> 0x01a8, TryCatch #6 {all -> 0x01a8, blocks: (B:3:0x0003, B:4:0x0005, B:7:0x000c, B:17:0x0030, B:22:0x003f, B:34:0x0064, B:26:0x004a, B:28:0x004e, B:33:0x005d, B:38:0x007b, B:45:0x0096, B:48:0x00a1, B:51:0x00a9, B:53:0x00ad, B:56:0x00b4, B:59:0x00bd, B:57:0x00b8, B:62:0x00c3, B:64:0x00ca, B:72:0x00dd, B:75:0x00e6, B:78:0x00eb, B:79:0x00ee, B:82:0x00fa, B:85:0x0101, B:89:0x0109, B:92:0x0110, B:95:0x0115, B:98:0x011c, B:110:0x013e, B:112:0x014a, B:116:0x0154, B:119:0x015c, B:121:0x0162, B:124:0x016c, B:127:0x0172, B:130:0x0177, B:131:0x017b, B:134:0x0187, B:137:0x018f, B:23:0x0045), top: B:179:0x0003, inners: #8 }] */
        /* JADX WARN: Code duplicated, block: B:127:0x0172 A[Catch: all -> 0x01a8, TryCatch #6 {all -> 0x01a8, blocks: (B:3:0x0003, B:4:0x0005, B:7:0x000c, B:17:0x0030, B:22:0x003f, B:34:0x0064, B:26:0x004a, B:28:0x004e, B:33:0x005d, B:38:0x007b, B:45:0x0096, B:48:0x00a1, B:51:0x00a9, B:53:0x00ad, B:56:0x00b4, B:59:0x00bd, B:57:0x00b8, B:62:0x00c3, B:64:0x00ca, B:72:0x00dd, B:75:0x00e6, B:78:0x00eb, B:79:0x00ee, B:82:0x00fa, B:85:0x0101, B:89:0x0109, B:92:0x0110, B:95:0x0115, B:98:0x011c, B:110:0x013e, B:112:0x014a, B:116:0x0154, B:119:0x015c, B:121:0x0162, B:124:0x016c, B:127:0x0172, B:130:0x0177, B:131:0x017b, B:134:0x0187, B:137:0x018f, B:23:0x0045), top: B:179:0x0003, inners: #8 }] */
        /* JADX WARN: Code duplicated, block: B:129:0x0176  */
        /* JADX WARN: Code duplicated, block: B:159:0x01ac  */
        /* JADX WARN: Code duplicated, block: B:169:0x01ad A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:188:0x0100 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:189:0x010f A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:190:0x016b A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:207:0x0171 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:209:0x0177 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:210:0x0154 A[EDGE_INSN: B:210:0x0154->B:116:0x0154 BREAK  A[LOOP:5: B:86:0x0104->B:212:?], SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:82:0x00fa A[Catch: all -> 0x01a8, TryCatch #6 {all -> 0x01a8, blocks: (B:3:0x0003, B:4:0x0005, B:7:0x000c, B:17:0x0030, B:22:0x003f, B:34:0x0064, B:26:0x004a, B:28:0x004e, B:33:0x005d, B:38:0x007b, B:45:0x0096, B:48:0x00a1, B:51:0x00a9, B:53:0x00ad, B:56:0x00b4, B:59:0x00bd, B:57:0x00b8, B:62:0x00c3, B:64:0x00ca, B:72:0x00dd, B:75:0x00e6, B:78:0x00eb, B:79:0x00ee, B:82:0x00fa, B:85:0x0101, B:89:0x0109, B:92:0x0110, B:95:0x0115, B:98:0x011c, B:110:0x013e, B:112:0x014a, B:116:0x0154, B:119:0x015c, B:121:0x0162, B:124:0x016c, B:127:0x0172, B:130:0x0177, B:131:0x017b, B:134:0x0187, B:137:0x018f, B:23:0x0045), top: B:179:0x0003, inners: #8 }] */
        /* JADX WARN: Code duplicated, block: B:85:0x0101 A[Catch: all -> 0x01a8, TryCatch #6 {all -> 0x01a8, blocks: (B:3:0x0003, B:4:0x0005, B:7:0x000c, B:17:0x0030, B:22:0x003f, B:34:0x0064, B:26:0x004a, B:28:0x004e, B:33:0x005d, B:38:0x007b, B:45:0x0096, B:48:0x00a1, B:51:0x00a9, B:53:0x00ad, B:56:0x00b4, B:59:0x00bd, B:57:0x00b8, B:62:0x00c3, B:64:0x00ca, B:72:0x00dd, B:75:0x00e6, B:78:0x00eb, B:79:0x00ee, B:82:0x00fa, B:85:0x0101, B:89:0x0109, B:92:0x0110, B:95:0x0115, B:98:0x011c, B:110:0x013e, B:112:0x014a, B:116:0x0154, B:119:0x015c, B:121:0x0162, B:124:0x016c, B:127:0x0172, B:130:0x0177, B:131:0x017b, B:134:0x0187, B:137:0x018f, B:23:0x0045), top: B:179:0x0003, inners: #8 }] */
        /* JADX WARN: Code duplicated, block: B:89:0x0109 A[Catch: all -> 0x01a8, TryCatch #6 {all -> 0x01a8, blocks: (B:3:0x0003, B:4:0x0005, B:7:0x000c, B:17:0x0030, B:22:0x003f, B:34:0x0064, B:26:0x004a, B:28:0x004e, B:33:0x005d, B:38:0x007b, B:45:0x0096, B:48:0x00a1, B:51:0x00a9, B:53:0x00ad, B:56:0x00b4, B:59:0x00bd, B:57:0x00b8, B:62:0x00c3, B:64:0x00ca, B:72:0x00dd, B:75:0x00e6, B:78:0x00eb, B:79:0x00ee, B:82:0x00fa, B:85:0x0101, B:89:0x0109, B:92:0x0110, B:95:0x0115, B:98:0x011c, B:110:0x013e, B:112:0x014a, B:116:0x0154, B:119:0x015c, B:121:0x0162, B:124:0x016c, B:127:0x0172, B:130:0x0177, B:131:0x017b, B:134:0x0187, B:137:0x018f, B:23:0x0045), top: B:179:0x0003, inners: #8 }] */
        /* JADX WARN: Code duplicated, block: B:92:0x0110 A[Catch: all -> 0x01a8, TryCatch #6 {all -> 0x01a8, blocks: (B:3:0x0003, B:4:0x0005, B:7:0x000c, B:17:0x0030, B:22:0x003f, B:34:0x0064, B:26:0x004a, B:28:0x004e, B:33:0x005d, B:38:0x007b, B:45:0x0096, B:48:0x00a1, B:51:0x00a9, B:53:0x00ad, B:56:0x00b4, B:59:0x00bd, B:57:0x00b8, B:62:0x00c3, B:64:0x00ca, B:72:0x00dd, B:75:0x00e6, B:78:0x00eb, B:79:0x00ee, B:82:0x00fa, B:85:0x0101, B:89:0x0109, B:92:0x0110, B:95:0x0115, B:98:0x011c, B:110:0x013e, B:112:0x014a, B:116:0x0154, B:119:0x015c, B:121:0x0162, B:124:0x016c, B:127:0x0172, B:130:0x0177, B:131:0x017b, B:134:0x0187, B:137:0x018f, B:23:0x0045), top: B:179:0x0003, inners: #8 }] */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        void emitLoop() throws java.lang.Throwable {
            /*
                Method dump skipped, instruction units count: 437
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: rx.internal.operators.OperatorMerge.MergeSubscriber.emitLoop():void");
        }

        boolean checkTerminate() {
            if (this.child.isUnsubscribed()) {
                return true;
            }
            ConcurrentLinkedQueue<Throwable> concurrentLinkedQueue = this.errors;
            if (this.delayErrors || concurrentLinkedQueue == null || concurrentLinkedQueue.isEmpty()) {
                return false;
            }
            try {
                reportError();
                return true;
            } finally {
                unsubscribe();
            }
        }
    }

    static final class InnerSubscriber<T> extends Subscriber<T> {
        static final int limit = RxRingBuffer.SIZE / 4;
        volatile boolean done;
        final long id;
        int outstanding;
        final MergeSubscriber<T> parent;
        volatile RxRingBuffer queue;

        public InnerSubscriber(MergeSubscriber<T> mergeSubscriber, long j) {
            this.parent = mergeSubscriber;
            this.id = j;
        }

        @Override // rx.Subscriber
        public void onStart() {
            this.outstanding = RxRingBuffer.SIZE;
            request(RxRingBuffer.SIZE);
        }

        @Override // rx.Observer
        public void onNext(T t) throws Throwable {
            this.parent.tryEmit(this, t);
        }

        @Override // rx.Observer
        public void onError(Throwable th) throws Throwable {
            this.done = true;
            this.parent.getOrCreateErrorQueue().offer(th);
            this.parent.emit();
        }

        @Override // rx.Observer
        public void onCompleted() throws Throwable {
            this.done = true;
            this.parent.emit();
        }

        public void requestMore(long j) {
            int i = this.outstanding - ((int) j);
            if (i > limit) {
                this.outstanding = i;
                return;
            }
            this.outstanding = RxRingBuffer.SIZE;
            int i2 = RxRingBuffer.SIZE - i;
            if (i2 > 0) {
                request(i2);
            }
        }
    }
}
