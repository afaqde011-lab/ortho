package com.app.orsozoxi.Youtube.Beans;

import com.google.gson.annotations.SerializedName;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class Thumbnails {

    @SerializedName("default")
    private ThumbItem defaultItem;

    @SerializedName("high")
    private ThumbItem high;
    private ThumbItem medium;

    public ThumbItem getDefaultItem() {
        return this.defaultItem;
    }

    public ThumbItem getHigh() {
        return this.high;
    }

    public ThumbItem getMedium() {
        return this.medium;
    }

    public void setDefaultItem(ThumbItem thumbItem) {
        this.defaultItem = thumbItem;
    }

    public void setHigh(ThumbItem thumbItem) {
        this.high = thumbItem;
    }

    public void setMedium(ThumbItem thumbItem) {
        this.medium = thumbItem;
    }
}
