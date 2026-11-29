package it.orsozoxi.android.orsonotes.helpers.count;

import it.orsozoxi.android.orsonotes.OrsoNotes;
import it.orsozoxi.android.orsonotes.helpers.LanguageHelper;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class CountFactory {
    static WordCounter getCounterInstanceByLocale(String str) {
        str.getClass();
        str.hashCode();
        switch (str) {
            case "ja_JP":
                return new IdeogramsWordCounter();
            case "zh_CN":
                return new IdeogramsWordCounter();
            case "zh_TW":
                return new IdeogramsWordCounter();
            default:
                return new DefaultWordCounter();
        }
    }

    public static WordCounter getWordCounter() {
        return getCounterInstanceByLocale(LanguageHelper.getCurrentLocaleAsString(OrsoNotes.getAppContext()));
    }
}
