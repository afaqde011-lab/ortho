package org.apache.http.io;

import java.io.IOException;
import org.apache.http.HttpException;
import org.apache.http.HttpMessage;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface HttpMessageParser<T extends HttpMessage> {
    T parse() throws HttpException, IOException;
}
