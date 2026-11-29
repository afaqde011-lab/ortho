package it.orsozoxi.android.orsonotes;

import android.app.Activity;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.widget.TextView;
import it.orsozoxi.android.orsonotes.helpers.NotesHelper;
import it.orsozoxi.android.orsonotes.models.Note;
import it.orsozoxi.android.orsonotes.models.StatsSingleNote;
import java.util.Objects;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class NoteInfosActivity extends Activity {
    TextView audioRecordings;
    TextView category;
    TextView chars;
    TextView checklistCompletedItems;
    TextView checklistItems;
    TextView files;
    TextView images;
    TextView sketches;
    TextView tags;
    TextView videos;
    TextView words;

    private void populateView(TextView textView, int i) {
        populateView(textView, i > 0 ? String.valueOf(i) : "");
    }

    private void populateView(TextView textView, String str) {
        if (TextUtils.isEmpty(str)) {
            ((View) textView.getParent()).setVisibility(8);
        } else {
            textView.setText(str);
        }
    }

    private void populateViews(Note note) {
        StatsSingleNote noteInfos = NotesHelper.getNoteInfos(note);
        populateView(this.category, noteInfos.getCategoryName());
        populateView(this.tags, noteInfos.getTags());
        populateView(this.chars, noteInfos.getChars());
        populateView(this.words, noteInfos.getWords());
        populateView(this.checklistItems, noteInfos.getChecklistItemsNumber());
        populateView(this.checklistCompletedItems, noteInfos.getChecklistCompletedItemsNumber());
        populateView(this.images, noteInfos.getImages());
        populateView(this.videos, noteInfos.getVideos());
        populateView(this.audioRecordings, noteInfos.getAudioRecordings());
        populateView(this.sketches, noteInfos.getSketches());
        populateView(this.files, noteInfos.getFiles());
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_note_infos);
        this.category = (TextView) findViewById(R.id.note_infos_category);
        this.tags = (TextView) findViewById(R.id.note_infos_tags);
        this.chars = (TextView) findViewById(R.id.note_infos_chars);
        this.words = (TextView) findViewById(R.id.note_infos_words);
        this.checklistItems = (TextView) findViewById(R.id.note_infos_checklist_items);
        this.checklistCompletedItems = (TextView) findViewById(R.id.note_infos_completed_checklist_items);
        this.images = (TextView) findViewById(R.id.note_infos_images);
        this.videos = (TextView) findViewById(R.id.note_infos_videos);
        this.audioRecordings = (TextView) findViewById(R.id.note_infos_audiorecordings);
        this.sketches = (TextView) findViewById(R.id.note_infos_sketches);
        this.files = (TextView) findViewById(R.id.note_infos_files);
        populateViews((Note) ((Bundle) Objects.requireNonNull(getIntent().getExtras())).getParcelable("note"));
    }
}
