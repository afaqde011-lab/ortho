package com.huawei.agconnect.https;

import java.io.IOException;
import okhttp3.Interceptor;
import okhttp3.MediaType;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import okio.Buffer;
import okio.BufferedSink;
import okio.GzipSink;
import okio.Okio;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
class c implements Interceptor {

    private static class a extends RequestBody {
        private final RequestBody a;

        public a(RequestBody requestBody) {
            this.a = requestBody;
        }

        public long contentLength() {
            return -1L;
        }

        public MediaType contentType() {
            return MediaType.parse("application/x-gzip");
        }

        public void writeTo(BufferedSink bufferedSink) throws IOException {
            BufferedSink bufferedSinkBuffer = Okio.buffer(new GzipSink(bufferedSink));
            this.a.writeTo(bufferedSinkBuffer);
            bufferedSinkBuffer.close();
        }
    }

    static class b extends RequestBody {
        RequestBody a;
        Buffer b;

        b(RequestBody requestBody) throws IOException {
            this.b = null;
            this.a = requestBody;
            Buffer buffer = new Buffer();
            this.b = buffer;
            requestBody.writeTo(buffer);
        }

        public long contentLength() {
            return this.b.size();
        }

        public MediaType contentType() {
            return this.a.contentType();
        }

        public void writeTo(BufferedSink bufferedSink) throws IOException {
            bufferedSink.write(this.b.snapshot());
        }
    }

    c() {
    }

    private RequestBody a(RequestBody requestBody) throws IOException {
        return new b(requestBody);
    }

    private RequestBody b(RequestBody requestBody) {
        return new a(requestBody);
    }

    public Response intercept(Interceptor.Chain chain) throws IOException {
        Request request = chain.request();
        return (request.body() == null || request.header("Content-Encoding") != null) ? chain.proceed(request) : chain.proceed(request.newBuilder().header("Content-Encoding", "gzip").method(request.method(), a(b(request.body()))).build());
    }
}
