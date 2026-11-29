package com.huawei.agconnect.datastore.annotation;

import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
@Target({ElementType.FIELD})
@Retention(RetentionPolicy.RUNTIME)
public @interface SharedPreference {
    Class<? extends ICrypto> crypto() default DefaultCrypto.class;

    String fileName();

    boolean isDynamic() default false;

    String key();
}
