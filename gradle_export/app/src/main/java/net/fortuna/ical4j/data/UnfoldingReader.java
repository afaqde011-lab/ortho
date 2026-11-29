package net.fortuna.ical4j.data;

import java.io.IOException;
import java.io.PushbackReader;
import java.io.Reader;
import java.util.Arrays;
import net.fortuna.ical4j.util.CompatibilityHints;
import org.apache.http.message.TokenParser;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/* JADX INFO: loaded from: classes4.dex */
public class UnfoldingReader extends PushbackReader {
    private static final char[] DEFAULT_FOLD_PATTERN_1 = {'\r', '\n', TokenParser.SP};
    private static final char[] DEFAULT_FOLD_PATTERN_2 = {'\r', '\n', '\t'};
    private static final char[] RELAXED_FOLD_PATTERN_1 = {'\n', TokenParser.SP};
    private static final char[] RELAXED_FOLD_PATTERN_2 = {'\n', '\t'};
    private char[][] buffers;
    private int linesUnfolded;
    private Logger log;
    private int maxPatternLength;
    private char[][] patterns;

    public UnfoldingReader(Reader reader) {
        this(reader, DEFAULT_FOLD_PATTERN_1.length, CompatibilityHints.isHintEnabled(CompatibilityHints.KEY_RELAXED_UNFOLDING));
    }

    public UnfoldingReader(Reader reader, int i) {
        this(reader, i, CompatibilityHints.isHintEnabled(CompatibilityHints.KEY_RELAXED_UNFOLDING));
    }

    public UnfoldingReader(Reader reader, boolean z) {
        this(reader, DEFAULT_FOLD_PATTERN_1.length, z);
    }

    public UnfoldingReader(Reader reader, int i, boolean z) {
        super(reader, i);
        this.log = LoggerFactory.getLogger((Class<?>) UnfoldingReader.class);
        int i2 = 0;
        this.maxPatternLength = 0;
        if (z) {
            this.patterns = new char[][]{DEFAULT_FOLD_PATTERN_1, DEFAULT_FOLD_PATTERN_2, RELAXED_FOLD_PATTERN_1, RELAXED_FOLD_PATTERN_2};
        } else {
            this.patterns = new char[][]{DEFAULT_FOLD_PATTERN_1, DEFAULT_FOLD_PATTERN_2};
        }
        this.buffers = new char[this.patterns.length][];
        while (true) {
            char[][] cArr = this.patterns;
            if (i2 >= cArr.length) {
                return;
            }
            this.buffers[i2] = new char[cArr[i2].length];
            this.maxPatternLength = Math.max(this.maxPatternLength, cArr[i2].length);
            i2++;
        }
    }

    public final int getLinesUnfolded() {
        return this.linesUnfolded;
    }

    @Override // java.io.PushbackReader, java.io.FilterReader, java.io.Reader
    public final int read() throws IOException {
        int i = super.read();
        for (char[] cArr : this.patterns) {
            if (i == cArr[0]) {
                unread(i);
                unfold();
                return super.read();
            }
        }
        return i;
    }

    @Override // java.io.PushbackReader, java.io.FilterReader, java.io.Reader
    public int read(char[] cArr, int i, int i2) throws IOException {
        int i3 = super.read(cArr, i, i2);
        for (char[] cArr2 : this.patterns) {
            if (i3 > 0 && cArr[0] == cArr2[0]) {
                unread(cArr, i, i3);
                unfold();
                return super.read(cArr, i, this.maxPatternLength);
            }
            for (int i4 = 0; i4 < i3; i4++) {
                if (cArr[i4] == cArr2[0]) {
                    unread(cArr, i4, i3 - i4);
                    return i4;
                }
            }
        }
        return i3;
    }

    private void unfold() throws IOException {
        boolean z;
        int i;
        do {
            z = false;
            for (int i2 = 0; i2 < this.buffers.length; i2++) {
                int i3 = 0;
                while (true) {
                    char[] cArr = this.buffers[i2];
                    if (i3 >= cArr.length || (i = super.read(cArr, i3, cArr.length - i3)) < 0) {
                        break;
                    } else {
                        i3 += i;
                    }
                }
                if (i3 > 0) {
                    if (!Arrays.equals(this.patterns[i2], this.buffers[i2])) {
                        unread(this.buffers[i2], 0, i3);
                    } else {
                        if (this.log.isTraceEnabled()) {
                            this.log.trace("Unfolding...");
                        }
                        this.linesUnfolded++;
                        z = true;
                    }
                }
            }
        } while (z);
    }
}
