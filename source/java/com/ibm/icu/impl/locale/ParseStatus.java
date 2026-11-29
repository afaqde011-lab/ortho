package com.ibm.icu.impl.locale;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class ParseStatus {
    int _parseLength = 0;
    int _errorIndex = -1;
    String _errorMsg = null;

    public int getErrorIndex() {
        return this._errorIndex;
    }

    public String getErrorMessage() {
        return this._errorMsg;
    }

    public int getParseLength() {
        return this._parseLength;
    }

    public boolean isError() {
        return this._errorIndex >= 0;
    }

    public void reset() {
        this._parseLength = 0;
        this._errorIndex = -1;
        this._errorMsg = null;
    }
}
