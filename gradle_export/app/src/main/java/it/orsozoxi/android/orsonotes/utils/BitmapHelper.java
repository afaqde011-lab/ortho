package it.orsozoxi.android.orsonotes.utils;

import android.content.Context;
import android.graphics.Bitmap;
import android.media.ThumbnailUtils;
import android.net.Uri;
import android.os.Looper;
import android.text.TextUtils;
import com.bumptech.glide.Glide;
import com.bumptech.glide.request.RequestOptions;
import com.facebook.internal.AnalyticsEvents;
import it.feio.android.simplegallery.util.BitmapUtils;
import it.orsozoxi.android.orsonotes.OrsoNotes;
import it.orsozoxi.android.orsonotes.R;
import it.orsozoxi.android.orsonotes.helpers.AttachmentsHelper;
import it.orsozoxi.android.orsonotes.models.Attachment;
import java.util.concurrent.ExecutionException;
import org.apache.commons.io.FilenameUtils;

/* JADX INFO: loaded from: classes5.dex */
public abstract class BitmapHelper {
    public static Bitmap getBitmapFromAttachment(Context context, Attachment attachment, int i, int i2) {
        attachment.getUri().getPath();
        if (AttachmentsHelper.typeOf(attachment, "video/mp4", "image/jpeg", "image/png")) {
            return getImageBitmap(context, attachment, i, i2);
        }
        if ("audio/amr".equals(attachment.getMime_type())) {
            return ThumbnailUtils.extractThumbnail(BitmapUtils.decodeSampledBitmapFromResourceMemOpt(context.getResources().openRawResource(R.raw.play), i, i2), i, i2);
        }
        if (!"file/*".equals(attachment.getMime_type())) {
            return null;
        }
        if (".vcf".equals(FilenameUtils.getExtension(attachment.getName()))) {
            return ThumbnailUtils.extractThumbnail(BitmapUtils.decodeSampledBitmapFromResourceMemOpt(context.getResources().openRawResource(R.raw.vcard), i, i2), i, i2);
        }
        return ThumbnailUtils.extractThumbnail(BitmapUtils.decodeSampledBitmapFromResourceMemOpt(context.getResources().openRawResource(R.raw.files), i, i2), i, i2);
    }

    private static Bitmap getImageBitmap(Context context, Attachment attachment, int i, int i2) {
        try {
            if (Looper.getMainLooper() == Looper.myLooper()) {
                return BitmapUtils.getThumbnail(context, attachment.getUri(), i, i2);
            }
            return Glide.with(OrsoNotes.getAppContext()).asBitmap().apply(new RequestOptions().centerCrop().error(R.drawable.attachment_broken)).load(attachment.getUri()).submit(i, i2).get();
        } catch (InterruptedException | NullPointerException | ExecutionException unused) {
            return null;
        }
    }

    public static Uri getThumbnailUri(Context context, Attachment attachment) {
        Uri uri = attachment.getUri();
        String mimeType = StorageHelper.getMimeType(uri.toString());
        if (!TextUtils.isEmpty(mimeType)) {
            byte b = 0;
            String str = mimeType.split("/")[0];
            String str2 = mimeType.split("/")[1];
            str.getClass();
            str.hashCode();
            switch (str.hashCode()) {
                case 93166550:
                    if (!str.equals("audio")) {
                        b = -1;
                    }
                    break;
                case 100313435:
                    b = !str.equals("image") ? (byte) -1 : (byte) 1;
                    break;
                case 112202875:
                    b = !str.equals(AnalyticsEvents.PARAMETER_SHARE_DIALOG_CONTENT_VIDEO) ? (byte) -1 : (byte) 2;
                    break;
                default:
                    b = -1;
                    break;
            }
            switch (b) {
                case 0:
                    return Uri.parse("android.resource://" + context.getPackageName() + "/" + R.raw.play);
                case 1:
                case 2:
                    return uri;
                default:
                    return Uri.parse("android.resource://" + context.getPackageName() + "/" + ("x-vcard".equals(str2) ? R.raw.vcard : R.raw.files));
            }
        }
        return Uri.parse("android.resource://" + context.getPackageName() + "/" + R.raw.files);
    }
}
