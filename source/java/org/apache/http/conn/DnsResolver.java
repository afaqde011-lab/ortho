package org.apache.http.conn;

import java.net.InetAddress;
import java.net.UnknownHostException;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface DnsResolver {
    InetAddress[] resolve(String str) throws UnknownHostException;
}
