package it.orsozoxi.android.orsonotes.helpers.count;

import it.orsozoxi.android.orsonotes.models.Note;
import rx.Observable;
import rx.functions.Func1;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class DefaultWordCounter implements WordCounter {
    @Override // it.orsozoxi.android.orsonotes.helpers.count.WordCounter
    public int countChars(Note note) {
        return ((Integer) Observable.from(sanitizeTextForWordsAndCharsCount(note, note.getTitle() + "\n" + note.getContent()).split("")).filter(new Func1() { // from class: it.orsozoxi.android.orsonotes.helpers.count.DefaultWordCounter$$ExternalSyntheticLambda0
            public final Object call(Object obj) {
                return Boolean.valueOf(!((String) obj).matches("\\s"));
            }
        }).count().toBlocking().single()).intValue();
    }

    @Override // it.orsozoxi.android.orsonotes.helpers.count.WordCounter
    public int countWords(Note note) {
        String[] strArr = {note.getTitle(), note.getContent()};
        int i = 0;
        for (int i2 = 0; i2 < 2; i2++) {
            String strSanitizeTextForWordsAndCharsCount = sanitizeTextForWordsAndCharsCount(note, strArr[i2]);
            int length = strSanitizeTextForWordsAndCharsCount.length() - 1;
            boolean z = false;
            for (int i3 = 0; i3 < strSanitizeTextForWordsAndCharsCount.length(); i3++) {
                if (Character.isLetter(strSanitizeTextForWordsAndCharsCount.charAt(i3)) && i3 != length) {
                    z = true;
                } else if (!Character.isLetter(strSanitizeTextForWordsAndCharsCount.charAt(i3)) && z) {
                    i++;
                    z = false;
                } else if (Character.isLetter(strSanitizeTextForWordsAndCharsCount.charAt(i3)) && i3 == length) {
                    i++;
                }
            }
        }
        return i;
    }

    @Override // it.orsozoxi.android.orsonotes.helpers.count.WordCounter
    public /* synthetic */ String sanitizeTextForWordsAndCharsCount(Note note, String str) {
        return WordCounter.CC.$default$sanitizeTextForWordsAndCharsCount(this, note, str);
    }
}
