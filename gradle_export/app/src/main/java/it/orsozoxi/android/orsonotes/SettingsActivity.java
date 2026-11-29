package it.orsozoxi.android.orsonotes;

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

/* JADX INFO: loaded from: classes5.dex */
public class SettingsActivity extends AppCompatActivity implements PreferenceFragmentCompat.OnPreferenceStartFragmentCallback, FolderChooserDialog.FolderCallback {
    private final List<Fragment> backStack = new ArrayList();
    ViewGroup croutonViewContainer;
    Toolbar toolbar;

    @Override // com.afollestad.materialdialogs.folderselector.FolderChooserDialog.FolderCallback
    public void onFolderChooserDismissed(FolderChooserDialog folderChooserDialog) {
    }

    @Override // android.view.Window.Callback
    public void onPointerCaptureChanged(boolean z) {
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_settings);
        this.toolbar = (Toolbar) findViewById(R.id.toolbar);
        this.croutonViewContainer = (ViewGroup) findViewById(R.id.crouton_handle);
        initBackNavigation();
        initUI();
        getSupportFragmentManager().beginTransaction().replace(R.id.content_frame, new SettingsFragment()).commit();
    }

    private void initBackNavigation() {
        getOnBackPressedDispatcher().addCallback(this, new OnBackPressedCallback(true) { // from class: it.orsozoxi.android.orsonotes.SettingsActivity.1
            @Override // androidx.activity.OnBackPressedCallback
            public void handleOnBackPressed() {
                if (!SettingsActivity.this.backStack.isEmpty()) {
                    SettingsActivity settingsActivity = SettingsActivity.this;
                    settingsActivity.replaceFragment((Fragment) settingsActivity.backStack.remove(SettingsActivity.this.backStack.size() - 1));
                } else {
                    setEnabled(false);
                    SettingsActivity.this.getOnBackPressedDispatcher().onBackPressed();
                }
            }
        });
    }

    private void initUI() {
        setSupportActionBar(this.toolbar);
        this.toolbar.setNavigationOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.SettingsActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m7688lambda$initUI$0$itorsozoxiandroidorsonotesSettingsActivity(view);
            }
        });
        if (getSupportActionBar() != null) {
            getSupportActionBar().setDisplayHomeAsUpEnabled(true);
            getSupportActionBar().setHomeButtonEnabled(true);
        }
    }

    /* JADX INFO: renamed from: lambda$initUI$0$it-orsozoxi-android-orsonotes-SettingsActivity, reason: not valid java name */
    /* synthetic */ void m7688lambda$initUI$0$itorsozoxiandroidorsonotesSettingsActivity(View view) {
        getOnBackPressedDispatcher().onBackPressed();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void replaceFragment(Fragment fragment) {
        FragmentTransaction fragmentTransactionBeginTransaction = getSupportFragmentManager().beginTransaction();
        int i = R.animator.fade_in;
        int i2 = R.animator.fade_out;
        fragmentTransactionBeginTransaction.setCustomAnimations(i, i2, i, i2).replace(R.id.content_frame, fragment).commit();
    }

    public void showMessage(int i, Style style) {
        showMessage(getString(i), style);
    }

    public void showMessage(String str, Style style) {
        Crouton.makeText(this, str, style, this.croutonViewContainer).show();
    }

    @Override // com.afollestad.materialdialogs.folderselector.FolderChooserDialog.FolderCallback
    public void onFolderSelection(FolderChooserDialog folderChooserDialog, final File file) {
        new MaterialDialog.Builder(this).title(R.string.data_import_message_warning).content(file.getName()).positiveText(R.string.confirm).onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.SettingsActivity$$ExternalSyntheticLambda1
            @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
            public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                this.f$0.m7689xa18eba96(file, materialDialog, dialogAction);
            }
        }).build().show();
    }

    /* JADX INFO: renamed from: lambda$onFolderSelection$1$it-orsozoxi-android-orsonotes-SettingsActivity, reason: not valid java name */
    /* synthetic */ void m7689xa18eba96(File file, MaterialDialog materialDialog, DialogAction dialogAction) {
        Intent intent = new Intent(getApplicationContext(), (Class<?>) DataBackupIntentService.class);
        intent.setAction("action_data_import_legacy");
        intent.putExtra("backup_name", file.getAbsolutePath());
        startService(intent);
    }

    @Override // androidx.preference.PreferenceFragmentCompat.OnPreferenceStartFragmentCallback
    public boolean onPreferenceStartFragment(PreferenceFragmentCompat preferenceFragmentCompat, Preference preference) {
        Bundle bundle = new Bundle();
        bundle.putString("xmlName", preference.getKey());
        Fragment fragmentInstantiate = getSupportFragmentManager().getFragmentFactory().instantiate(getClassLoader(), preference.getFragment());
        fragmentInstantiate.setArguments(bundle);
        fragmentInstantiate.setTargetFragment(preferenceFragmentCompat, 0);
        getSupportFragmentManager().beginTransaction().replace(R.id.content_frame, fragmentInstantiate).addToBackStack(null).commit();
        return true;
    }
}
