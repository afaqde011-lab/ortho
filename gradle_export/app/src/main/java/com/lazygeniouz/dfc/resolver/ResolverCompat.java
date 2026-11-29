package com.lazygeniouz.dfc.resolver;

import android.content.ContentResolver;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.provider.DocumentsContract;
import com.facebook.places.model.PlaceFields;
import com.huawei.hms.push.constant.RemoteMessageConst;
import com.lazygeniouz.dfc.file.DocumentFileCompat;
import com.lazygeniouz.dfc.file.internals.SingleDocumentFileCompat;
import com.lazygeniouz.dfc.file.internals.TreeDocumentFileCompat;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ResolverCompat.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000X\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u0011\n\u0002\b\b\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010 \n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\b\u0000\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\u001f\u0010\u0015\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0016\u001a\u00020\b2\u0006\u0010\u0017\u001a\u00020\bH\u0000¢\u0006\u0002\b\u0018J\r\u0010\u0019\u001a\u00020\u001aH\u0000¢\u0006\u0002\b\u001bJ\r\u0010\u001c\u001a\u00020\u001aH\u0000¢\u0006\u0002\b\u001dJ%\u0010\u001e\u001a\u0004\u0018\u00010\u001f2\u0006\u0010\u0004\u001a\u00020\u00052\f\u0010 \u001a\b\u0012\u0004\u0012\u00020\b0\u0011H\u0002¢\u0006\u0002\u0010!J\u0017\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u0010$\u001a\u00020\u001aH\u0000¢\u0006\u0002\b%J\u0010\u0010&\u001a\u00020\u00052\u0006\u0010\u0004\u001a\u00020\u0005H\u0002J\r\u0010'\u001a\u00020\u001aH\u0000¢\u0006\u0002\b(J\u0013\u0010)\u001a\b\u0012\u0004\u0012\u00020#0*H\u0000¢\u0006\u0002\b+J\u0015\u0010,\u001a\u00020\u001a2\u0006\u0010\u0017\u001a\u00020\bH\u0000¢\u0006\u0002\b-J\u0012\u0010.\u001a\u0004\u0018\u00010#2\u0006\u0010$\u001a\u00020\u001aH\u0002J\u0018\u0010/\u001a\u0012\u0012\u0004\u0012\u00020#00j\b\u0012\u0004\u0012\u00020#`1H\u0002R\u000e\u0010\u0007\u001a\u00020\bX\u0082D¢\u0006\u0002\n\u0000R#\u0010\t\u001a\n \u000b*\u0004\u0018\u00010\n0\n8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u000e\u0010\u000f\u001a\u0004\b\f\u0010\rR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\b0\u0011X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0012R\u0016\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\b0\u0011X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0012R\u000e\u0010\u0014\u001a\u00020\bX\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u00062"}, d2 = {"Lcom/lazygeniouz/dfc/resolver/ResolverCompat;", "", PlaceFields.CONTEXT, "Landroid/content/Context;", "uri", "Landroid/net/Uri;", "(Landroid/content/Context;Landroid/net/Uri;)V", "_idProjection", "", "contentResolver", "Landroid/content/ContentResolver;", "kotlin.jvm.PlatformType", "getContentResolver", "()Landroid/content/ContentResolver;", "contentResolver$delegate", "Lkotlin/Lazy;", "documentIdProjection", "", "[Ljava/lang/String;", "fullProjection", RemoteMessageConst.Notification.TAG, "createFile", "mimeType", "name", "createFile$dfc_release", "deleteDocument", "", "deleteDocument$dfc_release", "exists", "exists$dfc_release", "getCursor", "Landroid/database/Cursor;", "projection", "(Landroid/net/Uri;[Ljava/lang/String;)Landroid/database/Cursor;", "getInitialFileCompat", "Lcom/lazygeniouz/dfc/file/DocumentFileCompat;", "isTree", "getInitialFileCompat$dfc_release", "getTreeUri", "isTreeUri", "isTreeUri$dfc_release", "queryForFileCompat", "", "queryForFileCompat$dfc_release", "renameTo", "renameTo$dfc_release", "runInitialQuery", "runTreeQuery", "Ljava/util/ArrayList;", "Lkotlin/collections/ArrayList;", "dfc_release"}, k = 1, mv = {1, 7, 1}, xi = 48)
public final class ResolverCompat {
    private final String _idProjection;

    /* JADX INFO: renamed from: contentResolver$delegate, reason: from kotlin metadata */
    private final Lazy contentResolver;
    private final Context context;
    private final String[] documentIdProjection;
    private final String[] fullProjection;
    private final String tag;
    private final Uri uri;

    public ResolverCompat(Context context, Uri uri) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(uri, "uri");
        this.context = context;
        this.uri = uri;
        this.tag = "DocumentFileCompat";
        this._idProjection = "document_id";
        this.documentIdProjection = new String[]{"document_id"};
        this.fullProjection = new String[]{"document_id", "_display_name", "_size", "last_modified", DbHelper.KEY_ATTACHMENT_MIME_TYPE, "flags"};
        this.contentResolver = LazyKt.lazy(new Function0<ContentResolver>() { // from class: com.lazygeniouz.dfc.resolver.ResolverCompat$contentResolver$2
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final ContentResolver invoke() {
                return this.this$0.context.getContentResolver();
            }
        });
    }

    private final ContentResolver getContentResolver() {
        return (ContentResolver) this.contentResolver.getValue();
    }

    public final boolean deleteDocument$dfc_release() {
        try {
            return DocumentsContract.deleteDocument(getContentResolver(), this.uri);
        } catch (Exception e) {
            System.out.println((Object) (this.tag + ": Exception while deleting document = " + e.getMessage()));
            return false;
        }
    }

    public final boolean renameTo$dfc_release(String name) {
        Intrinsics.checkNotNullParameter(name, "name");
        try {
            return DocumentsContract.renameDocument(getContentResolver(), this.uri, name) != null;
        } catch (Exception e) {
            System.out.println((Object) (this.tag + ": Exception while renaming document = " + e.getMessage()));
            return false;
        }
    }

    public final Uri createFile$dfc_release(String mimeType, String name) {
        Intrinsics.checkNotNullParameter(mimeType, "mimeType");
        Intrinsics.checkNotNullParameter(name, "name");
        try {
            return DocumentsContract.createDocument(getContentResolver(), this.uri, mimeType, name);
        } catch (Exception e) {
            System.out.println((Object) (this.tag + ": Exception while creating a document = " + e.getMessage()));
            return null;
        }
    }

    public final List<DocumentFileCompat> queryForFileCompat$dfc_release() {
        return runTreeQuery();
    }

    private final Uri getTreeUri(Uri uri) {
        String treeDocumentId;
        if (DocumentsContract.isDocumentUri(this.context, uri)) {
            treeDocumentId = DocumentsContract.getDocumentId(uri);
        } else {
            treeDocumentId = DocumentsContract.getTreeDocumentId(uri);
        }
        Uri uriBuildDocumentUriUsingTree = DocumentsContract.buildDocumentUriUsingTree(uri, treeDocumentId);
        Intrinsics.checkNotNullExpressionValue(uriBuildDocumentUriUsingTree, "buildDocumentUriUsingTree(uri, correctUri)");
        return uriBuildDocumentUriUsingTree;
    }

    public final boolean isTreeUri$dfc_release() {
        List<String> pathSegments = this.uri.getPathSegments();
        return pathSegments.size() >= 2 && Intrinsics.areEqual("tree", pathSegments.get(0));
    }

    public final DocumentFileCompat getInitialFileCompat$dfc_release(boolean isTree) {
        if (isTree && !isTreeUri$dfc_release()) {
            throw new UnsupportedOperationException("Document Uri is not a Directory.");
        }
        return runInitialQuery(isTree);
    }

    public final boolean exists$dfc_release() {
        Cursor cursor = getCursor(this.uri, this.documentIdProjection);
        boolean z = false;
        if (cursor != null) {
            try {
                if (cursor.getCount() > 0) {
                    z = true;
                }
            } catch (Exception unused) {
            } finally {
                cursor.close();
            }
        }
        return z;
    }

    private final Cursor getCursor(Uri uri, String[] projection) {
        return getContentResolver().query(uri, projection, null, null, null);
    }

    private final DocumentFileCompat runInitialQuery(boolean isTree) throws IOException {
        Uri uriToUse;
        SingleDocumentFileCompat singleDocumentFileCompat;
        Uri uriBuildDocumentUriUsingTree;
        if (!isTree) {
            uriToUse = this.uri;
        } else {
            Uri treeUri = getTreeUri(this.uri);
            uriToUse = DocumentsContract.buildDocumentUriUsingTree(treeUri, DocumentsContract.getDocumentId(treeUri));
        }
        Intrinsics.checkNotNullExpressionValue(uriToUse, "uriToUse");
        Cursor cursor = getCursor(uriToUse, this.fullProjection);
        SingleDocumentFileCompat singleDocumentFileCompat2 = null;
        if (cursor != null) {
            Cursor cursor2 = cursor;
            try {
                Cursor cursor3 = cursor2;
                if (cursor3.moveToFirst()) {
                    String string = cursor3.getString(0);
                    Intrinsics.checkNotNullExpressionValue(string, "cursor.getString(0)");
                    if (!isTree) {
                        uriBuildDocumentUriUsingTree = this.uri;
                    } else {
                        uriBuildDocumentUriUsingTree = DocumentsContract.buildDocumentUriUsingTree(getTreeUri(this.uri), string);
                        Intrinsics.checkNotNullExpressionValue(uriBuildDocumentUriUsingTree, "buildDocumentUriUsingTre…TreeUri(uri), documentId)");
                    }
                    String string2 = cursor3.getString(1);
                    Intrinsics.checkNotNullExpressionValue(string2, "cursor.getString(1)");
                    long j = cursor3.getLong(2);
                    long j2 = cursor3.getLong(3);
                    String string3 = cursor3.getString(4);
                    Intrinsics.checkNotNullExpressionValue(string3, "cursor.getString(4)");
                    int i = (int) cursor3.getLong(5);
                    Context context = this.context;
                    String string4 = uriBuildDocumentUriUsingTree.toString();
                    Intrinsics.checkNotNullExpressionValue(string4, "documentUri.toString()");
                    singleDocumentFileCompat = new SingleDocumentFileCompat(context, string4, string2, j, j2, string3, i);
                } else {
                    singleDocumentFileCompat = null;
                }
                Unit unit = Unit.INSTANCE;
                CloseableKt.closeFinally(cursor2, null);
                singleDocumentFileCompat2 = singleDocumentFileCompat;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(cursor2, th);
                    throw th2;
                }
            }
        }
        return singleDocumentFileCompat2;
    }

    private final ArrayList<DocumentFileCompat> runTreeQuery() throws IOException {
        Uri childrenUri = DocumentsContract.buildChildDocumentsUriUsingTree(getTreeUri(this.uri), DocumentsContract.getDocumentId(getTreeUri(this.uri)));
        ArrayList<DocumentFileCompat> arrayList = new ArrayList<>();
        Intrinsics.checkNotNullExpressionValue(childrenUri, "childrenUri");
        Cursor cursor = getCursor(childrenUri, this.fullProjection);
        if (cursor == null) {
            return arrayList;
        }
        Cursor cursor2 = cursor;
        try {
            Cursor cursor3 = cursor2;
            while (cursor3.moveToNext()) {
                String string = cursor3.getString(0);
                Intrinsics.checkNotNullExpressionValue(string, "cursor.getString(0)");
                Uri uriBuildDocumentUriUsingTree = DocumentsContract.buildDocumentUriUsingTree(getTreeUri(this.uri), string);
                Intrinsics.checkNotNullExpressionValue(uriBuildDocumentUriUsingTree, "buildDocumentUriUsingTre…umentId\n                )");
                String string2 = cursor3.getString(1);
                Intrinsics.checkNotNullExpressionValue(string2, "cursor.getString(1)");
                long j = cursor3.getLong(2);
                long j2 = cursor3.getLong(3);
                String string3 = cursor3.getString(4);
                Intrinsics.checkNotNullExpressionValue(string3, "cursor.getString(4)");
                int i = (int) cursor3.getLong(5);
                Context context = this.context;
                String string4 = uriBuildDocumentUriUsingTree.toString();
                Intrinsics.checkNotNullExpressionValue(string4, "documentUri.toString()");
                arrayList.add(new TreeDocumentFileCompat(context, string4, string2, j, j2, string3, i));
            }
            Unit unit = Unit.INSTANCE;
            CloseableKt.closeFinally(cursor2, null);
            return arrayList;
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                CloseableKt.closeFinally(cursor2, th);
                throw th2;
            }
        }
    }
}
