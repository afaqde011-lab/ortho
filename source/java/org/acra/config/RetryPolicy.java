package org.acra.config;

import java.util.List;
import org.acra.sender.ReportSender;
import org.acra.sender.ReportSenderException;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface RetryPolicy {

    public static class FailedSender {
        private final ReportSenderException exception;
        private final ReportSender sender;

        public FailedSender(ReportSender reportSender, ReportSenderException reportSenderException) {
            this.sender = reportSender;
            this.exception = reportSenderException;
        }

        public ReportSenderException getException() {
            return this.exception;
        }

        public ReportSender getSender() {
            return this.sender;
        }
    }

    boolean shouldRetrySend(List<ReportSender> list, List<FailedSender> list2);
}
