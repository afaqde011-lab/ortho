package it.orsozoxi.android.orsonotes.helpers;

import it.feio.android.checklistview.interfaces.Constants;
import it.orsozoxi.android.orsonotes.OrsoNotes;
import it.orsozoxi.android.orsonotes.helpers.count.CountFactory;
import it.orsozoxi.android.orsonotes.models.Attachment;
import it.orsozoxi.android.orsonotes.models.Note;
import it.orsozoxi.android.orsonotes.models.StatsSingleNote;
import it.orsozoxi.android.orsonotes.utils.StorageHelper;
import it.orsozoxi.android.orsonotes.utils.TagsHelper;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.apache.commons.lang3.ObjectUtils;
import org.apache.commons.lang3.StringUtils;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class NotesHelper {
    public static void addAttachments(boolean z, Note note, ArrayList<Attachment> arrayList) {
        if (!z) {
            arrayList.addAll(note.getAttachmentsList());
            return;
        }
        Iterator<Attachment> it2 = note.getAttachmentsList().iterator();
        while (it2.hasNext()) {
            arrayList.add(StorageHelper.createAttachmentFromUri(OrsoNotes.getAppContext(), it2.next().getUri()));
        }
    }

    public static StringBuilder appendContent(Note note, StringBuilder sb, boolean z) {
        if (sb.length() > 0 && (!StringUtils.isEmpty(note.getTitle()) || !StringUtils.isEmpty(note.getContent()))) {
            sb.append(System.getProperty("line.separator"));
            sb.append(System.getProperty("line.separator"));
            sb.append("----------------------");
            sb.append(System.getProperty("line.separator"));
            sb.append(System.getProperty("line.separator"));
        }
        if (z && !StringUtils.isEmpty(note.getTitle())) {
            sb.append(note.getTitle());
        }
        if (!StringUtils.isEmpty(note.getTitle()) && !StringUtils.isEmpty(note.getContent())) {
            sb.append(System.getProperty("line.separator"));
            sb.append(System.getProperty("line.separator"));
        }
        if (!StringUtils.isEmpty(note.getContent())) {
            sb.append(note.getContent());
        }
        return sb;
    }

    public static int getChars(Note note) {
        return CountFactory.getWordCounter().countChars(note);
    }

    public static StatsSingleNote getNoteInfos(Note note) {
        StatsSingleNote statsSingleNote = new StatsSingleNote();
        if (note.isChecklist().booleanValue()) {
            statsSingleNote.setChecklistCompletedItemsNumber(StringUtils.countMatches(note.getContent(), Constants.CHECKED_SYM));
            statsSingleNote.setChecklistItemsNumber(statsSingleNote.getChecklistCompletedItemsNumber() + StringUtils.countMatches(note.getContent(), Constants.UNCHECKED_SYM));
        }
        statsSingleNote.setTags(TagsHelper.retrieveTags(note).size());
        int words = getWords(note);
        int chars = getChars(note);
        statsSingleNote.setWords(words);
        statsSingleNote.setChars(chars);
        int i = 0;
        int i2 = 0;
        int i3 = 0;
        int i4 = 0;
        int i5 = 0;
        int i6 = 0;
        for (Attachment attachment : note.getAttachmentsList()) {
            if ("image/jpeg".equals(attachment.getMime_type())) {
                i5++;
            } else if ("video/mp4".equals(attachment.getMime_type())) {
                i4++;
            } else if ("audio/amr".equals(attachment.getMime_type())) {
                i3++;
            } else if ("image/png".equals(attachment.getMime_type())) {
                i2++;
            } else if ("file/*".equals(attachment.getMime_type())) {
                i++;
            }
            i6++;
        }
        statsSingleNote.setAttachments(i6);
        statsSingleNote.setImages(i5);
        statsSingleNote.setVideos(i4);
        statsSingleNote.setAudioRecordings(i3);
        statsSingleNote.setSketches(i2);
        statsSingleNote.setFiles(i);
        if (note.getCategory() != null) {
            statsSingleNote.setCategoryName(note.getCategory().getName());
        }
        return statsSingleNote;
    }

    public static int getWords(Note note) {
        return CountFactory.getWordCounter().countWords(note);
    }

    public static boolean haveSameId(Note note, Note note2) {
        return (note2 == null || note2.get_id() == null || !note2.get_id().equals(note.get_id())) ? false : true;
    }

    public static Note mergeNotes(List<Note> list, boolean z) {
        ArrayList<Attachment> arrayList = new ArrayList<>();
        Note note = new Note();
        note.setTitle(list.get(0).getTitle());
        note.setArchived(list.get(0).isArchived());
        note.setCategory(list.get(0).getCategory());
        StringBuilder sb = new StringBuilder();
        Double d = null;
        boolean z2 = false;
        boolean z3 = false;
        Double d2 = null;
        String recurrenceRule = null;
        String str = null;
        for (Note note2 : list) {
            appendContent(note2, sb, z3);
            z3 = true;
            z2 = z2 || note2.isLocked().booleanValue();
            String alarm = note2.getAlarm();
            if (!StringUtils.isEmpty(alarm) && str == null) {
                recurrenceRule = note2.getRecurrenceRule();
                str = alarm;
            }
            d2 = (Double) ObjectUtils.defaultIfNull(d2, note2.getLatitude());
            d = (Double) ObjectUtils.defaultIfNull(d, note2.getLongitude());
            addAttachments(z, note2, arrayList);
        }
        note.setContent(sb.toString());
        note.setLocked(Boolean.valueOf(z2));
        note.setAlarm(str);
        note.setRecurrenceRule(recurrenceRule);
        note.setLatitude(d2);
        note.setLongitude(d);
        note.setAttachmentsList(arrayList);
        return note;
    }
}
