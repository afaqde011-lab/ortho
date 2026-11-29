package it.orsozoxi.android.orsonotes.helpers;

import android.os.Build;
import android.view.View;
import androidx.core.app.ActivityCompat;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.Fragment;
import com.google.android.material.snackbar.Snackbar;
import com.permissionx.guolindev.PermissionX;
import com.permissionx.guolindev.callback.RequestCallback;
import it.orsozoxi.android.orsonotes.R;
import it.orsozoxi.android.orsonotes.models.listeners.OnPermissionRequestedListener;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class PermissionsHelper {
    static /* synthetic */ void lambda$requestPermissionExecute$1(OnPermissionRequestedListener onPermissionRequestedListener, Fragment fragment, String str, View view, boolean z, List list, List list2) {
        if (z) {
            onPermissionRequestedListener.onPermissionGranted();
            return;
        }
        Snackbar.make(view, fragment.getString(R.string.permission_not_granted) + ": " + str, 0).show();
    }

    public static void requestPermission(final Fragment fragment, final String str, int i, final View view, final OnPermissionRequestedListener onPermissionRequestedListener) {
        if (skipPermissionRequest(str)) {
            onPermissionRequestedListener.onPermissionGranted();
            return;
        }
        if (ContextCompat.checkSelfPermission(fragment.getActivity(), str) == 0) {
            if (onPermissionRequestedListener != null) {
                onPermissionRequestedListener.onPermissionGranted();
            }
        } else if (ActivityCompat.shouldShowRequestPermissionRationale(fragment.getActivity(), str)) {
            Snackbar.make(view, i, -2).setAction(R.string.ok, new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.helpers.PermissionsHelper$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    PermissionsHelper.requestPermissionExecute(fragment, str, onPermissionRequestedListener, view);
                }
            }).show();
        } else {
            requestPermissionExecute(fragment, str, onPermissionRequestedListener, view);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void requestPermissionExecute(final Fragment fragment, final String str, final OnPermissionRequestedListener onPermissionRequestedListener, final View view) {
        PermissionX.init(fragment).permissions(str).request(new RequestCallback() { // from class: it.orsozoxi.android.orsonotes.helpers.PermissionsHelper$$ExternalSyntheticLambda0
            @Override // com.permissionx.guolindev.callback.RequestCallback
            public final void onResult(boolean z, List list, List list2) {
                PermissionsHelper.lambda$requestPermissionExecute$1(onPermissionRequestedListener, fragment, str, view, z, list, list2);
            }
        });
    }

    private static boolean skipPermissionRequest(String str) {
        return Build.VERSION.SDK_INT > 29 && str.equals("android.permission.WRITE_EXTERNAL_STORAGE");
    }
}
