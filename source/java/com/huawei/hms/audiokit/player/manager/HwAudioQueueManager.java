package com.huawei.hms.audiokit.player.manager;

import android.os.RemoteException;
import android.util.Log;
import com.huawei.hms.api.IRemoteCreator;
import com.huawei.hms.api.bean.HwAudioPlayItem;
import com.huawei.hms.api.manager.WiseAudioManagerImpl;
import com.huawei.hms.api.manager.WiseAudioQueueManager;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public final class HwAudioQueueManager {
    private static final com.huawei.hms.audiokit.f<HwAudioQueueManager> a = new f();
    private WiseAudioQueueManager b;

    private HwAudioQueueManager() {
        WiseAudioManagerImpl manager;
        try {
            IRemoteCreator iRemoteCreatorC = com.huawei.hms.audiokit.b.c();
            if (iRemoteCreatorC == null || (manager = iRemoteCreatorC.getManager()) == null) {
                return;
            }
            this.b = manager.getQueueManager();
        } catch (RemoteException unused) {
            Log.e("HwAudioQueueManager", "RemoteException");
        }
    }

    /* synthetic */ HwAudioQueueManager(f fVar) {
        this();
    }

    static HwAudioQueueManager a() {
        return a.b();
    }

    public void addPlayItem(HwAudioPlayItem hwAudioPlayItem, int i) {
        Log.i("HwAudioQueueManager", "addPlayItem");
        try {
            WiseAudioQueueManager wiseAudioQueueManager = this.b;
            if (wiseAudioQueueManager != null) {
                wiseAudioQueueManager.addPlayItem(hwAudioPlayItem, i);
            }
        } catch (RemoteException unused) {
            Log.e("HwAudioQueueManager", "RemoteException");
        }
    }

    public void addPlayItemList(List<HwAudioPlayItem> list, int i) {
        Log.i("HwAudioQueueManager", "addPlayItemList");
        try {
            WiseAudioQueueManager wiseAudioQueueManager = this.b;
            if (wiseAudioQueueManager != null) {
                wiseAudioQueueManager.addPlayItemList(list, i);
            }
        } catch (RemoteException unused) {
            Log.e("HwAudioQueueManager", "RemoteException");
        }
    }

    public List<HwAudioPlayItem> getAllPlaylist() {
        Log.i("HwAudioQueueManager", "getAllPlaylist");
        try {
            WiseAudioQueueManager wiseAudioQueueManager = this.b;
            if (wiseAudioQueueManager != null) {
                return wiseAudioQueueManager.getAllPlaylist();
            }
            return null;
        } catch (RemoteException unused) {
            Log.e("HwAudioQueueManager", "RemoteException");
            return null;
        }
    }

    public int getCurrentIndex() {
        Log.i("HwAudioQueueManager", "getCurrentIndex");
        try {
            WiseAudioQueueManager wiseAudioQueueManager = this.b;
            if (wiseAudioQueueManager != null) {
                return wiseAudioQueueManager.getCurrentIndex();
            }
            return 0;
        } catch (RemoteException unused) {
            Log.e("HwAudioQueueManager", "RemoteException");
            return 0;
        }
    }

    public HwAudioPlayItem getCurrentPlayItem() {
        Log.i("HwAudioQueueManager", "getCurrentPlayItem");
        try {
            WiseAudioQueueManager wiseAudioQueueManager = this.b;
            if (wiseAudioQueueManager != null) {
                return wiseAudioQueueManager.getCurrentPlayItem();
            }
            return null;
        } catch (RemoteException unused) {
            Log.e("HwAudioQueueManager", "RemoteException");
            return null;
        }
    }

    public boolean isQueueEmpty() {
        Log.i("HwAudioQueueManager", "isQueueEmpty");
        try {
            WiseAudioQueueManager wiseAudioQueueManager = this.b;
            if (wiseAudioQueueManager != null) {
                return wiseAudioQueueManager.isQueueEmpty();
            }
            return false;
        } catch (RemoteException unused) {
            Log.e("HwAudioQueueManager", "RemoteException");
            return false;
        }
    }

    public void removeListByIndex(int i) {
        Log.i("HwAudioQueueManager", "removeListByIndex, index: " + i);
        try {
            WiseAudioQueueManager wiseAudioQueueManager = this.b;
            if (wiseAudioQueueManager != null) {
                wiseAudioQueueManager.removeListByIndex(i);
            }
        } catch (RemoteException unused) {
            Log.e("HwAudioQueueManager", "RemoteException");
        }
    }

    public void removeListByItem(HwAudioPlayItem hwAudioPlayItem) {
        Log.i("HwAudioQueueManager", "removeListByItem");
        try {
            WiseAudioQueueManager wiseAudioQueueManager = this.b;
            if (wiseAudioQueueManager != null) {
                wiseAudioQueueManager.removeListByItem(hwAudioPlayItem);
            }
        } catch (RemoteException unused) {
            Log.e("HwAudioQueueManager", "RemoteException");
        }
    }

    public void setPlaylist(List<HwAudioPlayItem> list) {
        Log.i("HwAudioQueueManager", "setPlaylist");
        try {
            WiseAudioQueueManager wiseAudioQueueManager = this.b;
            if (wiseAudioQueueManager != null) {
                wiseAudioQueueManager.setPlaylist(list);
            }
        } catch (RemoteException unused) {
            Log.e("HwAudioQueueManager", "RemoteException");
        }
    }
}
