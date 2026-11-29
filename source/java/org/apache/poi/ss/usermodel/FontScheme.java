package org.apache.poi.ss.usermodel;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public enum FontScheme {
    NONE(1),
    MAJOR(2),
    MINOR(3);

    private static FontScheme[] _table = new FontScheme[4];
    private int value;

    static {
        for (FontScheme fontScheme : values()) {
            _table[fontScheme.getValue()] = fontScheme;
        }
    }

    FontScheme(int i) {
        this.value = i;
    }

    public static FontScheme valueOf(int i) {
        return _table[i];
    }

    public int getValue() {
        return this.value;
    }
}
