package com.ibm.icu.message2;

import java.util.Map;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
@Deprecated
public interface Formatter {
    @Deprecated
    FormattedPlaceholder format(Object obj, Map<String, Object> map);

    @Deprecated
    String formatToString(Object obj, Map<String, Object> map);
}
