package org.acra.attachment;

import android.content.Context;
import android.net.Uri;
import java.util.ArrayList;
import java.util.List;
import org.acra.ACRA;
import org.acra.config.CoreConfiguration;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class DefaultAttachmentProvider implements AttachmentUriProvider {
    @Override // org.acra.attachment.AttachmentUriProvider
    public List<Uri> getAttachments(Context context, CoreConfiguration coreConfiguration) {
        ArrayList arrayList = new ArrayList();
        for (String str : coreConfiguration.attachmentUris()) {
            try {
                arrayList.add(Uri.parse(str));
            } catch (Exception e) {
                ACRA.log.e(ACRA.LOG_TAG, "Failed to parse Uri " + str, e);
            }
        }
        return arrayList;
    }
}
