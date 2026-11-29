package com.huawei.agconnect.credential.obs;

import com.huawei.agconnect.https.annotation.Result;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class y {

    @Result("access_token")
    private String access_token;

    @Result("expires_in")
    private long expires_in;

    @Result("ret")
    private z ret;

    public String getAccessToken() {
        return this.access_token;
    }

    public long getExpiresIn() {
        return this.expires_in;
    }

    public z getRet() {
        return this.ret;
    }
}
