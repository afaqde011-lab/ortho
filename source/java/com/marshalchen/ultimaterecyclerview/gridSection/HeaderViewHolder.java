package com.marshalchen.ultimaterecyclerview.gridSection;

import android.view.View;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class HeaderViewHolder extends RecyclerView.ViewHolder {
    protected TextView titleText;

    public HeaderViewHolder(View view, int i) {
        super(view);
        this.titleText = null;
        this.titleText = (TextView) view.findViewById(i);
    }

    public void render(String str) {
        this.titleText.setText(str);
    }
}
