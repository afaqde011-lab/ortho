package org.acra.http;

import java.io.IOException;
import java.net.URL;

/* JADX INFO: loaded from: classes6.dex */
public interface HttpRequest<T> {
    void send(URL url, T t) throws IOException;
}
