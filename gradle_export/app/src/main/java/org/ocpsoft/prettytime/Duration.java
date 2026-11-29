package org.ocpsoft.prettytime;

/* JADX INFO: loaded from: classes6.dex */
public interface Duration {
    long getDelta();

    long getQuantity();

    long getQuantityRounded(int i);

    TimeUnit getUnit();

    boolean isInFuture();

    boolean isInPast();
}
