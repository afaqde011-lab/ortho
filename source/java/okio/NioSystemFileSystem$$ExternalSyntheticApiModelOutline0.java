package okio;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.util.concurrent.Flow;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public final /* synthetic */ class NioSystemFileSystem$$ExternalSyntheticApiModelOutline0 {
    public static /* synthetic */ UncheckedIOException m(IOException iOException) {
        return new UncheckedIOException(iOException);
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ Flow.Processor m193m(Object obj) {
        return (Flow.Processor) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ Flow.Publisher m194m(Object obj) {
        return (Flow.Publisher) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ Flow.Subscriber m195m(Object obj) {
        return (Flow.Subscriber) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* synthetic */ void m196m() {
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ boolean m197m(Object obj) {
        return obj instanceof Flow.Publisher;
    }

    public static /* bridge */ /* synthetic */ boolean m$1(Object obj) {
        return obj instanceof Flow.Subscriber;
    }

    public static /* bridge */ /* synthetic */ boolean m$2(Object obj) {
        return obj instanceof Flow.Processor;
    }
}
