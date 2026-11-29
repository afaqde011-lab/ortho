package it.orsozoxi.android.orsonotes;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.media.MediaPlayer;
import android.media.MediaRecorder;
import android.media.ThumbnailUtils;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Bundle;
import android.os.Handler;
import android.os.Parcelable;
import android.text.Editable;
import android.text.Selection;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.DragEvent;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewManager;
import android.view.ViewStub;
import android.widget.AdapterView;
import android.widget.CheckBox;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.autofill.HintConstants;
import androidx.core.util.Pair;
import androidx.core.view.ViewCompat;
import androidx.fragment.app.FragmentTransaction;
import androidx.recyclerview.widget.RecyclerView;
import com.afollestad.materialdialogs.DialogAction;
import com.afollestad.materialdialogs.MaterialDialog;
import com.neopixl.pixlui.components.edittext.EditText;
import de.greenrobot.event.EventBus;
import de.keyboardsurfer.android.widget.crouton.Style;
import it.feio.android.checklistview.exceptions.ViewNotSupportedException;
import it.feio.android.checklistview.interfaces.CheckListChangedListener;
import it.feio.android.checklistview.models.CheckListView;
import it.feio.android.checklistview.models.CheckListViewItem;
import it.feio.android.checklistview.models.ChecklistManager;
import it.feio.android.pixlui.links.TextLinkClickListener;
import it.orsozoxi.android.orsonotes.async.AttachmentTask;
import it.orsozoxi.android.orsonotes.async.bus.NotesUpdatedEvent;
import it.orsozoxi.android.orsonotes.async.bus.PushbulletReplyEvent;
import it.orsozoxi.android.orsonotes.async.bus.SwitchFragmentEvent;
import it.orsozoxi.android.orsonotes.async.notes.NoteProcessorDelete;
import it.orsozoxi.android.orsonotes.async.notes.SaveNoteTask;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import it.orsozoxi.android.orsonotes.helpers.AttachmentsHelper;
import it.orsozoxi.android.orsonotes.helpers.LogDelegate;
import it.orsozoxi.android.orsonotes.helpers.PermissionsHelper;
import it.orsozoxi.android.orsonotes.helpers.date.DateHelper;
import it.orsozoxi.android.orsonotes.models.Attachment;
import it.orsozoxi.android.orsonotes.models.Category;
import it.orsozoxi.android.orsonotes.models.Note;
import it.orsozoxi.android.orsonotes.models.ONStyle;
import it.orsozoxi.android.orsonotes.models.PasswordValidator;
import it.orsozoxi.android.orsonotes.models.Tag;
import it.orsozoxi.android.orsonotes.models.adapters.AttachmentAdapter;
import it.orsozoxi.android.orsonotes.models.adapters.CategoryRecyclerViewAdapter;
import it.orsozoxi.android.orsonotes.models.listeners.OnAttachingFileListener;
import it.orsozoxi.android.orsonotes.models.listeners.OnGeoUtilResultListener;
import it.orsozoxi.android.orsonotes.models.listeners.OnNoteSaved;
import it.orsozoxi.android.orsonotes.models.listeners.OnPermissionRequestedListener;
import it.orsozoxi.android.orsonotes.models.listeners.RecyclerViewItemClickSupport;
import it.orsozoxi.android.orsonotes.models.views.ExpandableHeightGridView;
import it.orsozoxi.android.orsonotes.utils.AlphaManager;
import it.orsozoxi.android.orsonotes.utils.Display;
import it.orsozoxi.android.orsonotes.utils.FileHelper;
import it.orsozoxi.android.orsonotes.utils.IntentChecker;
import it.orsozoxi.android.orsonotes.utils.KeyboardUtils;
import it.orsozoxi.android.orsonotes.utils.PasswordHelper;
import it.orsozoxi.android.orsonotes.utils.ReminderHelper;
import it.orsozoxi.android.orsonotes.utils.ShortcutHelper;
import it.orsozoxi.android.orsonotes.utils.StorageHelper;
import it.orsozoxi.android.orsonotes.utils.TagsHelper;
import it.orsozoxi.android.orsonotes.utils.TextHelper;
import java.io.File;
import java.io.IOException;
import java.text.DateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Collections;
import java.util.Date;
import java.util.List;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import net.zetetic.database.sqlcipher.SQLiteDatabase;
import rx.Observable;
import rx.functions.Func1;

/* JADX INFO: loaded from: classes5.dex */
public class DetailFragment extends BaseFragment implements View.OnTouchListener, OnAttachingFileListener, TextWatcher, CheckListChangedListener, OnNoteSaved, OnGeoUtilResultListener {
    private boolean activityPausing;
    private MaterialDialog attachmentDialog;
    private Uri attachmentUri;
    ViewStub attachmentsAbove;
    ViewStub attachmentsBelow;
    private long audioRecordingTime;
    private long audioRecordingTimeStart;
    EditText content;
    private int contentCursorPosition;
    TextView creationTextView;
    TextView datetime;
    ViewManager detailWrapperView;
    private String exitMessage;
    TextView lastModificationTextView;
    TextView locationTextView;
    private AttachmentAdapter mAttachmentAdapter;
    private ChecklistManager mChecklistManager;
    private DetailFragment mFragment;
    ExpandableHeightGridView mGridView;
    private ArrayList<String> mergedNotesIds;
    private Note note;
    private Note noteOriginal;
    private Note noteTmp;
    private NotesMainActivity notesMainActivity;
    private boolean orientationChanged;
    private SharedPreferences prefs;
    private String recordName;
    private Bitmap recordingBitmap;
    ImageView reminderIcon;
    LinearLayout reminderLayout;
    ViewGroup root;
    ScrollView scrollView;
    private Attachment sketchEdited;
    View snackBarPlaceholder;
    private int startSwipeX;
    private boolean swiping;
    View tagMarkerView;
    View timestampsView;
    EditText title;
    View titleCardView;
    View titleWrapperView;
    private View toggleChecklistView;
    boolean goBack = false;
    private MediaRecorder mRecorder = null;
    private MediaPlayer mPlayer = null;
    private boolean isRecording = false;
    private View isPlayingView = null;
    private Style exitCroutonStyle = ONStyle.CONFIRM;
    private boolean afterSavedReturnsToList = true;
    private boolean showKeyboard = false;
    private int contentLineCounter = 1;
    TextLinkClickListener textLinkClickListener = new AnonymousClass1();

    private void getLocation(OnGeoUtilResultListener onGeoUtilResultListener) {
    }

    private void initViewReminder() {
    }

    static /* synthetic */ boolean lambda$initViewLocation$3(View view) {
        return true;
    }

    static /* synthetic */ boolean lambda$initViewTitle$8(View view, DragEvent dragEvent) {
        return true;
    }

    @Override // android.text.TextWatcher
    public void afterTextChanged(Editable editable) {
    }

    @Override // android.text.TextWatcher
    public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
    }

    /* JADX INFO: renamed from: it.orsozoxi.android.orsonotes.DetailFragment$1, reason: invalid class name */
    class AnonymousClass1 implements TextLinkClickListener {
        AnonymousClass1() {
        }

        @Override // it.feio.android.pixlui.links.TextLinkClickListener
        public void onTextLinkClick(View view, final String str, final String str2) {
            new MaterialDialog.Builder(DetailFragment.this.notesMainActivity).content(str).negativeColorRes(R.color.colorPrimary).positiveText(R.string.open).negativeText(R.string.copy).onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$1$$ExternalSyntheticLambda0
                @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
                public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                    this.f$0.m7654xd9f1990(str2, materialDialog, dialogAction);
                }
            }).onNegative(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$1$$ExternalSyntheticLambda1
                @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
                public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                    this.f$0.m7655x4769bb6f(str, materialDialog, dialogAction);
                }
            }).build().show();
            View view2 = DetailFragment.this.noteTmp.isChecklist().booleanValue() ? DetailFragment.this.toggleChecklistView : DetailFragment.this.content;
            view2.clearFocus();
            KeyboardUtils.hideKeyboard(view2);
            new Handler().post(new Runnable() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$1$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m7656x81345d4e();
                }
            });
        }

        /* JADX INFO: renamed from: lambda$onTextLinkClick$0$it-orsozoxi-android-orsonotes-DetailFragment$1, reason: not valid java name */
        /* synthetic */ void m7654xd9f1990(String str, MaterialDialog materialDialog, DialogAction dialogAction) {
            Intent intent;
            boolean z;
            try {
                intent = new Intent("android.intent.action.VIEW", Uri.parse(str));
                try {
                    intent.addCategory("android.intent.category.BROWSABLE");
                    intent.addFlags(SQLiteDatabase.CREATE_IF_NECESSARY);
                    z = false;
                } catch (NullPointerException unused) {
                    z = true;
                }
            } catch (NullPointerException unused2) {
                intent = null;
            }
            if (intent == null || z || !IntentChecker.isAvailable(DetailFragment.this.notesMainActivity, intent, new String[]{"android.hardware.camera"})) {
                DetailFragment.this.notesMainActivity.showMessage(R.string.no_application_can_perform_this_action, ONStyle.ALERT);
            } else {
                DetailFragment.this.startActivity(intent);
            }
        }

        /* JADX INFO: renamed from: lambda$onTextLinkClick$1$it-orsozoxi-android-orsonotes-DetailFragment$1, reason: not valid java name */
        /* synthetic */ void m7655x4769bb6f(String str, MaterialDialog materialDialog, DialogAction dialogAction) {
            ((ClipboardManager) DetailFragment.this.notesMainActivity.getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText("text label", str));
        }

        /* JADX INFO: renamed from: lambda$onTextLinkClick$2$it-orsozoxi-android-orsonotes-DetailFragment$1, reason: not valid java name */
        /* synthetic */ void m7656x81345d4e() {
            KeyboardUtils.hideKeyboard(DetailFragment.this.noteTmp.isChecklist().booleanValue() ? DetailFragment.this.toggleChecklistView : DetailFragment.this.content);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.mFragment = this;
    }

    @Override // androidx.fragment.app.Fragment
    public void onAttach(Context context) {
        super.onAttach(context);
        EventBus.getDefault().post(new SwitchFragmentEvent(SwitchFragmentEvent.Direction.CHILDREN));
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        this.activityPausing = false;
        EventBus.getDefault().register(this);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.fragment_detail, viewGroup, false);
        this.root = (ViewGroup) viewInflate.findViewById(R.id.detail_root);
        this.title = (EditText) viewInflate.findViewById(R.id.detail_title);
        this.content = (EditText) viewInflate.findViewById(R.id.detail_content);
        this.attachmentsAbove = (ViewStub) viewInflate.findViewById(R.id.detail_attachments_above);
        this.attachmentsBelow = (ViewStub) viewInflate.findViewById(R.id.detail_attachments_below);
        this.mGridView = (ExpandableHeightGridView) viewInflate.findViewById(R.id.gridview);
        this.locationTextView = (TextView) viewInflate.findViewById(R.id.location);
        this.timestampsView = viewInflate.findViewById(R.id.detail_timestamps);
        this.reminderLayout = (LinearLayout) viewInflate.findViewById(R.id.reminder_layout);
        this.reminderIcon = (ImageView) viewInflate.findViewById(R.id.reminder_icon);
        this.datetime = (TextView) viewInflate.findViewById(R.id.datetime);
        this.titleCardView = viewInflate.findViewById(R.id.detail_tile_card);
        this.scrollView = (ScrollView) viewInflate.findViewById(R.id.content_wrapper);
        this.creationTextView = (TextView) viewInflate.findViewById(R.id.creation);
        this.lastModificationTextView = (TextView) viewInflate.findViewById(R.id.last_modification);
        this.titleWrapperView = viewInflate.findViewById(R.id.title_wrapper);
        this.tagMarkerView = viewInflate.findViewById(R.id.tag_marker);
        this.detailWrapperView = (ViewManager) viewInflate.findViewById(R.id.detail_wrapper);
        this.snackBarPlaceholder = viewInflate.findViewById(R.id.snackbar_placeholder);
        return viewInflate;
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        NotesMainActivity notesMainActivity = (NotesMainActivity) getActivity();
        this.notesMainActivity = notesMainActivity;
        this.prefs = notesMainActivity.prefs;
        notesMainActivity.getSupportActionBar().setDisplayShowTitleEnabled(false);
        this.notesMainActivity.getToolbar().setNavigationOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m7650x99a9e9eb(view);
            }
        });
        if (NavigationDrawerFragment.isDoublePanelActive()) {
            this.notesMainActivity.getDrawerLayout().setDrawerLockMode(2);
        } else {
            this.notesMainActivity.getDrawerLayout().setDrawerLockMode(1);
        }
        if (bundle != null) {
            this.noteTmp = (Note) bundle.getParcelable("noteTmp");
            this.note = (Note) bundle.getParcelable("note");
            this.noteOriginal = (Note) bundle.getParcelable("noteOriginal");
            this.attachmentUri = (Uri) bundle.getParcelable("attachmentUri");
            this.orientationChanged = bundle.getBoolean("orientationChanged");
        }
        if (this.notesMainActivity.sketchUri != null) {
            addAttachment(new Attachment(this.notesMainActivity.sketchUri, "image/png"));
            this.notesMainActivity.sketchUri = null;
            if (this.sketchEdited != null) {
                this.noteTmp.getAttachmentsList().remove(this.sketchEdited);
                this.sketchEdited = null;
            }
        }
        init();
        setHasOptionsMenu(true);
        setRetainInstance(false);
    }

    /* JADX INFO: renamed from: lambda$onActivityCreated$0$it-orsozoxi-android-orsonotes-DetailFragment, reason: not valid java name */
    /* synthetic */ void m7650x99a9e9eb(View view) {
        navigateUp();
    }

    @Override // androidx.fragment.app.Fragment
    public void onSaveInstanceState(Bundle bundle) {
        Note note = this.noteTmp;
        if (note != null) {
            note.setTitle(getNoteTitle());
            this.noteTmp.setContent(getNoteContent());
            bundle.putParcelable("noteTmp", this.noteTmp);
            bundle.putParcelable("note", this.note);
            bundle.putParcelable("noteOriginal", this.noteOriginal);
            bundle.putParcelable("attachmentUri", this.attachmentUri);
            bundle.putBoolean("orientationChanged", this.orientationChanged);
        }
        super.onSaveInstanceState(bundle);
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        EventBus.getDefault().unregister(this);
        this.activityPausing = true;
        if (!this.goBack) {
            saveNote(this);
        }
        View view = this.toggleChecklistView;
        if (view != null) {
            KeyboardUtils.hideKeyboard(view);
            this.content.clearFocus();
        }
    }

    @Override // androidx.fragment.app.Fragment, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        if (getResources().getConfiguration().orientation != configuration.orientation) {
            this.orientationChanged = true;
        }
    }

    private void init() {
        handleIntents();
        if (this.noteOriginal == null) {
            this.noteOriginal = (Note) getArguments().getParcelable("note");
        }
        if (this.note == null) {
            this.note = new Note(this.noteOriginal);
        }
        if (this.noteTmp == null) {
            this.noteTmp = new Note(this.note);
        }
        if (this.noteTmp.isLocked().booleanValue() && !this.noteTmp.isPasswordChecked()) {
            checkNoteLock(this.noteTmp);
        } else {
            initViews();
        }
    }

    private void checkNoteLock(Note note) {
        if (note.isLocked().booleanValue() && this.prefs.getString(HintConstants.AUTOFILL_HINT_PASSWORD, null) != null && !this.prefs.getBoolean("settings_password_access", false)) {
            PasswordHelper.requestPassword(this.notesMainActivity, new PasswordValidator() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda9
                @Override // it.orsozoxi.android.orsonotes.models.PasswordValidator
                public final void onPasswordValidated(PasswordValidator.Result result) {
                    this.f$0.m7642x477d1a3f(result);
                }
            });
        } else {
            this.noteTmp.setPasswordChecked(true);
            init();
        }
    }

    /* JADX INFO: renamed from: lambda$checkNoteLock$1$it-orsozoxi-android-orsonotes-DetailFragment, reason: not valid java name */
    /* synthetic */ void m7642x477d1a3f(PasswordValidator.Result result) {
        int i = AnonymousClass4.$SwitchMap$it$orsozoxi$android$orsonotes$models$PasswordValidator$Result[result.ordinal()];
        if (i == 1) {
            this.noteTmp.setPasswordChecked(true);
            init();
        } else if (i == 2) {
            this.goBack = true;
            goHome();
        } else {
            if (i != 3) {
                return;
            }
            this.goBack = true;
            goHome();
            PasswordHelper.resetPassword(this.notesMainActivity);
        }
    }

    private void handleIntents() {
        Intent intent = this.notesMainActivity.getIntent();
        if (IntentChecker.checkAction(intent, "action_merge")) {
            this.noteOriginal = new Note();
            this.note = new Note(this.noteOriginal);
            this.noteTmp = (Note) getArguments().getParcelable("note");
            if (intent.getStringArrayListExtra("merged_notes") != null) {
                this.mergedNotesIds = intent.getStringArrayListExtra("merged_notes");
            }
        }
        if (IntentChecker.checkAction(intent, "action_shortcut", "action_notification_click")) {
            this.afterSavedReturnsToList = false;
            this.noteOriginal = DbHelper.getInstance().getNote(intent.getLongExtra(DbHelper.KEY_ATTACHMENT_NOTE_ID, 0L));
            try {
                this.note = new Note(this.noteOriginal);
                this.noteTmp = new Note(this.noteOriginal);
            } catch (NullPointerException unused) {
                this.notesMainActivity.showToast(getText(R.string.shortcut_note_deleted), 1);
                this.notesMainActivity.finish();
            }
        }
        if (IntentChecker.checkAction(intent, "android.intent.action.SEND", "android.intent.action.SEND_MULTIPLE", "com.google.android.gm.action.AUTO_SEND") && intent.getType() != null) {
            this.afterSavedReturnsToList = false;
            if (this.noteTmp == null) {
                this.noteTmp = new Note();
            }
            String stringExtra = intent.getStringExtra("android.intent.extra.SUBJECT");
            if (stringExtra != null) {
                this.noteTmp.setTitle(stringExtra);
            }
            String stringExtra2 = intent.getStringExtra("android.intent.extra.TEXT");
            if (stringExtra2 != null) {
                this.noteTmp.setContent(stringExtra2);
            }
            importAttachments(intent);
        }
        if (IntentChecker.checkAction(intent, "android.intent.action.MAIN", "action_widget_show_list", "action_shortcut_widget", "action_widget")) {
            this.showKeyboard = true;
        }
        intent.setAction(null);
    }

    private void importAttachments(Intent intent) {
        if (intent.hasExtra("android.intent.extra.STREAM")) {
            if (intent.getExtras().get("android.intent.extra.STREAM") instanceof Uri) {
                Uri uri = (Uri) intent.getParcelableExtra("android.intent.extra.STREAM");
                if ("com.google.android.gm.action.AUTO_SEND".equals(intent.getAction())) {
                    return;
                }
                new AttachmentTask(this, uri, FileHelper.getNameFromUri(this.notesMainActivity, uri), this).execute(new Void[0]);
                return;
            }
            ArrayList parcelableArrayListExtra = intent.getParcelableArrayListExtra("android.intent.extra.STREAM");
            int size = parcelableArrayListExtra.size();
            int i = 0;
            while (i < size) {
                Object obj = parcelableArrayListExtra.get(i);
                i++;
                Uri uri2 = (Uri) obj;
                new AttachmentTask(this, uri2, FileHelper.getNameFromUri(this.notesMainActivity, uri2), this).execute(new Void[0]);
            }
        }
    }

    private void initViews() {
        this.root.setOnTouchListener(this);
        setTagMarkerColor(this.noteTmp.getCategory());
        initViewTitle();
        initViewContent();
        initViewLocation();
        initViewAttachments();
        initViewReminder();
        initViewFooter();
    }

    private void initViewFooter() {
        String str;
        String formattedDate = DateHelper.getFormattedDate(this.noteTmp.getCreation(), this.prefs.getBoolean("settings_prettified_dates", true));
        TextView textView = this.creationTextView;
        String str2 = "";
        if (formattedDate.length() > 0) {
            str = getString(R.string.creation) + " " + formattedDate;
        } else {
            str = "";
        }
        textView.append(str);
        if (this.creationTextView.getText().length() == 0) {
            this.creationTextView.setVisibility(8);
        }
        String formattedDate2 = DateHelper.getFormattedDate(this.noteTmp.getLastModification(), this.prefs.getBoolean("settings_prettified_dates", true));
        TextView textView2 = this.lastModificationTextView;
        if (formattedDate2.length() > 0) {
            str2 = getString(R.string.last_update) + " " + formattedDate2;
        }
        textView2.append(str2);
        if (this.lastModificationTextView.getText().length() == 0) {
            this.lastModificationTextView.setVisibility(8);
        }
    }

    private void initViewLocation() {
        if (isNoteLocationValid() && !TextUtils.isEmpty(this.noteTmp.getAddress())) {
            this.locationTextView.setText(this.noteTmp.getAddress());
            this.locationTextView.setVisibility(0);
        }
        if (this.prefs.getBoolean("settings_auto_location", false) && this.noteTmp.get_id() == null) {
            getLocation(this);
        }
        this.locationTextView.setOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m7648xe513635f(view);
            }
        });
        this.locationTextView.setOnLongClickListener(new View.OnLongClickListener() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda4
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return DetailFragment.lambda$initViewLocation$3(view);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$initViewLocation$2$it-orsozoxi-android-orsonotes-DetailFragment, reason: not valid java name */
    /* synthetic */ void m7648xe513635f(View view) {
        Intent intent = new Intent("android.intent.action.VIEW", Uri.parse("geo:" + this.noteTmp.getLatitude() + AbstractJsonLexerKt.COMMA + this.noteTmp.getLongitude() + "?q=" + this.noteTmp.getLatitude() + AbstractJsonLexerKt.COMMA + this.noteTmp.getLongitude()));
        if (!IntentChecker.isAvailable(this.notesMainActivity, intent, null)) {
            intent = new Intent("android.intent.action.VIEW", Uri.parse("http://maps.google.com/maps?q=" + this.noteTmp.getLatitude() + AbstractJsonLexerKt.COMMA + this.noteTmp.getLongitude()));
        }
        startActivity(intent);
    }

    private void initViewAttachments() {
        if (this.prefs.getBoolean("settings_attachments_on_bottom", false)) {
            this.attachmentsBelow.inflate();
        } else {
            this.attachmentsAbove.inflate();
        }
        this.mGridView = (ExpandableHeightGridView) this.root.findViewById(R.id.gridview);
        AttachmentAdapter attachmentAdapter = new AttachmentAdapter(this.notesMainActivity, this.noteTmp.getAttachmentsList(), this.mGridView);
        this.mAttachmentAdapter = attachmentAdapter;
        this.mGridView.setAdapter((ListAdapter) attachmentAdapter);
        this.mGridView.autoresize();
        this.mGridView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda13
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i, long j) {
                this.f$0.m7645xa2cc766(adapterView, view, i, j);
            }
        });
        this.mGridView.setOnItemLongClickListener(new AdapterView.OnItemLongClickListener() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda14
            @Override // android.widget.AdapterView.OnItemLongClickListener
            public final boolean onItemLongClick(AdapterView adapterView, View view, int i, long j) {
                return this.f$0.m7647x7d1be2a4(adapterView, view, i, j);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$initViewAttachments$4$it-orsozoxi-android-orsonotes-DetailFragment, reason: not valid java name */
    /* synthetic */ void m7645xa2cc766(AdapterView adapterView, View view, int i, long j) {
        Attachment attachment = (Attachment) adapterView.getAdapter().getItem(i);
        Uri shareableAttachmentUri = this.notesMainActivity.getShareableAttachmentUri(attachment);
        if (shareableAttachmentUri == null) {
            return;
        }
        if ("file/*".equals(attachment.getMime_type())) {
            Intent intent = new Intent("android.intent.action.VIEW");
            intent.setDataAndType(shareableAttachmentUri, StorageHelper.getMimeType(OrsoNotes.getAppContext(), attachment.getUri()));
            intent.addFlags(3);
            if (IntentChecker.isAvailable(OrsoNotes.getAppContext(), intent, null)) {
                startActivity(intent);
                return;
            } else {
                this.notesMainActivity.showMessage(R.string.feature_not_available_on_this_device, ONStyle.WARN);
                return;
            }
        }
        if ("image/jpeg".equals(attachment.getMime_type()) || "image/png".equals(attachment.getMime_type()) || "video/mp4".equals(attachment.getMime_type())) {
            this.noteTmp.setTitle(getNoteTitle());
            this.noteTmp.setContent(getNoteContent());
            int size = 0;
            String string = TextHelper.parseTitleAndContent(this.notesMainActivity, this.noteTmp)[0].toString();
            ArrayList<? extends Parcelable> arrayList = new ArrayList<>();
            for (Attachment attachment2 : this.noteTmp.getAttachmentsList()) {
                if ("image/jpeg".equals(attachment2.getMime_type()) || "image/png".equals(attachment2.getMime_type()) || "video/mp4".equals(attachment2.getMime_type())) {
                    arrayList.add(attachment2);
                    if (attachment2.equals(attachment)) {
                        size = arrayList.size() - 1;
                    }
                }
            }
            Intent intent2 = new Intent(this.notesMainActivity, (Class<?>) GalleryActivity.class);
            intent2.putExtra("gallery_title", string);
            intent2.putParcelableArrayListExtra("gallery_images", arrayList);
            intent2.putExtra("gallery_clicked_image", size);
            startActivity(intent2);
            return;
        }
        if ("audio/amr".equals(attachment.getMime_type())) {
            playback(view, attachment.getUri());
        }
    }

    /* JADX INFO: renamed from: lambda$initViewAttachments$6$it-orsozoxi-android-orsonotes-DetailFragment, reason: not valid java name */
    /* synthetic */ boolean m7647x7d1be2a4(AdapterView adapterView, View view, final int i, long j) {
        if (this.mPlayer != null) {
            return false;
        }
        List listAsList = Arrays.asList(getResources().getStringArray(R.array.attachments_actions));
        if (!"image/png".equals(this.mAttachmentAdapter.getItem(i).getMime_type())) {
            listAsList = listAsList.subList(0, listAsList.size() - 1);
        }
        Attachment item = this.mAttachmentAdapter.getItem(i);
        new MaterialDialog.Builder(this.notesMainActivity).title(item.getName() + " (" + AttachmentsHelper.getSize(item) + ")").items((CharSequence[]) listAsList.toArray(new String[listAsList.size()])).itemsCallback(new MaterialDialog.ListCallback() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda8
            @Override // com.afollestad.materialdialogs.MaterialDialog.ListCallback
            public final void onSelection(MaterialDialog materialDialog, View view2, int i2, CharSequence charSequence) {
                this.f$0.m7646xc3a45505(i, materialDialog, view2, i2, charSequence);
            }
        }).build().show();
        return true;
    }

    /* JADX INFO: renamed from: lambda$initViewAttachments$5$it-orsozoxi-android-orsonotes-DetailFragment, reason: not valid java name */
    /* synthetic */ void m7646xc3a45505(int i, MaterialDialog materialDialog, View view, int i2, CharSequence charSequence) {
        performAttachmentAction(i, i2);
    }

    private void performAttachmentAction(int i, int i2) {
        String str = getResources().getStringArray(R.array.attachments_actions_values)[i2];
        str.getClass();
        str.hashCode();
        switch (str) {
            case "delete":
                removeAttachment(i);
                this.mAttachmentAdapter.notifyDataSetChanged();
                this.mGridView.autoresize();
                break;
            case "edit":
                takeSketch(this.mAttachmentAdapter.getItem(i));
                break;
            case "share":
                Intent intent = new Intent("android.intent.action.SEND");
                Attachment item = this.mAttachmentAdapter.getItem(i);
                Uri shareableAttachmentUri = this.notesMainActivity.getShareableAttachmentUri(item);
                if (shareableAttachmentUri == null) {
                    Toast.makeText(getActivity(), R.string.error_saving_attachments, 0).show();
                    break;
                } else {
                    intent.setType(StorageHelper.getMimeType(OrsoNotes.getAppContext(), item.getUri()));
                    intent.putExtra("android.intent.extra.STREAM", shareableAttachmentUri);
                    if (IntentChecker.isAvailable(OrsoNotes.getAppContext(), intent, null)) {
                        startActivity(intent);
                    } else {
                        this.notesMainActivity.showMessage(R.string.feature_not_available_on_this_device, ONStyle.WARN);
                    }
                    break;
                }
                break;
            case "delete all":
                new MaterialDialog.Builder(this.notesMainActivity).title(R.string.delete_all_attachments).positiveText(R.string.confirm).onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda12
                    @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
                    public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                        this.f$0.m7651xf9bebdc4(materialDialog, dialogAction);
                    }
                }).build().show();
                break;
            default:
                LogDelegate.w("No action available");
                break;
        }
    }

    /* JADX INFO: renamed from: lambda$performAttachmentAction$7$it-orsozoxi-android-orsonotes-DetailFragment, reason: not valid java name */
    /* synthetic */ void m7651xf9bebdc4(MaterialDialog materialDialog, DialogAction dialogAction) {
        removeAllAttachments();
    }

    private void initViewTitle() {
        this.title.setText(this.noteTmp.getTitle());
        this.title.gatherLinksForText();
        this.title.setOnTextLinkClickListener(this.textLinkClickListener);
        this.title.setOnDragListener(new View.OnDragListener() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda6
            @Override // android.view.View.OnDragListener
            public final boolean onDrag(View view, DragEvent dragEvent) {
                return DetailFragment.lambda$initViewTitle$8(view, dragEvent);
            }
        });
        this.title.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda7
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return this.f$0.m7649x27f05d59(textView, i, keyEvent);
            }
        });
        requestFocus(this.title);
    }

    /* JADX INFO: renamed from: lambda$initViewTitle$9$it-orsozoxi-android-orsonotes-DetailFragment, reason: not valid java name */
    /* synthetic */ boolean m7649x27f05d59(TextView textView, int i, KeyEvent keyEvent) {
        this.content.requestFocus();
        EditText editText = this.content;
        editText.setSelection(editText.getText().length());
        return false;
    }

    private void initViewContent() {
        this.content.setText(this.noteTmp.getContent());
        this.content.gatherLinksForText();
        this.content.setOnTextLinkClickListener(this.textLinkClickListener);
        this.content.addTextChangedListener(this);
        this.toggleChecklistView = this.content;
        if (this.noteTmp.isChecklist().booleanValue()) {
            this.noteTmp.setChecklist(Boolean.FALSE);
            AlphaManager.setAlpha(this.toggleChecklistView, 0.0f);
            toggleChecklist2();
        }
    }

    private void requestFocus(EditText editText) {
        if (this.note.get_id() == null && !this.noteTmp.isChanged(this.note) && this.showKeyboard) {
            KeyboardUtils.showKeyboard(editText);
        }
    }

    private void setTagMarkerColor(Category category) {
        String string = this.prefs.getString("settings_colors_app", "strip");
        if ("disabled".equals(string)) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        if ("complete".equals(string)) {
            arrayList.add(this.titleWrapperView);
            arrayList.add(this.scrollView);
        } else {
            arrayList.add(this.tagMarkerView);
        }
        int i = 0;
        if (category != null && category.getColor() != null) {
            int size = arrayList.size();
            while (i < size) {
                Object obj = arrayList.get(i);
                i++;
                ((View) obj).setBackgroundColor(Integer.parseInt(category.getColor()));
            }
            return;
        }
        int size2 = arrayList.size();
        while (i < size2) {
            Object obj2 = arrayList.get(i);
            i++;
            ((View) obj2).setBackgroundColor(Color.parseColor("#00000000"));
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        menuInflater.inflate(R.menu.menu_detail, menu);
        super.onCreateOptionsMenu(menu, menuInflater);
    }

    @Override // androidx.fragment.app.Fragment
    public void onPrepareOptionsMenu(Menu menu) {
        MenuItem menuItemFindItem = menu.findItem(R.id.menu_search);
        if (menuItemFindItem != null) {
            menuItemFindItem.collapseActionView();
        }
        boolean z = false;
        boolean z2 = this.noteTmp.get_id() == null;
        menu.findItem(R.id.menu_checklist_on).setVisible(!this.noteTmp.isChecklist().booleanValue());
        menu.findItem(R.id.menu_checklist_off).setVisible(this.noteTmp.isChecklist().booleanValue());
        if (this.noteTmp.isTrashed().booleanValue()) {
            menu.findItem(R.id.menu_untrash).setVisible(true);
            menu.findItem(R.id.menu_delete).setVisible(true);
            return;
        }
        menu.findItem(R.id.menu_archive).setVisible((z2 || this.noteTmp.isArchived().booleanValue()) ? false : true);
        MenuItem menuItemFindItem2 = menu.findItem(R.id.menu_unarchive);
        if (!z2 && this.noteTmp.isArchived().booleanValue()) {
            z = true;
        }
        menuItemFindItem2.setVisible(z);
        menu.findItem(R.id.menu_trash).setVisible(!z2);
    }

    private boolean goHome() {
        Style style;
        stopPlaying();
        if (!this.afterSavedReturnsToList) {
            if (!TextUtils.isEmpty(this.exitMessage)) {
                this.notesMainActivity.showToast(this.exitMessage, 0);
            }
            this.notesMainActivity.finish();
        } else {
            if (!TextUtils.isEmpty(this.exitMessage) && (style = this.exitCroutonStyle) != null) {
                this.notesMainActivity.showMessage(this.exitMessage, style);
            }
            NotesMainActivity notesMainActivity = this.notesMainActivity;
            if (notesMainActivity != null && notesMainActivity.getSupportFragmentManager() != null) {
                this.notesMainActivity.getSupportFragmentManager().popBackStack();
                if (this.notesMainActivity.getSupportFragmentManager().getBackStackEntryCount() == 1) {
                    this.notesMainActivity.getSupportActionBar().setDisplayShowTitleEnabled(true);
                    if (this.notesMainActivity.getDrawerToggle() != null) {
                        this.notesMainActivity.getDrawerToggle().setDrawerIndicatorEnabled(true);
                    }
                    EventBus.getDefault().post(new SwitchFragmentEvent(SwitchFragmentEvent.Direction.PARENT));
                }
            }
        }
        return true;
    }

    @Override // androidx.fragment.app.Fragment
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        if (isOptionsItemFastClick()) {
            return true;
        }
        int itemId = menuItem.getItemId();
        if (itemId == R.id.menu_attachment) {
            showAttachmentsPopup();
        } else if (itemId == R.id.menu_tag) {
            addTags();
        } else if (itemId == R.id.menu_category) {
            categorizeNote();
        } else if (itemId == R.id.menu_share) {
            shareNote();
        } else if (itemId == R.id.menu_checklist_on || itemId == R.id.menu_checklist_off) {
            toggleChecklist();
        } else if (itemId == R.id.menu_add_shortcut) {
            addShortcut();
        } else if (itemId == R.id.menu_archive) {
            archiveNote(true);
        } else if (itemId == R.id.menu_unarchive) {
            archiveNote(false);
        } else if (itemId == R.id.menu_trash) {
            trashNote(true);
        } else if (itemId == R.id.menu_untrash) {
            trashNote(false);
        } else if (itemId == R.id.menu_discard_changes) {
            discard();
        } else if (itemId == R.id.menu_delete) {
            deleteNote();
        } else if (itemId == R.id.menu_note_info) {
            showNoteInfo();
        } else {
            LogDelegate.w("Invalid menu option selected");
        }
        return super.onOptionsItemSelected(menuItem);
    }

    private void showNoteInfo() {
        this.noteTmp.setTitle(getNoteTitle());
        this.noteTmp.setContent(getNoteContent());
        Intent intent = new Intent(getContext(), (Class<?>) NoteInfosActivity.class);
        intent.putExtra("note", (Parcelable) this.noteTmp);
        startActivity(intent);
    }

    private void navigateUp() {
        this.afterSavedReturnsToList = true;
        saveAndExit(this);
    }

    private void toggleChecklist() {
        if (!this.noteTmp.isChecklist().booleanValue()) {
            toggleChecklist2();
            return;
        }
        if (this.mChecklistManager.getCheckedCount() == 0) {
            toggleChecklist2(true, false);
            return;
        }
        View viewInflate = ((LayoutInflater) this.notesMainActivity.getSystemService("layout_inflater")).inflate(R.layout.dialog_remove_checklist_layout, (ViewGroup) getView().findViewById(R.id.layout_root));
        final CheckBox checkBox = (CheckBox) viewInflate.findViewById(R.id.checklist_keep_checked);
        final CheckBox checkBox2 = (CheckBox) viewInflate.findViewById(R.id.checklist_keep_checkmarks);
        checkBox.setChecked(this.prefs.getBoolean("keep_checked", true));
        checkBox2.setChecked(this.prefs.getBoolean("show_checkmarks", true));
        new MaterialDialog.Builder(this.notesMainActivity).customView(viewInflate, false).positiveText(R.string.ok).onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.DetailFragment.2
            @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
            public void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                DetailFragment.this.prefs.edit().putBoolean("keep_checked", checkBox.isChecked()).putBoolean("show_checkmarks", checkBox2.isChecked()).apply();
                DetailFragment.this.toggleChecklist2();
            }
        }).build().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toggleChecklist2() {
        toggleChecklist2(this.prefs.getBoolean("keep_checked", true), this.prefs.getBoolean("show_checkmarks", true));
    }

    private void toggleChecklist2(boolean z, boolean z2) {
        View viewConvert;
        ChecklistManager checklistManager = this.mChecklistManager;
        if (checklistManager == null) {
            checklistManager = new ChecklistManager(this.notesMainActivity);
        }
        this.mChecklistManager = checklistManager;
        this.mChecklistManager.showCheckMarks(z2).newEntryHint(getString(R.string.checklist_item_hint)).keepChecked(z).undoBarContainerView(this.scrollView).moveCheckedOnBottom(Integer.valueOf(this.prefs.getString("settings_checked_items_behavior", String.valueOf(0))).intValue());
        this.mChecklistManager.setOnTextLinkClickListener(this.textLinkClickListener);
        this.mChecklistManager.addTextChangedListener(this.mFragment);
        this.mChecklistManager.setCheckListChangedListener(this.mFragment);
        try {
            viewConvert = this.mChecklistManager.convert(this.toggleChecklistView);
        } catch (ViewNotSupportedException e) {
            LogDelegate.e("Error switching checklist view", e);
            viewConvert = null;
        }
        if (viewConvert != null) {
            this.mChecklistManager.replaceViews(this.toggleChecklistView, viewConvert);
            this.toggleChecklistView = viewConvert;
            ViewCompat.animate(viewConvert).alpha(1.0f).scaleXBy(0.0f).scaleX(1.0f).scaleYBy(0.0f).scaleY(1.0f);
            Note note = this.noteTmp;
            note.setChecklist(Boolean.valueOf(!note.isChecklist().booleanValue()));
        }
    }

    private void categorizeNote() {
        final String strValueOf = this.noteTmp.getCategory() != null ? String.valueOf(this.noteTmp.getCategory().getId()) : null;
        final List list = (List) Observable.from(DbHelper.getInstance().getCategories()).map(new Func1() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda16
            @Override // rx.functions.Func1
            public final Object call(Object obj) {
                return DetailFragment.lambda$categorizeNote$10(strValueOf, (Category) obj);
            }
        }).toList().toBlocking().single();
        final MaterialDialog materialDialogBuild = new MaterialDialog.Builder(this.notesMainActivity).title(R.string.categorize_as).adapter(new CategoryRecyclerViewAdapter(this.notesMainActivity, list), null).positiveText(R.string.add_category).positiveColorRes(R.color.colorPrimary).negativeText(R.string.remove_category).negativeColorRes(R.color.colorAccent).onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda17
            @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
            public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                this.f$0.m7639x2d06cdd8(materialDialog, dialogAction);
            }
        }).onNegative(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda18
            @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
            public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                this.f$0.m7640xe67e5b77(materialDialog, dialogAction);
            }
        }).build();
        RecyclerViewItemClickSupport.addTo(materialDialogBuild.getRecyclerView()).setOnItemClickListener(new RecyclerViewItemClickSupport.OnItemClickListener() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda1
            @Override // it.orsozoxi.android.orsonotes.models.listeners.RecyclerViewItemClickSupport.OnItemClickListener
            public final void onItemClicked(RecyclerView recyclerView, int i, View view) {
                this.f$0.m7641x9ff5e916(list, materialDialogBuild, recyclerView, i, view);
            }
        });
        materialDialogBuild.show();
    }

    static /* synthetic */ Category lambda$categorizeNote$10(String str, Category category) {
        if (String.valueOf(category.getId()).equals(str)) {
            category.setCount(category.getCount() + 1);
        }
        return category;
    }

    /* JADX INFO: renamed from: lambda$categorizeNote$11$it-orsozoxi-android-orsonotes-DetailFragment, reason: not valid java name */
    /* synthetic */ void m7639x2d06cdd8(MaterialDialog materialDialog, DialogAction dialogAction) {
        Intent intent = new Intent(this.notesMainActivity, (Class<?>) CategoryActivity.class);
        intent.putExtra("noHome", true);
        startActivityForResult(intent, 5);
    }

    /* JADX INFO: renamed from: lambda$categorizeNote$12$it-orsozoxi-android-orsonotes-DetailFragment, reason: not valid java name */
    /* synthetic */ void m7640xe67e5b77(MaterialDialog materialDialog, DialogAction dialogAction) {
        this.noteTmp.setCategory((Category) null);
        setTagMarkerColor(null);
    }

    /* JADX INFO: renamed from: lambda$categorizeNote$13$it-orsozoxi-android-orsonotes-DetailFragment, reason: not valid java name */
    /* synthetic */ void m7641x9ff5e916(List list, MaterialDialog materialDialog, RecyclerView recyclerView, int i, View view) {
        this.noteTmp.setCategory((Category) list.get(i));
        setTagMarkerColor((Category) list.get(i));
        materialDialog.dismiss();
    }

    private void showAttachmentsPopup() {
        AnonymousClass1 anonymousClass1 = null;
        View viewInflate = this.notesMainActivity.getLayoutInflater().inflate(R.layout.attachment_dialog, (ViewGroup) null);
        MaterialDialog materialDialogBuild = new MaterialDialog.Builder(this.notesMainActivity).autoDismiss(false).customView(viewInflate, false).build();
        this.attachmentDialog = materialDialogBuild;
        materialDialogBuild.show();
        ((TextView) viewInflate.findViewById(R.id.camera)).setOnClickListener(new AttachmentOnClickListener(this, anonymousClass1));
        TextView textView = (TextView) viewInflate.findViewById(R.id.recording);
        toggleAudioRecordingStop(textView);
        textView.setOnClickListener(new AttachmentOnClickListener(this, anonymousClass1));
        ((TextView) viewInflate.findViewById(R.id.video)).setOnClickListener(new AttachmentOnClickListener(this, anonymousClass1));
        ((TextView) viewInflate.findViewById(R.id.files)).setOnClickListener(new AttachmentOnClickListener(this, anonymousClass1));
        ((TextView) viewInflate.findViewById(R.id.sketch)).setOnClickListener(new AttachmentOnClickListener(this, anonymousClass1));
        ((TextView) viewInflate.findViewById(R.id.timestamp)).setOnClickListener(new AttachmentOnClickListener(this, anonymousClass1));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void takeSketch(Attachment attachment) {
        File fileCreateNewAttachmentFile = StorageHelper.createNewAttachmentFile(this.notesMainActivity, ".png");
        if (fileCreateNewAttachmentFile == null) {
            this.notesMainActivity.showMessage(R.string.error, ONStyle.ALERT);
            return;
        }
        this.attachmentUri = Uri.fromFile(fileCreateNewAttachmentFile);
        this.notesMainActivity.setRequestedOrientation(1);
        FragmentTransaction fragmentTransactionBeginTransaction = this.notesMainActivity.getSupportFragmentManager().beginTransaction();
        this.notesMainActivity.animateTransition(fragmentTransactionBeginTransaction, 1);
        SketchFragment sketchFragment = new SketchFragment();
        Bundle bundle = new Bundle();
        bundle.putParcelable("output", this.attachmentUri);
        if (attachment != null) {
            bundle.putParcelable("base", attachment.getUri());
        }
        sketchFragment.setArguments(bundle);
        fragmentTransactionBeginTransaction.replace(R.id.fragment_container, sketchFragment, "fragment_sketch").addToBackStack("fragment_detail").commit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void addTimestamp() {
        Editable text = this.content.getText();
        int selectionStart = this.content.getSelectionStart();
        String str = DateFormat.getDateTimeInstance(3, 3).format(Long.valueOf(new Date().getTime())) + " ";
        if (this.noteTmp.isChecklist().booleanValue()) {
            if (this.mChecklistManager.getFocusedItemView() != null) {
                text = this.mChecklistManager.getFocusedItemView().getEditText().getEditableText();
                selectionStart = this.mChecklistManager.getFocusedItemView().getEditText().getSelectionStart();
            } else {
                ((CheckListView) this.toggleChecklistView).addItem(str, false, Integer.valueOf(this.mChecklistManager.getCount()));
            }
        }
        String str2 = (selectionStart == 0 ? "" : " ") + str;
        text.insert(selectionStart, str2);
        Selection.setSelection(text, selectionStart + str2.length());
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        if (i2 == -1) {
            if (i == 3) {
                this.noteTmp.setPasswordChecked(true);
                lockUnlock();
                return;
            }
            if (i == 4) {
                addAttachment(new Attachment(this.attachmentUri, "image/png"));
                this.mAttachmentAdapter.notifyDataSetChanged();
                this.mGridView.autoresize();
                return;
            }
            if (i == 5) {
                this.notesMainActivity.showMessage(R.string.category_saved, ONStyle.CONFIRM);
                Category category = (Category) intent.getParcelableExtra("category");
                this.noteTmp.setCategory(category);
                setTagMarkerColor(category);
                return;
            }
            if (i == 6) {
                this.notesMainActivity.showMessage(R.string.note_updated, ONStyle.CONFIRM);
            } else {
                if (i == 7) {
                    onActivityResultManageReceivedFiles(intent);
                    return;
                }
                LogDelegate.e("Wrong element choosen: " + i);
            }
        }
    }

    private void onActivityResultManageReceivedFiles(Intent intent) {
        ArrayList arrayList = new ArrayList();
        if (intent.getClipData() != null) {
            for (int i = 0; i < intent.getClipData().getItemCount(); i++) {
                arrayList.add(intent.getClipData().getItemAt(i).getUri());
            }
        } else {
            arrayList.add(intent.getData());
        }
        int size = arrayList.size();
        int i2 = 0;
        while (i2 < size) {
            Object obj = arrayList.get(i2);
            i2++;
            Uri uri = (Uri) obj;
            new AttachmentTask(this, uri, FileHelper.getNameFromUri(this.notesMainActivity, uri), this).executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, new Void[0]);
        }
    }

    private void discard() {
        new MaterialDialog.Builder(this.notesMainActivity).content(R.string.undo_changes_note_confirmation).positiveText(R.string.ok).onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda5
            @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
            public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                this.f$0.m7644lambda$discard$14$itorsozoxiandroidorsonotesDetailFragment(materialDialog, dialogAction);
            }
        }).build().show();
    }

    /* JADX INFO: renamed from: lambda$discard$14$it-orsozoxi-android-orsonotes-DetailFragment, reason: not valid java name */
    /* synthetic */ void m7644lambda$discard$14$itorsozoxiandroidorsonotesDetailFragment(MaterialDialog materialDialog, DialogAction dialogAction) {
        if (!this.noteTmp.getAttachmentsList().equals(this.note.getAttachmentsList())) {
            for (Attachment attachment : this.noteTmp.getAttachmentsList()) {
                if (!this.note.getAttachmentsList().contains(attachment)) {
                    StorageHelper.delete(this.notesMainActivity, attachment.getUri().getPath());
                }
            }
        }
        this.goBack = true;
        if (this.noteTmp.equals(this.noteOriginal)) {
            goHome();
        }
        if (this.noteOriginal.get_id() != null) {
            new SaveNoteTask(this.mFragment, false).executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, this.noteOriginal);
            BaseActivity.notifyAppWidgets(this.notesMainActivity);
        } else {
            goHome();
        }
    }

    private void archiveNote(boolean z) {
        if (this.noteTmp.get_id() == null) {
            goHome();
            return;
        }
        this.noteTmp.setArchived(Boolean.valueOf(z));
        this.goBack = true;
        this.exitMessage = getString(z ? R.string.note_archived : R.string.note_unarchived);
        this.exitCroutonStyle = z ? ONStyle.WARN : ONStyle.INFO;
        saveNote(this);
    }

    private void trashNote(boolean z) {
        if (this.noteTmp.get_id() == null) {
            goHome();
            return;
        }
        this.noteTmp.setTrashed(Boolean.valueOf(z));
        this.goBack = true;
        this.exitMessage = getString(z ? R.string.note_trashed : R.string.note_untrashed);
        this.exitCroutonStyle = z ? ONStyle.WARN : ONStyle.INFO;
        if (z) {
            ShortcutHelper.removeshortCut(OrsoNotes.getAppContext(), this.noteTmp);
            ReminderHelper.removeReminder(OrsoNotes.getAppContext(), this.noteTmp);
        } else {
            ReminderHelper.addReminder(OrsoNotes.getAppContext(), this.note);
        }
        saveNote(this);
    }

    private void deleteNote() {
        new MaterialDialog.Builder(this.notesMainActivity).content(R.string.delete_note_confirmation).positiveText(R.string.ok).onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda11
            @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
            public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                this.f$0.m7643x2c0a02e6(materialDialog, dialogAction);
            }
        }).build().show();
    }

    /* JADX INFO: renamed from: lambda$deleteNote$15$it-orsozoxi-android-orsonotes-DetailFragment, reason: not valid java name */
    /* synthetic */ void m7643x2c0a02e6(MaterialDialog materialDialog, DialogAction dialogAction) {
        this.notesMainActivity.deleteNote(this.noteTmp);
        LogDelegate.d("Deleted note with ID '" + this.noteTmp.get_id() + "'");
        this.notesMainActivity.showMessage(R.string.note_deleted, ONStyle.ALERT);
        goHome();
    }

    public void saveAndExit(OnNoteSaved onNoteSaved) {
        if (isAdded()) {
            this.exitMessage = getString(R.string.note_updated);
            this.exitCroutonStyle = ONStyle.CONFIRM;
            this.goBack = true;
            saveNote(onNoteSaved);
        }
    }

    void saveNote(OnNoteSaved onNoteSaved) {
        this.noteTmp.setTitle(getNoteTitle());
        this.noteTmp.setContent(getNoteContent());
        if (this.goBack && TextUtils.isEmpty(this.noteTmp.getTitle()) && TextUtils.isEmpty(this.noteTmp.getContent()) && this.noteTmp.getAttachmentsList().size() == 0) {
            LogDelegate.d("Empty note not saved");
            this.exitMessage = getString(R.string.empty_note_not_saved);
            this.exitCroutonStyle = ONStyle.INFO;
            goHome();
            return;
        }
        if (saveNotNeeded()) {
            this.exitMessage = "";
            if (this.goBack) {
                goHome();
                return;
            }
            return;
        }
        this.noteTmp.setAttachmentsListOld(this.note.getAttachmentsList());
        new SaveNoteTask(onNoteSaved, lastModificationUpdatedNeeded()).executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, this.noteTmp);
    }

    private boolean saveNotNeeded() {
        if (this.noteTmp.get_id() == null && this.prefs.getBoolean("settings_auto_location", false)) {
            this.note.setLatitude(this.noteTmp.getLatitude());
            this.note.setLongitude(this.noteTmp.getLongitude());
        }
        if (this.noteTmp.isChanged(this.note)) {
            return this.noteTmp.isLocked().booleanValue() && !this.noteTmp.isPasswordChecked();
        }
        return true;
    }

    private boolean lastModificationUpdatedNeeded() {
        this.note.setCategory(this.noteTmp.getCategory());
        this.note.setArchived(this.noteTmp.isArchived());
        this.note.setTrashed(this.noteTmp.isTrashed());
        this.note.setLocked(this.noteTmp.isLocked());
        return this.noteTmp.isChanged(this.note);
    }

    @Override // it.orsozoxi.android.orsonotes.models.listeners.OnNoteSaved
    public void onNoteSaved(Note note) {
        BaseActivity.notifyAppWidgets(OrsoNotes.getAppContext());
        if (!this.activityPausing) {
            EventBus.getDefault().post(new NotesUpdatedEvent(Collections.singletonList(note)));
            deleteMergedNotes(this.mergedNotesIds);
            if (this.noteTmp.getAlarm() != null && !this.noteTmp.getAlarm().equals(this.note.getAlarm())) {
                ReminderHelper.showReminderMessage(String.valueOf(this.noteTmp.getAlarm()));
            }
        }
        this.note = new Note(note);
        if (this.goBack) {
            goHome();
        }
    }

    private void deleteMergedNotes(List<String> list) {
        ArrayList arrayList = new ArrayList();
        if (list != null) {
            for (String str : list) {
                Note note = new Note();
                note.set_id(Long.valueOf(str));
                arrayList.add(note);
            }
            new NoteProcessorDelete(arrayList).process();
        }
    }

    private String getNoteTitle() {
        EditText editText = this.title;
        if (editText != null && !TextUtils.isEmpty(editText.getText())) {
            return this.title.getText().toString();
        }
        return "";
    }

    private String getNoteContent() {
        if (!this.noteTmp.isChecklist().booleanValue()) {
            View viewFindViewById = this.root.findViewById(R.id.detail_content);
            if (viewFindViewById instanceof EditText) {
                return ((EditText) viewFindViewById).getText().toString();
            }
            return viewFindViewById instanceof android.widget.EditText ? ((android.widget.EditText) viewFindViewById).getText().toString() : "";
        }
        ChecklistManager checklistManager = this.mChecklistManager;
        if (checklistManager == null) {
            return "";
        }
        checklistManager.keepChecked(true).showCheckMarks(true);
        return this.mChecklistManager.getText();
    }

    private void shareNote() {
        Note note = new Note(this.noteTmp);
        note.setTitle(getNoteTitle());
        note.setContent(getNoteContent());
        this.notesMainActivity.shareNote(note);
    }

    /* JADX INFO: renamed from: it.orsozoxi.android.orsonotes.DetailFragment$4, reason: invalid class name */
    static /* synthetic */ class AnonymousClass4 {
        static final /* synthetic */ int[] $SwitchMap$it$orsozoxi$android$orsonotes$models$PasswordValidator$Result;

        static {
            int[] iArr = new int[PasswordValidator.Result.values().length];
            $SwitchMap$it$orsozoxi$android$orsonotes$models$PasswordValidator$Result = iArr;
            try {
                iArr[PasswordValidator.Result.SUCCEED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$it$orsozoxi$android$orsonotes$models$PasswordValidator$Result[PasswordValidator.Result.FAIL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$it$orsozoxi$android$orsonotes$models$PasswordValidator$Result[PasswordValidator.Result.RESTORE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    private void lockUnlock() {
        if (this.prefs.getString(HintConstants.AUTOFILL_HINT_PASSWORD, null) == null) {
            this.notesMainActivity.showMessage(R.string.password_not_set, ONStyle.WARN);
            return;
        }
        this.notesMainActivity.showMessage(R.string.save_note_to_lock_it, ONStyle.INFO);
        this.notesMainActivity.supportInvalidateOptionsMenu();
        Note note = this.noteTmp;
        note.setLocked(Boolean.valueOf(!note.isLocked().booleanValue()));
        this.noteTmp.setPasswordChecked(true);
    }

    private void playback(View view, Uri uri) {
        MediaPlayer mediaPlayer = this.mPlayer;
        if (mediaPlayer != null && mediaPlayer.isPlaying()) {
            if (this.isPlayingView != view) {
                stopPlaying();
                this.isPlayingView = view;
                startPlaying(uri);
                replacePlayingAudioBitmap(view);
                return;
            }
            stopPlaying();
            return;
        }
        this.isPlayingView = view;
        startPlaying(uri);
        replacePlayingAudioBitmap(view);
    }

    private void replacePlayingAudioBitmap(View view) {
        Drawable drawable = ((ImageView) view.findViewById(R.id.gridview_item_picture)).getDrawable();
        if (BitmapDrawable.class.isAssignableFrom(drawable.getClass())) {
            this.recordingBitmap = ((BitmapDrawable) drawable).getBitmap();
        } else {
            this.recordingBitmap = ((BitmapDrawable) drawable.getCurrent()).getBitmap();
        }
        ((ImageView) view.findViewById(R.id.gridview_item_picture)).setImageBitmap(ThumbnailUtils.extractThumbnail(BitmapFactory.decodeResource(this.notesMainActivity.getResources(), R.drawable.stop), 300, 300));
    }

    private void startPlaying(Uri uri) {
        if (this.mPlayer == null) {
            this.mPlayer = new MediaPlayer();
        }
        try {
            this.mPlayer.setDataSource(this.notesMainActivity, uri);
            this.mPlayer.prepare();
            this.mPlayer.start();
            this.mPlayer.setOnCompletionListener(new MediaPlayer.OnCompletionListener() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda10
                @Override // android.media.MediaPlayer.OnCompletionListener
                public final void onCompletion(MediaPlayer mediaPlayer) {
                    this.f$0.m7652x95150e13(mediaPlayer);
                }
            });
        } catch (IOException e) {
            LogDelegate.e("prepare() failed", e);
            this.notesMainActivity.showMessage(R.string.error, ONStyle.ALERT);
        }
    }

    /* JADX INFO: renamed from: lambda$startPlaying$17$it-orsozoxi-android-orsonotes-DetailFragment, reason: not valid java name */
    /* synthetic */ void m7652x95150e13(MediaPlayer mediaPlayer) {
        this.mPlayer = null;
        View view = this.isPlayingView;
        if (view != null) {
            ((ImageView) view.findViewById(R.id.gridview_item_picture)).setImageBitmap(this.recordingBitmap);
            this.recordingBitmap = null;
            this.isPlayingView = null;
        }
    }

    private void stopPlaying() {
        if (this.mPlayer != null) {
            View view = this.isPlayingView;
            if (view != null) {
                ((ImageView) view.findViewById(R.id.gridview_item_picture)).setImageBitmap(this.recordingBitmap);
            }
            this.isPlayingView = null;
            this.recordingBitmap = null;
            this.mPlayer.release();
            this.mPlayer = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startRecording(final View view) {
        PermissionsHelper.requestPermission(this, "android.permission.RECORD_AUDIO", R.string.permission_audio_recording, this.snackBarPlaceholder, new OnPermissionRequestedListener() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda15
            @Override // it.orsozoxi.android.orsonotes.models.listeners.OnPermissionRequestedListener
            public final void onPermissionGranted() {
                this.f$0.m7653x5caa44b5(view);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$startRecording$18$it-orsozoxi-android-orsonotes-DetailFragment, reason: not valid java name */
    /* synthetic */ void m7653x5caa44b5(View view) {
        this.isRecording = true;
        toggleAudioRecordingStop(view);
        File fileCreateNewAttachmentFile = StorageHelper.createNewAttachmentFile(this.notesMainActivity, ".amr");
        if (fileCreateNewAttachmentFile == null) {
            this.notesMainActivity.showMessage(R.string.error, ONStyle.ALERT);
            return;
        }
        if (this.mRecorder == null) {
            MediaRecorder mediaRecorder = new MediaRecorder();
            this.mRecorder = mediaRecorder;
            mediaRecorder.setAudioSource(1);
            this.mRecorder.setOutputFormat(2);
            this.mRecorder.setAudioEncoder(3);
            this.mRecorder.setAudioEncodingBitRate(96000);
            this.mRecorder.setAudioSamplingRate(44100);
        }
        String absolutePath = fileCreateNewAttachmentFile.getAbsolutePath();
        this.recordName = absolutePath;
        this.mRecorder.setOutputFile(absolutePath);
        try {
            this.audioRecordingTimeStart = Calendar.getInstance().getTimeInMillis();
            this.mRecorder.prepare();
            this.mRecorder.start();
        } catch (IOException | IllegalStateException e) {
            LogDelegate.e("prepare() failed", e);
            this.notesMainActivity.showMessage(R.string.error, ONStyle.ALERT);
        }
    }

    private void toggleAudioRecordingStop(View view) {
        if (this.isRecording) {
            TextView textView = (TextView) view;
            textView.setText(getString(R.string.stop));
            textView.setTextColor(Color.parseColor("#ff0000"));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopRecording() {
        this.isRecording = false;
        MediaRecorder mediaRecorder = this.mRecorder;
        if (mediaRecorder != null) {
            mediaRecorder.stop();
            this.audioRecordingTime = Calendar.getInstance().getTimeInMillis() - this.audioRecordingTimeStart;
            this.mRecorder.release();
            this.mRecorder = null;
        }
    }

    private void addShortcut() {
        ShortcutHelper.addShortcut(OrsoNotes.getAppContext(), this.noteTmp);
        this.notesMainActivity.showMessage(R.string.shortcut_added, ONStyle.INFO);
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        int x = (int) motionEvent.getX();
        int y = (int) motionEvent.getY();
        int action = motionEvent.getAction();
        if (action == 0) {
            LogDelegate.v("MotionEvent.ACTION_DOWN");
            int i = Display.getUsableSize(this.notesMainActivity).x;
            if (x < 30 || x > i - 30) {
                this.swiping = true;
                this.startSwipeX = x;
            }
        } else if (action == 1) {
            LogDelegate.v("MotionEvent.ACTION_UP");
            if (this.swiping) {
                this.swiping = false;
            }
        } else if (action == 2) {
            if (this.swiping) {
                LogDelegate.v("MotionEvent.ACTION_MOVE at position " + x + ", " + y);
                if (Math.abs(x - this.startSwipeX) > 100) {
                    this.swiping = false;
                    FragmentTransaction fragmentTransactionBeginTransaction = this.notesMainActivity.getSupportFragmentManager().beginTransaction();
                    this.notesMainActivity.animateTransition(fragmentTransactionBeginTransaction, 0);
                    DetailFragment detailFragment = new DetailFragment();
                    Bundle bundle = new Bundle();
                    bundle.putParcelable("note", new Note());
                    detailFragment.setArguments(bundle);
                    fragmentTransactionBeginTransaction.replace(R.id.fragment_container, detailFragment, "fragment_detail").addToBackStack("fragment_detail").commit();
                }
            }
        } else {
            LogDelegate.e("Wrong element choosen: " + motionEvent.getAction());
        }
        return true;
    }

    @Override // it.orsozoxi.android.orsonotes.models.listeners.OnAttachingFileListener
    public void onAttachingFileErrorOccurred(Attachment attachment) {
        this.notesMainActivity.showMessage(R.string.error_saving_attachments, ONStyle.ALERT);
        if (this.noteTmp.getAttachmentsList().contains(attachment)) {
            removeAttachment(attachment);
            this.mAttachmentAdapter.notifyDataSetChanged();
            this.mGridView.autoresize();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void addAttachment(Attachment attachment) {
        this.noteTmp.addAttachment(attachment);
    }

    private void removeAttachment(Attachment attachment) {
        this.noteTmp.removeAttachment(attachment);
    }

    private void removeAttachment(int i) {
        Note note = this.noteTmp;
        note.removeAttachment(note.getAttachmentsList().get(i));
    }

    private void removeAllAttachments() {
        this.noteTmp.setAttachmentsList(new ArrayList<>());
        this.mAttachmentAdapter = new AttachmentAdapter(this.notesMainActivity, new ArrayList(), this.mGridView);
        this.mGridView.invalidateViews();
        this.mGridView.setAdapter((ListAdapter) this.mAttachmentAdapter);
    }

    @Override // it.orsozoxi.android.orsonotes.models.listeners.OnAttachingFileListener
    public void onAttachingFileFinished(Attachment attachment) {
        addAttachment(attachment);
        this.mAttachmentAdapter.notifyDataSetChanged();
        this.mGridView.autoresize();
    }

    @Override // android.text.TextWatcher
    public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        scrollContent();
    }

    @Override // it.feio.android.checklistview.interfaces.CheckListChangedListener
    public void onCheckListChanged() {
        scrollContent();
    }

    private void scrollContent() {
        if (this.noteTmp.isChecklist().booleanValue()) {
            if (this.mChecklistManager.getCount() > this.contentLineCounter) {
                this.scrollView.scrollBy(0, 60);
            }
            this.contentLineCounter = this.mChecklistManager.getCount();
        } else {
            if (this.content.getLineCount() > this.contentLineCounter) {
                this.scrollView.scrollBy(0, 60);
            }
            this.contentLineCounter = this.content.getLineCount();
        }
    }

    private void addTags() {
        this.contentCursorPosition = getCursorIndex();
        final List<Tag> allTags = TagsHelper.getAllTags();
        if (allTags.isEmpty()) {
            this.notesMainActivity.showMessage(R.string.no_tags_created, ONStyle.WARN);
            return;
        }
        final Note note = new Note();
        note.setTitle(getNoteTitle());
        note.setContent(getNoteContent());
        new MaterialDialog.Builder(this.notesMainActivity).title(R.string.select_tags).positiveText(R.string.ok).items(TagsHelper.getTagsArray(allTags)).itemsCallbackMultiChoice(TagsHelper.getPreselectedTagsArray(note, allTags), new MaterialDialog.ListCallbackMultiChoice() { // from class: it.orsozoxi.android.orsonotes.DetailFragment$$ExternalSyntheticLambda2
            @Override // com.afollestad.materialdialogs.MaterialDialog.ListCallbackMultiChoice
            public final boolean onSelection(MaterialDialog materialDialog, Integer[] numArr, CharSequence[] charSequenceArr) {
                return this.f$0.m7638lambda$addTags$19$itorsozoxiandroidorsonotesDetailFragment(allTags, note, materialDialog, numArr, charSequenceArr);
            }
        }).build().show();
    }

    /* JADX INFO: renamed from: lambda$addTags$19$it-orsozoxi-android-orsonotes-DetailFragment, reason: not valid java name */
    /* synthetic */ boolean m7638lambda$addTags$19$itorsozoxiandroidorsonotesDetailFragment(List list, Note note, MaterialDialog materialDialog, Integer[] numArr, CharSequence[] charSequenceArr) {
        materialDialog.dismiss();
        tagNote(list, numArr, note);
        return false;
    }

    private void tagNote(List<Tag> list, Integer[] numArr, Note note) {
        Pair<String, List<Tag>> pairAddTagToNote = TagsHelper.addTagToNote(list, numArr, note);
        if (this.noteTmp.isChecklist().booleanValue()) {
            CheckListViewItem focusedItemView = this.mChecklistManager.getFocusedItemView();
            if (focusedItemView != null) {
                StringBuilder sb = new StringBuilder(focusedItemView.getText());
                sb.insert(this.contentCursorPosition, " " + pairAddTagToNote.first + " ");
                focusedItemView.setText(sb.toString());
                focusedItemView.getEditText().setSelection(this.contentCursorPosition + pairAddTagToNote.first.length() + 1);
            } else {
                this.title.append(" " + pairAddTagToNote.first);
            }
        } else {
            StringBuilder sb2 = new StringBuilder(getNoteContent());
            if (this.content.hasFocus()) {
                sb2.insert(this.contentCursorPosition, " " + pairAddTagToNote.first + " ");
                this.content.setText(sb2.toString());
                this.content.setSelection(this.contentCursorPosition + pairAddTagToNote.first.length() + 1);
            } else {
                if (getNoteContent().trim().length() > 0) {
                    sb2.append(System.getProperty("line.separator"));
                    sb2.append(System.getProperty("line.separator"));
                }
                sb2.append(pairAddTagToNote.first);
                this.content.setText(sb2.toString());
            }
        }
        if (pairAddTagToNote.second.isEmpty()) {
            return;
        }
        if (this.noteTmp.isChecklist().booleanValue()) {
            toggleChecklist2(true, true);
        }
        Pair<String, String> pairRemoveTag = TagsHelper.removeTag(getNoteTitle(), getNoteContent(), pairAddTagToNote.second);
        this.title.setText(pairRemoveTag.first);
        this.content.setText(pairRemoveTag.second);
        if (this.noteTmp.isChecklist().booleanValue()) {
            toggleChecklist2();
        }
    }

    private int getCursorIndex() {
        if (!this.noteTmp.isChecklist().booleanValue()) {
            return this.content.getSelectionStart();
        }
        CheckListViewItem focusedItemView = this.mChecklistManager.getFocusedItemView();
        if (focusedItemView != null) {
            return focusedItemView.getEditText().getSelectionStart();
        }
        return 0;
    }

    public Note getCurrentNote() {
        return this.note;
    }

    private boolean isNoteLocationValid() {
        return (this.noteTmp.getLatitude() == null || this.noteTmp.getLatitude().doubleValue() == 0.0d || this.noteTmp.getLongitude() == null || this.noteTmp.getLongitude().doubleValue() == 0.0d) ? false : true;
    }

    public void startGetContentAction() {
        Intent intent = new Intent("android.intent.action.GET_CONTENT");
        intent.putExtra("android.intent.extra.ALLOW_MULTIPLE", true);
        intent.addCategory("android.intent.category.OPENABLE");
        intent.setType("*/*");
        startActivityForResult(intent, 7);
    }

    public void onEventMainThread(PushbulletReplyEvent pushbulletReplyEvent) {
        getNoteContent();
        System.getProperty("line.separator");
        throw null;
    }

    private class AttachmentOnClickListener implements View.OnClickListener {
        private AttachmentOnClickListener() {
        }

        /* synthetic */ AttachmentOnClickListener(DetailFragment detailFragment, AnonymousClass1 anonymousClass1) {
            this();
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            int id = view.getId();
            if (id == R.id.recording) {
                if (!DetailFragment.this.isRecording) {
                    DetailFragment.this.startRecording(view);
                } else {
                    DetailFragment.this.stopRecording();
                    Attachment attachment = new Attachment(Uri.fromFile(new File(DetailFragment.this.recordName)), "audio/amr");
                    attachment.setLength(DetailFragment.this.audioRecordingTime);
                    DetailFragment.this.addAttachment(attachment);
                    DetailFragment.this.mAttachmentAdapter.notifyDataSetChanged();
                    DetailFragment.this.mGridView.autoresize();
                }
            } else if (id == R.id.files) {
                DetailFragment.this.startGetContentAction();
            } else if (id == R.id.sketch) {
                DetailFragment.this.takeSketch(null);
            } else if (id == R.id.timestamp) {
                DetailFragment.this.addTimestamp();
            } else {
                LogDelegate.e("Wrong element choosen: " + view.getId());
            }
            if (DetailFragment.this.isRecording) {
                return;
            }
            DetailFragment.this.attachmentDialog.dismiss();
        }
    }
}
