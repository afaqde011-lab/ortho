package org.acra.sender;

import android.content.Context;
import org.acra.data.CrashReportData;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface ReportSender {

    /* JADX INFO: renamed from: org.acra.sender.ReportSender$-CC, reason: invalid class name */
    public final /* synthetic */ class CC {
        public static boolean $default$requiresForeground(ReportSender reportSender) {
            return false;
        }
    }

    boolean requiresForeground();

    void send(Context context, CrashReportData crashReportData) throws ReportSenderException;
}
