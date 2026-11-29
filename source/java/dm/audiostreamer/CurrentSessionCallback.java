package dm.audiostreamer;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public interface CurrentSessionCallback {
    void currentSeekBarPosition(int i);

    void playCurrent(int i, MediaMetaData mediaMetaData);

    void playNext(int i, MediaMetaData mediaMetaData);

    void playPrevious(int i, MediaMetaData mediaMetaData);

    void playSongComplete();

    void updatePlaybackState(int i);
}
