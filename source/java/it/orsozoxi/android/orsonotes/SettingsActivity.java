package it.orsozoxi.android.orsonotes;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import androidx.activity.OnBackPressedCallback;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentTransaction;
import androidx.preference.Preference;
import androidx.preference.PreferenceFragmentCompat;
import com.afollestad.materialdialogs.DialogAction;
import com.afollestad.materialdialogs.MaterialDialog;
import com.afollestad.materialdialogs.folderselector.FolderChooserDialog;
import de.keyboardsurfer.android.widget.crouton.Crouton;
import de.keyboardsurfer.android.widget.crouton.Style;
import it.orsozoxi.android.orsonotes.async.DataBackupIntentService;
import java.io.File;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class SettingsActivity extends AppCompatActivity implements PreferenceFragmentCompat.OnPreferenceStartFragmentCallback, FolderChooserDialog.FolderCallback {
    private final List<Fragment> backStack = new ArrayList();
    ViewGroup croutonViewContainer;
    Toolbar toolbar;

    private void initBackNavigation() {
        getOnBackPressedDispatcher().addCallback(this, new OnBackPressedCallback(true) { // from class: it.orsozoxi.android.orsonotes.SettingsActivity.1
            public void handleOnBackPressed() {
                if (SettingsActivity.this.backStack.isEmpty()) {
                    setEnabled(false);
                    SettingsActivity.this.getOnBackPressedDispatcher().onBackPressed();
                } else {
                    SettingsActivity settingsActivity = SettingsActivity.this;
                    settingsActivity.replaceFragment((Fragment) settingsActivity.backStack.remove(SettingsActivity.this.backStack.size() - 1));
                }
            }
        });
    }

    private void initUI() {
        setSupportActionBar(this.toolbar);
        this.toolbar.setNavigationOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.SettingsActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m131lambda$initUI$0$itorsozoxiandroidorsonotesSettingsActivity(view);
            }
        });
        if (getSupportActionBar() != null) {
            getSupportActionBar().setDisplayHomeAsUpEnabled(true);
            getSupportActionBar().setHomeButtonEnabled(true);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void replaceFragment(Fragment fragment) {
        FragmentTransaction fragmentTransactionBeginTransaction = getSupportFragmentManager().beginTransaction();
        int i = R.animator.fade_in;
        int i2 = R.animator.fade_out;
        fragmentTransactionBeginTransaction.setCustomAnimations(i, i2, i, i2).replace(R.id.content_frame, fragment).commit();
    }

    /* JADX INFO: renamed from: lambda$initUI$0$it-orsozoxi-android-orsonotes-SettingsActivity, reason: not valid java name */
    /* synthetic */ void m131lambda$initUI$0$itorsozoxiandroidorsonotesSettingsActivity(View view) {
        getOnBackPressedDispatcher().onBackPressed();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: lambda$onFolderSelection$1$it-orsozoxi-android-orsonotes-SettingsActivity, reason: not valid java name */
    /* synthetic */ void m132xa18eba96(File file, MaterialDialog materialDialog, DialogAction dialogAction) {
        Intent intent = new Intent(getApplicationContext(), (Class<?>) DataBackupIntentService.class);
        intent.setAction("action_data_import_legacy");
        intent.putExtra("backup_name", file.getAbsolutePath());
        startService(intent);
    }

    /* JADX WARN: Multi-variable type inference failed */
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_settings);
        this.toolbar = findViewById(R.id.toolbar);
        this.croutonViewContainer = (ViewGroup) findViewById(R.id.crouton_handle);
        initBackNavigation();
        initUI();
        getSupportFragmentManager().beginTransaction().replace(R.id.content_frame, new SettingsFragment()).commit();
    }

    public void onFolderChooserDismissed(FolderChooserDialog folderChooserDialog) {
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void onFolderSelection(FolderChooserDialog folderChooserDialog, final File file) {
        new MaterialDialog.Builder(this).title(R.string.data_import_message_warning).content(file.getName()).positiveText(R.string.confirm).onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.SettingsActivity$$ExternalSyntheticLambda1
            public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                this.f$0.m132xa18eba96(file, materialDialog, dialogAction);
            }
        }).build().show();
    }

    public void onPointerCaptureChanged(boolean z) {
    }

    /* JADX WARN: Multi-variable type inference failed */
    public boolean onPreferenceStartFragment(PreferenceFragmentCompat preferenceFragmentCompat, Preference preference) {
        Bundle bundle = new Bundle();
        bundle.putString("xmlName", preference.getKey());
        Fragment fragmentInstantiate = getSupportFragmentManager().getFragmentFactory().instantiate(getClassLoader(), preference.getFragment());
        fragmentInstantiate.setArguments(bundle);
        fragmentInstantiate.setTargetFragment(preferenceFragmentCompat, 0);
        getSupportFragmentManager().beginTransaction().replace(R.id.content_frame, fragmentInstantiate).addToBackStack((String) null).commit();
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void showMessage(int i, Style style) {
        showMessage(getString(i), style);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void showMessage(String str, Style style) {
        Crouton.makeText((Activity) this, (CharSequence) str, style, this.croutonViewContainer).show();
    }
}
