package com.lazygeniouz.dfc.file;

import it.orsozoxi.android.orsonotes.db.DbHelper;
import java.io.Serializable;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: SerializedFile.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u000e\u0018\u0000 \u00172\u00020\u0001:\u0001\u0017B7\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u0012\u0006\u0010\b\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\n¢\u0006\u0002\u0010\u000bR\u0011\u0010\f\u001a\u00020\u00038F¢\u0006\u0006\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\t\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0012R\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u000eR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u000e¨\u0006\u0018"}, d2 = {"Lcom/lazygeniouz/dfc/file/SerializedFile;", "Ljava/io/Serializable;", "uriPath", "", "name", DbHelper.KEY_ATTACHMENT_LENGTH, "", "lastModified", "mimeType", "flags", "", "(Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;I)V", "extension", "getExtension", "()Ljava/lang/String;", "getFlags", "()I", "getLastModified", "()J", "getLength", "getMimeType", "getName", "getUriPath", "Companion", "dfc_release"}, k = 1, mv = {1, 7, 1}, xi = 48)
public final class SerializedFile implements Serializable {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private final int flags;
    private final long lastModified;
    private final long length;
    private final String mimeType;
    private final String name;
    private final String uriPath;

    /* JADX INFO: compiled from: SerializedFile.kt */
    @Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0015\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0000¢\u0006\u0002\b\u0007¨\u0006\b"}, d2 = {"Lcom/lazygeniouz/dfc/file/SerializedFile$Companion;", "", "()V", "from", "Lcom/lazygeniouz/dfc/file/SerializedFile;", "file", "Lcom/lazygeniouz/dfc/file/DocumentFileCompat;", "from$dfc_release", "dfc_release"}, k = 1, mv = {1, 7, 1}, xi = 48)
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        public final SerializedFile from$dfc_release(DocumentFileCompat file) {
            Intrinsics.checkNotNullParameter(file, "file");
            return new SerializedFile(file.getPath(), file.getName(), file.getLength(), file.getLastModified(), file.getDocumentMimeType(), file.getDocumentFlags(), null);
        }
    }

    private SerializedFile(String str, String str2, long j, long j2, String str3, int i) {
        this.uriPath = str;
        this.name = str2;
        this.length = j;
        this.lastModified = j2;
        this.mimeType = str3;
        this.flags = i;
    }

    public /* synthetic */ SerializedFile(String str, String str2, long j, long j2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, j, j2, str3, i);
    }

    public final String getExtension() {
        return StringsKt.substringAfterLast(this.name, '.', "");
    }

    public final int getFlags() {
        return this.flags;
    }

    public final long getLastModified() {
        return this.lastModified;
    }

    public final long getLength() {
        return this.length;
    }

    public final String getMimeType() {
        return this.mimeType;
    }

    public final String getName() {
        return this.name;
    }

    public final String getUriPath() {
        return this.uriPath;
    }
}
