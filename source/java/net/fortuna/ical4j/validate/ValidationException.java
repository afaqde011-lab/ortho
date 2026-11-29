package net.fortuna.ical4j.validate;

import java.text.MessageFormat;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class ValidationException extends RuntimeException {
    private static final long serialVersionUID = 309245291364742896L;

    public ValidationException() {
    }

    public ValidationException(String str) {
        super(str);
    }

    public ValidationException(String str, Object[] objArr) {
        super(MessageFormat.format(str, objArr));
    }
}
