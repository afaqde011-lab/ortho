package com.huawei.agconnect.credential.obs;

import com.huawei.agconnect.https.annotation.Result;
import com.huawei.hms.push.constant.RemoteMessageConst;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class ag {

    @Result("backDomain")
    private List<ad> backDomain;

    @Result("mainDomain")
    private List<ad> mainDomain;

    @Result("ret")
    private z ret;

    @Result(RemoteMessageConst.TTL)
    String ttl;

    public List<ad> a() {
        return this.mainDomain;
    }

    public List<ad> b() {
        return this.backDomain;
    }

    public String c() {
        return this.ttl;
    }
}
