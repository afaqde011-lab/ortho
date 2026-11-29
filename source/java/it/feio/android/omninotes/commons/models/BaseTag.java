package it.feio.android.omninotes.commons.models;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class BaseTag {
    private int count;
    private String text;

    public BaseTag() {
    }

    public BaseTag(String str, int i) {
        this.text = str;
        this.count = i;
    }

    public int getCount() {
        return this.count;
    }

    public String getText() {
        return this.text;
    }

    public void setCount(int i) {
        this.count = i;
    }

    public void setText(String str) {
        this.text = str;
    }
}
