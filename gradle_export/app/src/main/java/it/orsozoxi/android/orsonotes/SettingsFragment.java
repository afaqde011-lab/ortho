package it.orsozoxi.android.orsonotes;

import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcelable;
import android.provider.Settings;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.widget.Toolbar;
import androidx.autofill.HintConstants;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.preference.EditTextPreference;
import androidx.preference.ListPreference;
import androidx.preference.Preference;
import androidx.preference.PreferenceFragmentCompat;
import androidx.preference.SwitchPreference;
import com.afollestad.materialdialogs.DialogAction;
import com.afollestad.materialdialogs.MaterialDialog;
import com.afollestad.materialdialogs.folderselector.FolderChooserDialog;
import com.facebook.appevents.AppEventsConstants;
import com.ibm.icu.lang.UCharacter;
import com.lazygeniouz.dfc.file.DocumentFileCompat;
import it.orsozoxi.android.orsonotes.async.DataBackupIntentService;
import it.orsozoxi.android.orsonotes.helpers.BackupHelper;
import it.orsozoxi.android.orsonotes.helpers.LanguageHelper;
import it.orsozoxi.android.orsonotes.helpers.LogDelegate;
import it.orsozoxi.android.orsonotes.helpers.PermissionsHelper;
import it.orsozoxi.android.orsonotes.models.ONStyle;
import it.orsozoxi.android.orsonotes.models.PasswordValidator;
import it.orsozoxi.android.orsonotes.models.listeners.OnPermissionRequestedListener;
import it.orsozoxi.android.orsonotes.utils.Constants;
import it.orsozoxi.android.orsonotes.utils.ExternalStorageProviderException;
import it.orsozoxi.android.orsonotes.utils.FileHelper;
import it.orsozoxi.android.orsonotes.utils.IntentChecker;
import it.orsozoxi.android.orsonotes.utils.PasswordHelper;
import it.orsozoxi.android.orsonotes.utils.ResourcesUtils;
import it.orsozoxi.android.orsonotes.utils.StorageHelper;
import it.orsozoxi.android.orsonotes.utils.SystemHelper;
import java.io.File;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Collections;
import java.util.List;
import org.apache.commons.lang3.ArrayUtils;
import rx.Observable;
import rx.functions.Func1;

/* JADX INFO: loaded from: classes5.dex */
public class SettingsFragment extends PreferenceFragmentCompat {
    private SharedPreferences prefs;

    static /* synthetic */ boolean lambda$onResume$6(Preference preference, Object obj) {
        return true;
    }

    static /* synthetic */ boolean lambda$onResume$7(Preference preference, Object obj) {
        return true;
    }

    @Override // androidx.preference.PreferenceFragmentCompat, androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        int xmlId = R.xml.settings;
        if (getArguments() != null && getArguments().containsKey("xmlName")) {
            xmlId = ResourcesUtils.getXmlId(OrsoNotes.getAppContext(), ResourcesUtils.ResourceIdentifiers.XML, String.valueOf(getArguments().get("xmlName")));
        }
        addPreferencesFromResource(xmlId);
    }

    @Override // androidx.preference.PreferenceFragmentCompat
    public void onCreatePreferences(Bundle bundle, String str) {
        this.prefs = getContext().getSharedPreferences(Constants.PREFS_NAME, 4);
    }

    private void setTitle() {
        int identifier;
        String string = getString(R.string.settings);
        if (getArguments() != null && getArguments().containsKey("xmlName")) {
            String string2 = getArguments().getString("xmlName");
            if (!TextUtils.isEmpty(string2) && (identifier = getActivity().getResources().getIdentifier(string2.replace("settings_", "settings_screen_"), TypedValues.Custom.S_STRING, getActivity().getPackageName())) != 0) {
                string = getString(identifier);
            }
        }
        Toolbar toolbar = (Toolbar) getActivity().findViewById(R.id.toolbar);
        if (toolbar != null) {
            toolbar.setTitle(string);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() == 16908332) {
            requireActivity().getOnBackPressedDispatcher().onBackPressed();
        } else {
            LogDelegate.e("Wrong element choosen: " + menuItem.getItemId());
        }
        return super.onOptionsItemSelected(menuItem);
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        setTitle();
        Preference preferenceFindPreference = findPreference("settings_export_data");
        if (preferenceFindPreference != null) {
            preferenceFindPreference.setSummary(BackupHelper.getBackupFolderPath());
            preferenceFindPreference.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda22
                @Override // androidx.preference.Preference.OnPreferenceClickListener
                public final boolean onPreferenceClick(Preference preference) {
                    return this.f$0.m7690lambda$onResume$0$itorsozoxiandroidorsonotesSettingsFragment(preference);
                }
            });
        }
        Preference preferenceFindPreference2 = findPreference("settings_import_data");
        if (preferenceFindPreference2 != null) {
            preferenceFindPreference2.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda7
                @Override // androidx.preference.Preference.OnPreferenceClickListener
                public final boolean onPreferenceClick(Preference preference) {
                    return this.f$0.m7691lambda$onResume$1$itorsozoxiandroidorsonotesSettingsFragment(preference);
                }
            });
        }
        Preference preferenceFindPreference3 = findPreference("settings_import_data_legacy");
        if (preferenceFindPreference3 != null) {
            preferenceFindPreference3.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda8
                @Override // androidx.preference.Preference.OnPreferenceClickListener
                public final boolean onPreferenceClick(Preference preference) {
                    return this.f$0.m7706lambda$onResume$3$itorsozoxiandroidorsonotesSettingsFragment(preference);
                }
            });
        }
        Preference preferenceFindPreference4 = findPreference("settings_import_from_springpad");
        if (preferenceFindPreference4 != null) {
            preferenceFindPreference4.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda9
                @Override // androidx.preference.Preference.OnPreferenceClickListener
                public final boolean onPreferenceClick(Preference preference) {
                    return this.f$0.m7707lambda$onResume$4$itorsozoxiandroidorsonotesSettingsFragment(preference);
                }
            });
        }
        final SwitchPreference switchPreference = (SwitchPreference) findPreference("settings_swipe_to_trash");
        if (switchPreference != null) {
            if (this.prefs.getBoolean("settings_swipe_to_trash", false)) {
                switchPreference.setChecked(true);
                switchPreference.setSummary(getResources().getString(R.string.settings_swipe_to_trash_summary_2));
            } else {
                switchPreference.setChecked(false);
                switchPreference.setSummary(getResources().getString(R.string.settings_swipe_to_trash_summary_1));
            }
            switchPreference.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda10
                @Override // androidx.preference.Preference.OnPreferenceChangeListener
                public final boolean onPreferenceChange(Preference preference, Object obj) {
                    return this.f$0.m7708lambda$onResume$5$itorsozoxiandroidorsonotesSettingsFragment(switchPreference, preference, obj);
                }
            });
        }
        SwitchPreference switchPreference2 = (SwitchPreference) findPreference("settings_show_uncategorized");
        if (switchPreference2 != null) {
            switchPreference2.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda12
                @Override // androidx.preference.Preference.OnPreferenceChangeListener
                public final boolean onPreferenceChange(Preference preference, Object obj) {
                    return SettingsFragment.lambda$onResume$6(preference, obj);
                }
            });
        }
        SwitchPreference switchPreference3 = (SwitchPreference) findPreference("settings_auto_location");
        if (switchPreference3 != null) {
            switchPreference3.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda13
                @Override // androidx.preference.Preference.OnPreferenceChangeListener
                public final boolean onPreferenceChange(Preference preference, Object obj) {
                    return SettingsFragment.lambda$onResume$7(preference, obj);
                }
            });
        }
        final EditTextPreference editTextPreference = (EditTextPreference) findPreference("settings_max_video_size");
        if (editTextPreference != null) {
            editTextPreference.setSummary(getString(R.string.settings_max_video_size_summary) + ": " + this.prefs.getString("settings_max_video_size", getString(R.string.not_set)));
            editTextPreference.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda14
                @Override // androidx.preference.Preference.OnPreferenceChangeListener
                public final boolean onPreferenceChange(Preference preference, Object obj) {
                    return this.f$0.m7709lambda$onResume$8$itorsozoxiandroidorsonotesSettingsFragment(editTextPreference, preference, obj);
                }
            });
        }
        Preference preferenceFindPreference5 = findPreference("settings_password");
        if (preferenceFindPreference5 != null) {
            preferenceFindPreference5.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda15
                @Override // androidx.preference.Preference.OnPreferenceClickListener
                public final boolean onPreferenceClick(Preference preference) {
                    return this.f$0.m7710lambda$onResume$9$itorsozoxiandroidorsonotesSettingsFragment(preference);
                }
            });
        }
        final SwitchPreference switchPreference4 = (SwitchPreference) findPreference("settings_password_access");
        if (switchPreference4 != null) {
            if (this.prefs.getString(HintConstants.AUTOFILL_HINT_PASSWORD, null) == null) {
                switchPreference4.setEnabled(false);
                switchPreference4.setChecked(false);
            } else {
                switchPreference4.setEnabled(true);
            }
            switchPreference4.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda16
                @Override // androidx.preference.Preference.OnPreferenceChangeListener
                public final boolean onPreferenceChange(Preference preference, Object obj) {
                    return this.f$0.m7692x25e7dc2b(switchPreference4, preference, obj);
                }
            });
        }
        ListPreference listPreference = (ListPreference) findPreference("settings_language");
        if (listPreference != null) {
            String displayName = getResources().getConfiguration().locale.getDisplayName();
            listPreference.setSummary(displayName.substring(0, 1).toUpperCase(getResources().getConfiguration().locale) + displayName.substring(1));
            listPreference.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda23
                @Override // androidx.preference.Preference.OnPreferenceChangeListener
                public final boolean onPreferenceChange(Preference preference, Object obj) {
                    return this.f$0.m7693x5fb27e0a(preference, obj);
                }
            });
        }
        final ListPreference listPreference2 = (ListPreference) findPreference("settings_colors_app");
        if (listPreference2 != null) {
            listPreference2.setSummary(getResources().getStringArray(R.array.colors_app)[listPreference2.findIndexOfValue(this.prefs.getString("settings_colors_app", "strip"))]);
            listPreference2.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda24
                @Override // androidx.preference.Preference.OnPreferenceChangeListener
                public final boolean onPreferenceChange(Preference preference, Object obj) {
                    return this.f$0.m7694x997d1fe9(listPreference2, preference, obj);
                }
            });
        }
        final ListPreference listPreference3 = (ListPreference) findPreference("settings_checked_items_behavior");
        if (listPreference3 != null) {
            listPreference3.setSummary(getResources().getStringArray(R.array.checked_items_behavior)[listPreference3.findIndexOfValue(this.prefs.getString("settings_checked_items_behavior", AppEventsConstants.EVENT_PARAM_VALUE_NO))]);
            listPreference3.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda25
                @Override // androidx.preference.Preference.OnPreferenceChangeListener
                public final boolean onPreferenceChange(Preference preference, Object obj) {
                    return this.f$0.m7695xd347c1c8(listPreference3, preference, obj);
                }
            });
        }
        final ListPreference listPreference4 = (ListPreference) findPreference("settings_colors_widget");
        if (listPreference4 != null) {
            listPreference4.setSummary(getResources().getStringArray(R.array.colors_widget)[listPreference4.findIndexOfValue(this.prefs.getString("settings_colors_widget", "strip"))]);
            listPreference4.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda26
                @Override // androidx.preference.Preference.OnPreferenceChangeListener
                public final boolean onPreferenceChange(Preference preference, Object obj) {
                    return this.f$0.m7696xd1263a7(listPreference4, preference, obj);
                }
            });
        }
        Preference preferenceFindPreference6 = findPreference("settings_notification_ringtone");
        if (preferenceFindPreference6 != null) {
            preferenceFindPreference6.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda1
                @Override // androidx.preference.Preference.OnPreferenceClickListener
                public final boolean onPreferenceClick(Preference preference) {
                    return this.f$0.m7697x46dd0586(preference);
                }
            });
        }
        final EditTextPreference editTextPreference2 = (EditTextPreference) findPreference("settings_notification_snooze_delay");
        if (editTextPreference2 != null) {
            String string = this.prefs.getString("settings_notification_snooze_delay", "10");
            editTextPreference2.setSummary((TextUtils.isEmpty(string) ? "10" : string) + " " + getString(R.string.minutes));
            editTextPreference2.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda2
                @Override // androidx.preference.Preference.OnPreferenceChangeListener
                public final boolean onPreferenceChange(Preference preference, Object obj) {
                    return this.f$0.m7698x80a7a765(editTextPreference2, preference, obj);
                }
            });
        }
        Preference preferenceFindPreference7 = findPreference("settings_changelog");
        if (preferenceFindPreference7 != null) {
            preferenceFindPreference7.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda3
                @Override // androidx.preference.Preference.OnPreferenceClickListener
                public final boolean onPreferenceClick(Preference preference) {
                    return this.f$0.m7699xba724944(preference);
                }
            });
        }
        Preference preferenceFindPreference8 = findPreference("reset_all_data");
        if (preferenceFindPreference8 != null) {
            preferenceFindPreference8.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda4
                @Override // androidx.preference.Preference.OnPreferenceClickListener
                public final boolean onPreferenceClick(Preference preference) {
                    return this.f$0.m7702xeba6d44d(preference);
                }
            });
        }
        final SwitchPreference switchPreference5 = (SwitchPreference) findPreference("settings_enable_file_logging");
        if (switchPreference5 != null) {
            switchPreference5.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda5
                @Override // androidx.preference.Preference.OnPreferenceChangeListener
                public final boolean onPreferenceChange(Preference preference, Object obj) {
                    return this.f$0.m7703x5f3c180b(switchPreference5, preference, obj);
                }
            });
        }
        Preference preferenceFindPreference9 = findPreference("settings_tour_show_again");
        if (preferenceFindPreference9 != null) {
            preferenceFindPreference9.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda6
                @Override // androidx.preference.Preference.OnPreferenceClickListener
                public final boolean onPreferenceClick(Preference preference) {
                    return this.f$0.m7705xd2d15bc9(preference);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$onResume$0$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7690lambda$onResume$0$itorsozoxiandroidorsonotesSettingsFragment(Preference preference) {
        try {
            scopedStorageFolderChoosen();
            export();
            return false;
        } catch (ExternalStorageProviderException unused) {
            startIntentForScopedStorage(200);
            return false;
        }
    }

    /* JADX INFO: renamed from: lambda$onResume$1$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7691lambda$onResume$1$itorsozoxiandroidorsonotesSettingsFragment(Preference preference) {
        try {
            importNotes(scopedStorageFolderChoosen());
            return false;
        } catch (ExternalStorageProviderException unused) {
            startIntentForScopedStorage(UCharacter.UnicodeBlock.ARABIC_EXTENDED_A_ID);
            return false;
        }
    }

    /* JADX INFO: renamed from: lambda$onResume$3$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7706lambda$onResume$3$itorsozoxiandroidorsonotesSettingsFragment(Preference preference) {
        PermissionsHelper.requestPermission(this, "android.permission.READ_EXTERNAL_STORAGE", R.string.permission_external_storage, getActivity().findViewById(R.id.crouton_handle), new OnPermissionRequestedListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda17
            @Override // it.orsozoxi.android.orsonotes.models.listeners.OnPermissionRequestedListener
            public final void onPermissionGranted() {
                this.f$0.m7701lambda$onResume$2$itorsozoxiandroidorsonotesSettingsFragment();
            }
        });
        return false;
    }

    /* JADX INFO: renamed from: lambda$onResume$2$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ void m7701lambda$onResume$2$itorsozoxiandroidorsonotesSettingsFragment() {
        new FolderChooserDialog.Builder(getActivity()).chooseButton(R.string.md_choose_label).show(getActivity());
    }

    /* JADX INFO: renamed from: lambda$onResume$4$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7707lambda$onResume$4$itorsozoxiandroidorsonotesSettingsFragment(Preference preference) {
        Intent intent = new Intent("android.intent.action.GET_CONTENT");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.setType("application/zip");
        if (!IntentChecker.isAvailable(getActivity(), intent, null)) {
            Toast.makeText(getActivity(), R.string.feature_not_available_on_this_device, 0).show();
            return false;
        }
        startActivityForResult(intent, 0);
        return false;
    }

    /* JADX INFO: renamed from: lambda$onResume$5$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7708lambda$onResume$5$itorsozoxiandroidorsonotesSettingsFragment(SwitchPreference switchPreference, Preference preference, Object obj) {
        if (((Boolean) obj).booleanValue()) {
            switchPreference.setSummary(getResources().getString(R.string.settings_swipe_to_trash_summary_2));
            return true;
        }
        switchPreference.setSummary(getResources().getString(R.string.settings_swipe_to_trash_summary_1));
        return true;
    }

    /* JADX INFO: renamed from: lambda$onResume$8$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7709lambda$onResume$8$itorsozoxiandroidorsonotesSettingsFragment(EditTextPreference editTextPreference, Preference preference, Object obj) {
        editTextPreference.setSummary(getString(R.string.settings_max_video_size_summary) + ": " + obj);
        this.prefs.edit().putString("settings_max_video_size", obj.toString()).apply();
        return false;
    }

    /* JADX INFO: renamed from: lambda$onResume$9$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7710lambda$onResume$9$itorsozoxiandroidorsonotesSettingsFragment(Preference preference) {
        startActivity(new Intent(getActivity(), (Class<?>) PasswordActivity.class));
        return false;
    }

    /* JADX INFO: renamed from: lambda$onResume$11$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7692x25e7dc2b(final SwitchPreference switchPreference, Preference preference, final Object obj) {
        PasswordHelper.requestPassword(getActivity(), new PasswordValidator() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda0
            @Override // it.orsozoxi.android.orsonotes.models.PasswordValidator
            public final void onPasswordValidated(PasswordValidator.Result result) {
                SettingsFragment.lambda$onResume$10(switchPreference, obj, result);
            }
        });
        return true;
    }

    static /* synthetic */ void lambda$onResume$10(SwitchPreference switchPreference, Object obj, PasswordValidator.Result result) {
        if (result.equals(PasswordValidator.Result.SUCCEED)) {
            switchPreference.setChecked(((Boolean) obj).booleanValue());
        }
    }

    /* JADX INFO: renamed from: lambda$onResume$12$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7693x5fb27e0a(Preference preference, Object obj) {
        LanguageHelper.updateLanguage(getActivity(), obj.toString());
        SystemHelper.restartApp(getActivity().getApplicationContext(), NotesMainActivity.class);
        return false;
    }

    /* JADX INFO: renamed from: lambda$onResume$13$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7694x997d1fe9(ListPreference listPreference, Preference preference, Object obj) {
        int iFindIndexOfValue = listPreference.findIndexOfValue(obj.toString());
        listPreference.setSummary(getResources().getStringArray(R.array.colors_app)[iFindIndexOfValue]);
        this.prefs.edit().putString("settings_colors_app", obj.toString()).apply();
        listPreference.setValueIndex(iFindIndexOfValue);
        return false;
    }

    /* JADX INFO: renamed from: lambda$onResume$14$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7695xd347c1c8(ListPreference listPreference, Preference preference, Object obj) {
        int iFindIndexOfValue = listPreference.findIndexOfValue(obj.toString());
        listPreference.setSummary(getResources().getStringArray(R.array.checked_items_behavior)[iFindIndexOfValue]);
        this.prefs.edit().putString("settings_checked_items_behavior", obj.toString()).apply();
        listPreference.setValueIndex(iFindIndexOfValue);
        return false;
    }

    /* JADX INFO: renamed from: lambda$onResume$15$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7696xd1263a7(ListPreference listPreference, Preference preference, Object obj) {
        int iFindIndexOfValue = listPreference.findIndexOfValue(obj.toString());
        listPreference.setSummary(getResources().getStringArray(R.array.colors_widget)[iFindIndexOfValue]);
        this.prefs.edit().putString("settings_colors_widget", obj.toString()).apply();
        listPreference.setValueIndex(iFindIndexOfValue);
        return false;
    }

    /* JADX INFO: renamed from: lambda$onResume$16$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7697x46dd0586(Preference preference) {
        Intent intent = new Intent("android.intent.action.RINGTONE_PICKER");
        intent.putExtra("android.intent.extra.ringtone.TYPE", 2);
        intent.putExtra("android.intent.extra.ringtone.SHOW_DEFAULT", true);
        intent.putExtra("android.intent.extra.ringtone.SHOW_SILENT", true);
        Uri uri = Settings.System.DEFAULT_NOTIFICATION_URI;
        intent.putExtra("android.intent.extra.ringtone.DEFAULT_URI", uri);
        String string = this.prefs.getString("settings_notification_ringtone", null);
        if (string != null) {
            if (string.length() == 0) {
                intent.putExtra("android.intent.extra.ringtone.EXISTING_URI", (Parcelable) null);
            } else {
                intent.putExtra("android.intent.extra.ringtone.EXISTING_URI", Uri.parse(string));
            }
        } else {
            intent.putExtra("android.intent.extra.ringtone.EXISTING_URI", uri);
        }
        startActivityForResult(intent, 100);
        return false;
    }

    /* JADX INFO: renamed from: lambda$onResume$17$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7698x80a7a765(EditTextPreference editTextPreference, Preference preference, Object obj) {
        String strValueOf = TextUtils.isEmpty(String.valueOf(obj)) ? "10" : String.valueOf(obj);
        editTextPreference.setSummary(strValueOf + " " + getString(R.string.minutes));
        this.prefs.edit().putString("settings_notification_snooze_delay", strValueOf).apply();
        return false;
    }

    /* JADX INFO: renamed from: lambda$onResume$18$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7699xba724944(Preference preference) {
        new MaterialDialog.Builder(getContext()).customView(R.layout.activity_changelog, false).positiveText(R.string.ok).build().show();
        return false;
    }

    /* JADX INFO: renamed from: lambda$onResume$20$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7702xeba6d44d(Preference preference) {
        new MaterialDialog.Builder(getContext()).content(R.string.reset_all_data_confirmation).positiveText(R.string.confirm).onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda18
            @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
            public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                this.f$0.m7700xf43ceb23(materialDialog, dialogAction);
            }
        }).build().show();
        return false;
    }

    /* JADX INFO: renamed from: lambda$onResume$19$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ void m7700xf43ceb23(MaterialDialog materialDialog, DialogAction dialogAction) {
        this.prefs.edit().clear().apply();
        StorageHelper.delete(getActivity(), getActivity().getDatabasePath("OrsozoxiDB").getAbsolutePath());
        StorageHelper.delete(getActivity(), StorageHelper.getAttachmentDir().getAbsolutePath());
        StorageHelper.delete(getActivity(), StorageHelper.getCacheDir(getActivity()).getAbsolutePath());
        SystemHelper.restartApp(getActivity().getApplicationContext(), NotesMainActivity.class);
    }

    /* JADX INFO: renamed from: lambda$onResume$22$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7703x5f3c180b(final SwitchPreference switchPreference, Preference preference, Object obj) {
        if (((Boolean) obj).booleanValue()) {
            PermissionsHelper.requestPermission(this, "android.permission.WRITE_EXTERNAL_STORAGE", R.string.permission_external_storage, getActivity().findViewById(R.id.crouton_handle), new OnPermissionRequestedListener() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda11
                @Override // it.orsozoxi.android.orsonotes.models.listeners.OnPermissionRequestedListener
                public final void onPermissionGranted() {
                    switchPreference.setChecked(true);
                }
            });
        } else {
            switchPreference.setChecked(false);
        }
        return false;
    }

    /* JADX INFO: renamed from: lambda$onResume$24$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ boolean m7705xd2d15bc9(Preference preference) {
        new MaterialDialog.Builder(getActivity()).content(getString(R.string.settings_tour_show_again_summary) + "?").positiveText(R.string.confirm).onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda21
            @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
            public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                this.f$0.m7704x9906b9ea(materialDialog, dialogAction);
            }
        }).build().show();
        return false;
    }

    /* JADX INFO: renamed from: lambda$onResume$23$it-orsozoxi-android-orsonotes-SettingsFragment, reason: not valid java name */
    /* synthetic */ void m7704x9906b9ea(MaterialDialog materialDialog, DialogAction dialogAction) {
        this.prefs.edit().putBoolean("pref_tour_complete", false).apply();
        SystemHelper.restartApp(getActivity().getApplicationContext(), NotesMainActivity.class);
    }

    private void importNotes(DocumentFileCompat documentFileCompat) {
        String[] list;
        if (documentFileCompat != null) {
            list = (String[]) ((List) Observable.from(documentFileCompat.listFiles()).map(new Func1() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda20
                @Override // rx.functions.Func1
                public final Object call(Object obj) {
                    return ((DocumentFileCompat) obj).getName();
                }
            }).toList().toBlocking().single()).toArray(new String[0]);
        } else {
            list = StorageHelper.getOrCreateExternalStoragePublicDir().list();
        }
        if (list == null || list.length == 0) {
            ((SettingsActivity) getActivity()).showMessage(R.string.no_backups_available, ONStyle.WARN);
            return;
        }
        List listAsList = Arrays.asList(list);
        Collections.reverse(listAsList);
        CharSequence[] charSequenceArr = new CharSequence[listAsList.size()];
        for (int i = 0; i < listAsList.size(); i++) {
            charSequenceArr[i] = (CharSequence) listAsList.get(i);
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(getActivity());
        builder.setTitle(R.string.data_import_message);
        builder.setItems(charSequenceArr, new AnonymousClass1(listAsList));
        builder.show();
    }

    /* JADX INFO: renamed from: it.orsozoxi.android.orsonotes.SettingsFragment$1, reason: invalid class name */
    class AnonymousClass1 implements DialogInterface.OnClickListener {
        final /* synthetic */ List val$backups;

        AnonymousClass1(List list) {
            this.val$backups = list;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(final DialogInterface dialogInterface, final int i) {
            String str;
            String str2;
            File backupDir = StorageHelper.getBackupDir(SettingsFragment.this.getContext(), (String) this.val$backups.get(i));
            long size = StorageHelper.getSize(backupDir) / 1024;
            if (size > 1024) {
                str = (size / 1024) + "Mb";
            } else {
                str = size + "Kb";
            }
            boolean zExists = new File(backupDir, StorageHelper.getSharedPreferencesFile(SettingsFragment.this.getActivity()).getName()).exists();
            StringBuilder sb = new StringBuilder();
            sb.append((String) this.val$backups.get(i));
            sb.append(" (");
            sb.append(str);
            if (zExists) {
                str2 = " " + SettingsFragment.this.getString(R.string.settings_included);
            } else {
                str2 = "";
            }
            sb.append(str2);
            sb.append(")");
            MaterialDialog.Builder builderPositiveText = new MaterialDialog.Builder(SettingsFragment.this.getActivity()).title(R.string.confirm_restoring_backup).content(sb.toString()).positiveText(R.string.confirm);
            final List list = this.val$backups;
            builderPositiveText.onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$1$$ExternalSyntheticLambda0
                @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
                public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                    this.f$0.m7711x95ecd47b(dialogInterface, list, i, materialDialog, dialogAction);
                }
            }).build().show();
        }

        /* JADX INFO: renamed from: lambda$onClick$0$it-orsozoxi-android-orsonotes-SettingsFragment$1, reason: not valid java name */
        /* synthetic */ void m7711x95ecd47b(DialogInterface dialogInterface, List list, int i, MaterialDialog materialDialog, DialogAction dialogAction) {
            dialogInterface.dismiss();
            Intent intent = new Intent(SettingsFragment.this.getActivity(), (Class<?>) DataBackupIntentService.class);
            intent.setAction("action_data_import");
            intent.putExtra("backup_name", (String) list.get(i));
            SettingsFragment.this.getActivity().startService(intent);
        }
    }

    private DocumentFileCompat scopedStorageFolderChoosen() throws ExternalStorageProviderException {
        try {
            DocumentFileCompat documentFileCompatFromTreeUri = DocumentFileCompat.INSTANCE.fromTreeUri(getContext(), Uri.parse(this.prefs.getString("backup_folder", null)));
            if (documentFileCompatFromTreeUri != null && documentFileCompatFromTreeUri.canWrite()) {
                return documentFileCompatFromTreeUri;
            }
            throw new ExternalStorageProviderException("Can't write into " + documentFileCompatFromTreeUri);
        } catch (IllegalArgumentException | NullPointerException | SecurityException e) {
            throw new ExternalStorageProviderException(e);
        }
    }

    private void export() {
        View viewInflate = getActivity().getLayoutInflater().inflate(R.layout.dialog_backup_layout, (ViewGroup) null);
        String[] list = StorageHelper.getOrCreateExternalStoragePublicDir().list();
        final List listAsList = ArrayUtils.isEmpty(list) ? Collections.EMPTY_LIST : Arrays.asList(list);
        String str = new SimpleDateFormat("yyyy.MM.dd-HH.mm").format(Calendar.getInstance().getTime());
        final EditText editText = (EditText) viewInflate.findViewById(R.id.export_file_name);
        final TextView textView = (TextView) viewInflate.findViewById(R.id.backup_existing);
        editText.setHint(str);
        editText.addTextChangedListener(new TextWatcher() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment.2
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                if (listAsList.contains(editable.toString())) {
                    textView.setText(R.string.backup_existing);
                } else {
                    textView.setText("");
                }
            }
        });
        new MaterialDialog.Builder(getActivity()).title(R.string.data_export_message).customView(viewInflate, false).positiveText(R.string.confirm).onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.SettingsFragment$$ExternalSyntheticLambda19
            @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
            public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                EditText editText2 = editText;
                BackupHelper.startBackupService(TextUtils.isEmpty(editText2.getText().toString()) ? editText2.getHint().toString() : editText2.getText().toString());
            }
        }).build().show();
    }

    @Override // androidx.preference.PreferenceFragmentCompat, androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
    }

    private void startIntentForScopedStorage(int i) {
        startActivityForResult(new Intent("android.intent.action.OPEN_DOCUMENT_TREE"), i);
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        if (i2 == -1) {
            if (i == 0) {
                String path = FileHelper.getPath(getActivity(), intent.getData());
                Intent intent2 = new Intent(getActivity(), (Class<?>) DataBackupIntentService.class);
                intent2.setAction("action_data_import_springpad");
                intent2.putExtra("extra_springpad_backup", path);
                getActivity().startService(intent2);
                return;
            }
            if (i == 100) {
                Uri uri = (Uri) intent.getParcelableExtra("android.intent.extra.ringtone.PICKED_URI");
                this.prefs.edit().putString("settings_notification_ringtone", uri == null ? null : uri.toString()).apply();
            } else if (i == 200) {
                BackupHelper.saveScopedStorageUriInPreferences(intent);
                export();
            } else {
                if (i == 210) {
                    importNotes(BackupHelper.saveScopedStorageUriInPreferences(intent));
                    return;
                }
                LogDelegate.e("Wrong element choosen: " + i);
            }
        }
    }
}
