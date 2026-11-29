package com.ibm.icu.impl.duration;

import java.util.Date;
import java.util.TimeZone;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public interface DateFormatter {
    String format(long j);

    String format(Date date);

    DateFormatter withLocale(String str);

    DateFormatter withTimeZone(TimeZone timeZone);
}
