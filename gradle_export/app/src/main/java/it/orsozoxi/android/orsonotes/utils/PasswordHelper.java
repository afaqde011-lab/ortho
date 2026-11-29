package it.orsozoxi.android.orsonotes.utils;

import android.app.Activity;
import android.content.DialogInterface;
import android.os.Handler;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.TextView;
import androidx.autofill.HintConstants;
import com.afollestad.materialdialogs.DialogAction;
import com.afollestad.materialdialogs.MaterialDialog;
import de.greenrobot.event.EventBus;
import it.orsozoxi.android.orsonotes.OrsoNotes;
import it.orsozoxi.android.orsonotes.R;
import it.orsozoxi.android.orsonotes.async.bus.PasswordRemovedEvent;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import it.orsozoxi.android.orsonotes.models.Note;
import it.orsozoxi.android.orsonotes.models.PasswordValidator;
import rx.Observable;
import rx.android.schedulers.AndroidSchedulers;
import rx.functions.Action0;
import rx.functions.Action1;
import rx.schedulers.Schedulers;

/* JADX INFO: loaded from: classes5.dex */
public abstract class PasswordHelper {
    public static void requestPassword(final Activity activity, final PasswordValidator passwordValidator) {
        View viewInflate = activity.getLayoutInflater().inflate(R.layout.password_request_dialog_layout, (ViewGroup) null);
        final EditText editText = (EditText) viewInflate.findViewById(R.id.password_request);
        final MaterialDialog materialDialogBuild = new MaterialDialog.Builder(activity).autoDismiss(false).title(R.string.insert_security_password).customView(viewInflate, false).positiveText(R.string.ok).positiveColorRes(R.color.colorPrimary).onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.utils.PasswordHelper$$ExternalSyntheticLambda0
            @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
            public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                PasswordHelper.lambda$requestPassword$0(activity, editText, passwordValidator, materialDialog, dialogAction);
            }
        }).neutralText(activity.getResources().getString(R.string.password_forgot)).onNeutral(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.utils.PasswordHelper$$ExternalSyntheticLambda1
            @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
            public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                PasswordHelper.lambda$requestPassword$1(activity, passwordValidator, materialDialog, dialogAction);
            }
        }).build();
        materialDialogBuild.setOnCancelListener(new DialogInterface.OnCancelListener() { // from class: it.orsozoxi.android.orsonotes.utils.PasswordHelper$$ExternalSyntheticLambda2
            @Override // android.content.DialogInterface.OnCancelListener
            public final void onCancel(DialogInterface dialogInterface) {
                PasswordHelper.lambda$requestPassword$2(editText, passwordValidator, dialogInterface);
            }
        });
        editText.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: it.orsozoxi.android.orsonotes.utils.PasswordHelper$$ExternalSyntheticLambda3
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return PasswordHelper.lambda$requestPassword$3(materialDialogBuild, textView, i, keyEvent);
            }
        });
        materialDialogBuild.show();
        new Handler().postDelayed(new Runnable() { // from class: it.orsozoxi.android.orsonotes.utils.PasswordHelper$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                KeyboardUtils.showKeyboard(editText);
            }
        }, 100L);
    }

    static /* synthetic */ void lambda$requestPassword$0(Activity activity, EditText editText, PasswordValidator passwordValidator, MaterialDialog materialDialog, DialogAction dialogAction) {
        boolean zEquals;
        String string = activity.getSharedPreferences(Constants.PREFS_NAME, 4).getString(HintConstants.AUTOFILL_HINT_PASSWORD, "");
        if (string.equals("")) {
            editText.getText().toString();
            removePassword();
            zEquals = true;
        } else {
            zEquals = Security.md5(editText.getText().toString()).equals(string);
        }
        if (zEquals) {
            KeyboardUtils.hideKeyboard(editText);
            materialDialog.dismiss();
            passwordValidator.onPasswordValidated(PasswordValidator.Result.SUCCEED);
            return;
        }
        editText.setError(activity.getString(R.string.wrong_password));
    }

    static /* synthetic */ void lambda$requestPassword$1(Activity activity, PasswordValidator passwordValidator, MaterialDialog materialDialog, DialogAction dialogAction) {
        resetPassword(activity);
        passwordValidator.onPasswordValidated(PasswordValidator.Result.RESTORE);
        materialDialog.dismiss();
    }

    static /* synthetic */ void lambda$requestPassword$2(EditText editText, PasswordValidator passwordValidator, DialogInterface dialogInterface) {
        KeyboardUtils.hideKeyboard(editText);
        dialogInterface.dismiss();
        passwordValidator.onPasswordValidated(PasswordValidator.Result.FAIL);
    }

    static /* synthetic */ boolean lambda$requestPassword$3(MaterialDialog materialDialog, TextView textView, int i, KeyEvent keyEvent) {
        if (i != 6) {
            return false;
        }
        materialDialog.getActionButton(DialogAction.POSITIVE).callOnClick();
        return true;
    }

    public static void resetPassword(final Activity activity) {
        View viewInflate = activity.getLayoutInflater().inflate(R.layout.password_reset_dialog_layout, (ViewGroup) null);
        final EditText editText = (EditText) viewInflate.findViewById(R.id.reset_password_answer);
        final MaterialDialog materialDialogBuild = new MaterialDialog.Builder(activity).title(OrsoNotes.getSharedPreferences().getString("password_question", "")).customView(viewInflate, false).autoDismiss(false).contentColorRes(R.color.text_color).positiveText(R.string.ok).onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.utils.PasswordHelper$$ExternalSyntheticLambda5
            @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
            public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                PasswordHelper.lambda$resetPassword$5(editText, activity, materialDialog, dialogAction);
            }
        }).build();
        materialDialogBuild.show();
        editText.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: it.orsozoxi.android.orsonotes.utils.PasswordHelper$$ExternalSyntheticLambda6
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return PasswordHelper.lambda$resetPassword$6(materialDialogBuild, textView, i, keyEvent);
            }
        });
        new Handler().postDelayed(new Runnable() { // from class: it.orsozoxi.android.orsonotes.utils.PasswordHelper$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                KeyboardUtils.showKeyboard(editText);
            }
        }, 100L);
    }

    static /* synthetic */ void lambda$resetPassword$5(EditText editText, Activity activity, MaterialDialog materialDialog, DialogAction dialogAction) {
        if (Security.md5(editText.getText().toString()).equals(OrsoNotes.getSharedPreferences().getString("password_answer", ""))) {
            materialDialog.dismiss();
            removePassword();
        } else {
            editText.setError(activity.getString(R.string.wrong_answer));
        }
    }

    static /* synthetic */ boolean lambda$resetPassword$6(MaterialDialog materialDialog, TextView textView, int i, KeyEvent keyEvent) {
        if (i != 6) {
            return false;
        }
        materialDialog.getActionButton(DialogAction.POSITIVE).callOnClick();
        return true;
    }

    public static void removePassword() {
        Observable.from(DbHelper.getInstance().getNotesWithLock(true)).subscribeOn(Schedulers.newThread()).observeOn(AndroidSchedulers.mainThread()).doOnNext(new Action1() { // from class: it.orsozoxi.android.orsonotes.utils.PasswordHelper$$ExternalSyntheticLambda8
            @Override // rx.functions.Action1
            public final void call(Object obj) {
                PasswordHelper.lambda$removePassword$8((Note) obj);
            }
        }).doOnCompleted(new Action0() { // from class: it.orsozoxi.android.orsonotes.utils.PasswordHelper$$ExternalSyntheticLambda9
            @Override // rx.functions.Action0
            public final void call() {
                PasswordHelper.lambda$removePassword$9();
            }
        }).subscribe();
    }

    static /* synthetic */ void lambda$removePassword$8(Note note) {
        note.setLocked(Boolean.FALSE);
        DbHelper.getInstance().updateNote(note, false);
    }

    static /* synthetic */ void lambda$removePassword$9() {
        OrsoNotes.getSharedPreferences().edit().remove(HintConstants.AUTOFILL_HINT_PASSWORD).remove("password_question").remove("password_answer").remove("settings_password_access").apply();
        EventBus.getDefault().post(new PasswordRemovedEvent());
    }
}
