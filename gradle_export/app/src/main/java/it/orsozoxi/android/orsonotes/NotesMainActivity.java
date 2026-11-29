package it.orsozoxi.android.orsonotes;

import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Bundle;
import android.os.Parcelable;
import android.view.ViewGroup;
import android.widget.Toast;
import androidx.activity.OnBackPressedCallback;
import androidx.appcompat.app.ActionBarDrawerToggle;
import androidx.appcompat.widget.Toolbar;
import androidx.autofill.HintConstants;
import androidx.drawerlayout.widget.DrawerLayout;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import de.greenrobot.event.EventBus;
import de.keyboardsurfer.android.widget.crouton.Crouton;
import de.keyboardsurfer.android.widget.crouton.Style;
import it.orsozoxi.android.orsonotes.async.UpdateWidgetsTask;
import it.orsozoxi.android.orsonotes.async.bus.PasswordRemovedEvent;
import it.orsozoxi.android.orsonotes.async.bus.SwitchFragmentEvent;
import it.orsozoxi.android.orsonotes.async.notes.NoteProcessorDelete;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import it.orsozoxi.android.orsonotes.helpers.LogDelegate;
import it.orsozoxi.android.orsonotes.helpers.NotesHelper;
import it.orsozoxi.android.orsonotes.models.Attachment;
import it.orsozoxi.android.orsonotes.models.Category;
import it.orsozoxi.android.orsonotes.models.Note;
import it.orsozoxi.android.orsonotes.models.ONStyle;
import it.orsozoxi.android.orsonotes.models.PasswordValidator;
import it.orsozoxi.android.orsonotes.utils.FileProviderHelper;
import it.orsozoxi.android.orsonotes.utils.PasswordHelper;
import it.orsozoxi.android.orsonotes.utils.SystemHelper;
import java.io.FileNotFoundException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import org.apache.http.protocol.HTTP;

/* JADX INFO: loaded from: classes5.dex */
public class NotesMainActivity extends BaseActivity implements SharedPreferences.OnSharedPreferenceChangeListener {
    private static boolean isPasswordAccepted = false;
    ViewGroup croutonViewContainer;
    DrawerLayout drawerLayout;
    private FragmentManager mFragmentManager;
    boolean prefsChanged = false;
    public Uri sketchUri;
    Toolbar toolbar;

    @Override // it.orsozoxi.android.orsonotes.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setTheme(R.style.OrsoNotesTheme_ApiSpec);
        setContentView(R.layout.activity_notes_main);
        this.croutonViewContainer = (ViewGroup) findViewById(R.id.crouton_handle);
        this.toolbar = (Toolbar) findViewById(R.id.toolbar);
        this.drawerLayout = (DrawerLayout) findViewById(R.id.drawer_layout);
        EventBus.getDefault().register(this);
        this.prefs.registerOnSharedPreferenceChangeListener(this);
        initUI();
        getOnBackPressedDispatcher().addCallback(this, new OnBackPressedCallback(true) { // from class: it.orsozoxi.android.orsonotes.NotesMainActivity.1
            @Override // androidx.activity.OnBackPressedCallback
            public void handleOnBackPressed() {
                Fragment fragmentCheckFragmentInstance = NotesMainActivity.this.checkFragmentInstance(R.id.fragment_container, SketchFragment.class);
                if (fragmentCheckFragmentInstance == null) {
                    Fragment fragmentCheckFragmentInstance2 = NotesMainActivity.this.checkFragmentInstance(R.id.fragment_container, DetailFragment.class);
                    if (fragmentCheckFragmentInstance2 == null) {
                        Fragment fragmentCheckFragmentInstance3 = NotesMainActivity.this.checkFragmentInstance(R.id.fragment_container, ListFragment.class);
                        if (fragmentCheckFragmentInstance3 != null) {
                            if (NotesMainActivity.this.prefs.getBoolean("settings_navdrawer_on_exit", false) && NotesMainActivity.this.getDrawerLayout() != null && !NotesMainActivity.this.getDrawerLayout().isDrawerOpen(8388611)) {
                                NotesMainActivity.this.getDrawerLayout().openDrawer(8388611);
                                return;
                            }
                            if (!NotesMainActivity.this.prefs.getBoolean("settings_navdrawer_on_exit", false) && NotesMainActivity.this.getDrawerLayout() != null && NotesMainActivity.this.getDrawerLayout().isDrawerOpen(8388611)) {
                                NotesMainActivity.this.getDrawerLayout().closeDrawer(8388611);
                                return;
                            } else {
                                if (((ListFragment) fragmentCheckFragmentInstance3).closeFab()) {
                                    return;
                                }
                                boolean unused = NotesMainActivity.isPasswordAccepted = false;
                                setEnabled(false);
                                NotesMainActivity.this.getOnBackPressedDispatcher().onBackPressed();
                                return;
                            }
                        }
                        setEnabled(false);
                        NotesMainActivity.this.getOnBackPressedDispatcher().onBackPressed();
                        return;
                    }
                    DetailFragment detailFragment = (DetailFragment) fragmentCheckFragmentInstance2;
                    detailFragment.goBack = true;
                    detailFragment.saveAndExit(detailFragment);
                    return;
                }
                ((SketchFragment) fragmentCheckFragmentInstance).save();
                NotesMainActivity.this.setRequestedOrientation(-1);
                NotesMainActivity.this.getFragmentManagerInstance().popBackStack();
            }
        });
    }

    @Override // it.orsozoxi.android.orsonotes.BaseActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        if (isPasswordAccepted) {
            init();
        } else {
            checkPassword();
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        super.onStop();
        EventBus.getDefault().unregister(this);
    }

    private void initUI() {
        setSupportActionBar(this.toolbar);
        getSupportActionBar().setDisplayHomeAsUpEnabled(true);
        getSupportActionBar().setHomeButtonEnabled(true);
    }

    private void checkPassword() {
        if (this.prefs.getString(HintConstants.AUTOFILL_HINT_PASSWORD, null) != null && this.prefs.getBoolean("settings_password_access", false)) {
            PasswordHelper.requestPassword(this, new PasswordValidator() { // from class: it.orsozoxi.android.orsonotes.NotesMainActivity$$ExternalSyntheticLambda0
                @Override // it.orsozoxi.android.orsonotes.models.PasswordValidator
                public final void onPasswordValidated(PasswordValidator.Result result) {
                    this.f$0.m7679xe0c634e8(result);
                }
            });
        } else {
            init();
        }
    }

    /* JADX INFO: renamed from: it.orsozoxi.android.orsonotes.NotesMainActivity$2, reason: invalid class name */
    static /* synthetic */ class AnonymousClass2 {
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
        }
    }

    /* JADX INFO: renamed from: lambda$checkPassword$0$it-orsozoxi-android-orsonotes-NotesMainActivity, reason: not valid java name */
    /* synthetic */ void m7679xe0c634e8(PasswordValidator.Result result) {
        int i = AnonymousClass2.$SwitchMap$it$orsozoxi$android$orsonotes$models$PasswordValidator$Result[result.ordinal()];
        if (i == 1) {
            init();
        } else if (i == 2) {
            finish();
        } else {
            PasswordHelper.resetPassword(this);
        }
    }

    public void onEvent(PasswordRemovedEvent passwordRemovedEvent) {
        showMessage(R.string.password_successfully_removed, ONStyle.ALERT);
        init();
    }

    private void init() {
        isPasswordAccepted = true;
        getFragmentManagerInstance();
        if (((NavigationDrawerFragment) getFragmentManagerInstance().findFragmentById(R.id.navigation_drawer)) == null) {
            getFragmentManagerInstance().beginTransaction().replace(R.id.navigation_drawer, new NavigationDrawerFragment(), "fragment_drawer").commit();
        }
        if (getFragmentManagerInstance().findFragmentByTag("fragment_list") == null) {
            getFragmentManagerInstance().beginTransaction().add(R.id.fragment_container, new ListFragment(), "fragment_list").commit();
        }
        handleIntents();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public FragmentManager getFragmentManagerInstance() {
        if (this.mFragmentManager == null) {
            this.mFragmentManager = getSupportFragmentManager();
        }
        return this.mFragmentManager;
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    protected void onNewIntent(Intent intent) {
        if (intent.getAction() == null) {
            intent.setAction("action_start_app");
        }
        super.onNewIntent(intent);
        setIntent(intent);
        handleIntents();
        LogDelegate.d("onNewIntent");
    }

    public void editTag(Category category) {
        Fragment fragmentCheckFragmentInstance = checkFragmentInstance(R.id.fragment_container, ListFragment.class);
        if (fragmentCheckFragmentInstance != null) {
            ((ListFragment) fragmentCheckFragmentInstance).editCategory(category);
        }
    }

    public void commitPending() {
        Fragment fragmentCheckFragmentInstance = checkFragmentInstance(R.id.fragment_container, ListFragment.class);
        if (fragmentCheckFragmentInstance != null) {
            ((ListFragment) fragmentCheckFragmentInstance).commitPending();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Fragment checkFragmentInstance(int i, Object obj) {
        Fragment fragmentFindFragmentById = getFragmentManagerInstance().findFragmentById(i);
        if (fragmentFindFragmentById == null || !obj.equals(fragmentFindFragmentById.getClass())) {
            return null;
        }
        return fragmentFindFragmentById;
    }

    @Override // androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putString("navigationTmp", this.navigationTmp);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        super.onPause();
        Crouton.cancelAllCroutons();
    }

    public DrawerLayout getDrawerLayout() {
        return this.drawerLayout;
    }

    public ActionBarDrawerToggle getDrawerToggle() {
        if (getFragmentManagerInstance().findFragmentById(R.id.navigation_drawer) != null) {
            return ((NavigationDrawerFragment) getFragmentManagerInstance().findFragmentById(R.id.navigation_drawer)).mDrawerToggle;
        }
        return null;
    }

    public void finishActionMode() {
        ListFragment listFragment = (ListFragment) getFragmentManagerInstance().findFragmentByTag("fragment_list");
        if (listFragment != null) {
            listFragment.finishActionMode();
        }
    }

    Toolbar getToolbar() {
        return this.toolbar;
    }

    private void handleIntents() {
        Intent intent = getIntent();
        if (intent.getAction() == null) {
            return;
        }
        if ("action_restart_app".equals(intent.getAction())) {
            SystemHelper.restartApp(getApplicationContext(), NotesMainActivity.class);
        }
        if (receivedIntent(intent)) {
            Note note = (Note) intent.getParcelableExtra("note");
            if (note == null) {
                note = DbHelper.getInstance().getNote(intent.getIntExtra(DbHelper.KEY_ATTACHMENT_NOTE_ID, 0));
            }
            if (note == null || !noteAlreadyOpened(note)) {
                if (note == null) {
                    note = new Note();
                }
                switchToDetail(note);
                return;
            }
            return;
        }
        if ("action_send_and_exit".equals(intent.getAction())) {
            saveAndExit(intent);
        } else if ("android.intent.action.VIEW".equals(intent.getAction())) {
            switchToList();
        } else if ("action_shortcut_widget".equals(intent.getAction())) {
            switchToDetail(new Note());
        }
    }

    private void saveAndExit(Intent intent) {
        Note note = new Note();
        note.setTitle(intent.getStringExtra("android.intent.extra.SUBJECT"));
        note.setContent(intent.getStringExtra("android.intent.extra.TEXT"));
        DbHelper.getInstance().updateNote(note, true);
        showToast(getString(R.string.note_updated), 0);
        finish();
    }

    private boolean receivedIntent(Intent intent) {
        if ("action_shortcut".equals(intent.getAction()) || "action_notification_click".equals(intent.getAction()) || "action_widget".equals(intent.getAction()) || "action_widget_take_photo".equals(intent.getAction())) {
            return true;
        }
        return (("android.intent.action.SEND".equals(intent.getAction()) || "android.intent.action.SEND_MULTIPLE".equals(intent.getAction()) || "com.google.android.gm.action.AUTO_SEND".equals(intent.getAction())) && intent.getType() != null) || intent.getAction().contains("action_notification_click");
    }

    private boolean noteAlreadyOpened(Note note) {
        DetailFragment detailFragment = (DetailFragment) getFragmentManagerInstance().findFragmentByTag("fragment_detail");
        return detailFragment != null && NotesHelper.haveSameId(note, detailFragment.getCurrentNote());
    }

    public void switchToList() {
        FragmentTransaction fragmentTransactionBeginTransaction = getFragmentManagerInstance().beginTransaction();
        animateTransition(fragmentTransactionBeginTransaction, 1);
        fragmentTransactionBeginTransaction.replace(R.id.fragment_container, new ListFragment(), "fragment_list").addToBackStack("fragment_detail").commitAllowingStateLoss();
        if (getDrawerToggle() != null) {
            getDrawerToggle().setDrawerIndicatorEnabled(false);
        }
        getFragmentManagerInstance().getFragments();
        EventBus.getDefault().post(new SwitchFragmentEvent(SwitchFragmentEvent.Direction.PARENT));
    }

    public void switchToDetail(Note note) {
        FragmentTransaction fragmentTransactionBeginTransaction = getFragmentManagerInstance().beginTransaction();
        animateTransition(fragmentTransactionBeginTransaction, 1);
        DetailFragment detailFragment = new DetailFragment();
        Bundle bundle = new Bundle();
        bundle.putParcelable("note", note);
        detailFragment.setArguments(bundle);
        if (getFragmentManagerInstance().findFragmentByTag("fragment_detail") == null) {
            fragmentTransactionBeginTransaction.replace(R.id.fragment_container, detailFragment, "fragment_detail").addToBackStack("fragment_list").commitAllowingStateLoss();
        } else {
            getFragmentManagerInstance().popBackStackImmediate();
            fragmentTransactionBeginTransaction.replace(R.id.fragment_container, detailFragment, "fragment_detail").addToBackStack("fragment_detail").commitAllowingStateLoss();
        }
    }

    public void shareNote(Note note) {
        String title = note.getTitle();
        String str = title + System.getProperty("line.separator") + note.getContent();
        Intent intent = new Intent();
        if (note.getAttachmentsList().isEmpty()) {
            intent.setAction("android.intent.action.SEND");
            intent.setType(HTTP.PLAIN_TEXT_TYPE);
        } else if (note.getAttachmentsList().size() == 1) {
            intent.setAction("android.intent.action.SEND_MULTIPLE");
            ArrayList<? extends Parcelable> arrayList = new ArrayList<>();
            HashMap map = new HashMap();
            for (Attachment attachment : note.getAttachmentsList()) {
                Uri shareableAttachmentUri = getShareableAttachmentUri(attachment);
                if (shareableAttachmentUri != null) {
                    arrayList.add(shareableAttachmentUri);
                    map.put(attachment.getMime_type(), Boolean.TRUE);
                }
            }
            if (map.size() > 1) {
                intent.setType("*/*");
            } else {
                intent.setType((String) map.keySet().toArray()[0]);
            }
            intent.putParcelableArrayListExtra("android.intent.extra.STREAM", arrayList);
        }
        intent.putExtra("android.intent.extra.SUBJECT", title);
        intent.putExtra("android.intent.extra.TEXT", str);
        startActivity(Intent.createChooser(intent, getResources().getString(R.string.share_message_chooser)));
    }

    public void deleteNote(Note note) {
        new NoteProcessorDelete(Collections.singletonList(note)).process();
        BaseActivity.notifyAppWidgets(this);
        LogDelegate.d("Deleted permanently note with ID '" + note.get_id() + "'");
    }

    public void updateWidgets() {
        new UpdateWidgetsTask(getApplicationContext()).executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, new Void[0]);
    }

    public void showMessage(int i, Style style) {
        showMessage(getString(i), style);
    }

    /* JADX INFO: renamed from: lambda$showMessage$2$it-orsozoxi-android-orsonotes-NotesMainActivity, reason: not valid java name */
    /* synthetic */ void m7680x87986071(String str, Style style) {
        Crouton.makeText(this, str, style, this.croutonViewContainer).show();
    }

    public void showMessage(final String str, final Style style) {
        runOnUiThread(new Runnable() { // from class: it.orsozoxi.android.orsonotes.NotesMainActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m7680x87986071(str, style);
            }
        });
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        this.prefsChanged = true;
    }

    public Uri getShareableAttachmentUri(Attachment attachment) {
        try {
            return FileProviderHelper.getShareableUri(attachment);
        } catch (FileNotFoundException e) {
            LogDelegate.e(e.getMessage());
            Toast.makeText(this, R.string.error_saving_attachments, 0).show();
            return null;
        }
    }
}
