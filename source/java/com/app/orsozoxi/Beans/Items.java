package com.app.orsozoxi.Beans;

import java.util.ArrayList;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class Items {
    private String content;
    private ArrayList<item_details> item_details;
    private String title;

    public String getContent() {
        return this.content;
    }

    public ArrayList<item_details> getItem_details() {
        return this.item_details;
    }

    public String getTitle() {
        return this.title;
    }

    public void setContent(String str) {
        this.content = str;
    }

    public void setItem_details(ArrayList<item_details> arrayList) {
        this.item_details = arrayList;
    }

    public void setTitle(String str) {
        this.title = str;
    }
}
