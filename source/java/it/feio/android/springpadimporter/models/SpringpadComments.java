package it.feio.android.springpadimporter.models;

import it.feio.android.springpadimporter.utils.Utils;
import java.util.Date;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class SpringpadComments {
    private String comment;
    private String commenter;
    private String date;

    public String getComment() {
        return this.comment;
    }

    public String getCommenter() {
        return this.commenter;
    }

    public Date getDate() {
        return Utils.getDate(this.date);
    }
}
