package com.ibm.icu.impl;

import java.util.ArrayList;
import java.util.EventListener;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public abstract class ICUNotifier {

    /* JADX INFO: renamed from: listeners, reason: collision with root package name */
    private List<EventListener> f5listeners;
    private final Object notifyLock = new Object();
    private NotifyThread notifyThread;

    private static class NotifyThread extends Thread {
        private final ICUNotifier notifier;
        private final List<EventListener[]> queue = new ArrayList();

        NotifyThread(ICUNotifier iCUNotifier) {
            this.notifier = iCUNotifier;
        }

        public void queue(EventListener[] eventListenerArr) {
            synchronized (this) {
                this.queue.add(eventListenerArr);
                notify();
            }
        }

        /* JADX WARN: Bottom block not found for handler: all -> 0x0024 */
        @Override // java.lang.Thread, java.lang.Runnable
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public void run() {
            /*
                r4 = this;
            L0:
                monitor-enter(r4)     // Catch: java.lang.InterruptedException -> L0
            L1:
                java.util.List<java.util.EventListener[]> r0 = r4.queue     // Catch: java.lang.Throwable -> L24
                boolean r0 = r0.isEmpty()     // Catch: java.lang.Throwable -> L24
                if (r0 == 0) goto Ld
                r4.wait()     // Catch: java.lang.Throwable -> L24
                goto L1
            Ld:
                java.util.List<java.util.EventListener[]> r0 = r4.queue     // Catch: java.lang.Throwable -> L24
                r1 = 0
                java.lang.Object r0 = r0.remove(r1)     // Catch: java.lang.Throwable -> L24
                java.util.EventListener[] r0 = (java.util.EventListener[]) r0     // Catch: java.lang.Throwable -> L24
                monitor-exit(r4)     // Catch: java.lang.Throwable -> L24
            L17:
                int r2 = r0.length     // Catch: java.lang.InterruptedException -> L0
                if (r1 >= r2) goto L0
                com.ibm.icu.impl.ICUNotifier r2 = r4.notifier     // Catch: java.lang.InterruptedException -> L0
                r3 = r0[r1]     // Catch: java.lang.InterruptedException -> L0
                r2.notifyListener(r3)     // Catch: java.lang.InterruptedException -> L0
                int r1 = r1 + 1
                goto L17
            L24:
                r0 = move-exception
                monitor-exit(r4)     // Catch: java.lang.Throwable -> L24
                throw r0     // Catch: java.lang.InterruptedException -> L0
            */
            throw new UnsupportedOperationException("Method not decompiled: com.ibm.icu.impl.ICUNotifier.NotifyThread.run():void");
        }
    }

    protected abstract boolean acceptsListener(EventListener eventListener);

    public void addListener(EventListener eventListener) {
        eventListener.getClass();
        if (!acceptsListener(eventListener)) {
            throw new IllegalStateException("Listener invalid for this notifier.");
        }
        synchronized (this.notifyLock) {
            List<EventListener> list = this.f5listeners;
            if (list == null) {
                this.f5listeners = new ArrayList();
            } else {
                Iterator<EventListener> it = list.iterator();
                while (it.hasNext()) {
                    if (it.next() == eventListener) {
                        return;
                    }
                }
            }
            this.f5listeners.add(eventListener);
        }
    }

    public void notifyChanged() {
        synchronized (this.notifyLock) {
            if (this.f5listeners != null) {
                if (this.notifyThread == null) {
                    NotifyThread notifyThread = new NotifyThread(this);
                    this.notifyThread = notifyThread;
                    notifyThread.setDaemon(true);
                    this.notifyThread.start();
                }
                NotifyThread notifyThread2 = this.notifyThread;
                List<EventListener> list = this.f5listeners;
                notifyThread2.queue((EventListener[]) list.toArray(new EventListener[list.size()]));
            }
        }
    }

    protected abstract void notifyListener(EventListener eventListener);

    public void removeListener(EventListener eventListener) {
        eventListener.getClass();
        synchronized (this.notifyLock) {
            List<EventListener> list = this.f5listeners;
            if (list != null) {
                Iterator<EventListener> it = list.iterator();
                while (it.hasNext()) {
                    if (it.next() == eventListener) {
                        it.remove();
                        if (this.f5listeners.size() == 0) {
                            this.f5listeners = null;
                        }
                        return;
                    }
                }
            }
        }
    }
}
