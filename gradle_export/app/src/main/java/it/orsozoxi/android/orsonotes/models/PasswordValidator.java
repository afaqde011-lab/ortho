package it.orsozoxi.android.orsonotes.models;

/* JADX INFO: loaded from: classes5.dex */
public interface PasswordValidator {

    public enum Result {
        SUCCEED,
        FAIL,
        RESTORE
    }

    void onPasswordValidated(Result result);
}
