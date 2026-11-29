package it.orsozoxi.android.orsonotes;

import android.os.SystemClock;
import androidx.fragment.app.Fragment;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class BaseFragment extends Fragment {
    private long mLastClickTime;

    protected boolean isOptionsItemFastClick() {
        if (SystemClock.elapsedRealtime() - this.mLastClickTime < 1000) {
            return true;
        }
        this.mLastClickTime = SystemClock.elapsedRealtime();
        return false;
    }

    public void onDestroy() {
        super.onDestroy();
    }

    public void onStart() {
        super.onStart();
    }
}
