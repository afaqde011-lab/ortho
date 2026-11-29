package com.ibm.icu.util;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public interface RangeValueIterator {

    public static class Element {
        public int limit;
        public int start;
        public int value;
    }

    boolean next(Element element);

    void reset();
}
