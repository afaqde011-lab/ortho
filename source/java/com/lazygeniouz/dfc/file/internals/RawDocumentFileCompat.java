package com.lazygeniouz.dfc.file.internals;

import android.content.Context;
import android.net.Uri;
import android.webkit.MimeTypeMap;
import com.lazygeniouz.dfc.extension.ExtensionKt;
import com.lazygeniouz.dfc.file.DocumentFileCompat;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: RawDocumentFileCompat.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u000e\n\u0002\u0010 \n\u0002\b\u0003\b\u0000\u0018\u0000 ,2\u00020\u0001:\u0001,B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\b\u0010\u0017\u001a\u00020\u0018H\u0016J\b\u0010\u0019\u001a\u00020\u0018H\u0016J\u0010\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u0014H\u0016J\u0010\u0010\u001d\u001a\u00020\u001b2\u0006\u0010\u001e\u001a\u00020\u0014H\u0016J\u0012\u0010\u001f\u001a\u0004\u0018\u00010\u00012\u0006\u0010 \u001a\u00020\bH\u0016J\u001a\u0010!\u001a\u0004\u0018\u00010\u00012\u0006\u0010\"\u001a\u00020\b2\u0006\u0010 \u001a\u00020\bH\u0016J\b\u0010#\u001a\u00020\u0018H\u0016J\b\u0010$\u001a\u00020\u0018H\u0016J\u0012\u0010%\u001a\u0004\u0018\u00010\u00012\u0006\u0010 \u001a\u00020\bH\u0016J\b\u0010&\u001a\u00020\u0018H\u0016J\b\u0010'\u001a\u00020\u0018H\u0016J\b\u0010(\u001a\u00020\u0018H\u0016J\u000e\u0010)\u001a\b\u0012\u0004\u0012\u00020\u00010*H\u0016J\u0010\u0010+\u001a\u00020\u00182\u0006\u0010 \u001a\u00020\bH\u0016R\u0014\u0010\u0007\u001a\u00020\b8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\t\u0010\nR\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000b\u0010\f\"\u0004\b\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\u00108VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0011\u0010\u0012R\u0014\u0010\u0013\u001a\u00020\u00148VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0015\u0010\u0016¨\u0006-"}, d2 = {"Lcom/lazygeniouz/dfc/file/internals/RawDocumentFileCompat;", "Lcom/lazygeniouz/dfc/file/DocumentFileCompat;", "context", "Landroid/content/Context;", "file", "Ljava/io/File;", "(Landroid/content/Context;Ljava/io/File;)V", "extension", "", "getExtension", "()Ljava/lang/String;", "getFile", "()Ljava/io/File;", "setFile", "(Ljava/io/File;)V", DbHelper.KEY_ATTACHMENT_LENGTH, "", "getLength", "()J", DbHelper.KEY_ATTACHMENT_URI, "Landroid/net/Uri;", "getUri", "()Landroid/net/Uri;", "canRead", "", "canWrite", "copyFrom", "", "source", "copyTo", "destination", "createDirectory", "name", "createFile", "mimeType", "delete", "exists", "findFile", "isDirectory", "isFile", "isVirtual", "listFiles", "", "renameTo", "Companion", "dfc_release"}, k = 1, mv = {1, 7, 1}, xi = 48)
public final class RawDocumentFileCompat extends DocumentFileCompat {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private File file;

    /* JADX INFO: compiled from: RawDocumentFileCompat.kt */
    @Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0080\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0015\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0000¢\u0006\u0002\b\u0007¨\u0006\b"}, d2 = {"Lcom/lazygeniouz/dfc/file/internals/RawDocumentFileCompat$Companion;", "", "()V", "getMimeType", "", "file", "Ljava/io/File;", "getMimeType$dfc_release", "dfc_release"}, k = 1, mv = {1, 7, 1}, xi = 48)
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        public final String getMimeType$dfc_release(File file) {
            Intrinsics.checkNotNullParameter(file, "file");
            if (file.isDirectory()) {
                return "";
            }
            String mimeTypeFromExtension = MimeTypeMap.getSingleton().getMimeTypeFromExtension(FilesKt.getExtension(file));
            return mimeTypeFromExtension != null ? mimeTypeFromExtension : "application/octet-stream";
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RawDocumentFileCompat(Context context, File file) {
        super(context, file);
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(file, "file");
        this.file = file;
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public boolean canRead() {
        return this.file.canRead();
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public boolean canWrite() {
        return this.file.canWrite();
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public void copyFrom(Uri source) throws IOException {
        Intrinsics.checkNotNullParameter(source, "source");
        InputStream inputStreamOpenInputStream = getContext().getContentResolver().openInputStream(source);
        Intrinsics.checkNotNull(inputStreamOpenInputStream);
        InputStream inputStream = inputStreamOpenInputStream;
        try {
            ByteStreamsKt.copyTo$default(inputStream, new FileOutputStream(this.file), 0, 2, null);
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
    public void copyTo(Uri destination) throws IOException {
        Intrinsics.checkNotNullParameter(destination, "destination");
        OutputStream outputStreamOpenOutputStream = getContext().getContentResolver().openOutputStream(destination);
        Intrinsics.checkNotNull(outputStreamOpenOutputStream);
        FileInputStream fileInputStream = new FileInputStream(this.file);
        try {
            ByteStreamsKt.copyTo$default(fileInputStream, outputStreamOpenOutputStream, 0, 2, null);
            CloseableKt.closeFinally(fileInputStream, null);
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                CloseableKt.closeFinally(fileInputStream, th);
                throw th2;
            }
        }
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public DocumentFileCompat createDirectory(String name) {
        Intrinsics.checkNotNullParameter(name, "name");
        File file = new File(this.file, name);
        if (file.isDirectory() || file.mkdir()) {
            return DocumentFileCompat.INSTANCE.fromFile(getContext(), file);
        }
        return null;
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public DocumentFileCompat createFile(String mimeType, String name) {
        Intrinsics.checkNotNullParameter(mimeType, "mimeType");
        Intrinsics.checkNotNullParameter(name, "name");
        String extensionFromMimeType = MimeTypeMap.getSingleton().getExtensionFromMimeType(mimeType);
        if (extensionFromMimeType != null) {
            name = name + '.' + extensionFromMimeType;
        }
        File file = new File(this.file, name);
        try {
            if (file.createNewFile()) {
                return DocumentFileCompat.INSTANCE.fromFile(getContext(), file);
            }
            return null;
        } catch (Exception e) {
            System.out.println((Object) ("DocumentFileCompat: Exception while creating a document = " + e.getMessage()));
            return null;
        }
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public boolean delete() {
        return FilesKt.deleteRecursively(this.file);
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public boolean exists() {
        return this.file.exists();
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public DocumentFileCompat findFile(String name) {
        Intrinsics.checkNotNullParameter(name, "name");
        return ExtensionKt.findFile(listFiles(), name);
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public String getExtension() {
        return FilesKt.getExtension(this.file);
    }

    public final File getFile() {
        return this.file;
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public long getLength() {
        return this.file.length();
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public Uri getUri() {
        Uri uriFromFile = Uri.fromFile(this.file);
        Intrinsics.checkNotNullExpressionValue(uriFromFile, "fromFile(file)");
        return uriFromFile;
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public boolean isDirectory() {
        return this.file.isDirectory();
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public boolean isFile() {
        return this.file.isFile();
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public boolean isVirtual() {
        return false;
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public List<DocumentFileCompat> listFiles() {
        ArrayList arrayList = new ArrayList();
        File[] fileArrListFiles = this.file.listFiles();
        if (fileArrListFiles != null) {
            for (File child : fileArrListFiles) {
                DocumentFileCompat.Companion companion = DocumentFileCompat.INSTANCE;
                Context context$dfc_release = getContext();
                Intrinsics.checkNotNullExpressionValue(child, "child");
                arrayList.add(companion.fromFile(context$dfc_release, child));
            }
        }
        return arrayList;
    }

    @Override // com.lazygeniouz.dfc.file.DocumentFileCompat
    public boolean renameTo(String name) {
        Intrinsics.checkNotNullParameter(name, "name");
        File file = new File(this.file.getParentFile(), name);
        if (!this.file.renameTo(file)) {
            return false;
        }
        this.file = file;
        return true;
    }

    public final void setFile(File file) {
        Intrinsics.checkNotNullParameter(file, "<set-?>");
        this.file = file;
    }
}
