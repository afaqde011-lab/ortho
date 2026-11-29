package com.lazygeniouz.dfc.file.internals;

import android.content.Context;
import android.net.Uri;
import com.facebook.places.model.PlaceFields;
import com.lazygeniouz.dfc.file.DocumentFileCompat;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.List;
import kotlin.Metadata;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: SingleDocumentFileCompat.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010 \n\u0000\b\u0000\u0018\u00002\u00020\u0001B\u0017\b\u0010\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0001¢\u0006\u0002\u0010\u0005BG\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\b\b\u0002\u0010\b\u001a\u00020\u0007\u0012\b\b\u0002\u0010\t\u001a\u00020\n\u0012\b\b\u0002\u0010\u000b\u001a\u00020\n\u0012\b\b\u0002\u0010\f\u001a\u00020\u0007\u0012\b\b\u0002\u0010\r\u001a\u00020\u000e¢\u0006\u0002\u0010\u000fJ\u0010\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0016J\u0010\u0010\u0014\u001a\u00020\u00112\u0006\u0010\u0015\u001a\u00020\u0013H\u0016J\u0012\u0010\u0016\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0017\u001a\u00020\u0007H\u0016J\u001a\u0010\u0018\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0019\u001a\u00020\u00072\u0006\u0010\u0017\u001a\u00020\u0007H\u0016J\u0012\u0010\u001a\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0017\u001a\u00020\u0007H\u0016J\u000e\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\u00010\u001cH\u0016¨\u0006\u001d"}, d2 = {"Lcom/lazygeniouz/dfc/file/internals/SingleDocumentFileCompat;", "Lcom/lazygeniouz/dfc/file/DocumentFileCompat;", PlaceFields.CONTEXT, "Landroid/content/Context;", "fileCompat", "(Landroid/content/Context;Lcom/lazygeniouz/dfc/file/DocumentFileCompat;)V", "documentUri", "", "documentName", "documentSize", "", "lastModifiedTime", "documentMimeType", "documentFlags", "", "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;I)V", "copyFrom", "", "source", "Landroid/net/Uri;", "copyTo", "destination", "createDirectory", "name", "createFile", "mimeType", "findFile", "listFiles", "", "dfc_release"}, k = 1, mv = {1, 7, 1}, xi = 48)
public final class SingleDocumentFileCompat extends DocumentFileCompat {
    public /* synthetic */ SingleDocumentFileCompat(Context context, String str, String str2, long j, long j2, String str3, int i, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, str, (i2 & 4) != 0 ? "" : str2, (i2 & 8) != 0 ? 0L : j, (i2 & 16) != 0 ? -1L : j2, (i2 & 32) != 0 ? "" : str3, (i2 & 64) != 0 ? -1 : i);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public SingleDocumentFileCompat(Context context, String documentUri, String documentName, long j, long j2, String documentMimeType, int i) {
        super(context, documentUri, documentName, j, j2, i, documentMimeType);
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(documentUri, "documentUri");
        Intrinsics.checkNotNullParameter(documentName, "documentName");
        Intrinsics.checkNotNullParameter(documentMimeType, "documentMimeType");
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public SingleDocumentFileCompat(Context context, DocumentFileCompat fileCompat) {
        this(context, fileCompat.getPath(), fileCompat.getName(), fileCompat.getLength(), fileCompat.getLastModified(), fileCompat.getDocumentMimeType(), fileCompat.getDocumentFlags());
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(fileCompat, "fileCompat");
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public DocumentFileCompat createFile(String mimeType, String name) {
        Intrinsics.checkNotNullParameter(mimeType, "mimeType");
        Intrinsics.checkNotNullParameter(name, "name");
        throw new UnsupportedOperationException();
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public DocumentFileCompat createDirectory(String name) {
        Intrinsics.checkNotNullParameter(name, "name");
        throw new UnsupportedOperationException();
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public List<DocumentFileCompat> listFiles() {
        throw new UnsupportedOperationException();
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public DocumentFileCompat findFile(String name) {
        Intrinsics.checkNotNullParameter(name, "name");
        throw new UnsupportedOperationException();
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public void copyTo(Uri destination) throws IOException {
        Intrinsics.checkNotNullParameter(destination, "destination");
        InputStream inputStreamOpenInputStream = getContext().getContentResolver().openInputStream(getUri());
        Intrinsics.checkNotNull(inputStreamOpenInputStream);
        OutputStream outputStreamOpenOutputStream = getContext().getContentResolver().openOutputStream(destination);
        Intrinsics.checkNotNull(outputStreamOpenOutputStream);
        InputStream inputStream = inputStreamOpenInputStream;
        try {
            ByteStreamsKt.copyTo$default(inputStream, outputStreamOpenOutputStream, 0, 2, null);
            CloseableKt.closeFinally(inputStream, null);
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                CloseableKt.closeFinally(inputStream, th);
                throw th2;
            }
        }
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public void copyFrom(Uri source) throws IOException {
        Intrinsics.checkNotNullParameter(source, "source");
        InputStream inputStreamOpenInputStream = getContext().getContentResolver().openInputStream(source);
        Intrinsics.checkNotNull(inputStreamOpenInputStream);
        OutputStream outputStreamOpenOutputStream = getContext().getContentResolver().openOutputStream(getUri());
        Intrinsics.checkNotNull(outputStreamOpenOutputStream);
        InputStream inputStream = inputStreamOpenInputStream;
        try {
            ByteStreamsKt.copyTo$default(inputStream, outputStreamOpenOutputStream, 0, 2, null);
            CloseableKt.closeFinally(inputStream, null);
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                CloseableKt.closeFinally(inputStream, th);
                throw th2;
            }
        }
    }
}
