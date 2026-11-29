package com.ibm.icu.impl;

import java.util.ArrayList;
import java.util.EventListener;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public abstract class ICUNotifier {

    /* JADX INFO: renamed from: listeners, reason: collision with root package name */
    private List<EventListener> f85listeners;
    private final Object notifyLock = new Object();
    private NotifyThread notifyThread;

    protected abstract boolean acceptsListener(EventListener eventListener);

    protected abstract void notifyListener(EventListener eventListener);

    public void addListener(EventListener eventListener) {
        eventListener.getClass();
        if (acceptsListener(eventListener)) {
            synchronized (this.notifyLock) {
                List<EventListener> list = this.f85listeners;
                if (list == null) {
                    this.f85listeners = new ArrayList();
                } else {
                    Iterator<EventListener> it2 = list.iterator();
                    while (it2.hasNext()) {
                        if (it2.next() == eventListener) {
                            return;
                        }
                    }
                }
                this.f85listeners.add(eventListener);
                return;
            }
        }
        throw new IllegalStateException("Listener invalid for this notifier.");
    }

    public void removeListener(EventListener eventListener) {
        eventListener.getClass();
        synchronized (this.notifyLock) {
            List<EventListener> list = this.f85listeners;
            if (list != null) {
                Iterator<EventListener> it2 = list.iterator();
                while (it2.hasNext()) {
                    if (it2.next() == eventListener) {
                        it2.remove();
                        if (this.f85listeners.size() == 0) {
                            this.f85listeners = null;
                        }
                        return;
                    }
                }
            }
        }
    }

    public void notifyChanged() {
        synchronized (this.notifyLock) {
            if (this.f85listeners != null) {
                if (this.notifyThread == null) {
                    NotifyThread notifyThread = new NotifyThread(this);
                    this.notifyThread = notifyThread;
                    notifyThread.setDaemon(true);
                    this.notifyThread.start();
                }
                NotifyThread notifyThread2 = this.notifyThread;
                List<EventListener> list = this.f85listeners;
                notifyThread2.queue((EventListener[]) list.toArray(new EventListener[list.size()]));
            }
        }
    }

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
}
