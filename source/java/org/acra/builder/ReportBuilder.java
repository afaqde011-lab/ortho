package org.acra.builder;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public final class ReportBuilder {
    private Throwable exception;
    private String message;
    private Thread uncaughtExceptionThread;
    private final Map<String, String> customData = new HashMap();
    private boolean sendSilently = false;
    private boolean endApplication = false;

    public void build(ReportExecutor reportExecutor) {
        if (this.message == null && this.exception == null) {
            this.message = "Report requested by developer";
        }
        reportExecutor.execute(this);
    }

    public ReportBuilder customData(String str, String str2) {
        this.customData.put(str, str2);
        return this;
    }

    public ReportBuilder customData(Map<String, String> map) {
        this.customData.putAll(map);
        return this;
    }

    public ReportBuilder endApplication() {
        this.endApplication = true;
        return this;
    }

    public ReportBuilder exception(Throwable th) {
        this.exception = th;
        return this;
    }

    public Map<String, String> getCustomData() {
        return new HashMap(this.customData);
    }

    public Throwable getException() {
        return this.exception;
    }

    public String getMessage() {
        return this.message;
    }

    public Thread getUncaughtExceptionThread() {
        return this.uncaughtExceptionThread;
    }

    public boolean isEndApplication() {
        return this.endApplication;
    }

    public boolean isSendSilently() {
        return this.sendSilently;
    }

    public ReportBuilder message(String str) {
        this.message = str;
        return this;
    }

    public ReportBuilder sendSilently() {
        this.sendSilently = true;
        return this;
    }

    public ReportBuilder uncaughtExceptionThread(Thread thread) {
        this.uncaughtExceptionThread = thread;
        return this;
    }
}
