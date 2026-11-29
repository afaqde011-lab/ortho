package com.huawei.agconnect.applinking.a.c;

import com.huawei.agconnect.https.annotation.Result;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class c {

    @Result("ret")
    private e ret;

    public e getRet() {
        return this.ret;
    }

    public int getRetCode() {
        e eVar = this.ret;
        if (eVar != null) {
            return eVar.getCode();
        }
        return -1;
    }

    public String getRetMsg() {
        e eVar = this.ret;
        return eVar != null ? eVar.getMsg() : "Connect Ret Null";
    }

    public boolean isSuccess() {
        e eVar = this.ret;
        return eVar != null && eVar.getCode() == 0;
    }

    public void setRet(e eVar) {
        this.ret = eVar;
    }
}
