package com.ibm.icu.impl.locale;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class Extension {
    private char _key;
    protected String _value;

    protected Extension(char c) {
        this._key = c;
    }

    Extension(char c, String str) {
        this._key = c;
        this._value = str;
    }

    public String getID() {
        return this._key + LanguageTag.SEP + this._value;
    }

    public char getKey() {
        return this._key;
    }

    public String getValue() {
        return this._value;
    }

    public String toString() {
        return getID();
    }
}
