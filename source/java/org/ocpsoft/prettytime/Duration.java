package org.ocpsoft.prettytime;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface Duration {
    long getDelta();

    long getQuantity();

    long getQuantityRounded(int i);

    TimeUnit getUnit();

    boolean isInFuture();

    boolean isInPast();
}
