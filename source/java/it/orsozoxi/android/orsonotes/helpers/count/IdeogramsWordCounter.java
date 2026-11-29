package it.orsozoxi.android.orsonotes.helpers.count;

import it.orsozoxi.android.orsonotes.models.Note;
import rx.Observable;
import rx.functions.Func1;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class IdeogramsWordCounter implements WordCounter {
    @Override // it.orsozoxi.android.orsonotes.helpers.count.WordCounter
    public int countChars(Note note) {
        return ((Integer) Observable.from(sanitizeTextForWordsAndCharsCount(note, note.getTitle() + "\n" + note.getContent()).split("")).filter(new Func1() { // from class: it.orsozoxi.android.orsonotes.helpers.count.IdeogramsWordCounter$$ExternalSyntheticLambda0
            public final Object call(Object obj) {
                return Boolean.valueOf(!((String) obj).matches("\\s"));
            }
        }).count().toBlocking().single()).intValue();
    }

    @Override // it.orsozoxi.android.orsonotes.helpers.count.WordCounter
    public int countWords(Note note) {
        return countChars(note);
    }

    @Override // it.orsozoxi.android.orsonotes.helpers.count.WordCounter
    public /* synthetic */ String sanitizeTextForWordsAndCharsCount(Note note, String str) {
        return WordCounter.CC.$default$sanitizeTextForWordsAndCharsCount(this, note, str);
    }
}
