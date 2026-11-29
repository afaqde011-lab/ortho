package net.fortuna.ical4j.data;

import java.util.function.Supplier;
import kotlin.io.path.PathTreeWalk$;
import kotlinx.coroutines.time.TimeKt$;
import net.fortuna.ical4j.util.Configurator;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public abstract class CalendarParserFactory implements Supplier<CalendarParser> {
    public static final String KEY_FACTORY_CLASS = "net.fortuna.ical4j.parser";
    private static Supplier<CalendarParser> instance = TimeKt$.ExternalSyntheticApiModelOutline0.m(PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(Configurator.getObjectProperty(KEY_FACTORY_CLASS), new Supplier() { // from class: net.fortuna.ical4j.data.CalendarParserFactory$$ExternalSyntheticLambda1
        @Override // java.util.function.Supplier
        public final Object get() {
            return CalendarParserFactory.lambda$static$0();
        }
    }));

    public static Supplier<CalendarParser> getInstance() {
        return instance;
    }

    static /* synthetic */ CalendarParser lambda$static$0() {
        return new CalendarParserImpl();
    }
}
