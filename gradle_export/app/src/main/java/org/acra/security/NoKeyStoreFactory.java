package org.acra.security;

import android.content.Context;
import java.security.KeyStore;

/* JADX INFO: loaded from: classes6.dex */
public class NoKeyStoreFactory implements KeyStoreFactory {
    @Override // org.acra.security.KeyStoreFactory
    public KeyStore create(Context context) {
        return null;
    }
}
