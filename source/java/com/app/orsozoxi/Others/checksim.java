package com.app.orsozoxi.Others;

import android.content.Context;
import com.app.orsozoxi.Beans.FontPrefs;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class checksim {
    public static boolean isNumeric(String str) {
        try {
            Double.parseDouble(str);
            return true;
        } catch (NumberFormatException unused) {
            return false;
        }
    }

    public String checkfontsize(Context context) {
        FontPrefs fontPrefs = (FontPrefs) new SavePrefs(context, (Class<?>) FontPrefs.class).load();
        if (fontPrefs != null) {
            return fontPrefs.getFontSize() + "";
        }
        FontPrefs fontPrefs2 = new FontPrefs();
        fontPrefs2.setFontSize(20);
        new SavePrefs(context, (Class<?>) FontPrefs.class).save(fontPrefs2);
        return "20";
    }
}
