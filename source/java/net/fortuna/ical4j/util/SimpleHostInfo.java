package net.fortuna.ical4j.util;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class SimpleHostInfo implements HostInfo {
    private final String hostName;

    public SimpleHostInfo(String str) {
        this.hostName = str;
    }

    @Override // net.fortuna.ical4j.util.HostInfo
    public String getHostName() {
        return this.hostName;
    }
}
