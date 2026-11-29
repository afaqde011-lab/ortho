package net.fortuna.ical4j.data;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class HCalendarParserFactory extends CalendarParserFactory {
    @Override // java.util.function.Supplier
    public CalendarParser get() {
        return new HCalendarParser();
    }
}
