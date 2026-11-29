package net.fortuna.ical4j.data;

import java.io.IOException;
import java.io.InputStream;
import java.io.Reader;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public interface CalendarParser {
    void parse(InputStream inputStream, ContentHandler contentHandler) throws ParserException, IOException;

    void parse(Reader reader, ContentHandler contentHandler) throws ParserException, IOException;
}
