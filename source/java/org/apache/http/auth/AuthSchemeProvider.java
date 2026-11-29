package org.apache.http.auth;

import org.apache.http.protocol.HttpContext;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface AuthSchemeProvider {
    AuthScheme create(HttpContext httpContext);
}
