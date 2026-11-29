package com.lazygeniouz.dfc.file;

import android.content.Context;
import android.net.Uri;
import android.provider.DocumentsContract;
import com.lazygeniouz.dfc.controller.DocumentController;
import com.lazygeniouz.dfc.file.internals.RawDocumentFileCompat;
import com.lazygeniouz.dfc.file.internals.SingleDocumentFileCompat;
import com.lazygeniouz.dfc.file.internals.TreeDocumentFileCompat;
import com.lazygeniouz.dfc.resolver.ResolverCompat;
import it.feio.android.simplegallery.GalleryPagerFragment;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import java.io.File;
import java.util.List;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: DocumentFileCompat.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u0000`\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\r\n\u0002\u0010 \n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\b&\u0018\u0000 >2\u00020\u0001:\u0001>B\u0017\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006BG\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\b\b\u0002\u0010\t\u001a\u00020\b\u0012\b\b\u0002\u0010\n\u001a\u00020\u000b\u0012\b\b\u0002\u0010\f\u001a\u00020\u000b\u0012\b\b\u0002\u0010\r\u001a\u00020\u000e\u0012\b\b\u0002\u0010\u000f\u001a\u00020\b¢\u0006\u0002\u0010\u0010J\b\u0010(\u001a\u00020)H\u0016J\b\u0010*\u001a\u00020)H\u0016J\u0010\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020%H&J\u0010\u0010.\u001a\u00020,2\u0006\u0010/\u001a\u00020%H&J\u0012\u00100\u001a\u0004\u0018\u00010\u00002\u0006\u0010\t\u001a\u00020\bH&J\u001a\u00101\u001a\u0004\u0018\u00010\u00002\u0006\u00102\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\bH&J\b\u00103\u001a\u00020)H\u0016J\b\u00104\u001a\u00020)H\u0016J\u0012\u00105\u001a\u0004\u0018\u00010\u00002\u0006\u0010\t\u001a\u00020\bH&J\b\u00106\u001a\u00020)H\u0016J\b\u00107\u001a\u00020)H\u0016J\b\u00108\u001a\u00020)H\u0016J\u000e\u00109\u001a\b\u0012\u0004\u0012\u00020\u00000:H&J\u0010\u0010;\u001a\u00020)2\u0006\u0010\t\u001a\u00020\bH\u0016J\u0006\u0010<\u001a\u00020=R\u0014\u0010\u0002\u001a\u00020\u0003X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0014\u0010\r\u001a\u00020\u000eX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0014\u0010\u000f\u001a\u00020\bX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0014\u0010\u0017\u001a\u00020\b8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0018\u0010\u0016R\u001b\u0010\u0019\u001a\u00020\u001a8@X\u0080\u0084\u0002¢\u0006\f\n\u0004\b\u001d\u0010\u001e\u001a\u0004\b\u001b\u0010\u001cR\u0011\u0010\f\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010 R\u0014\u0010\n\u001a\u00020\u000bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b!\u0010 R\u0011\u0010\t\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010\u0016R\u0014\u0010\u0007\u001a\u00020\bX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b#\u0010\u0016R\u0014\u0010$\u001a\u00020%8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b&\u0010'¨\u0006?"}, d2 = {"Lcom/lazygeniouz/dfc/file/DocumentFileCompat;", "", "context", "Landroid/content/Context;", "file", "Ljava/io/File;", "(Landroid/content/Context;Ljava/io/File;)V", GalleryPagerFragment.ARG_PATH, "", "name", DbHelper.KEY_ATTACHMENT_LENGTH, "", "lastModified", "documentFlags", "", "documentMimeType", "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JJILjava/lang/String;)V", "getContext$dfc_release", "()Landroid/content/Context;", "getDocumentFlags$dfc_release", "()I", "getDocumentMimeType$dfc_release", "()Ljava/lang/String;", "extension", "getExtension", "fileController", "Lcom/lazygeniouz/dfc/controller/DocumentController;", "getFileController$dfc_release", "()Lcom/lazygeniouz/dfc/controller/DocumentController;", "fileController$delegate", "Lkotlin/Lazy;", "getLastModified", "()J", "getLength", "getName", "getPath$dfc_release", DbHelper.KEY_ATTACHMENT_URI, "Landroid/net/Uri;", "getUri", "()Landroid/net/Uri;", "canRead", "", "canWrite", "copyFrom", "", "source", "copyTo", "destination", "createDirectory", "createFile", "mimeType", "delete", "exists", "findFile", "isDirectory", "isFile", "isVirtual", "listFiles", "", "renameTo", "serialize", "Lcom/lazygeniouz/dfc/file/SerializedFile;", "Companion", "dfc_release"}, k = 1, mv = {1, 7, 1}, xi = 48)
public abstract class DocumentFileCompat {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private final Context context;
    private final int documentFlags;
    private final String documentMimeType;

    /* JADX INFO: renamed from: fileController$delegate, reason: from kotlin metadata */
    private final Lazy fileController;
    private final long lastModified;
    private final long length;
    private final String name;
    private final String path;

    /* JADX INFO: compiled from: DocumentFileCompat.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0016\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bJ\u0018\u0010\t\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u000bJ\u0018\u0010\f\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u000bJ\u0016\u0010\r\u001a\u00020\u000e2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u000b¨\u0006\u000f"}, d2 = {"Lcom/lazygeniouz/dfc/file/DocumentFileCompat$Companion;", "", "()V", "fromFile", "Lcom/lazygeniouz/dfc/file/DocumentFileCompat;", "context", "Landroid/content/Context;", "file", "Ljava/io/File;", "fromSingleUri", DbHelper.KEY_ATTACHMENT_URI, "Landroid/net/Uri;", "fromTreeUri", "isDocument", "", "dfc_release"}, k = 1, mv = {1, 7, 1}, xi = 48)
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        public final DocumentFileCompat fromFile(Context context, File file) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(file, "file");
            return new RawDocumentFileCompat(context, file);
        }

        public final DocumentFileCompat fromSingleUri(Context context, Uri uri) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(uri, "uri");
            DocumentFileCompat initialFileCompat$dfc_release = new ResolverCompat(context, uri).getInitialFileCompat$dfc_release(false);
            if (initialFileCompat$dfc_release != null) {
                return new SingleDocumentFileCompat(context, initialFileCompat$dfc_release);
            }
            return null;
        }

        public final DocumentFileCompat fromTreeUri(Context context, Uri uri) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(uri, "uri");
            DocumentFileCompat initialFileCompat$dfc_release = new ResolverCompat(context, uri).getInitialFileCompat$dfc_release(true);
            if (initialFileCompat$dfc_release != null) {
                return new TreeDocumentFileCompat(context, initialFileCompat$dfc_release);
            }
            return null;
        }

        public final boolean isDocument(Context context, Uri uri) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(uri, "uri");
            return DocumentsContract.isDocumentUri(context, uri);
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public DocumentFileCompat(Context context, File file) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(file, "file");
        String absolutePath = file.getAbsolutePath();
        Intrinsics.checkNotNullExpressionValue(absolutePath, "file.absolutePath");
        String name = file.getName();
        Intrinsics.checkNotNullExpressionValue(name, "file.name");
        this(context, absolutePath, name, file.length(), file.lastModified(), -1, RawDocumentFileCompat.INSTANCE.getMimeType$dfc_release(file));
    }

    public DocumentFileCompat(Context context, String path, String name, long j, long j2, int i, String documentMimeType) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(path, "path");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(documentMimeType, "documentMimeType");
        this.context = context;
        this.path = path;
        this.name = name;
        this.length = j;
        this.lastModified = j2;
        this.documentFlags = i;
        this.documentMimeType = documentMimeType;
        this.fileController = LazyKt.lazy(new Function0<DocumentController>() { // from class: com.lazygeniouz.dfc.file.DocumentFileCompat$fileController$2
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final DocumentController invoke() {
                return new DocumentController(this.this$0.getContext(), this.this$0);
            }
        });
    }

    public /* synthetic */ DocumentFileCompat(Context context, String str, String str2, long j, long j2, int i, String str3, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, str, (i2 & 4) != 0 ? "" : str2, (i2 & 8) != 0 ? 0L : j, (i2 & 16) != 0 ? -1L : j2, (i2 & 32) != 0 ? -1 : i, (i2 & 64) != 0 ? "" : str3);
    }

    public boolean canRead() {
        return getFileController$dfc_release().canRead$dfc_release();
    }

    public boolean canWrite() {
        return getFileController$dfc_release().canWrite$dfc_release();
    }

    public abstract void copyFrom(Uri source);

    public abstract void copyTo(Uri destination);

    public abstract DocumentFileCompat createDirectory(String name);

    public abstract DocumentFileCompat createFile(String mimeType, String name);

    public boolean delete() {
        return getFileController$dfc_release().delete$dfc_release();
    }

    public boolean exists() {
        return getFileController$dfc_release().exists$dfc_release();
    }

    public abstract DocumentFileCompat findFile(String name);

    /* JADX INFO: renamed from: getContext$dfc_release, reason: from getter */
    public final Context getContext() {
        return this.context;
    }

    /* JADX INFO: renamed from: getDocumentFlags$dfc_release, reason: from getter */
    public final int getDocumentFlags() {
        return this.documentFlags;
    }

    /* JADX INFO: renamed from: getDocumentMimeType$dfc_release, reason: from getter */
    public final String getDocumentMimeType() {
        return this.documentMimeType;
    }

    public String getExtension() {
        return StringsKt.substringAfterLast(this.name, '.', "");
    }

    public final DocumentController getFileController$dfc_release() {
        return (DocumentController) this.fileController.getValue();
    }

    public final long getLastModified() {
        return this.lastModified;
    }

    public long getLength() {
        return this.length;
    }

    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: getPath$dfc_release, reason: from getter */
    public final String getPath() {
        return this.path;
    }

    public Uri getUri() {
        Uri uri = Uri.parse(this.path);
        Intrinsics.checkNotNullExpressionValue(uri, "parse(path)");
        return uri;
    }

    public boolean isDirectory() {
        return getFileController$dfc_release().isDirectory$dfc_release();
    }

    public boolean isFile() {
        return getFileController$dfc_release().isFile$dfc_release();
    }

    public boolean isVirtual() {
        return getFileController$dfc_release().isVirtual$dfc_release();
    }

    public abstract List<DocumentFileCompat> listFiles();

    public boolean renameTo(String name) {
        Intrinsics.checkNotNullParameter(name, "name");
        return getFileController$dfc_release().renameTo$dfc_release(name);
    }

    public final SerializedFile serialize() {
        return SerializedFile.INSTANCE.from$dfc_release(this);
    }
}
