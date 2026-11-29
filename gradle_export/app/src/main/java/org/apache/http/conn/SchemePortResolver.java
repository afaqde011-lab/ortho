package org.apache.http.conn;

import org.apache.http.HttpHost;

/* JADX INFO: loaded from: classes6.dex */
public interface SchemePortResolver {
    int resolve(HttpHost httpHost) throws UnsupportedSchemeException;
}
