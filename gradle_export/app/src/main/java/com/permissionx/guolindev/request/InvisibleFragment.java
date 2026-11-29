package com.permissionx.guolindev.request;

import android.app.Dialog;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;
import androidx.activity.result.ActivityResult;
import androidx.activity.result.ActivityResultCallback;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.fragment.app.Fragment;
import com.facebook.internal.NativeProtocol;
import com.permissionx.guolindev.PermissionX;
import com.permissionx.guolindev.callback.ExplainReasonCallback;
import com.permissionx.guolindev.callback.ExplainReasonCallbackWithBeforeParam;
import com.permissionx.guolindev.callback.ForwardToSettingsCallback;
import java.util.ArrayList;
import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: InvisibleFragment.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000`\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u0011\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\b\b\n\u0002\u0010$\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\"\n\u0002\b\u0003\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0017\u001a\u00020\u0018H\u0002J\u0006\u0010\u0019\u001a\u00020\u001aJ\b\u0010\u001b\u001a\u00020\u001aH\u0016J\u0010\u0010\u001c\u001a\u00020\u001a2\u0006\u0010\u001d\u001a\u00020\u0018H\u0002J\u0010\u0010\u001e\u001a\u00020\u001a2\u0006\u0010\u001d\u001a\u00020\u0018H\u0002J\b\u0010\u001f\u001a\u00020\u001aH\u0002J\b\u0010 \u001a\u00020\u001aH\u0002J\u001c\u0010!\u001a\u00020\u001a2\u0012\u0010\"\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\u00180#H\u0002J\b\u0010$\u001a\u00020\u001aH\u0002J\b\u0010%\u001a\u00020\u001aH\u0002J\b\u0010&\u001a\u00020\u001aH\u0002J\u0016\u0010'\u001a\u00020\u001a2\f\u0010(\u001a\b\u0012\u0004\u0012\u00020\u001a0)H\u0002J\u0016\u0010*\u001a\u00020\u001a2\u0006\u0010+\u001a\u00020\n2\u0006\u0010,\u001a\u00020\u0016J\u0016\u0010-\u001a\u00020\u001a2\u0006\u0010+\u001a\u00020\n2\u0006\u0010,\u001a\u00020\u0016J\u0016\u0010.\u001a\u00020\u001a2\u0006\u0010+\u001a\u00020\n2\u0006\u0010,\u001a\u00020\u0016J\u0018\u0010/\u001a\u00020\u001a2\u0006\u0010+\u001a\u00020\n2\u0006\u0010,\u001a\u00020\u0016H\u0007J\u0016\u00100\u001a\u00020\u001a2\u0006\u0010+\u001a\u00020\n2\u0006\u0010,\u001a\u00020\u0016J$\u00101\u001a\u00020\u001a2\u0006\u0010+\u001a\u00020\n2\f\u00102\u001a\b\u0012\u0004\u0012\u00020\f032\u0006\u0010,\u001a\u00020\u0016J\u0016\u00104\u001a\u00020\u001a2\u0006\u0010+\u001a\u00020\n2\u0006\u0010,\u001a\u00020\u0016J\u0016\u00105\u001a\u00020\u001a2\u0006\u0010+\u001a\u00020\n2\u0006\u0010,\u001a\u00020\u0016R\u001c\u0010\u0003\u001a\u0010\u0012\f\u0012\n \u0006*\u0004\u0018\u00010\u00050\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082.¢\u0006\u0002\n\u0000R\u001c\u0010\u000b\u001a\u0010\u0012\f\u0012\n \u0006*\u0004\u0018\u00010\f0\f0\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\r\u001a\u0010\u0012\f\u0012\n \u0006*\u0004\u0018\u00010\f0\f0\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u000e\u001a\u0010\u0012\f\u0012\n \u0006*\u0004\u0018\u00010\u00050\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u000f\u001a\u0010\u0012\f\u0012\n \u0006*\u0004\u0018\u00010\u00050\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R(\u0010\u0010\u001a\u001c\u0012\u0018\u0012\u0016\u0012\u0004\u0012\u00020\f \u0006*\n\u0012\u0004\u0012\u00020\f\u0018\u00010\u00110\u00110\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u0012\u001a\u0010\u0012\f\u0012\n \u0006*\u0004\u0018\u00010\u00050\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u0013\u001a\u0010\u0012\f\u0012\n \u0006*\u0004\u0018\u00010\u00050\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u0014\u001a\u0010\u0012\f\u0012\n \u0006*\u0004\u0018\u00010\u00050\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082.¢\u0006\u0002\n\u0000¨\u00066"}, d2 = {"Lcom/permissionx/guolindev/request/InvisibleFragment;", "Landroidx/fragment/app/Fragment;", "()V", "forwardToSettingsLauncher", "Landroidx/activity/result/ActivityResultLauncher;", "Landroid/content/Intent;", "kotlin.jvm.PlatformType", "handler", "Landroid/os/Handler;", "pb", "Lcom/permissionx/guolindev/request/PermissionBuilder;", "requestBackgroundLocationLauncher", "", "requestBodySensorsBackgroundLauncher", "requestInstallPackagesLauncher", "requestManageExternalStorageLauncher", "requestNormalPermissionLauncher", "", "requestNotificationLauncher", "requestSystemAlertWindowLauncher", "requestWriteSettingsLauncher", "task", "Lcom/permissionx/guolindev/request/ChainTask;", "checkForGC", "", "forwardToSettings", "", "onDestroy", "onRequestBackgroundLocationPermissionResult", "granted", "onRequestBodySensorsBackgroundPermissionResult", "onRequestInstallPackagesPermissionResult", "onRequestManageExternalStoragePermissionResult", "onRequestNormalPermissionsResult", "grantResults", "", "onRequestNotificationPermissionResult", "onRequestSystemAlertWindowPermissionResult", "onRequestWriteSettingsPermissionResult", "postForResult", "callback", "Lkotlin/Function0;", "requestAccessBackgroundLocationPermissionNow", "permissionBuilder", "chainTask", "requestBodySensorsBackgroundPermissionNow", "requestInstallPackagesPermissionNow", "requestManageExternalStoragePermissionNow", "requestNotificationPermissionNow", "requestNow", NativeProtocol.RESULT_ARGS_PERMISSIONS, "", "requestSystemAlertWindowPermissionNow", "requestWriteSettingsPermissionNow", "permissionx_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class InvisibleFragment extends Fragment {
    private final ActivityResultLauncher<Intent> forwardToSettingsLauncher;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private PermissionBuilder pb;
    private final ActivityResultLauncher<String> requestBackgroundLocationLauncher;
    private final ActivityResultLauncher<String> requestBodySensorsBackgroundLauncher;
    private final ActivityResultLauncher<Intent> requestInstallPackagesLauncher;
    private final ActivityResultLauncher<Intent> requestManageExternalStorageLauncher;
    private final ActivityResultLauncher<String[]> requestNormalPermissionLauncher;
    private final ActivityResultLauncher<Intent> requestNotificationLauncher;
    private final ActivityResultLauncher<Intent> requestSystemAlertWindowLauncher;
    private final ActivityResultLauncher<Intent> requestWriteSettingsLauncher;
    private ChainTask task;

    public InvisibleFragment() {
        ActivityResultLauncher<String[]> activityResultLauncherRegisterForActivityResult = registerForActivityResult(new ActivityResultContracts.RequestMultiplePermissions(), new ActivityResultCallback() { // from class: com.permissionx.guolindev.request.InvisibleFragment$$ExternalSyntheticLambda2
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                InvisibleFragment.requestNormalPermissionLauncher$lambda$0(this.f$0, (Map) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult, "registerForActivityResult(...)");
        this.requestNormalPermissionLauncher = activityResultLauncherRegisterForActivityResult;
        ActivityResultLauncher<String> activityResultLauncherRegisterForActivityResult2 = registerForActivityResult(new ActivityResultContracts.RequestPermission(), new ActivityResultCallback() { // from class: com.permissionx.guolindev.request.InvisibleFragment$$ExternalSyntheticLambda3
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                InvisibleFragment.requestBackgroundLocationLauncher$lambda$1(this.f$0, (Boolean) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult2, "registerForActivityResult(...)");
        this.requestBackgroundLocationLauncher = activityResultLauncherRegisterForActivityResult2;
        ActivityResultLauncher<Intent> activityResultLauncherRegisterForActivityResult3 = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(), new ActivityResultCallback() { // from class: com.permissionx.guolindev.request.InvisibleFragment$$ExternalSyntheticLambda4
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                InvisibleFragment.requestSystemAlertWindowLauncher$lambda$2(this.f$0, (ActivityResult) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult3, "registerForActivityResult(...)");
        this.requestSystemAlertWindowLauncher = activityResultLauncherRegisterForActivityResult3;
        ActivityResultLauncher<Intent> activityResultLauncherRegisterForActivityResult4 = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(), new ActivityResultCallback() { // from class: com.permissionx.guolindev.request.InvisibleFragment$$ExternalSyntheticLambda5
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                InvisibleFragment.requestWriteSettingsLauncher$lambda$3(this.f$0, (ActivityResult) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult4, "registerForActivityResult(...)");
        this.requestWriteSettingsLauncher = activityResultLauncherRegisterForActivityResult4;
        ActivityResultLauncher<Intent> activityResultLauncherRegisterForActivityResult5 = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(), new ActivityResultCallback() { // from class: com.permissionx.guolindev.request.InvisibleFragment$$ExternalSyntheticLambda6
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                InvisibleFragment.requestManageExternalStorageLauncher$lambda$4(this.f$0, (ActivityResult) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult5, "registerForActivityResult(...)");
        this.requestManageExternalStorageLauncher = activityResultLauncherRegisterForActivityResult5;
        ActivityResultLauncher<Intent> activityResultLauncherRegisterForActivityResult6 = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(), new ActivityResultCallback() { // from class: com.permissionx.guolindev.request.InvisibleFragment$$ExternalSyntheticLambda7
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                InvisibleFragment.requestInstallPackagesLauncher$lambda$5(this.f$0, (ActivityResult) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult6, "registerForActivityResult(...)");
        this.requestInstallPackagesLauncher = activityResultLauncherRegisterForActivityResult6;
        ActivityResultLauncher<Intent> activityResultLauncherRegisterForActivityResult7 = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(), new ActivityResultCallback() { // from class: com.permissionx.guolindev.request.InvisibleFragment$$ExternalSyntheticLambda8
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                InvisibleFragment.requestNotificationLauncher$lambda$6(this.f$0, (ActivityResult) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult7, "registerForActivityResult(...)");
        this.requestNotificationLauncher = activityResultLauncherRegisterForActivityResult7;
        ActivityResultLauncher<String> activityResultLauncherRegisterForActivityResult8 = registerForActivityResult(new ActivityResultContracts.RequestPermission(), new ActivityResultCallback() { // from class: com.permissionx.guolindev.request.InvisibleFragment$$ExternalSyntheticLambda9
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                InvisibleFragment.requestBodySensorsBackgroundLauncher$lambda$7(this.f$0, (Boolean) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult8, "registerForActivityResult(...)");
        this.requestBodySensorsBackgroundLauncher = activityResultLauncherRegisterForActivityResult8;
        ActivityResultLauncher<Intent> activityResultLauncherRegisterForActivityResult9 = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(), new ActivityResultCallback() { // from class: com.permissionx.guolindev.request.InvisibleFragment$$ExternalSyntheticLambda0
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Object obj) {
                InvisibleFragment.forwardToSettingsLauncher$lambda$8(this.f$0, (ActivityResult) obj);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult9, "registerForActivityResult(...)");
        this.forwardToSettingsLauncher = activityResultLauncherRegisterForActivityResult9;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void requestNormalPermissionLauncher$lambda$0(final InvisibleFragment this$0, final Map map) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.postForResult(new Function0<Unit>() { // from class: com.permissionx.guolindev.request.InvisibleFragment$requestNormalPermissionLauncher$1$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
            }

            @Override // kotlin.jvm.functions.Function0
            public /* bridge */ /* synthetic */ Unit invoke() {
                invoke2();
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2() {
                InvisibleFragment invisibleFragment = this.this$0;
                Map<String, Boolean> grantResults = map;
                Intrinsics.checkNotNullExpressionValue(grantResults, "$grantResults");
                invisibleFragment.onRequestNormalPermissionsResult(grantResults);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void requestBackgroundLocationLauncher$lambda$1(final InvisibleFragment this$0, final Boolean bool) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.postForResult(new Function0<Unit>() { // from class: com.permissionx.guolindev.request.InvisibleFragment$requestBackgroundLocationLauncher$1$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
            }

            @Override // kotlin.jvm.functions.Function0
            public /* bridge */ /* synthetic */ Unit invoke() {
                invoke2();
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2() {
                InvisibleFragment invisibleFragment = this.this$0;
                Boolean granted = bool;
                Intrinsics.checkNotNullExpressionValue(granted, "$granted");
                invisibleFragment.onRequestBackgroundLocationPermissionResult(granted.booleanValue());
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void requestSystemAlertWindowLauncher$lambda$2(final InvisibleFragment this$0, ActivityResult activityResult) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.postForResult(new Function0<Unit>() { // from class: com.permissionx.guolindev.request.InvisibleFragment$requestSystemAlertWindowLauncher$1$1
            {
                super(0);
            }

            @Override // kotlin.jvm.functions.Function0
            public /* bridge */ /* synthetic */ Unit invoke() {
                invoke2();
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2() {
                this.this$0.onRequestSystemAlertWindowPermissionResult();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void requestWriteSettingsLauncher$lambda$3(final InvisibleFragment this$0, ActivityResult activityResult) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.postForResult(new Function0<Unit>() { // from class: com.permissionx.guolindev.request.InvisibleFragment$requestWriteSettingsLauncher$1$1
            {
                super(0);
            }

            @Override // kotlin.jvm.functions.Function0
            public /* bridge */ /* synthetic */ Unit invoke() {
                invoke2();
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2() {
                this.this$0.onRequestWriteSettingsPermissionResult();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void requestManageExternalStorageLauncher$lambda$4(final InvisibleFragment this$0, ActivityResult activityResult) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.postForResult(new Function0<Unit>() { // from class: com.permissionx.guolindev.request.InvisibleFragment$requestManageExternalStorageLauncher$1$1
            {
                super(0);
            }

            @Override // kotlin.jvm.functions.Function0
            public /* bridge */ /* synthetic */ Unit invoke() {
                invoke2();
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2() {
                this.this$0.onRequestManageExternalStoragePermissionResult();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void requestInstallPackagesLauncher$lambda$5(final InvisibleFragment this$0, ActivityResult activityResult) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.postForResult(new Function0<Unit>() { // from class: com.permissionx.guolindev.request.InvisibleFragment$requestInstallPackagesLauncher$1$1
            {
                super(0);
            }

            @Override // kotlin.jvm.functions.Function0
            public /* bridge */ /* synthetic */ Unit invoke() {
                invoke2();
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2() {
                this.this$0.onRequestInstallPackagesPermissionResult();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void requestNotificationLauncher$lambda$6(final InvisibleFragment this$0, ActivityResult activityResult) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.postForResult(new Function0<Unit>() { // from class: com.permissionx.guolindev.request.InvisibleFragment$requestNotificationLauncher$1$1
            {
                super(0);
            }

            @Override // kotlin.jvm.functions.Function0
            public /* bridge */ /* synthetic */ Unit invoke() {
                invoke2();
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2() {
                this.this$0.onRequestNotificationPermissionResult();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void requestBodySensorsBackgroundLauncher$lambda$7(final InvisibleFragment this$0, final Boolean bool) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.postForResult(new Function0<Unit>() { // from class: com.permissionx.guolindev.request.InvisibleFragment$requestBodySensorsBackgroundLauncher$1$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
            }

            @Override // kotlin.jvm.functions.Function0
            public /* bridge */ /* synthetic */ Unit invoke() {
                invoke2();
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2() {
                InvisibleFragment invisibleFragment = this.this$0;
                Boolean granted = bool;
                Intrinsics.checkNotNullExpressionValue(granted, "$granted");
                invisibleFragment.onRequestBodySensorsBackgroundPermissionResult(granted.booleanValue());
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void forwardToSettingsLauncher$lambda$8(InvisibleFragment this$0, ActivityResult activityResult) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (this$0.checkForGC()) {
            ChainTask chainTask = this$0.task;
            PermissionBuilder permissionBuilder = null;
            if (chainTask == null) {
                Intrinsics.throwUninitializedPropertyAccessException("task");
                chainTask = null;
            }
            PermissionBuilder permissionBuilder2 = this$0.pb;
            if (permissionBuilder2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pb");
            } else {
                permissionBuilder = permissionBuilder2;
            }
            chainTask.requestAgain(new ArrayList(permissionBuilder.forwardPermissions));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void requestNow(PermissionBuilder permissionBuilder, Set<String> permissions, ChainTask chainTask) {
        Intrinsics.checkNotNullParameter(permissionBuilder, "permissionBuilder");
        Intrinsics.checkNotNullParameter(permissions, "permissions");
        Intrinsics.checkNotNullParameter(chainTask, "chainTask");
        this.pb = permissionBuilder;
        this.task = chainTask;
        this.requestNormalPermissionLauncher.launch(permissions.toArray(new String[0]));
    }

    public final void requestAccessBackgroundLocationPermissionNow(PermissionBuilder permissionBuilder, ChainTask chainTask) {
        Intrinsics.checkNotNullParameter(permissionBuilder, "permissionBuilder");
        Intrinsics.checkNotNullParameter(chainTask, "chainTask");
        this.pb = permissionBuilder;
        this.task = chainTask;
        this.requestBackgroundLocationLauncher.launch(RequestBackgroundLocationPermission.ACCESS_BACKGROUND_LOCATION);
    }

    public final void requestSystemAlertWindowPermissionNow(PermissionBuilder permissionBuilder, ChainTask chainTask) {
        Intrinsics.checkNotNullParameter(permissionBuilder, "permissionBuilder");
        Intrinsics.checkNotNullParameter(chainTask, "chainTask");
        this.pb = permissionBuilder;
        this.task = chainTask;
        if (!Settings.canDrawOverlays(requireContext())) {
            Intent intent = new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION");
            intent.setData(Uri.parse("package:" + requireActivity().getPackageName()));
            this.requestSystemAlertWindowLauncher.launch(intent);
            return;
        }
        onRequestSystemAlertWindowPermissionResult();
    }

    public final void requestWriteSettingsPermissionNow(PermissionBuilder permissionBuilder, ChainTask chainTask) {
        Intrinsics.checkNotNullParameter(permissionBuilder, "permissionBuilder");
        Intrinsics.checkNotNullParameter(chainTask, "chainTask");
        this.pb = permissionBuilder;
        this.task = chainTask;
        if (!Settings.System.canWrite(requireContext())) {
            Intent intent = new Intent("android.settings.action.MANAGE_WRITE_SETTINGS");
            intent.setData(Uri.parse("package:" + requireActivity().getPackageName()));
            this.requestWriteSettingsLauncher.launch(intent);
            return;
        }
        onRequestWriteSettingsPermissionResult();
    }

    public final void requestManageExternalStoragePermissionNow(PermissionBuilder permissionBuilder, ChainTask chainTask) {
        Intrinsics.checkNotNullParameter(permissionBuilder, "permissionBuilder");
        Intrinsics.checkNotNullParameter(chainTask, "chainTask");
        this.pb = permissionBuilder;
        this.task = chainTask;
        if (Build.VERSION.SDK_INT >= 30 && !Environment.isExternalStorageManager()) {
            Intent intent = new Intent("android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION");
            intent.setData(Uri.parse("package:" + requireActivity().getPackageName()));
            if (intent.resolveActivity(requireActivity().getPackageManager()) == null) {
                intent = new Intent("android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION");
            }
            this.requestManageExternalStorageLauncher.launch(intent);
            return;
        }
        onRequestManageExternalStoragePermissionResult();
    }

    public final void requestInstallPackagesPermissionNow(PermissionBuilder permissionBuilder, ChainTask chainTask) {
        Intrinsics.checkNotNullParameter(permissionBuilder, "permissionBuilder");
        Intrinsics.checkNotNullParameter(chainTask, "chainTask");
        this.pb = permissionBuilder;
        this.task = chainTask;
        if (Build.VERSION.SDK_INT >= 26) {
            Intent intent = new Intent("android.settings.MANAGE_UNKNOWN_APP_SOURCES");
            intent.setData(Uri.parse("package:" + requireActivity().getPackageName()));
            this.requestInstallPackagesLauncher.launch(intent);
            return;
        }
        onRequestInstallPackagesPermissionResult();
    }

    public final void requestNotificationPermissionNow(PermissionBuilder permissionBuilder, ChainTask chainTask) {
        Intrinsics.checkNotNullParameter(permissionBuilder, "permissionBuilder");
        Intrinsics.checkNotNullParameter(chainTask, "chainTask");
        this.pb = permissionBuilder;
        this.task = chainTask;
        if (Build.VERSION.SDK_INT >= 26) {
            Intent intent = new Intent("android.settings.APP_NOTIFICATION_SETTINGS");
            intent.putExtra("android.provider.extra.APP_PACKAGE", requireActivity().getPackageName());
            this.requestNotificationLauncher.launch(intent);
            return;
        }
        onRequestInstallPackagesPermissionResult();
    }

    public final void requestBodySensorsBackgroundPermissionNow(PermissionBuilder permissionBuilder, ChainTask chainTask) {
        Intrinsics.checkNotNullParameter(permissionBuilder, "permissionBuilder");
        Intrinsics.checkNotNullParameter(chainTask, "chainTask");
        this.pb = permissionBuilder;
        this.task = chainTask;
        this.requestBodySensorsBackgroundLauncher.launch(RequestBodySensorsBackgroundPermission.BODY_SENSORS_BACKGROUND);
    }

    public final void forwardToSettings() {
        Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS");
        intent.setData(Uri.fromParts("package", requireActivity().getPackageName(), null));
        this.forwardToSettingsLauncher.launch(intent);
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroy() {
        super.onDestroy();
        if (checkForGC()) {
            PermissionBuilder permissionBuilder = this.pb;
            if (permissionBuilder == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pb");
                permissionBuilder = null;
            }
            Dialog dialog = permissionBuilder.currentDialog;
            if (dialog == null || !dialog.isShowing()) {
                return;
            }
            dialog.dismiss();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:132:0x0219  */
    /* JADX WARN: Code duplicated, block: B:134:0x0221  */
    /* JADX WARN: Code duplicated, block: B:136:0x0225  */
    /* JADX WARN: Code duplicated, block: B:139:0x022d  */
    /* JADX WARN: Code duplicated, block: B:141:0x0231  */
    /* JADX WARN: Code duplicated, block: B:144:0x023e  */
    /* JADX WARN: Code duplicated, block: B:147:0x024c  */
    /* JADX WARN: Code duplicated, block: B:149:0x025d  */
    /* JADX WARN: Code duplicated, block: B:151:0x0261  */
    /* JADX WARN: Code duplicated, block: B:154:0x026e  */
    /* JADX WARN: Code duplicated, block: B:157:0x027c  */
    /* JADX WARN: Code duplicated, block: B:161:0x0290  */
    /* JADX WARN: Code duplicated, block: B:163:0x029c  */
    /* JADX WARN: Code duplicated, block: B:165:0x02a0  */
    /* JADX WARN: Code duplicated, block: B:168:0x02a8  */
    /* JADX WARN: Code duplicated, block: B:170:0x02b0  */
    /* JADX WARN: Code duplicated, block: B:172:0x02b4  */
    /* JADX WARN: Code duplicated, block: B:177:0x02c6  */
    /* JADX WARN: Code duplicated, block: B:180:0x02d3  */
    /* JADX WARN: Code duplicated, block: B:183:0x02e0  */
    /* JADX WARN: Code duplicated, block: B:186:0x02ee  */
    /* JADX WARN: Code duplicated, block: B:195:0x030e  */
    /* JADX WARN: Code duplicated, block: B:199:0x031e  */
    /* JADX WARN: Code duplicated, block: B:201:0x0328  */
    /* JADX WARN: Code duplicated, block: B:205:0x0336  */
    /* JADX WARN: Code duplicated, block: B:208:0x0343  */
    /* JADX WARN: Code duplicated, block: B:212:0x034e  */
    /* JADX WARN: Code duplicated, block: B:213:0x0352  */
    /* JADX WARN: Code duplicated, block: B:232:0x032c A[SYNTHETIC] */
    public final void onRequestNormalPermissionsResult(Map<String, Boolean> grantResults) {
        PermissionBuilder permissionBuilder;
        PermissionBuilder permissionBuilder2;
        ChainTask chainTask;
        PermissionBuilder permissionBuilder3;
        PermissionBuilder permissionBuilder4;
        PermissionBuilder permissionBuilder5;
        ChainTask chainTask2;
        PermissionBuilder permissionBuilder6;
        PermissionBuilder permissionBuilder7;
        PermissionBuilder permissionBuilder8;
        ChainTask chainTask3;
        PermissionBuilder permissionBuilder9;
        PermissionBuilder permissionBuilder10;
        PermissionBuilder permissionBuilder11;
        PermissionBuilder permissionBuilder12;
        PermissionBuilder permissionBuilder13;
        ChainTask chainTask4;
        PermissionBuilder permissionBuilder14;
        PermissionBuilder permissionBuilder15;
        if (checkForGC()) {
            PermissionBuilder permissionBuilder16 = this.pb;
            PermissionBuilder permissionBuilder17 = null;
            ChainTask chainTask5 = null;
            if (permissionBuilder16 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pb");
                permissionBuilder16 = null;
            }
            permissionBuilder16.grantedPermissions.clear();
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            for (Map.Entry<String, Boolean> entry : grantResults.entrySet()) {
                String key = entry.getKey();
                if (entry.getValue().booleanValue()) {
                    PermissionBuilder permissionBuilder18 = this.pb;
                    if (permissionBuilder18 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder18 = null;
                    }
                    permissionBuilder18.grantedPermissions.add(key);
                    PermissionBuilder permissionBuilder19 = this.pb;
                    if (permissionBuilder19 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder19 = null;
                    }
                    permissionBuilder19.deniedPermissions.remove(key);
                    PermissionBuilder permissionBuilder20 = this.pb;
                    if (permissionBuilder20 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder20 = null;
                    }
                    permissionBuilder20.permanentDeniedPermissions.remove(key);
                } else if (shouldShowRequestPermissionRationale(key)) {
                    arrayList.add(key);
                    PermissionBuilder permissionBuilder21 = this.pb;
                    if (permissionBuilder21 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder21 = null;
                    }
                    permissionBuilder21.deniedPermissions.add(key);
                } else {
                    arrayList2.add(key);
                    PermissionBuilder permissionBuilder22 = this.pb;
                    if (permissionBuilder22 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder22 = null;
                    }
                    permissionBuilder22.permanentDeniedPermissions.add(key);
                    PermissionBuilder permissionBuilder23 = this.pb;
                    if (permissionBuilder23 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder23 = null;
                    }
                    permissionBuilder23.deniedPermissions.remove(key);
                }
            }
            if (Build.VERSION.SDK_INT >= 34) {
                PermissionBuilder permissionBuilder24 = this.pb;
                if (permissionBuilder24 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                    permissionBuilder24 = null;
                }
                if (permissionBuilder24.grantedPermissions.contains("android.permission.READ_MEDIA_VISUAL_USER_SELECTED")) {
                    PermissionBuilder permissionBuilder25 = this.pb;
                    if (permissionBuilder25 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder25 = null;
                    }
                    if (permissionBuilder25.deniedPermissions.contains("android.permission.READ_MEDIA_IMAGES")) {
                        PermissionBuilder permissionBuilder26 = this.pb;
                        if (permissionBuilder26 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder26 = null;
                        }
                        permissionBuilder26.deniedPermissions.remove("android.permission.READ_MEDIA_IMAGES");
                        arrayList.remove("android.permission.READ_MEDIA_IMAGES");
                        PermissionBuilder permissionBuilder27 = this.pb;
                        if (permissionBuilder27 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder27 = null;
                        }
                        permissionBuilder27.tempReadMediaPermissions.add("android.permission.READ_MEDIA_IMAGES");
                    } else {
                        PermissionBuilder permissionBuilder28 = this.pb;
                        if (permissionBuilder28 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder28 = null;
                        }
                        if (permissionBuilder28.permanentDeniedPermissions.contains("android.permission.READ_MEDIA_IMAGES")) {
                            PermissionBuilder permissionBuilder29 = this.pb;
                            if (permissionBuilder29 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("pb");
                                permissionBuilder29 = null;
                            }
                            permissionBuilder29.permanentDeniedPermissions.remove("android.permission.READ_MEDIA_IMAGES");
                            arrayList2.remove("android.permission.READ_MEDIA_IMAGES");
                            PermissionBuilder permissionBuilder30 = this.pb;
                            if (permissionBuilder30 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("pb");
                                permissionBuilder30 = null;
                            }
                            permissionBuilder30.tempReadMediaPermissions.add("android.permission.READ_MEDIA_IMAGES");
                        }
                    }
                    PermissionBuilder permissionBuilder31 = this.pb;
                    if (permissionBuilder31 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder31 = null;
                    }
                    if (permissionBuilder31.deniedPermissions.contains("android.permission.READ_MEDIA_VIDEO")) {
                        PermissionBuilder permissionBuilder32 = this.pb;
                        if (permissionBuilder32 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder32 = null;
                        }
                        permissionBuilder32.deniedPermissions.remove("android.permission.READ_MEDIA_VIDEO");
                        arrayList.remove("android.permission.READ_MEDIA_VIDEO");
                        PermissionBuilder permissionBuilder33 = this.pb;
                        if (permissionBuilder33 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder33 = null;
                        }
                        permissionBuilder33.tempReadMediaPermissions.add("android.permission.READ_MEDIA_VIDEO");
                    } else {
                        PermissionBuilder permissionBuilder34 = this.pb;
                        if (permissionBuilder34 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder34 = null;
                        }
                        if (permissionBuilder34.permanentDeniedPermissions.contains("android.permission.READ_MEDIA_VIDEO")) {
                            PermissionBuilder permissionBuilder35 = this.pb;
                            if (permissionBuilder35 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("pb");
                                permissionBuilder35 = null;
                            }
                            permissionBuilder35.permanentDeniedPermissions.remove("android.permission.READ_MEDIA_VIDEO");
                            arrayList2.remove("android.permission.READ_MEDIA_VIDEO");
                            PermissionBuilder permissionBuilder36 = this.pb;
                            if (permissionBuilder36 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("pb");
                                permissionBuilder36 = null;
                            }
                            permissionBuilder36.tempReadMediaPermissions.add("android.permission.READ_MEDIA_VIDEO");
                        }
                    }
                }
            }
            ArrayList<String> arrayList3 = new ArrayList();
            PermissionBuilder permissionBuilder37 = this.pb;
            if (permissionBuilder37 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pb");
                permissionBuilder37 = null;
            }
            arrayList3.addAll(permissionBuilder37.deniedPermissions);
            PermissionBuilder permissionBuilder38 = this.pb;
            if (permissionBuilder38 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pb");
                permissionBuilder38 = null;
            }
            arrayList3.addAll(permissionBuilder38.permanentDeniedPermissions);
            for (String str : arrayList3) {
                if (PermissionX.isGranted(requireContext(), str)) {
                    PermissionBuilder permissionBuilder39 = this.pb;
                    if (permissionBuilder39 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder39 = null;
                    }
                    permissionBuilder39.deniedPermissions.remove(str);
                    PermissionBuilder permissionBuilder40 = this.pb;
                    if (permissionBuilder40 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder40 = null;
                    }
                    permissionBuilder40.grantedPermissions.add(str);
                }
            }
            PermissionBuilder permissionBuilder41 = this.pb;
            if (permissionBuilder41 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pb");
                permissionBuilder41 = null;
            }
            int size = permissionBuilder41.grantedPermissions.size();
            PermissionBuilder permissionBuilder42 = this.pb;
            if (permissionBuilder42 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pb");
                permissionBuilder42 = null;
            }
            if (size == permissionBuilder42.normalPermissions.size()) {
                ChainTask chainTask6 = this.task;
                if (chainTask6 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("task");
                } else {
                    chainTask5 = chainTask6;
                }
                chainTask5.finish();
                return;
            }
            PermissionBuilder permissionBuilder43 = this.pb;
            if (permissionBuilder43 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pb");
                permissionBuilder43 = null;
            }
            if (permissionBuilder43.explainReasonCallback == null) {
                PermissionBuilder permissionBuilder44 = this.pb;
                if (permissionBuilder44 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                    permissionBuilder44 = null;
                }
                if (permissionBuilder44.explainReasonCallbackWithBeforeParam == null) {
                    permissionBuilder11 = this.pb;
                    if (permissionBuilder11 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder11 = null;
                    }
                    if (permissionBuilder11.forwardToSettingsCallback != null) {
                        if (arrayList2.isEmpty()) {
                            permissionBuilder15 = this.pb;
                            if (permissionBuilder15 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("pb");
                                permissionBuilder15 = null;
                            }
                            if (!permissionBuilder15.tempPermanentDeniedPermissions.isEmpty()) {
                            }
                            permissionBuilder10 = this.pb;
                            if (permissionBuilder10 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("pb");
                            } else {
                                permissionBuilder17 = permissionBuilder10;
                            }
                            permissionBuilder17.showDialogCalled = false;
                        }
                        permissionBuilder12 = this.pb;
                        if (permissionBuilder12 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder12 = null;
                        }
                        permissionBuilder12.tempPermanentDeniedPermissions.clear();
                        permissionBuilder13 = this.pb;
                        if (permissionBuilder13 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder13 = null;
                        }
                        ForwardToSettingsCallback forwardToSettingsCallback = permissionBuilder13.forwardToSettingsCallback;
                        Intrinsics.checkNotNull(forwardToSettingsCallback);
                        chainTask4 = this.task;
                        if (chainTask4 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                            chainTask4 = null;
                        }
                        ForwardScope forwardToSettingsScope = chainTask4.getForwardToSettingsScope();
                        permissionBuilder14 = this.pb;
                        if (permissionBuilder14 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder14 = null;
                        }
                        forwardToSettingsCallback.onForwardToSettings(forwardToSettingsScope, new ArrayList(permissionBuilder14.permanentDeniedPermissions));
                    }
                } else if (!arrayList.isEmpty()) {
                    permissionBuilder = this.pb;
                    if (permissionBuilder == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder = null;
                    }
                    if (permissionBuilder.explainReasonCallbackWithBeforeParam != null) {
                        permissionBuilder5 = this.pb;
                        if (permissionBuilder5 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder5 = null;
                        }
                        ExplainReasonCallbackWithBeforeParam explainReasonCallbackWithBeforeParam = permissionBuilder5.explainReasonCallbackWithBeforeParam;
                        Intrinsics.checkNotNull(explainReasonCallbackWithBeforeParam);
                        chainTask2 = this.task;
                        if (chainTask2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                            chainTask2 = null;
                        }
                        ExplainScope explainReasonScope = chainTask2.getExplainReasonScope();
                        permissionBuilder6 = this.pb;
                        if (permissionBuilder6 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder6 = null;
                        }
                        explainReasonCallbackWithBeforeParam.onExplainReason(explainReasonScope, new ArrayList(permissionBuilder6.deniedPermissions), false);
                    } else {
                        permissionBuilder2 = this.pb;
                        if (permissionBuilder2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder2 = null;
                        }
                        ExplainReasonCallback explainReasonCallback = permissionBuilder2.explainReasonCallback;
                        Intrinsics.checkNotNull(explainReasonCallback);
                        chainTask = this.task;
                        if (chainTask == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                            chainTask = null;
                        }
                        ExplainScope explainReasonScope2 = chainTask.getExplainReasonScope();
                        permissionBuilder3 = this.pb;
                        if (permissionBuilder3 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder3 = null;
                        }
                        explainReasonCallback.onExplainReason(explainReasonScope2, new ArrayList(permissionBuilder3.deniedPermissions));
                    }
                    permissionBuilder4 = this.pb;
                    if (permissionBuilder4 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder4 = null;
                    }
                    permissionBuilder4.tempPermanentDeniedPermissions.addAll(arrayList2);
                } else {
                    permissionBuilder11 = this.pb;
                    if (permissionBuilder11 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder11 = null;
                    }
                    if (permissionBuilder11.forwardToSettingsCallback != null) {
                        if (arrayList2.isEmpty()) {
                            permissionBuilder15 = this.pb;
                            if (permissionBuilder15 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("pb");
                                permissionBuilder15 = null;
                            }
                            if (!permissionBuilder15.tempPermanentDeniedPermissions.isEmpty()) {
                            }
                            permissionBuilder10 = this.pb;
                            if (permissionBuilder10 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("pb");
                            } else {
                                permissionBuilder17 = permissionBuilder10;
                            }
                            permissionBuilder17.showDialogCalled = false;
                        }
                        permissionBuilder12 = this.pb;
                        if (permissionBuilder12 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder12 = null;
                        }
                        permissionBuilder12.tempPermanentDeniedPermissions.clear();
                        permissionBuilder13 = this.pb;
                        if (permissionBuilder13 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder13 = null;
                        }
                        ForwardToSettingsCallback forwardToSettingsCallback2 = permissionBuilder13.forwardToSettingsCallback;
                        Intrinsics.checkNotNull(forwardToSettingsCallback2);
                        chainTask4 = this.task;
                        if (chainTask4 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                            chainTask4 = null;
                        }
                        ForwardScope forwardToSettingsScope2 = chainTask4.getForwardToSettingsScope();
                        permissionBuilder14 = this.pb;
                        if (permissionBuilder14 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder14 = null;
                        }
                        forwardToSettingsCallback2.onForwardToSettings(forwardToSettingsScope2, new ArrayList(permissionBuilder14.permanentDeniedPermissions));
                    }
                }
                permissionBuilder7 = this.pb;
                if (permissionBuilder7 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                    permissionBuilder7 = null;
                }
                for (String str2 : permissionBuilder7.tempReadMediaPermissions) {
                    permissionBuilder9 = this.pb;
                    if (permissionBuilder9 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder9 = null;
                    }
                    permissionBuilder9.deniedPermissions.add(str2);
                }
                permissionBuilder8 = this.pb;
                if (permissionBuilder8 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                    permissionBuilder8 = null;
                }
                permissionBuilder8.tempReadMediaPermissions.clear();
                chainTask3 = this.task;
                if (chainTask3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("task");
                    chainTask3 = null;
                }
                chainTask3.finish();
                permissionBuilder10 = this.pb;
                if (permissionBuilder10 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                } else {
                    permissionBuilder17 = permissionBuilder10;
                }
                permissionBuilder17.showDialogCalled = false;
            }
            if (!arrayList.isEmpty()) {
                permissionBuilder = this.pb;
                if (permissionBuilder == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                    permissionBuilder = null;
                }
                if (permissionBuilder.explainReasonCallbackWithBeforeParam != null) {
                    permissionBuilder5 = this.pb;
                    if (permissionBuilder5 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder5 = null;
                    }
                    ExplainReasonCallbackWithBeforeParam explainReasonCallbackWithBeforeParam2 = permissionBuilder5.explainReasonCallbackWithBeforeParam;
                    Intrinsics.checkNotNull(explainReasonCallbackWithBeforeParam2);
                    chainTask2 = this.task;
                    if (chainTask2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("task");
                        chainTask2 = null;
                    }
                    ExplainScope explainReasonScope3 = chainTask2.getExplainReasonScope();
                    permissionBuilder6 = this.pb;
                    if (permissionBuilder6 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder6 = null;
                    }
                    explainReasonCallbackWithBeforeParam2.onExplainReason(explainReasonScope3, new ArrayList(permissionBuilder6.deniedPermissions), false);
                } else {
                    permissionBuilder2 = this.pb;
                    if (permissionBuilder2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder2 = null;
                    }
                    ExplainReasonCallback explainReasonCallback2 = permissionBuilder2.explainReasonCallback;
                    Intrinsics.checkNotNull(explainReasonCallback2);
                    chainTask = this.task;
                    if (chainTask == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("task");
                        chainTask = null;
                    }
                    ExplainScope explainReasonScope4 = chainTask.getExplainReasonScope();
                    permissionBuilder3 = this.pb;
                    if (permissionBuilder3 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder3 = null;
                    }
                    explainReasonCallback2.onExplainReason(explainReasonScope4, new ArrayList(permissionBuilder3.deniedPermissions));
                }
                permissionBuilder4 = this.pb;
                if (permissionBuilder4 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                    permissionBuilder4 = null;
                }
                permissionBuilder4.tempPermanentDeniedPermissions.addAll(arrayList2);
            } else {
                permissionBuilder11 = this.pb;
                if (permissionBuilder11 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                    permissionBuilder11 = null;
                }
                if (permissionBuilder11.forwardToSettingsCallback != null) {
                    if (arrayList2.isEmpty()) {
                        permissionBuilder15 = this.pb;
                        if (permissionBuilder15 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder15 = null;
                        }
                        if (!permissionBuilder15.tempPermanentDeniedPermissions.isEmpty()) {
                        }
                        permissionBuilder10 = this.pb;
                        if (permissionBuilder10 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                        } else {
                            permissionBuilder17 = permissionBuilder10;
                        }
                        permissionBuilder17.showDialogCalled = false;
                    }
                    permissionBuilder12 = this.pb;
                    if (permissionBuilder12 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder12 = null;
                    }
                    permissionBuilder12.tempPermanentDeniedPermissions.clear();
                    permissionBuilder13 = this.pb;
                    if (permissionBuilder13 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder13 = null;
                    }
                    ForwardToSettingsCallback forwardToSettingsCallback3 = permissionBuilder13.forwardToSettingsCallback;
                    Intrinsics.checkNotNull(forwardToSettingsCallback3);
                    chainTask4 = this.task;
                    if (chainTask4 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("task");
                        chainTask4 = null;
                    }
                    ForwardScope forwardToSettingsScope3 = chainTask4.getForwardToSettingsScope();
                    permissionBuilder14 = this.pb;
                    if (permissionBuilder14 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder14 = null;
                    }
                    forwardToSettingsCallback3.onForwardToSettings(forwardToSettingsScope3, new ArrayList(permissionBuilder14.permanentDeniedPermissions));
                }
                permissionBuilder7 = this.pb;
                if (permissionBuilder7 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                    permissionBuilder7 = null;
                }
                while (r9.hasNext()) {
                    permissionBuilder9 = this.pb;
                    if (permissionBuilder9 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder9 = null;
                    }
                    permissionBuilder9.deniedPermissions.add(str2);
                }
                permissionBuilder8 = this.pb;
                if (permissionBuilder8 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                    permissionBuilder8 = null;
                }
                permissionBuilder8.tempReadMediaPermissions.clear();
                chainTask3 = this.task;
                if (chainTask3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("task");
                    chainTask3 = null;
                }
                chainTask3.finish();
                permissionBuilder10 = this.pb;
                if (permissionBuilder10 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                } else {
                    permissionBuilder17 = permissionBuilder10;
                }
                permissionBuilder17.showDialogCalled = false;
            }
            PermissionBuilder permissionBuilder45 = this.pb;
            if (permissionBuilder45 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pb");
                permissionBuilder45 = null;
            }
            if (!permissionBuilder45.showDialogCalled) {
                permissionBuilder7 = this.pb;
                if (permissionBuilder7 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                    permissionBuilder7 = null;
                }
                while (r9.hasNext()) {
                    permissionBuilder9 = this.pb;
                    if (permissionBuilder9 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder9 = null;
                    }
                    permissionBuilder9.deniedPermissions.add(str2);
                }
                permissionBuilder8 = this.pb;
                if (permissionBuilder8 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                    permissionBuilder8 = null;
                }
                permissionBuilder8.tempReadMediaPermissions.clear();
                chainTask3 = this.task;
                if (chainTask3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("task");
                    chainTask3 = null;
                }
                chainTask3.finish();
            }
            permissionBuilder10 = this.pb;
            if (permissionBuilder10 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pb");
            } else {
                permissionBuilder17 = permissionBuilder10;
            }
            permissionBuilder17.showDialogCalled = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onRequestBackgroundLocationPermissionResult(final boolean granted) {
        if (checkForGC()) {
            postForResult(new Function0<Unit>() { // from class: com.permissionx.guolindev.request.InvisibleFragment.onRequestBackgroundLocationPermissionResult.1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(0);
                }

                @Override // kotlin.jvm.functions.Function0
                public /* bridge */ /* synthetic */ Unit invoke() {
                    invoke2();
                    return Unit.INSTANCE;
                }

                /* JADX WARN: Code duplicated, block: B:29:0x0075 A[DONT_INVERT] */
                /* JADX WARN: Code duplicated, block: B:30:0x0077  */
                /* JADX WARN: Code duplicated, block: B:32:0x0089  */
                /* JADX WARN: Code duplicated, block: B:35:0x0091  */
                /* JADX WARN: Code duplicated, block: B:37:0x0099  */
                /* JADX WARN: Code duplicated, block: B:40:0x00aa  */
                /* JADX WARN: Code duplicated, block: B:42:0x00b7  */
                /* JADX WARN: Code duplicated, block: B:44:0x00bf  */
                /* JADX WARN: Code duplicated, block: B:47:0x00d0  */
                /* JADX WARN: Code duplicated, block: B:49:0x00dc  */
                /* JADX WARN: Code duplicated, block: B:51:0x00e4  */
                /* JADX WARN: Code duplicated, block: B:54:0x00ec A[ADDED_TO_REGION] */
                /* JADX WARN: Code duplicated, block: B:57:0x0100  */
                /* JADX WARN: Code duplicated, block: B:60:0x0111  */
                /* JADX WARN: Code duplicated, block: B:71:0x0136  */
                /* JADX WARN: Code duplicated, block: B:72:0x013a  */
                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2() {
                    ArrayList arrayList;
                    PermissionBuilder permissionBuilder;
                    PermissionBuilder permissionBuilder2;
                    ChainTask chainTask;
                    PermissionBuilder permissionBuilder3;
                    ChainTask chainTask2;
                    ChainTask chainTask3;
                    PermissionBuilder permissionBuilder4;
                    PermissionBuilder permissionBuilder5;
                    ChainTask chainTask4;
                    ChainTask chainTask5 = null;
                    if (granted) {
                        PermissionBuilder permissionBuilder6 = this.pb;
                        if (permissionBuilder6 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder6 = null;
                        }
                        permissionBuilder6.grantedPermissions.add(RequestBackgroundLocationPermission.ACCESS_BACKGROUND_LOCATION);
                        PermissionBuilder permissionBuilder7 = this.pb;
                        if (permissionBuilder7 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder7 = null;
                        }
                        permissionBuilder7.deniedPermissions.remove(RequestBackgroundLocationPermission.ACCESS_BACKGROUND_LOCATION);
                        PermissionBuilder permissionBuilder8 = this.pb;
                        if (permissionBuilder8 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder8 = null;
                        }
                        permissionBuilder8.permanentDeniedPermissions.remove(RequestBackgroundLocationPermission.ACCESS_BACKGROUND_LOCATION);
                        ChainTask chainTask6 = this.task;
                        if (chainTask6 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask5 = chainTask6;
                        }
                        chainTask5.finish();
                        return;
                    }
                    boolean zShouldShowRequestPermissionRationale = this.shouldShowRequestPermissionRationale(RequestBackgroundLocationPermission.ACCESS_BACKGROUND_LOCATION);
                    PermissionBuilder permissionBuilder9 = this.pb;
                    if (permissionBuilder9 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder9 = null;
                    }
                    if (permissionBuilder9.explainReasonCallback == null) {
                        PermissionBuilder permissionBuilder10 = this.pb;
                        if (permissionBuilder10 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder10 = null;
                        }
                        if (permissionBuilder10.explainReasonCallbackWithBeforeParam == null) {
                            permissionBuilder4 = this.pb;
                            if (permissionBuilder4 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("pb");
                                permissionBuilder4 = null;
                            }
                            if (permissionBuilder4.forwardToSettingsCallback != null) {
                                ArrayList arrayList2 = new ArrayList();
                                arrayList2.add(RequestBackgroundLocationPermission.ACCESS_BACKGROUND_LOCATION);
                                permissionBuilder5 = this.pb;
                                if (permissionBuilder5 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                                    permissionBuilder5 = null;
                                }
                                ForwardToSettingsCallback forwardToSettingsCallback = permissionBuilder5.forwardToSettingsCallback;
                                Intrinsics.checkNotNull(forwardToSettingsCallback);
                                chainTask4 = this.task;
                                if (chainTask4 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("task");
                                    chainTask4 = null;
                                }
                                forwardToSettingsCallback.onForwardToSettings(chainTask4.getForwardToSettingsScope(), arrayList2);
                            }
                        } else if (zShouldShowRequestPermissionRationale) {
                            permissionBuilder4 = this.pb;
                            if (permissionBuilder4 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("pb");
                                permissionBuilder4 = null;
                            }
                            if (permissionBuilder4.forwardToSettingsCallback != null) {
                                ArrayList arrayList3 = new ArrayList();
                                arrayList3.add(RequestBackgroundLocationPermission.ACCESS_BACKGROUND_LOCATION);
                                permissionBuilder5 = this.pb;
                                if (permissionBuilder5 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                                    permissionBuilder5 = null;
                                }
                                ForwardToSettingsCallback forwardToSettingsCallback2 = permissionBuilder5.forwardToSettingsCallback;
                                Intrinsics.checkNotNull(forwardToSettingsCallback2);
                                chainTask4 = this.task;
                                if (chainTask4 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("task");
                                    chainTask4 = null;
                                }
                                forwardToSettingsCallback2.onForwardToSettings(chainTask4.getForwardToSettingsScope(), arrayList3);
                            }
                        } else {
                            arrayList = new ArrayList();
                            arrayList.add(RequestBackgroundLocationPermission.ACCESS_BACKGROUND_LOCATION);
                            permissionBuilder = this.pb;
                            if (permissionBuilder == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("pb");
                                permissionBuilder = null;
                            }
                            if (permissionBuilder.explainReasonCallbackWithBeforeParam != null) {
                                permissionBuilder3 = this.pb;
                                if (permissionBuilder3 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                                    permissionBuilder3 = null;
                                }
                                ExplainReasonCallbackWithBeforeParam explainReasonCallbackWithBeforeParam = permissionBuilder3.explainReasonCallbackWithBeforeParam;
                                Intrinsics.checkNotNull(explainReasonCallbackWithBeforeParam);
                                chainTask2 = this.task;
                                if (chainTask2 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("task");
                                    chainTask2 = null;
                                }
                                explainReasonCallbackWithBeforeParam.onExplainReason(chainTask2.getExplainReasonScope(), arrayList, false);
                            } else {
                                permissionBuilder2 = this.pb;
                                if (permissionBuilder2 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                                    permissionBuilder2 = null;
                                }
                                ExplainReasonCallback explainReasonCallback = permissionBuilder2.explainReasonCallback;
                                Intrinsics.checkNotNull(explainReasonCallback);
                                chainTask = this.task;
                                if (chainTask == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("task");
                                    chainTask = null;
                                }
                                explainReasonCallback.onExplainReason(chainTask.getExplainReasonScope(), arrayList);
                            }
                        }
                        chainTask3 = this.task;
                        if (chainTask3 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask5 = chainTask3;
                        }
                        chainTask5.finish();
                    }
                    if (zShouldShowRequestPermissionRationale) {
                        permissionBuilder4 = this.pb;
                        if (permissionBuilder4 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder4 = null;
                        }
                        if (permissionBuilder4.forwardToSettingsCallback != null && !zShouldShowRequestPermissionRationale) {
                            ArrayList arrayList4 = new ArrayList();
                            arrayList4.add(RequestBackgroundLocationPermission.ACCESS_BACKGROUND_LOCATION);
                            permissionBuilder5 = this.pb;
                            if (permissionBuilder5 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("pb");
                                permissionBuilder5 = null;
                            }
                            ForwardToSettingsCallback forwardToSettingsCallback3 = permissionBuilder5.forwardToSettingsCallback;
                            Intrinsics.checkNotNull(forwardToSettingsCallback3);
                            chainTask4 = this.task;
                            if (chainTask4 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("task");
                                chainTask4 = null;
                            }
                            forwardToSettingsCallback3.onForwardToSettings(chainTask4.getForwardToSettingsScope(), arrayList4);
                        }
                        chainTask3 = this.task;
                        if (chainTask3 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask5 = chainTask3;
                        }
                        chainTask5.finish();
                    }
                    arrayList = new ArrayList();
                    arrayList.add(RequestBackgroundLocationPermission.ACCESS_BACKGROUND_LOCATION);
                    permissionBuilder = this.pb;
                    if (permissionBuilder == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder = null;
                    }
                    if (permissionBuilder.explainReasonCallbackWithBeforeParam != null) {
                        permissionBuilder3 = this.pb;
                        if (permissionBuilder3 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder3 = null;
                        }
                        ExplainReasonCallbackWithBeforeParam explainReasonCallbackWithBeforeParam2 = permissionBuilder3.explainReasonCallbackWithBeforeParam;
                        Intrinsics.checkNotNull(explainReasonCallbackWithBeforeParam2);
                        chainTask2 = this.task;
                        if (chainTask2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                            chainTask2 = null;
                        }
                        explainReasonCallbackWithBeforeParam2.onExplainReason(chainTask2.getExplainReasonScope(), arrayList, false);
                    } else {
                        permissionBuilder2 = this.pb;
                        if (permissionBuilder2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder2 = null;
                        }
                        ExplainReasonCallback explainReasonCallback2 = permissionBuilder2.explainReasonCallback;
                        Intrinsics.checkNotNull(explainReasonCallback2);
                        chainTask = this.task;
                        if (chainTask == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                            chainTask = null;
                        }
                        explainReasonCallback2.onExplainReason(chainTask.getExplainReasonScope(), arrayList);
                    }
                    PermissionBuilder permissionBuilder11 = this.pb;
                    if (permissionBuilder11 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder11 = null;
                    }
                    if (permissionBuilder11.showDialogCalled) {
                        return;
                    }
                    chainTask3 = this.task;
                    if (chainTask3 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("task");
                    } else {
                        chainTask5 = chainTask3;
                    }
                    chainTask5.finish();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onRequestSystemAlertWindowPermissionResult() {
        if (checkForGC()) {
            ChainTask chainTask = null;
            if (Settings.canDrawOverlays(requireContext())) {
                ChainTask chainTask2 = this.task;
                if (chainTask2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("task");
                } else {
                    chainTask = chainTask2;
                }
                chainTask.finish();
                return;
            }
            PermissionBuilder permissionBuilder = this.pb;
            if (permissionBuilder == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pb");
                permissionBuilder = null;
            }
            if (permissionBuilder.explainReasonCallback == null) {
                PermissionBuilder permissionBuilder2 = this.pb;
                if (permissionBuilder2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                    permissionBuilder2 = null;
                }
                if (permissionBuilder2.explainReasonCallbackWithBeforeParam == null) {
                    return;
                }
            }
            PermissionBuilder permissionBuilder3 = this.pb;
            if (permissionBuilder3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pb");
                permissionBuilder3 = null;
            }
            if (permissionBuilder3.explainReasonCallbackWithBeforeParam != null) {
                PermissionBuilder permissionBuilder4 = this.pb;
                if (permissionBuilder4 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                    permissionBuilder4 = null;
                }
                ExplainReasonCallbackWithBeforeParam explainReasonCallbackWithBeforeParam = permissionBuilder4.explainReasonCallbackWithBeforeParam;
                Intrinsics.checkNotNull(explainReasonCallbackWithBeforeParam);
                ChainTask chainTask3 = this.task;
                if (chainTask3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("task");
                } else {
                    chainTask = chainTask3;
                }
                explainReasonCallbackWithBeforeParam.onExplainReason(chainTask.getExplainReasonScope(), CollectionsKt.listOf("android.permission.SYSTEM_ALERT_WINDOW"), false);
                return;
            }
            PermissionBuilder permissionBuilder5 = this.pb;
            if (permissionBuilder5 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("pb");
                permissionBuilder5 = null;
            }
            ExplainReasonCallback explainReasonCallback = permissionBuilder5.explainReasonCallback;
            Intrinsics.checkNotNull(explainReasonCallback);
            ChainTask chainTask4 = this.task;
            if (chainTask4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("task");
            } else {
                chainTask = chainTask4;
            }
            explainReasonCallback.onExplainReason(chainTask.getExplainReasonScope(), CollectionsKt.listOf("android.permission.SYSTEM_ALERT_WINDOW"));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onRequestWriteSettingsPermissionResult() {
        if (checkForGC()) {
            postForResult(new Function0<Unit>() { // from class: com.permissionx.guolindev.request.InvisibleFragment.onRequestWriteSettingsPermissionResult.1
                {
                    super(0);
                }

                @Override // kotlin.jvm.functions.Function0
                public /* bridge */ /* synthetic */ Unit invoke() {
                    invoke2();
                    return Unit.INSTANCE;
                }

                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2() {
                    ChainTask chainTask = null;
                    if (Settings.System.canWrite(InvisibleFragment.this.requireContext())) {
                        ChainTask chainTask2 = InvisibleFragment.this.task;
                        if (chainTask2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask = chainTask2;
                        }
                        chainTask.finish();
                        return;
                    }
                    PermissionBuilder permissionBuilder = InvisibleFragment.this.pb;
                    if (permissionBuilder == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder = null;
                    }
                    if (permissionBuilder.explainReasonCallback == null) {
                        PermissionBuilder permissionBuilder2 = InvisibleFragment.this.pb;
                        if (permissionBuilder2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder2 = null;
                        }
                        if (permissionBuilder2.explainReasonCallbackWithBeforeParam == null) {
                            return;
                        }
                    }
                    PermissionBuilder permissionBuilder3 = InvisibleFragment.this.pb;
                    if (permissionBuilder3 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder3 = null;
                    }
                    if (permissionBuilder3.explainReasonCallbackWithBeforeParam != null) {
                        PermissionBuilder permissionBuilder4 = InvisibleFragment.this.pb;
                        if (permissionBuilder4 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder4 = null;
                        }
                        ExplainReasonCallbackWithBeforeParam explainReasonCallbackWithBeforeParam = permissionBuilder4.explainReasonCallbackWithBeforeParam;
                        Intrinsics.checkNotNull(explainReasonCallbackWithBeforeParam);
                        ChainTask chainTask3 = InvisibleFragment.this.task;
                        if (chainTask3 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask = chainTask3;
                        }
                        explainReasonCallbackWithBeforeParam.onExplainReason(chainTask.getExplainReasonScope(), CollectionsKt.listOf("android.permission.WRITE_SETTINGS"), false);
                        return;
                    }
                    PermissionBuilder permissionBuilder5 = InvisibleFragment.this.pb;
                    if (permissionBuilder5 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder5 = null;
                    }
                    ExplainReasonCallback explainReasonCallback = permissionBuilder5.explainReasonCallback;
                    Intrinsics.checkNotNull(explainReasonCallback);
                    ChainTask chainTask4 = InvisibleFragment.this.task;
                    if (chainTask4 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("task");
                    } else {
                        chainTask = chainTask4;
                    }
                    explainReasonCallback.onExplainReason(chainTask.getExplainReasonScope(), CollectionsKt.listOf("android.permission.WRITE_SETTINGS"));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onRequestManageExternalStoragePermissionResult() {
        if (checkForGC()) {
            postForResult(new Function0<Unit>() { // from class: com.permissionx.guolindev.request.InvisibleFragment.onRequestManageExternalStoragePermissionResult.1
                {
                    super(0);
                }

                @Override // kotlin.jvm.functions.Function0
                public /* bridge */ /* synthetic */ Unit invoke() {
                    invoke2();
                    return Unit.INSTANCE;
                }

                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2() {
                    ChainTask chainTask = null;
                    if (Build.VERSION.SDK_INT < 30) {
                        ChainTask chainTask2 = InvisibleFragment.this.task;
                        if (chainTask2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask = chainTask2;
                        }
                        chainTask.finish();
                        return;
                    }
                    if (Environment.isExternalStorageManager()) {
                        ChainTask chainTask3 = InvisibleFragment.this.task;
                        if (chainTask3 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask = chainTask3;
                        }
                        chainTask.finish();
                        return;
                    }
                    PermissionBuilder permissionBuilder = InvisibleFragment.this.pb;
                    if (permissionBuilder == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder = null;
                    }
                    if (permissionBuilder.explainReasonCallback == null) {
                        PermissionBuilder permissionBuilder2 = InvisibleFragment.this.pb;
                        if (permissionBuilder2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder2 = null;
                        }
                        if (permissionBuilder2.explainReasonCallbackWithBeforeParam == null) {
                            return;
                        }
                    }
                    PermissionBuilder permissionBuilder3 = InvisibleFragment.this.pb;
                    if (permissionBuilder3 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder3 = null;
                    }
                    if (permissionBuilder3.explainReasonCallbackWithBeforeParam != null) {
                        PermissionBuilder permissionBuilder4 = InvisibleFragment.this.pb;
                        if (permissionBuilder4 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder4 = null;
                        }
                        ExplainReasonCallbackWithBeforeParam explainReasonCallbackWithBeforeParam = permissionBuilder4.explainReasonCallbackWithBeforeParam;
                        Intrinsics.checkNotNull(explainReasonCallbackWithBeforeParam);
                        ChainTask chainTask4 = InvisibleFragment.this.task;
                        if (chainTask4 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask = chainTask4;
                        }
                        explainReasonCallbackWithBeforeParam.onExplainReason(chainTask.getExplainReasonScope(), CollectionsKt.listOf(RequestManageExternalStoragePermission.MANAGE_EXTERNAL_STORAGE), false);
                        return;
                    }
                    PermissionBuilder permissionBuilder5 = InvisibleFragment.this.pb;
                    if (permissionBuilder5 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder5 = null;
                    }
                    ExplainReasonCallback explainReasonCallback = permissionBuilder5.explainReasonCallback;
                    Intrinsics.checkNotNull(explainReasonCallback);
                    ChainTask chainTask5 = InvisibleFragment.this.task;
                    if (chainTask5 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("task");
                    } else {
                        chainTask = chainTask5;
                    }
                    explainReasonCallback.onExplainReason(chainTask.getExplainReasonScope(), CollectionsKt.listOf(RequestManageExternalStoragePermission.MANAGE_EXTERNAL_STORAGE));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onRequestInstallPackagesPermissionResult() {
        if (checkForGC()) {
            postForResult(new Function0<Unit>() { // from class: com.permissionx.guolindev.request.InvisibleFragment.onRequestInstallPackagesPermissionResult.1
                {
                    super(0);
                }

                @Override // kotlin.jvm.functions.Function0
                public /* bridge */ /* synthetic */ Unit invoke() {
                    invoke2();
                    return Unit.INSTANCE;
                }

                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2() {
                    ChainTask chainTask = null;
                    if (Build.VERSION.SDK_INT < 26) {
                        ChainTask chainTask2 = InvisibleFragment.this.task;
                        if (chainTask2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask = chainTask2;
                        }
                        chainTask.finish();
                        return;
                    }
                    if (InvisibleFragment.this.requireActivity().getPackageManager().canRequestPackageInstalls()) {
                        ChainTask chainTask3 = InvisibleFragment.this.task;
                        if (chainTask3 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask = chainTask3;
                        }
                        chainTask.finish();
                        return;
                    }
                    PermissionBuilder permissionBuilder = InvisibleFragment.this.pb;
                    if (permissionBuilder == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder = null;
                    }
                    if (permissionBuilder.explainReasonCallback == null) {
                        PermissionBuilder permissionBuilder2 = InvisibleFragment.this.pb;
                        if (permissionBuilder2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder2 = null;
                        }
                        if (permissionBuilder2.explainReasonCallbackWithBeforeParam == null) {
                            return;
                        }
                    }
                    PermissionBuilder permissionBuilder3 = InvisibleFragment.this.pb;
                    if (permissionBuilder3 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder3 = null;
                    }
                    if (permissionBuilder3.explainReasonCallbackWithBeforeParam != null) {
                        PermissionBuilder permissionBuilder4 = InvisibleFragment.this.pb;
                        if (permissionBuilder4 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder4 = null;
                        }
                        ExplainReasonCallbackWithBeforeParam explainReasonCallbackWithBeforeParam = permissionBuilder4.explainReasonCallbackWithBeforeParam;
                        Intrinsics.checkNotNull(explainReasonCallbackWithBeforeParam);
                        ChainTask chainTask4 = InvisibleFragment.this.task;
                        if (chainTask4 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask = chainTask4;
                        }
                        explainReasonCallbackWithBeforeParam.onExplainReason(chainTask.getExplainReasonScope(), CollectionsKt.listOf(RequestInstallPackagesPermission.REQUEST_INSTALL_PACKAGES), false);
                        return;
                    }
                    PermissionBuilder permissionBuilder5 = InvisibleFragment.this.pb;
                    if (permissionBuilder5 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder5 = null;
                    }
                    ExplainReasonCallback explainReasonCallback = permissionBuilder5.explainReasonCallback;
                    Intrinsics.checkNotNull(explainReasonCallback);
                    ChainTask chainTask5 = InvisibleFragment.this.task;
                    if (chainTask5 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("task");
                    } else {
                        chainTask = chainTask5;
                    }
                    explainReasonCallback.onExplainReason(chainTask.getExplainReasonScope(), CollectionsKt.listOf(RequestInstallPackagesPermission.REQUEST_INSTALL_PACKAGES));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onRequestNotificationPermissionResult() {
        if (checkForGC()) {
            postForResult(new Function0<Unit>() { // from class: com.permissionx.guolindev.request.InvisibleFragment.onRequestNotificationPermissionResult.1
                {
                    super(0);
                }

                @Override // kotlin.jvm.functions.Function0
                public /* bridge */ /* synthetic */ Unit invoke() {
                    invoke2();
                    return Unit.INSTANCE;
                }

                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2() {
                    ChainTask chainTask = null;
                    if (Build.VERSION.SDK_INT < 26) {
                        ChainTask chainTask2 = InvisibleFragment.this.task;
                        if (chainTask2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask = chainTask2;
                        }
                        chainTask.finish();
                        return;
                    }
                    if (PermissionX.areNotificationsEnabled(InvisibleFragment.this.requireContext())) {
                        ChainTask chainTask3 = InvisibleFragment.this.task;
                        if (chainTask3 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask = chainTask3;
                        }
                        chainTask.finish();
                        return;
                    }
                    PermissionBuilder permissionBuilder = InvisibleFragment.this.pb;
                    if (permissionBuilder == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder = null;
                    }
                    if (permissionBuilder.explainReasonCallback == null) {
                        PermissionBuilder permissionBuilder2 = InvisibleFragment.this.pb;
                        if (permissionBuilder2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder2 = null;
                        }
                        if (permissionBuilder2.explainReasonCallbackWithBeforeParam == null) {
                            return;
                        }
                    }
                    PermissionBuilder permissionBuilder3 = InvisibleFragment.this.pb;
                    if (permissionBuilder3 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder3 = null;
                    }
                    if (permissionBuilder3.explainReasonCallbackWithBeforeParam != null) {
                        PermissionBuilder permissionBuilder4 = InvisibleFragment.this.pb;
                        if (permissionBuilder4 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder4 = null;
                        }
                        ExplainReasonCallbackWithBeforeParam explainReasonCallbackWithBeforeParam = permissionBuilder4.explainReasonCallbackWithBeforeParam;
                        Intrinsics.checkNotNull(explainReasonCallbackWithBeforeParam);
                        ChainTask chainTask4 = InvisibleFragment.this.task;
                        if (chainTask4 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask = chainTask4;
                        }
                        explainReasonCallbackWithBeforeParam.onExplainReason(chainTask.getExplainReasonScope(), CollectionsKt.listOf(PermissionX.permission.POST_NOTIFICATIONS), false);
                        return;
                    }
                    PermissionBuilder permissionBuilder5 = InvisibleFragment.this.pb;
                    if (permissionBuilder5 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder5 = null;
                    }
                    ExplainReasonCallback explainReasonCallback = permissionBuilder5.explainReasonCallback;
                    Intrinsics.checkNotNull(explainReasonCallback);
                    ChainTask chainTask5 = InvisibleFragment.this.task;
                    if (chainTask5 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("task");
                    } else {
                        chainTask = chainTask5;
                    }
                    explainReasonCallback.onExplainReason(chainTask.getExplainReasonScope(), CollectionsKt.listOf(PermissionX.permission.POST_NOTIFICATIONS));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onRequestBodySensorsBackgroundPermissionResult(final boolean granted) {
        if (checkForGC()) {
            postForResult(new Function0<Unit>() { // from class: com.permissionx.guolindev.request.InvisibleFragment.onRequestBodySensorsBackgroundPermissionResult.1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(0);
                }

                @Override // kotlin.jvm.functions.Function0
                public /* bridge */ /* synthetic */ Unit invoke() {
                    invoke2();
                    return Unit.INSTANCE;
                }

                /* JADX WARN: Code duplicated, block: B:29:0x0075 A[DONT_INVERT] */
                /* JADX WARN: Code duplicated, block: B:30:0x0077  */
                /* JADX WARN: Code duplicated, block: B:32:0x0089  */
                /* JADX WARN: Code duplicated, block: B:35:0x0091  */
                /* JADX WARN: Code duplicated, block: B:37:0x0099  */
                /* JADX WARN: Code duplicated, block: B:40:0x00aa  */
                /* JADX WARN: Code duplicated, block: B:42:0x00b7  */
                /* JADX WARN: Code duplicated, block: B:44:0x00bf  */
                /* JADX WARN: Code duplicated, block: B:47:0x00d0  */
                /* JADX WARN: Code duplicated, block: B:49:0x00dc  */
                /* JADX WARN: Code duplicated, block: B:51:0x00e4  */
                /* JADX WARN: Code duplicated, block: B:54:0x00ec A[ADDED_TO_REGION] */
                /* JADX WARN: Code duplicated, block: B:57:0x0100  */
                /* JADX WARN: Code duplicated, block: B:60:0x0111  */
                /* JADX WARN: Code duplicated, block: B:71:0x0136  */
                /* JADX WARN: Code duplicated, block: B:72:0x013a  */
                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2() {
                    ArrayList arrayList;
                    PermissionBuilder permissionBuilder;
                    PermissionBuilder permissionBuilder2;
                    ChainTask chainTask;
                    PermissionBuilder permissionBuilder3;
                    ChainTask chainTask2;
                    ChainTask chainTask3;
                    PermissionBuilder permissionBuilder4;
                    PermissionBuilder permissionBuilder5;
                    ChainTask chainTask4;
                    ChainTask chainTask5 = null;
                    if (granted) {
                        PermissionBuilder permissionBuilder6 = this.pb;
                        if (permissionBuilder6 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder6 = null;
                        }
                        permissionBuilder6.grantedPermissions.add(RequestBodySensorsBackgroundPermission.BODY_SENSORS_BACKGROUND);
                        PermissionBuilder permissionBuilder7 = this.pb;
                        if (permissionBuilder7 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder7 = null;
                        }
                        permissionBuilder7.deniedPermissions.remove(RequestBodySensorsBackgroundPermission.BODY_SENSORS_BACKGROUND);
                        PermissionBuilder permissionBuilder8 = this.pb;
                        if (permissionBuilder8 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder8 = null;
                        }
                        permissionBuilder8.permanentDeniedPermissions.remove(RequestBodySensorsBackgroundPermission.BODY_SENSORS_BACKGROUND);
                        ChainTask chainTask6 = this.task;
                        if (chainTask6 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask5 = chainTask6;
                        }
                        chainTask5.finish();
                        return;
                    }
                    boolean zShouldShowRequestPermissionRationale = this.shouldShowRequestPermissionRationale(RequestBodySensorsBackgroundPermission.BODY_SENSORS_BACKGROUND);
                    PermissionBuilder permissionBuilder9 = this.pb;
                    if (permissionBuilder9 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder9 = null;
                    }
                    if (permissionBuilder9.explainReasonCallback == null) {
                        PermissionBuilder permissionBuilder10 = this.pb;
                        if (permissionBuilder10 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder10 = null;
                        }
                        if (permissionBuilder10.explainReasonCallbackWithBeforeParam == null) {
                            permissionBuilder4 = this.pb;
                            if (permissionBuilder4 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("pb");
                                permissionBuilder4 = null;
                            }
                            if (permissionBuilder4.forwardToSettingsCallback != null) {
                                ArrayList arrayList2 = new ArrayList();
                                arrayList2.add(RequestBodySensorsBackgroundPermission.BODY_SENSORS_BACKGROUND);
                                permissionBuilder5 = this.pb;
                                if (permissionBuilder5 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                                    permissionBuilder5 = null;
                                }
                                ForwardToSettingsCallback forwardToSettingsCallback = permissionBuilder5.forwardToSettingsCallback;
                                Intrinsics.checkNotNull(forwardToSettingsCallback);
                                chainTask4 = this.task;
                                if (chainTask4 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("task");
                                    chainTask4 = null;
                                }
                                forwardToSettingsCallback.onForwardToSettings(chainTask4.getForwardToSettingsScope(), arrayList2);
                            }
                        } else if (zShouldShowRequestPermissionRationale) {
                            permissionBuilder4 = this.pb;
                            if (permissionBuilder4 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("pb");
                                permissionBuilder4 = null;
                            }
                            if (permissionBuilder4.forwardToSettingsCallback != null) {
                                ArrayList arrayList3 = new ArrayList();
                                arrayList3.add(RequestBodySensorsBackgroundPermission.BODY_SENSORS_BACKGROUND);
                                permissionBuilder5 = this.pb;
                                if (permissionBuilder5 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                                    permissionBuilder5 = null;
                                }
                                ForwardToSettingsCallback forwardToSettingsCallback2 = permissionBuilder5.forwardToSettingsCallback;
                                Intrinsics.checkNotNull(forwardToSettingsCallback2);
                                chainTask4 = this.task;
                                if (chainTask4 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("task");
                                    chainTask4 = null;
                                }
                                forwardToSettingsCallback2.onForwardToSettings(chainTask4.getForwardToSettingsScope(), arrayList3);
                            }
                        } else {
                            arrayList = new ArrayList();
                            arrayList.add(RequestBodySensorsBackgroundPermission.BODY_SENSORS_BACKGROUND);
                            permissionBuilder = this.pb;
                            if (permissionBuilder == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("pb");
                                permissionBuilder = null;
                            }
                            if (permissionBuilder.explainReasonCallbackWithBeforeParam != null) {
                                permissionBuilder3 = this.pb;
                                if (permissionBuilder3 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                                    permissionBuilder3 = null;
                                }
                                ExplainReasonCallbackWithBeforeParam explainReasonCallbackWithBeforeParam = permissionBuilder3.explainReasonCallbackWithBeforeParam;
                                Intrinsics.checkNotNull(explainReasonCallbackWithBeforeParam);
                                chainTask2 = this.task;
                                if (chainTask2 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("task");
                                    chainTask2 = null;
                                }
                                explainReasonCallbackWithBeforeParam.onExplainReason(chainTask2.getExplainReasonScope(), arrayList, false);
                            } else {
                                permissionBuilder2 = this.pb;
                                if (permissionBuilder2 == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("pb");
                                    permissionBuilder2 = null;
                                }
                                ExplainReasonCallback explainReasonCallback = permissionBuilder2.explainReasonCallback;
                                Intrinsics.checkNotNull(explainReasonCallback);
                                chainTask = this.task;
                                if (chainTask == null) {
                                    Intrinsics.throwUninitializedPropertyAccessException("task");
                                    chainTask = null;
                                }
                                explainReasonCallback.onExplainReason(chainTask.getExplainReasonScope(), arrayList);
                            }
                        }
                        chainTask3 = this.task;
                        if (chainTask3 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask5 = chainTask3;
                        }
                        chainTask5.finish();
                    }
                    if (zShouldShowRequestPermissionRationale) {
                        permissionBuilder4 = this.pb;
                        if (permissionBuilder4 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder4 = null;
                        }
                        if (permissionBuilder4.forwardToSettingsCallback != null && !zShouldShowRequestPermissionRationale) {
                            ArrayList arrayList4 = new ArrayList();
                            arrayList4.add(RequestBodySensorsBackgroundPermission.BODY_SENSORS_BACKGROUND);
                            permissionBuilder5 = this.pb;
                            if (permissionBuilder5 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("pb");
                                permissionBuilder5 = null;
                            }
                            ForwardToSettingsCallback forwardToSettingsCallback3 = permissionBuilder5.forwardToSettingsCallback;
                            Intrinsics.checkNotNull(forwardToSettingsCallback3);
                            chainTask4 = this.task;
                            if (chainTask4 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("task");
                                chainTask4 = null;
                            }
                            forwardToSettingsCallback3.onForwardToSettings(chainTask4.getForwardToSettingsScope(), arrayList4);
                        }
                        chainTask3 = this.task;
                        if (chainTask3 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                        } else {
                            chainTask5 = chainTask3;
                        }
                        chainTask5.finish();
                    }
                    arrayList = new ArrayList();
                    arrayList.add(RequestBodySensorsBackgroundPermission.BODY_SENSORS_BACKGROUND);
                    permissionBuilder = this.pb;
                    if (permissionBuilder == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder = null;
                    }
                    if (permissionBuilder.explainReasonCallbackWithBeforeParam != null) {
                        permissionBuilder3 = this.pb;
                        if (permissionBuilder3 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder3 = null;
                        }
                        ExplainReasonCallbackWithBeforeParam explainReasonCallbackWithBeforeParam2 = permissionBuilder3.explainReasonCallbackWithBeforeParam;
                        Intrinsics.checkNotNull(explainReasonCallbackWithBeforeParam2);
                        chainTask2 = this.task;
                        if (chainTask2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                            chainTask2 = null;
                        }
                        explainReasonCallbackWithBeforeParam2.onExplainReason(chainTask2.getExplainReasonScope(), arrayList, false);
                    } else {
                        permissionBuilder2 = this.pb;
                        if (permissionBuilder2 == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("pb");
                            permissionBuilder2 = null;
                        }
                        ExplainReasonCallback explainReasonCallback2 = permissionBuilder2.explainReasonCallback;
                        Intrinsics.checkNotNull(explainReasonCallback2);
                        chainTask = this.task;
                        if (chainTask == null) {
                            Intrinsics.throwUninitializedPropertyAccessException("task");
                            chainTask = null;
                        }
                        explainReasonCallback2.onExplainReason(chainTask.getExplainReasonScope(), arrayList);
                    }
                    PermissionBuilder permissionBuilder11 = this.pb;
                    if (permissionBuilder11 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("pb");
                        permissionBuilder11 = null;
                    }
                    if (permissionBuilder11.showDialogCalled) {
                        return;
                    }
                    chainTask3 = this.task;
                    if (chainTask3 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("task");
                    } else {
                        chainTask5 = chainTask3;
                    }
                    chainTask5.finish();
                }
            });
        }
    }

    private final boolean checkForGC() {
        if (this.pb != null && this.task != null) {
            return true;
        }
        Log.w("PermissionX", "PermissionBuilder and ChainTask should not be null at this time, so we can do nothing in this case.");
        return false;
    }

    private final void postForResult(final Function0<Unit> callback) {
        this.handler.post(new Runnable() { // from class: com.permissionx.guolindev.request.InvisibleFragment$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                InvisibleFragment.postForResult$lambda$10(callback);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void postForResult$lambda$10(Function0 callback) {
        Intrinsics.checkNotNullParameter(callback, "$callback");
        callback.invoke();
    }
}
