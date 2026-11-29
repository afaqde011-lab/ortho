package com.ibm.icu.impl;

import java.text.FieldPosition;

/* JADX INFO: loaded from: classes4.dex */
public final class DontCareFieldPosition extends FieldPosition {
    public static final DontCareFieldPosition INSTANCE = new DontCareFieldPosition();

    @Override // java.text.FieldPosition
    public void setBeginIndex(int i) {
    }

    @Override // java.text.FieldPosition
    public void setEndIndex(int i) {
    }

    private DontCareFieldPosition() {
        super(-913028704);
    }
}
