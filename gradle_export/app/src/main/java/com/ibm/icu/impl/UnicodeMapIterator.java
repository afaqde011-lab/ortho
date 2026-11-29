package com.ibm.icu.impl;

import com.ibm.icu.text.UTF16;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes4.dex */
public class UnicodeMapIterator<T> {
    public static int IS_STRING = -1;
    public int codepoint;
    public int codepointEnd;
    protected int endElement;
    private UnicodeMap<T> map;
    protected int nextElement;
    public String string;
    public T value;
    private int endRange = 0;
    private int range = 0;
    private Iterator<String> stringIterator = null;

    public UnicodeMapIterator(UnicodeMap unicodeMap) {
        reset(unicodeMap);
    }

    public UnicodeMapIterator() {
        reset(new UnicodeMap());
    }

    public boolean next() {
        int i;
        int i2 = this.nextElement;
        if (i2 <= this.endElement) {
            this.nextElement = i2 + 1;
            this.codepointEnd = i2;
            this.codepoint = i2;
            return true;
        }
        do {
            int i3 = this.range;
            if (i3 < this.endRange) {
                i = i3 + 1;
                this.range = i;
            } else {
                Iterator<String> it2 = this.stringIterator;
                if (it2 == null) {
                    return false;
                }
                this.codepoint = IS_STRING;
                this.string = it2.next();
                if (!this.stringIterator.hasNext()) {
                    this.stringIterator = null;
                }
                return true;
            }
        } while (loadRange(i) == null);
        int i4 = this.nextElement;
        this.nextElement = i4 + 1;
        this.codepointEnd = i4;
        this.codepoint = i4;
        return true;
    }

    public boolean nextRange() {
        int i;
        int i2 = this.nextElement;
        int i3 = this.endElement;
        if (i2 <= i3) {
            this.codepointEnd = i3;
            this.codepoint = i2;
            this.nextElement = i3 + 1;
            return true;
        }
        do {
            int i4 = this.range;
            if (i4 < this.endRange) {
                i = i4 + 1;
                this.range = i;
            } else {
                Iterator<String> it2 = this.stringIterator;
                if (it2 == null) {
                    return false;
                }
                this.codepoint = IS_STRING;
                this.string = it2.next();
                if (!this.stringIterator.hasNext()) {
                    this.stringIterator = null;
                }
                return true;
            }
        } while (loadRange(i) == null);
        int i5 = this.endElement;
        this.codepointEnd = i5;
        this.codepoint = this.nextElement;
        this.nextElement = i5 + 1;
        return true;
    }

    public void reset(UnicodeMap unicodeMap) {
        this.map = unicodeMap;
        reset();
    }

    public UnicodeMapIterator<T> reset() {
        this.endRange = this.map.getRangeCount() - 1;
        this.nextElement = 0;
        this.endElement = -1;
        this.range = -1;
        this.stringIterator = null;
        Set<String> nonRangeStrings = this.map.getNonRangeStrings();
        if (nonRangeStrings != null) {
            Iterator<String> it2 = nonRangeStrings.iterator();
            this.stringIterator = it2;
            if (!it2.hasNext()) {
                this.stringIterator = null;
            }
        }
        this.value = null;
        return this;
    }

    public String getString() {
        int i = this.codepoint;
        if (i != IS_STRING) {
            return UTF16.valueOf(i);
        }
        return this.string;
    }

    protected T loadRange(int i) {
        this.nextElement = this.map.getRangeStart(i);
        this.endElement = this.map.getRangeEnd(i);
        T rangeValue = this.map.getRangeValue(i);
        this.value = rangeValue;
        return rangeValue;
    }
}
