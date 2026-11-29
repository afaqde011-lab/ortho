package com.ibm.icu.impl.breakiter;

/* JADX INFO: compiled from: MlBreakEngine.java */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
enum ModelIndex {
    kUWStart(0),
    kBWStart(6),
    kTWStart(9);

    private final int value;

    ModelIndex(int i) {
        this.value = i;
    }

    public int getValue() {
        return this.value;
    }
}
