package com.app.orsozoxi.KholgayBeans;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class Bible {
    private String born;
    private String name;

    public Bible(String str, String str2) {
        this.name = str;
        this.born = str2;
    }

    public String getName() {
        return this.name;
    }

    public String getNick() {
        return this.born;
    }

    public void setName(String str) {
        this.name = str;
    }

    public void setNick(String str) {
        this.born = str;
    }
}
