package com.ibm.icu.text;

import java.io.File;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.Charset;
import java.nio.file.FileVisitor;
import java.nio.file.Path;
import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.OffsetDateTime;
import java.time.OffsetTime;
import java.time.ZonedDateTime;
import java.time.chrono.ChronoLocalDate;
import java.time.chrono.ChronoLocalDateTime;
import java.time.temporal.Temporal;
import java.util.Optional;
import java.util.StringJoiner;
import java.util.concurrent.CompletionStage;
import java.util.function.BiConsumer;
import java.util.function.IntConsumer;
import java.util.stream.Stream;
import java.util.zip.ZipFile;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public final /* synthetic */ class UnicodeSet$$ExternalSyntheticApiModelOutline0 {
    public static /* synthetic */ UncheckedIOException m(String str, IOException iOException) {
        return new UncheckedIOException(str, iOException);
    }

    public static /* bridge */ /* synthetic */ Class m() {
        return Temporal.class;
    }

    public static /* bridge */ /* synthetic */ FileVisitor m(Object obj) {
        return (FileVisitor) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ Path m3m(Object obj) {
        return (Path) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ LocalDate m5m(Object obj) {
        return (LocalDate) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ LocalDateTime m6m(Object obj) {
        return (LocalDateTime) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ LocalTime m7m(Object obj) {
        return (LocalTime) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ OffsetDateTime m8m(Object obj) {
        return (OffsetDateTime) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ OffsetTime m9m(Object obj) {
        return (OffsetTime) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ ZonedDateTime m12m(Object obj) {
        return (ZonedDateTime) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ ChronoLocalDate m13m(Object obj) {
        return (ChronoLocalDate) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ ChronoLocalDateTime m14m(Object obj) {
        return (ChronoLocalDateTime) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ Temporal m16m(Object obj) {
        return (Temporal) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ Optional m18m(Object obj) {
        return (Optional) obj;
    }

    public static /* synthetic */ StringJoiner m(CharSequence charSequence) {
        return new StringJoiner(charSequence);
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ CompletionStage m19m(Object obj) {
        return (CompletionStage) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ BiConsumer m20m(Object obj) {
        return (BiConsumer) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ IntConsumer m23m(Object obj) {
        return (IntConsumer) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ Stream m25m(Object obj) {
        return (Stream) obj;
    }

    public static /* synthetic */ ZipFile m(File file, Charset charset) {
        return new ZipFile(file, charset);
    }

    public static /* synthetic */ ZipFile m(String str, Charset charset) {
        return new ZipFile(str, charset);
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* synthetic */ void m26m() {
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ boolean m29m(Object obj) {
        return obj instanceof ChronoLocalDate;
    }

    public static /* bridge */ /* synthetic */ boolean m$1(Object obj) {
        return obj instanceof ChronoLocalDateTime;
    }

    public static /* bridge */ /* synthetic */ boolean m$2(Object obj) {
        return obj instanceof ZonedDateTime;
    }

    public static /* bridge */ /* synthetic */ boolean m$3(Object obj) {
        return obj instanceof OffsetDateTime;
    }

    public static /* bridge */ /* synthetic */ boolean m$4(Object obj) {
        return obj instanceof OffsetTime;
    }

    public static /* bridge */ /* synthetic */ boolean m$5(Object obj) {
        return obj instanceof LocalDate;
    }

    public static /* bridge */ /* synthetic */ boolean m$6(Object obj) {
        return obj instanceof LocalDateTime;
    }

    public static /* bridge */ /* synthetic */ boolean m$7(Object obj) {
        return obj instanceof Instant;
    }

    public static /* bridge */ /* synthetic */ boolean m$8(Object obj) {
        return obj instanceof LocalTime;
    }

    public static /* bridge */ /* synthetic */ boolean m$9(Object obj) {
        return obj instanceof Temporal;
    }
}
