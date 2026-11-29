package org.acra.sender;

import android.content.Context;
import org.acra.data.CrashReportData;

/* JADX INFO: loaded from: classes6.dex */
public interface ReportSender {

    /* JADX INFO: renamed from: org.acra.sender.ReportSender$-CC, reason: invalid class name */
    public final /* synthetic */ class CC {
        public static boolean $default$requiresForeground(ReportSender _this) {
            return false;
        }
    }

    boolean requiresForeground();

    void send(Context context, CrashReportData crashReportData) throws ReportSenderException;
}
