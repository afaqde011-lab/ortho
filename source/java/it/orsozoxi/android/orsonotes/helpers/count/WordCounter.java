package it.orsozoxi.android.orsonotes.helpers.count;

import it.feio.android.checklistview.interfaces.Constants;
import it.orsozoxi.android.orsonotes.models.Note;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public interface WordCounter {

    /* JADX INFO: renamed from: it.orsozoxi.android.orsonotes.helpers.count.WordCounter$-CC, reason: invalid class name */
    public final /* synthetic */ class CC {
        public static String $default$sanitizeTextForWordsAndCharsCount(WordCounter wordCounter, Note note, String str) {
            if (!note.isChecklist().booleanValue()) {
                return str;
            }
            return str.replaceAll("(" + Pattern.quote(Constants.CHECKED_SYM) + "|" + Pattern.quote(Constants.UNCHECKED_SYM) + ")", "");
        }
    }

    int countChars(Note note);

    int countWords(Note note);

    String sanitizeTextForWordsAndCharsCount(Note note, String str);
}
