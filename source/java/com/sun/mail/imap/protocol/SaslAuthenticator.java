package com.sun.mail.imap.protocol;

import com.sun.mail.iap.ProtocolException;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public interface SaslAuthenticator {
    boolean authenticate(String[] strArr, String str, String str2, String str3, String str4) throws ProtocolException;
}
