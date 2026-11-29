package net.fortuna.ical4j.data;

/* JADX INFO: loaded from: classes4.dex */
public class HCalendarParserFactory extends CalendarParserFactory {
    @Override // java.util.function.Supplier
    public CalendarParser get() {
        return new HCalendarParser();
    }
}
