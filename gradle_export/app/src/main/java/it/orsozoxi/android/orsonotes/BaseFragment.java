package it.orsozoxi.android.orsonotes;

import android.os.SystemClock;
import androidx.fragment.app.Fragment;

/* JADX INFO: loaded from: classes5.dex */
public class BaseFragment extends Fragment {
    private long mLastClickTime;

    @Override // androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroy() {
        super.onDestroy();
    }

    protected boolean isOptionsItemFastClick() {
        if (SystemClock.elapsedRealtime() - this.mLastClickTime < 1000) {
            return true;
        }
        this.mLastClickTime = SystemClock.elapsedRealtime();
        return false;
    }
}
