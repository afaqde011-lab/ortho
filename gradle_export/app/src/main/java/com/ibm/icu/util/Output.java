package com.ibm.icu.util;

import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: loaded from: classes5.dex */
public class Output<T> {
    public T value;

    public String toString() {
        T t = this.value;
        return t == null ? AbstractJsonLexerKt.NULL : t.toString();
    }

    public Output() {
    }

    public Output(T t) {
        this.value = t;
    }
}
