package it.orsozoxi.android.orsonotes.helpers;

import it.orsozoxi.android.orsonotes.exceptions.GenericException;

/* JADX INFO: loaded from: classes5.dex */
public abstract class LogDelegate {
    public static void d(String str) {
    }

    public static void e(String str, Throwable th) {
    }

    public static void i(String str) {
    }

    public static void v(String str) {
    }

    public static void w(String str) {
    }

    public static void w(String str, Throwable th) {
    }

    public static void e(String str) {
        e(str, new GenericException(str));
    }
}
