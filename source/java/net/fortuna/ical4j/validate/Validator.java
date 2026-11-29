package net.fortuna.ical4j.validate;

import java.io.Serializable;
import java.text.MessageFormat;
import java.util.function.Predicate;
import kotlinx.coroutines.time.TimeKt$;
import org.slf4j.LoggerFactory;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface Validator<T> extends Serializable {

    /* JADX INFO: renamed from: net.fortuna.ical4j.validate.Validator$-CC, reason: invalid class name */
    public final /* synthetic */ class CC {
        public static <T> void assertFalse(Predicate<T> predicate, String str, boolean z, T t, Object... objArr) {
            if (TimeKt$.ExternalSyntheticApiModelOutline0.m(predicate, t)) {
                if (!z) {
                    throw new ValidationException(str, objArr);
                }
                LoggerFactory.getLogger((Class<?>) Validator.class).warn(MessageFormat.format(str, objArr));
            }
        }
    }

    void validate(T t) throws ValidationException;
}
