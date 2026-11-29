package org.apache.poi.ss.format;

import java.awt.Color;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class CellFormatResult {
    public final boolean applies;
    public final String text;
    public final Color textColor;

    public CellFormatResult(boolean z, String str, Color color) {
        this.applies = z;
        this.text = str;
        this.textColor = z ? color : null;
    }
}
