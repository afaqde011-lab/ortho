package it.orsozoxi.android.orsonotes.models;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class NavigationItem {
    private int arrayIndex;
    private int icon;
    private int iconSelected;
    private String text;

    public NavigationItem(int i, String str, int i2, int i3) {
        this.arrayIndex = i;
        this.text = str;
        this.icon = i2;
        this.iconSelected = i3;
    }

    public int getArrayIndex() {
        return this.arrayIndex;
    }

    public int getIcon() {
        return this.icon;
    }

    public int getIconSelected() {
        return this.iconSelected;
    }

    public String getText() {
        return this.text;
    }
}
