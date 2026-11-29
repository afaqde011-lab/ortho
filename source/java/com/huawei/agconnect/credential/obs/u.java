package com.huawei.agconnect.credential.obs;

import android.text.TextUtils;
import com.huawei.agconnect.common.api.BackendService;
import com.huawei.agconnect.common.api.Logger;
import com.huawei.agconnect.credential.Server;
import java.io.IOException;
import java.net.UnknownHostException;
import java.util.Collections;
import java.util.List;
import okhttp3.Interceptor;
import okhttp3.Request;
import okhttp3.Response;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
final class u implements Interceptor {
    private List<r> a;

    public u(BackendService.Options options) {
        this.a = l.a().a(options.getApp());
    }

    public u(String str, String str2) {
        this.a = Collections.singletonList(new r(str, str2));
    }

    private Response a(Interceptor.Chain chain, String str) throws IOException {
        String str2;
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        Request request = chain.request();
        String[] strArrSplit = str.split(":");
        int i = 443;
        if (strArrSplit.length == 2) {
            try {
                i = Integer.parseInt(strArrSplit[1]);
                str2 = strArrSplit[0];
            } catch (NumberFormatException unused) {
                Logger.e("UrlInterceptorV2", "port is error:" + i + ", use default 443");
                str2 = str;
            }
        } else {
            str2 = str;
        }
        try {
            return chain.proceed(request.newBuilder().url(request.url().newBuilder().scheme("https").host(str2).port(i).build()).build());
        } catch (IOException e) {
            if (!(e instanceof UnknownHostException)) {
                throw e;
            }
            Logger.e("UrlInterceptorV2", "UnknownHostException" + str);
            return null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0099 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:24:0x009a  */
    public Response intercept(Interceptor.Chain chain) throws IOException {
        Request request = chain.request();
        l.a().a(request.header("sdkServiceName"));
        if (!Server.GW.equals(request.url().scheme() + "://" + request.url().host()) || this.a.isEmpty()) {
            return chain.proceed(request);
        }
        UnknownHostException unknownHostException = null;
        UnknownHostException unknownHostException2 = null;
        Response responseA = null;
        for (int i = 0; i < this.a.size(); i++) {
            r rVar = this.a.get(i);
            if (!TextUtils.isEmpty(rVar.d())) {
                return a(chain, rVar.c());
            }
            String strA = rVar.a();
            String strB = rVar.b();
            Response responseA2 = a(chain, strA);
            if (responseA2 != null) {
                rVar.a(strA, false);
                responseA = responseA2;
            } else {
                responseA = a(chain, strB);
                if (responseA == null) {
                    unknownHostException2 = new UnknownHostException("no host can access");
                } else {
                    rVar.a(strB, true);
                }
            }
            if (unknownHostException == null) {
                return responseA;
            }
            throw unknownHostException;
        }
        unknownHostException = unknownHostException2;
        if (unknownHostException == null) {
            return responseA;
        }
        throw unknownHostException;
    }
}
