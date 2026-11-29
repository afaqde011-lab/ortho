package com.ibm.icu.util;

import java.util.NoSuchElementException;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class UResourceBundleIterator {
    private UResourceBundle bundle;
    private int index = 0;
    private int size;

    public UResourceBundleIterator(UResourceBundle uResourceBundle) {
        this.size = 0;
        this.bundle = uResourceBundle;
        this.size = uResourceBundle.getSize();
    }

    public boolean hasNext() {
        return this.index < this.size;
    }

    public UResourceBundle next() throws NoSuchElementException {
        int i = this.index;
        if (i >= this.size) {
            throw new NoSuchElementException();
        }
        UResourceBundle uResourceBundle = this.bundle;
        this.index = i + 1;
        return uResourceBundle.get(i);
    }

    public String nextString() throws UResourceTypeMismatchException, NoSuchElementException {
        int i = this.index;
        if (i >= this.size) {
            throw new NoSuchElementException();
        }
        UResourceBundle uResourceBundle = this.bundle;
        this.index = i + 1;
        return uResourceBundle.getString(i);
    }

    public void reset() {
        this.index = 0;
    }
}
