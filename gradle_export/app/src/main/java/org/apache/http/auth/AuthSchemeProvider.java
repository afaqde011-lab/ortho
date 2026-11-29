package org.apache.http.auth;

import org.apache.http.protocol.HttpContext;

/* JADX INFO: loaded from: classes6.dex */
public interface AuthSchemeProvider {
    AuthScheme create(HttpContext httpContext);
}
