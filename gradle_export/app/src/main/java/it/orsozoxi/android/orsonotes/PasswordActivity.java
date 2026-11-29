package it.orsozoxi.android.orsonotes;

import android.os.Bundle;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import androidx.activity.OnBackPressedCallback;
import androidx.autofill.HintConstants;
import com.afollestad.materialdialogs.DialogAction;
import com.afollestad.materialdialogs.MaterialDialog;
import de.greenrobot.event.EventBus;
import de.keyboardsurfer.android.widget.crouton.Crouton;
import de.keyboardsurfer.android.widget.crouton.LifecycleCallback;
import it.orsozoxi.android.orsonotes.async.bus.PasswordRemovedEvent;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import it.orsozoxi.android.orsonotes.models.Note;
import it.orsozoxi.android.orsonotes.models.ONStyle;
import it.orsozoxi.android.orsonotes.models.PasswordValidator;
import it.orsozoxi.android.orsonotes.utils.PasswordHelper;
import it.orsozoxi.android.orsonotes.utils.Security;
import rx.Observable;
import rx.android.schedulers.AndroidSchedulers;
import rx.functions.Action0;
import rx.functions.Action1;
import rx.schedulers.Schedulers;

/* JADX INFO: loaded from: classes5.dex */
public class PasswordActivity extends BaseActivity {
    private EditText answer;
    private EditText answerCheck;
    private ViewGroup croutonHandle;
    private PasswordActivity mActivity;
    private EditText password;
    private EditText passwordCheck;
    private EditText question;

    @Override // it.orsozoxi.android.orsonotes.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        int i = (int) (((double) displayMetrics.widthPixels) * 0.8d);
        int i2 = (int) (((double) displayMetrics.heightPixels) * 0.8d);
        setContentView(R.layout.activity_password);
        getWindow().setLayout(i, i2);
        this.mActivity = this;
        setActionBarTitle(getString(R.string.title_activity_password));
        getOnBackPressedDispatcher().addCallback(this, new OnBackPressedCallback(true) { // from class: it.orsozoxi.android.orsonotes.PasswordActivity.1
            @Override // androidx.activity.OnBackPressedCallback
            public void handleOnBackPressed() {
                PasswordActivity.this.setResult(-1);
                PasswordActivity.this.finish();
            }
        });
        initViews();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        EventBus.getDefault().register(this, 1);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onStop() {
        super.onStop();
        EventBus.getDefault().unregister(this);
    }

    private void initViews() {
        this.croutonHandle = (ViewGroup) findViewById(R.id.crouton_handle);
        this.password = (EditText) findViewById(R.id.password);
        this.passwordCheck = (EditText) findViewById(R.id.password_check);
        this.question = (EditText) findViewById(R.id.question);
        this.answer = (EditText) findViewById(R.id.answer);
        this.answerCheck = (EditText) findViewById(R.id.answer_check);
        findViewById(R.id.password_remove).setOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.PasswordActivity$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m7682xa994e58f(view);
            }
        });
        findViewById(R.id.password_confirm).setOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.PasswordActivity$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m7684x1d2a294d(view);
            }
        });
        findViewById(R.id.password_forgotten).setOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.PasswordActivity$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m7685x56f4cb2c(view);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$initViews$1$it-orsozoxi-android-orsonotes-PasswordActivity, reason: not valid java name */
    /* synthetic */ void m7682xa994e58f(View view) {
        if (this.prefs.getString(HintConstants.AUTOFILL_HINT_PASSWORD, null) != null) {
            PasswordHelper.requestPassword(this.mActivity, new PasswordValidator() { // from class: it.orsozoxi.android.orsonotes.PasswordActivity$$ExternalSyntheticLambda4
                @Override // it.orsozoxi.android.orsonotes.models.PasswordValidator
                public final void onPasswordValidated(PasswordValidator.Result result) {
                    this.f$0.m7681x6fca43b0(result);
                }
            });
        } else {
            PasswordHelper.removePassword();
        }
    }

    /* JADX INFO: renamed from: lambda$initViews$0$it-orsozoxi-android-orsonotes-PasswordActivity, reason: not valid java name */
    /* synthetic */ void m7681x6fca43b0(PasswordValidator.Result result) {
        if (result.equals(PasswordValidator.Result.SUCCEED)) {
            updatePassword(null, null, null);
        }
    }

    /* JADX INFO: renamed from: lambda$initViews$3$it-orsozoxi-android-orsonotes-PasswordActivity, reason: not valid java name */
    /* synthetic */ void m7684x1d2a294d(View view) {
        if (checkData()) {
            final String string = this.password.getText().toString();
            final String string2 = this.question.getText().toString();
            final String string3 = this.answer.getText().toString();
            if (this.prefs.getString(HintConstants.AUTOFILL_HINT_PASSWORD, null) != null) {
                PasswordHelper.requestPassword(this.mActivity, new PasswordValidator() { // from class: it.orsozoxi.android.orsonotes.PasswordActivity$$ExternalSyntheticLambda5
                    @Override // it.orsozoxi.android.orsonotes.models.PasswordValidator
                    public final void onPasswordValidated(PasswordValidator.Result result) {
                        this.f$0.m7683xe35f876e(string, string2, string3, result);
                    }
                });
            } else {
                updatePassword(string, string2, string3);
            }
        }
    }

    /* JADX INFO: renamed from: lambda$initViews$2$it-orsozoxi-android-orsonotes-PasswordActivity, reason: not valid java name */
    /* synthetic */ void m7683xe35f876e(String str, String str2, String str3, PasswordValidator.Result result) {
        if (result.equals(PasswordValidator.Result.SUCCEED)) {
            updatePassword(str, str2, str3);
        }
    }

    /* JADX INFO: renamed from: lambda$initViews$4$it-orsozoxi-android-orsonotes-PasswordActivity, reason: not valid java name */
    /* synthetic */ void m7685x56f4cb2c(View view) {
        if (this.prefs.getString(HintConstants.AUTOFILL_HINT_PASSWORD, "").length() == 0) {
            Crouton.makeText(this.mActivity, R.string.password_not_set, ONStyle.WARN, this.croutonHandle).show();
        } else {
            PasswordHelper.resetPassword(this);
        }
    }

    public void onEvent(PasswordRemovedEvent passwordRemovedEvent) {
        this.passwordCheck.setText("");
        this.password.setText("");
        this.question.setText("");
        this.answer.setText("");
        this.answerCheck.setText("");
        Crouton croutonMakeText = Crouton.makeText(this.mActivity, R.string.password_successfully_removed, ONStyle.ALERT, this.croutonHandle);
        croutonMakeText.setLifecycleCallback(new LifecycleCallback() { // from class: it.orsozoxi.android.orsonotes.PasswordActivity.2
            @Override // de.keyboardsurfer.android.widget.crouton.LifecycleCallback
            public void onDisplayed() {
            }

            @Override // de.keyboardsurfer.android.widget.crouton.LifecycleCallback
            public void onRemoved() {
                PasswordActivity.this.getOnBackPressedDispatcher().onBackPressed();
            }
        });
        croutonMakeText.show();
    }

    private void updatePassword(final String str, final String str2, final String str3) {
        if (str == null) {
            if (this.prefs.getString(HintConstants.AUTOFILL_HINT_PASSWORD, "").length() == 0) {
                Crouton.makeText(this.mActivity, R.string.password_not_set, ONStyle.WARN, this.croutonHandle).show();
                return;
            } else {
                new MaterialDialog.Builder(this.mActivity).content(R.string.agree_unlocking_all_notes).positiveText(R.string.ok).onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.PasswordActivity$$ExternalSyntheticLambda0
                    @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
                    public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                        PasswordHelper.removePassword();
                    }
                }).build().show();
                return;
            }
        }
        if (str.length() == 0) {
            Crouton.makeText(this.mActivity, R.string.empty_password, ONStyle.WARN, this.croutonHandle).show();
        } else {
            Observable.from(DbHelper.getInstance().getNotesWithLock(true)).subscribeOn(Schedulers.newThread()).observeOn(AndroidSchedulers.mainThread()).doOnSubscribe(new Action0() { // from class: it.orsozoxi.android.orsonotes.PasswordActivity$$ExternalSyntheticLambda1
                @Override // rx.functions.Action0
                public final void call() {
                    this.f$0.m7686x1afbc48a(str, str2, str3);
                }
            }).doOnNext(new Action1() { // from class: it.orsozoxi.android.orsonotes.PasswordActivity$$ExternalSyntheticLambda2
                @Override // rx.functions.Action1
                public final void call(Object obj) {
                    DbHelper.getInstance().updateNote((Note) obj, false);
                }
            }).doOnCompleted(new Action0() { // from class: it.orsozoxi.android.orsonotes.PasswordActivity$$ExternalSyntheticLambda3
                @Override // rx.functions.Action0
                public final void call() {
                    this.f$0.m7687x8e910848();
                }
            }).subscribe();
        }
    }

    /* JADX INFO: renamed from: lambda$updatePassword$6$it-orsozoxi-android-orsonotes-PasswordActivity, reason: not valid java name */
    /* synthetic */ void m7686x1afbc48a(String str, String str2, String str3) {
        this.prefs.edit().putString(HintConstants.AUTOFILL_HINT_PASSWORD, Security.md5(str)).putString("password_question", str2).putString("password_answer", Security.md5(str3)).commit();
    }

    /* JADX INFO: renamed from: lambda$updatePassword$8$it-orsozoxi-android-orsonotes-PasswordActivity, reason: not valid java name */
    /* synthetic */ void m7687x8e910848() {
        Crouton croutonMakeText = Crouton.makeText(this.mActivity, R.string.password_successfully_changed, ONStyle.CONFIRM, this.croutonHandle);
        croutonMakeText.setLifecycleCallback(new LifecycleCallback() { // from class: it.orsozoxi.android.orsonotes.PasswordActivity.3
            @Override // de.keyboardsurfer.android.widget.crouton.LifecycleCallback
            public void onDisplayed() {
            }

            @Override // de.keyboardsurfer.android.widget.crouton.LifecycleCallback
            public void onRemoved() {
                PasswordActivity.this.getOnBackPressedDispatcher().onBackPressed();
            }
        });
        croutonMakeText.show();
    }

    private boolean checkData() {
        if (this.password.getText().length() == this.passwordCheck.getText().length() && this.passwordCheck.getText().length() == 0) {
            return true;
        }
        boolean z = this.password.getText().toString().length() > 0;
        boolean z2 = this.passwordCheck.getText().toString().length() > 0 && this.password.getText().toString().equals(this.passwordCheck.getText().toString());
        boolean z3 = this.question.getText().toString().length() > 0;
        boolean z4 = this.answer.getText().toString().length() > 0;
        boolean z5 = this.answerCheck.getText().toString().length() > 0 && this.answer.getText().toString().equals(this.answerCheck.getText().toString());
        if (z && z2 && z3 && z4 && z5) {
            return true;
        }
        if (!z) {
            this.password.setError(getString(R.string.settings_password_not_matching));
        }
        if (!z2) {
            this.passwordCheck.setError(getString(R.string.settings_password_not_matching));
        }
        if (!z3) {
            this.question.setError(getString(R.string.settings_password_question));
        }
        if (!z4) {
            this.answer.setError(getString(R.string.settings_answer_not_matching));
        }
        if (!z5) {
            this.answerCheck.setError(getString(R.string.settings_answer_not_matching));
        }
        return false;
    }
}
