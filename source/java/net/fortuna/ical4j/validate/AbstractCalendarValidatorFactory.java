package net.fortuna.ical4j.validate;

import java.util.ServiceLoader;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public abstract class AbstractCalendarValidatorFactory {
    private static CalendarValidatorFactory instance = (CalendarValidatorFactory) ServiceLoader.load(CalendarValidatorFactory.class, DefaultCalendarValidatorFactory.class.getClassLoader()).iterator().next();

    public static CalendarValidatorFactory getInstance() {
        return instance;
    }
}
