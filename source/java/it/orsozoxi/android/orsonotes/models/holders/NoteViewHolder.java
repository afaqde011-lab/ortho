package it.orsozoxi.android.orsonotes.models.holders;

import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import it.orsozoxi.android.orsonotes.R;
import it.orsozoxi.android.orsonotes.models.views.SquareImageView;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class NoteViewHolder {
    public ImageView alarmIcon;
    public ImageView archiveIcon;
    public ImageView attachmentIcon;
    public SquareImageView attachmentThumbnail;
    public View cardLayout;
    public View categoryMarker;
    public TextView content;
    public TextView date;
    public ImageView locationIcon;
    public ImageView lockedIcon;
    public View root;
    public TextView title;

    public NoteViewHolder(View view) {
        this.root = view.findViewById(R.id.root);
        this.cardLayout = view.findViewById(R.id.card_layout);
        this.categoryMarker = view.findViewById(R.id.category_marker);
        this.title = (TextView) view.findViewById(R.id.note_title);
        this.content = (TextView) view.findViewById(R.id.note_content);
        this.date = (TextView) view.findViewById(R.id.note_date);
        this.archiveIcon = (ImageView) view.findViewById(R.id.archivedIcon);
        this.locationIcon = (ImageView) view.findViewById(R.id.locationIcon);
        this.alarmIcon = (ImageView) view.findViewById(R.id.alarmIcon);
        this.lockedIcon = (ImageView) view.findViewById(R.id.lockedIcon);
        this.attachmentIcon = (ImageView) view.findViewById(R.id.attachmentIcon);
        this.attachmentThumbnail = (SquareImageView) view.findViewById(R.id.attachmentThumbnail);
    }
}
