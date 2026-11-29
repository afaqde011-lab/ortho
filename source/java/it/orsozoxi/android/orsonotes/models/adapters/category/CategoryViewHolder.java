package it.orsozoxi.android.orsonotes.models.adapters.category;

import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import it.orsozoxi.android.orsonotes.R;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class CategoryViewHolder extends RecyclerView.ViewHolder {
    public TextView count;
    public ImageView imgIcon;
    public TextView txtTitle;

    public CategoryViewHolder(View view) {
        super(view);
        this.imgIcon = (ImageView) view.findViewById(R.id.icon);
        this.txtTitle = (TextView) view.findViewById(R.id.title);
        this.count = (TextView) view.findViewById(R.id.count);
    }
}
